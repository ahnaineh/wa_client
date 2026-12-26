use crate::api::error::WaException;
use crate::api::groups::{self, Group, GroupKind, GroupMember, GroupSummary, MemberResult};
use crate::convert::*;
use crate::engine::Engine;
use flutter_rust_bridge::frb;
use whatsapp_rust::features::*;

/// A group that could not be linked or unlinked.
#[frb(dart_metadata = ("freezed"))]
#[derive(Debug, Clone)]
pub struct LinkFailure {
    pub group: String,
    pub code: u32,
}

/// Communities: groups under one roof. Their settings and members work like a group's.
#[frb(opaque)]
pub struct Communities {
    pub(crate) engine: Engine,
}

impl Communities {
    /// The communities you are in.
    pub async fn list(&self) -> Result<Vec<GroupSummary>, WaException> {
        Ok(self.engine.get()?.community().list_participating().await?.iter().map(groups::summary).collect())
    }

    /// Makes a community, with its announcement group. With `openGroups` members may add groups
    /// without an admin.
    pub async fn create(&self, name: String, description: Option<String>, approval_required: bool, open_groups: bool) -> Result<Group, WaException> {
        let engine = self.engine.get()?;
        let mut options = CreateCommunityOptions::new(name).map_err(|e| WaException::invalid(e.to_string()))?;
        if let Some(text) = description {
            options = options.with_description(groups::description_of(text)?);
        }
        options.closed = approval_required;
        options.allow_non_admin_sub_group_creation = open_groups;
        Ok(groups::group(&engine.community().create(options).await?.metadata))
    }

    /// Dissolves a community. Its groups stay as they are.
    pub async fn deactivate(&self, community: String) -> Result<(), WaException> {
        Ok(self.engine.get()?.community().deactivate(jid(&community)?).await?)
    }

    /// The groups of a community, those you are not in included.
    pub async fn groups(&self, community: String) -> Result<Vec<GroupSummary>, WaException> {
        let parent = jid(&community)?;
        let found = self.engine.get()?.community().get_subgroups(&parent).await?;
        let kind = |g: &CommunitySubgroup| match g {
            g if g.is_default_sub_group => GroupKind::Announcements,
            g if g.is_general_chat => GroupKind::General,
            _ => GroupKind::Group,
        };
        Ok(found
            .iter()
            .map(|g| GroupSummary { id: plain(&g.id), name: Some(g.subject.clone()), kind: kind(g), community: Some(plain(&parent)), member_count: g.participant_count })
            .collect())
    }

    /// Makes a new group in a community. Members only see it in the list if it is not `hidden`.
    pub async fn create_group(&self, community: String, name: String, members: Vec<String>, hidden: bool) -> Result<Group, WaException> {
        let engine = self.engine.get()?;
        let options = CreateSubgroupOptions::new(name, &jids(&members)?, jid(&community)?);
        let options = options.with_visibility(visibility(hidden));
        Ok(groups::group(&engine.community().create_subgroup_with_options(options).await?.metadata))
    }

    /// Brings existing groups into a community. Returns the ones that failed.
    pub async fn link(&self, community: String, groups: Vec<String>, hidden: bool) -> Result<Vec<LinkFailure>, WaException> {
        let groups: Vec<_> = jids(&groups)?.into_iter().map(|g| LinkSubgroupOptions::new(g, visibility(hidden))).collect();
        let result = self.engine.get()?.community().link_subgroups_with_options(jid(&community)?, &groups).await?;
        Ok(failures(result.failed_groups))
    }

    /// Takes groups out of a community. Returns the ones that failed. With `removeOrphans`,
    /// people who are in no other group of the community leave it.
    pub async fn unlink(&self, community: String, groups: Vec<String>, remove_orphans: bool) -> Result<Vec<LinkFailure>, WaException> {
        let result = self.engine.get()?.community().unlink_subgroups(jid(&community)?, &jids(&groups)?, remove_orphans).await?;
        Ok(failures(result.failed_groups))
    }

    /// Joins a group of a community you are in.
    pub async fn join_group(&self, community: String, group: String) -> Result<Group, WaException> {
        let engine = self.engine.get()?;
        Ok(groups::group(&engine.community().join_subgroup(jid(&community)?, jid(&group)?).await?))
    }

    /// Everyone in the community's groups.
    pub async fn members(&self, community: String) -> Result<Vec<GroupMember>, WaException> {
        Ok(self.engine.get()?.community().get_linked_groups_participants(jid(&community)?).await?.iter().map(groups::member).collect())
    }

    /// Removes people from the community and all of its groups.
    pub async fn remove(&self, community: String, members: Vec<String>) -> Result<Vec<MemberResult>, WaException> {
        Ok(groups::results(self.engine.get()?.community().remove_participants(jid(&community)?, &jids(&members)?).await?))
    }
}

fn visibility(hidden: bool) -> SubgroupVisibility {
    if hidden { SubgroupVisibility::Hidden } else { SubgroupVisibility::Visible }
}

fn failures(groups: Vec<SubgroupFailure>) -> Vec<LinkFailure> {
    groups.into_iter().map(|f| LinkFailure { group: plain(&f.jid), code: f.code }).collect()
}
