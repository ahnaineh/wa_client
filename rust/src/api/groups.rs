use crate::api::error::WaException;
use crate::api::message::Message;
use crate::api::messages::MediaSource;
use crate::convert::*;
use crate::engine::Engine;
use crate::outgoing;
use chrono::{DateTime, Utc};
use flutter_rust_bridge::frb;
use whatsapp_rust::features::*;

/// A group as the list of your groups shows it.
#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct GroupSummary {
    pub id: String,
    pub name: Option<String>,
    pub kind: GroupKind,
    /// The community it belongs to.
    pub community: Option<String>,
    pub member_count: Option<u32>,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum GroupKind {
    Group,
    /// The community itself. Its members talk in its groups.
    Community,
    /// The group where a community's admins write to everyone.
    Announcements,
    /// The group every member of a community joins.
    General,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct Group {
    pub id: String,
    pub name: Option<String>,
    pub description: Option<String>,
    pub kind: GroupKind,
    /// The community it belongs to.
    pub community: Option<String>,
    pub creator: Option<String>,
    pub created: Option<DateTime<Utc>>,
    pub members: Vec<GroupMember>,
    pub member_count: u32,
    /// Only admins may change the name, picture and description.
    pub info_locked: bool,
    /// Only admins may send messages.
    pub admins_only: bool,
    /// Only admins may add members.
    pub adding_restricted: bool,
    /// Admins must approve new members.
    pub approval_required: bool,
    /// Seconds until messages disappear.
    pub disappears_after: Option<u32>,
    pub suspended: bool,
}

#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct GroupMember {
    pub id: String,
    /// The phone number, if WhatsApp shows it to you.
    pub phone: Option<String>,
    /// The private id.
    pub lid: Option<String>,
    pub username: Option<String>,
    pub role: GroupRole,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum GroupRole {
    Member,
    Admin,
    /// The creator, whom nobody can remove.
    SuperAdmin,
}

/// How a change went for one member.
#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct MemberResult {
    pub id: String,
    /// Null when it worked. 403 means that the person's privacy settings only allow an
    /// invitation: send them [Outgoing.groupInvite] with the `inviteCode`. 409 means they are
    /// already in the group.
    pub error: Option<u16>,
    pub invite_code: Option<String>,
    pub invite_expires: Option<DateTime<Utc>>,
}

#[frb]
#[derive(Debug, Clone)]
pub struct GroupSettings {
    pub description: Option<String>,
    /// Only admins may change the name, picture and description.
    #[frb(default = false)]
    pub info_locked: bool,
    /// Only admins may send messages.
    #[frb(default = false)]
    pub admins_only: bool,
    /// Only admins may add members.
    #[frb(default = false)]
    pub adding_restricted: bool,
    /// Admins must approve new members.
    #[frb(default = false)]
    pub approval_required: bool,
    /// Seconds until messages disappear.
    pub disappears_after: Option<u32>,
}

/// Someone who asked to join.
#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct JoinRequest {
    pub id: String,
    pub asked: Option<DateTime<Utc>>,
}

/// The outcome of joining.
#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct Joined {
    pub group: String,
    /// An admin has to approve you first.
    pub pending: bool,
}

/// A message that members reported to the admins.
#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct ReportedMessage {
    pub message_id: String,
    pub reporters: Vec<String>,
}

/// Groups. People are named by phone number or id.
#[frb(opaque)]
pub struct Groups {
    pub(crate) engine: Engine,
}

impl Groups {
    /// Every group you are in, communities included.
    pub async fn list(&self) -> Result<Vec<GroupSummary>, WaException> {
        Ok(self.engine.get()?.groups().list_participating().await?.iter().map(summary).collect())
    }

    /// A group with its members and settings.
    pub async fn info(&self, id: String) -> Result<Group, WaException> {
        let engine = self.engine.get()?;
        let groups = engine.groups();
        let mut found = groups.fetch_metadata(&jid(&id)?).await?;
        groups.resolve_participant_addresses(&mut found).await;
        Ok(group(&found))
    }

    pub async fn create(&self, name: String, members: Vec<String>, settings: Option<GroupSettings>) -> Result<Group, WaException> {
        let settings = settings.unwrap_or(GroupSettings { description: None, info_locked: false, admins_only: false, adding_restricted: false, approval_required: false, disappears_after: None });
        let mut options = GroupCreateOptions::new(name_of(&name)?.into_string());
        options.participants = jids(&members)?.into_iter().map(GroupParticipantOptions::new).collect();
        options.member_add_mode = Some(add_mode(settings.adding_restricted));
        options.membership_approval_mode = Some(approval(settings.approval_required));
        options.ephemeral_expiration = settings.disappears_after;
        options.description = settings.description.map(description_of).transpose()?;
        let engine = self.engine.get()?;
        let groups = engine.groups();
        let mut made = groups.create_group(options).await?.metadata;
        // Not part of a creation.
        if settings.info_locked {
            groups.set_locked(&made.id, true).await?;
            made.is_locked = true;
        }
        if settings.admins_only {
            groups.set_announce(&made.id, true).await?;
            made.is_announcement = true;
        }
        Ok(group(&made))
    }

    pub async fn leave(&self, id: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.groups().leave(jid(&id)?).await?)
    }

    pub async fn rename(&self, id: String, name: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.groups().set_subject(jid(&id)?, name_of(&name)?).await?)
    }

    /// Without a text the description goes away.
    pub async fn describe(&self, id: String, description: Option<String>) -> Result<(), WaException> {
        let text = description.filter(|t| !t.is_empty()).map(description_of).transpose()?;
        Ok(self.engine.get()?.groups().set_description(jid(&id)?, text, PreviousDescription::Resolve).await?)
    }

    /// Any common picture format; it is cropped to a square.
    pub async fn set_picture(&self, id: String, picture: MediaSource) -> Result<(), WaException> {
        let data = outgoing::square(&outgoing::read(picture).await?)?;
        self.engine.get()?.groups().set_profile_picture(jid(&id)?, data).await?;
        Ok(())
    }

    pub async fn remove_picture(&self, id: String) -> Result<(), WaException> {
        self.engine.get()?.groups().remove_profile_picture(jid(&id)?).await?;
        Ok(())
    }

    pub async fn add(&self, id: String, members: Vec<String>) -> Result<Vec<MemberResult>, WaException> {
        Ok(results(self.engine.get()?.groups().add_participants(jid(&id)?, &jids(&members)?).await?))
    }

    pub async fn remove(&self, id: String, members: Vec<String>) -> Result<Vec<MemberResult>, WaException> {
        Ok(results(self.engine.get()?.groups().remove_participants(jid(&id)?, &jids(&members)?).await?))
    }

    /// Makes members admins.
    pub async fn promote(&self, id: String, members: Vec<String>) -> Result<Vec<MemberResult>, WaException> {
        Ok(results(self.engine.get()?.groups().promote_participants(jid(&id)?, &jids(&members)?).await?))
    }

    /// Makes admins members again.
    pub async fn demote(&self, id: String, members: Vec<String>) -> Result<Vec<MemberResult>, WaException> {
        Ok(results(self.engine.get()?.groups().demote_participants(jid(&id)?, &jids(&members)?).await?))
    }

    /// The link that lets anyone join.
    pub async fn invite_link(&self, id: String) -> Result<String, WaException> {
        Ok(link(self.engine.get()?.groups().get_invite_link(jid(&id)?, false).await?))
    }

    /// Makes the old link useless and returns a new one.
    pub async fn reset_invite_link(&self, id: String) -> Result<String, WaException> {
        Ok(link(self.engine.get()?.groups().get_invite_link(jid(&id)?, true).await?))
    }

    /// The group behind an invite link or its code.
    pub async fn preview(&self, link: String) -> Result<Group, WaException> {
        let engine = self.engine.get()?;
        Ok(group(&engine.groups().get_invite_info(code(&link)).await?))
    }

    /// Joins with an invite link or its code.
    pub async fn join(&self, link: String) -> Result<Joined, WaException> {
        Ok(joined(self.engine.get()?.groups().join_with_invite_code(code(&link)).await?))
    }

    /// Accepts an invitation that arrived as a message with [GroupInviteContent].
    pub async fn accept_invite(&self, message: Message) -> Result<Joined, WaException> {
        let crate::api::message::MessageContent::GroupInvite { group, code, expires, .. } = &message.content else {
            return Err(WaException::invalid("the message is no group invitation"));
        };
        let admin = message.key.sender.as_deref().ok_or_else(|| WaException::invalid("the message has no sender"))?;
        let expires = expires.map(|t| t.timestamp()).unwrap_or_default();
        Ok(joined(self.engine.get()?.groups().join_with_invite_v4(jid(group)?, code, expires, jid(admin)?).await?))
    }

    /// People who wait for an admin's approval.
    pub async fn join_requests(&self, id: String) -> Result<Vec<JoinRequest>, WaException> {
        let found = self.engine.get()?.groups().get_membership_requests(jid(&id)?).await?;
        Ok(found.iter().map(|r| JoinRequest { id: plain(&r.jid), asked: r.request_time.map(|t| seconds(t as i64)) }).collect())
    }

    pub async fn approve(&self, id: String, people: Vec<String>) -> Result<Vec<MemberResult>, WaException> {
        Ok(results(self.engine.get()?.groups().approve_membership_requests(jid(&id)?, &jids(&people)?).await?))
    }

    pub async fn reject(&self, id: String, people: Vec<String>) -> Result<Vec<MemberResult>, WaException> {
        Ok(results(self.engine.get()?.groups().reject_membership_requests(jid(&id)?, &jids(&people)?).await?))
    }

    /// Whether only admins may change the name, picture and description.
    pub async fn set_info_locked(&self, id: String, locked: bool) -> Result<(), WaException> {
        Ok(self.engine.get()?.groups().set_locked(jid(&id)?, locked).await?)
    }

    /// Whether only admins may send messages.
    pub async fn set_admins_only(&self, id: String, enabled: bool) -> Result<(), WaException> {
        Ok(self.engine.get()?.groups().set_announce(jid(&id)?, enabled).await?)
    }

    /// Whether only admins may add members.
    pub async fn set_adding_restricted(&self, id: String, admins_only: bool) -> Result<(), WaException> {
        Ok(self.engine.get()?.groups().set_member_add_mode(jid(&id)?, add_mode(admins_only)).await?)
    }

    /// Whether admins must approve new members.
    pub async fn set_approval_required(&self, id: String, enabled: bool) -> Result<(), WaException> {
        Ok(self.engine.get()?.groups().set_membership_approval(jid(&id)?, approval(enabled)).await?)
    }

    /// Seconds until messages disappear; 0 keeps them. WhatsApp offers 1, 7 and 90 days.
    pub async fn set_disappearing(&self, id: String, seconds: u32) -> Result<(), WaException> {
        Ok(self.engine.get()?.groups().set_ephemeral(jid(&id)?, seconds).await?)
    }

    /// Whether only admins may share the invite link.
    pub async fn set_link_restricted(&self, id: String, admins_only: bool) -> Result<(), WaException> {
        let mode = if admins_only { MemberLinkMode::AdminLink } else { MemberLinkMode::AllMemberLink };
        Ok(self.engine.get()?.groups().set_member_link_mode(&jid(&id)?, mode).await?)
    }

    /// Whether only admins may send earlier messages to new members.
    pub async fn set_history_restricted(&self, id: String, admins_only: bool) -> Result<(), WaException> {
        let mode = if admins_only { MemberShareHistoryMode::AdminShare } else { MemberShareHistoryMode::AllMemberShare };
        Ok(self.engine.get()?.groups().set_member_share_history_mode(&jid(&id)?, mode).await?)
    }

    /// Whether messages that were forwarded many times are refused.
    pub async fn set_forwards_refused(&self, id: String, refused: bool) -> Result<(), WaException> {
        Ok(self.engine.get()?.groups().set_no_frequently_forwarded(jid(&id)?, refused).await?)
    }

    /// Whether members may report messages to the admins.
    pub async fn set_reports_allowed(&self, id: String, allowed: bool) -> Result<(), WaException> {
        Ok(self.engine.get()?.groups().set_allow_admin_reports(jid(&id)?, allowed).await?)
    }

    /// WhatsApp's "advanced chat privacy": no exports, automatic downloads or AI.
    pub async fn set_advanced_privacy(&self, id: String, enabled: bool) -> Result<(), WaException> {
        Ok(self.engine.get()?.groups().set_limit_sharing(&jid(&id)?, enabled).await?)
    }

    /// Reports messages to the group's admins.
    pub async fn report(&self, id: String, message_ids: Vec<String>) -> Result<(), WaException> {
        Ok(self.engine.get()?.groups().report_messages_to_admins(jid(&id)?, &message_ids).await?)
    }

    /// What members reported, for admins.
    pub async fn reported(&self, id: String) -> Result<Vec<ReportedMessage>, WaException> {
        let found = self.engine.get()?.groups().get_reported_messages(jid(&id)?).await?;
        Ok(found.reports.iter().map(|r| ReportedMessage { message_id: r.message_id.clone(), reporters: r.reporters.iter().map(|p| plain(&p.jid)).collect() }).collect())
    }

    /// Your own tag in this group, such as "Coach". An empty one removes it.
    pub async fn set_own_tag(&self, id: String, tag: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.groups().update_member_label(jid(&id)?, tag).await?)
    }

    /// Sends earlier messages of the group to people who joined later.
    pub async fn share_history(&self, id: String, members: Vec<String>, messages: Vec<Message>) -> Result<(), WaException> {
        let messages = messages.iter().map(outgoing::web_message).collect::<Result<Vec<_>, _>>()?;
        match self.engine.get()?.groups().share_group_history_with_members(jid(&id)?, &jids(&members)?, &messages).await? {
            GroupHistoryShareOutcome::Shared { .. } => Ok(()),
            other => Err(WaException::rejected(format!("the messages were not shared: {other:?}"))),
        }
    }
}

fn link(found: String) -> String {
    if found.contains("://") { found } else { format!("https://chat.whatsapp.com/{found}") }
}

/// The code at the end of a link.
pub(crate) fn code(link: &str) -> &str {
    let path = link.trim().split(['?', '#']).next().unwrap_or_default().trim_end_matches('/');
    path.rsplit('/').next().unwrap_or(path)
}

fn joined(result: JoinGroupResult) -> Joined {
    match result {
        JoinGroupResult::PendingApproval(id) => Joined { group: plain(&id), pending: true },
        JoinGroupResult::Joined(id) => Joined { group: plain(&id), pending: false },
        #[allow(unreachable_patterns)]
        other => Joined { group: format!("{other:?}"), pending: true },
    }
}

fn add_mode(admins_only: bool) -> MemberAddMode {
    if admins_only { MemberAddMode::AdminAdd } else { MemberAddMode::AllMemberAdd }
}

fn approval(required: bool) -> MembershipApprovalMode {
    if required { MembershipApprovalMode::On } else { MembershipApprovalMode::Off }
}

pub(crate) fn name_of(name: &str) -> Result<GroupSubject, WaException> {
    GroupSubject::new(name).map_err(|e| WaException::invalid(e.to_string()))
}

pub(crate) fn description_of(text: String) -> Result<GroupDescription, WaException> {
    GroupDescription::new(text).map_err(|e| WaException::invalid(e.to_string()))
}

pub(crate) fn results(changes: Vec<ParticipantChangeResponse>) -> Vec<MemberResult> {
    changes
        .into_iter()
        .map(|c| MemberResult {
            id: plain(&c.jid),
            error: c.error.or(c.status.filter(|s| s != "200")).and_then(|s| s.parse().ok()),
            invite_code: c.add_request.as_ref().map(|r| r.code.clone()),
            invite_expires: c.add_request.as_ref().map(|r| seconds(r.expiration as i64)),
        })
        .collect()
}

fn hierarchy(value: &GroupHierarchy) -> (GroupKind, Option<String>) {
    match value {
        GroupHierarchy::Community => (GroupKind::Community, None),
        GroupHierarchy::Subgroup { parent, kind } => {
            let kind = match kind {
                SubgroupKind::Announcement => GroupKind::Announcements,
                SubgroupKind::General => GroupKind::General,
                _ => GroupKind::Group,
            };
            (kind, Some(plain(parent)))
        }
        _ => (GroupKind::Group, None),
    }
}

pub(crate) fn summary(group: &GroupOverview) -> GroupSummary {
    let (kind, community) = hierarchy(&group.hierarchy);
    GroupSummary { id: plain(&group.id), name: group.subject.clone(), kind, community, member_count: group.participant_count }
}

pub(crate) fn member(value: &GroupParticipant) -> GroupMember {
    let own = |lid: bool| (value.jid.is_lid() == lid).then(|| plain(&value.jid));
    GroupMember {
        id: plain(&value.jid),
        phone: value.phone_number.as_ref().map(plain).or_else(|| own(false)),
        lid: value.lid.as_ref().map(plain).or_else(|| own(true)),
        username: value.username.as_ref().map(|n| n.to_string()),
        role: match value.participant_type {
            ParticipantType::Admin => GroupRole::Admin,
            ParticipantType::SuperAdmin => GroupRole::SuperAdmin,
            _ => GroupRole::Member,
        },
    }
}

pub(crate) fn group(found: &GroupMetadata) -> Group {
    let (kind, community) = hierarchy(&found.hierarchy());
    Group {
        id: plain(&found.id),
        name: found.subject.clone(),
        description: found.description.clone(),
        kind,
        community,
        creator: found.creator.as_ref().map(plain),
        created: found.creation_time.map(|t| seconds(t as i64)),
        members: found.participants.iter().map(member).collect(),
        member_count: found.participant_count.unwrap_or(found.participants.len() as u32),
        info_locked: found.is_locked,
        admins_only: found.is_announcement,
        adding_restricted: found.member_add_mode == Some(MemberAddMode::AdminAdd),
        approval_required: found.membership_approval,
        disappears_after: found.ephemeral.as_ref().and_then(|e| e.expiration).filter(|&s| s > 0),
        suspended: found.is_suspended,
    }
}
