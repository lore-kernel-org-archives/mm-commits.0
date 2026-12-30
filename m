Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617369;
	b=Ku8mnKa+DM1xyw0Zqsxp9qXOWVhekthoKZc7Dzt78DyUuEH/Nvxz+8uxRmXGjiNhnOCc
	 +n/veH/s2pJRh7MgXUDxSu77y5tcUDaKbmIHOAyk516tMdKJtYxyfhZlhYqPTCAxHFmPN
	 5xAV5YhwQ1wTkbif9LaPS1JLj2dmBrTlHz3SfxHavGCNhNUEkOb+B2YsAlMmeYwZgC0Ak
	 L8nVZ1Dq8Vbo9KQ3t+ztXTz+c0BGMJo9ziqvW2p30ZSKKB3jwtC7zWHSBxBn0krSYcAQW
	 YBUAIarMTMH/kfvTnPXOQ+xpL6aWY+Ly78nVk2iqdM15ezqDgotaxuV4D4MvvTXOunw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617369;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=tqT/scuy3vsRlin+LiIY8UIK3oNiJ7g5IROjTaBIzBE=;
	b=tBMMFDs+xEhMwUVzdJqeY5nDkgbKTRP2mg6uH5eFgDF9bxRa2IcRBhbqieiyH+/xV18A
	 +5Up9z50+/tC+xx43/HS5CIFAGPDFfb91CBPlxQVaYkxLirUJdTHyL4JwzPh0QGrze4Pi
	 48CNqxKpkRmhkjV/mjnCp2I3XvZlL7CbhL8vDkSk4kvyDbwy5UetUYyzhhd3JqHmWtlw6
	 b7WShmoWvkVwx7+DaisQOcmnjRI27tWToknWFjteCEyZ8q41gE1pJz0uFNk+lHq4uwuMg
	 B2jP7nI6zV95To2nuylmBzW0/UobJnSu2WPjF4f5as6pla00pN8eUqg8oY9CWX2iGtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JoWh4CAL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C0A606A335
	for <mm-commits@vger.kernel.org>; Wed, 30 Dec 2026 07:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JoWh4CAL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6094D1F000DA;
	Wed, 30 Dec 2026 07:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798617368;
	bh=tqT/scuy3vsRlin+LiIY8UIK3oNiJ7g5IROjTaBIzBE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=JoWh4CALw/cUGeyTmmbb1cXTigPj96r0Q84djMU3hktTCOgfSajz/yzhNL90ktQR8
	 iRonKdy9YG9uGdN0p53PjLLrH0RLgf7ELQ/oo6Hr9kd9H2fsGd8WIOYAQYU+bcd5i4
	 PDp7CQhtAQOBzesYdYd30pWYW1a57iHupAPrWddA=
Date: Tue, 29 Dec 2026 23:56:07 -0800
To: mm-commits@vger.kernel.org,
	syzbot+9920ce8b8f9a33afffaa@syzkaller.appspotmail.com,mark@fasheh.com,
	joseph.qi@linux.alibaba.com,jlbec@evilplan.org,heming.zhao@suse.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261230070347.10241-1-heming.zhao@suse.com>
References: <20261230070347.10241-1-heming.zhao@suse.com>
Subject: + ocfs2-cluster-free-default-configfs-groups-on-release.patch added to mm-nonmm-unstable branch
Message-Id: <20261230075608.6094D1F000DA@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2/cluster: free default configfs groups on release
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-cluster-free-default-configfs-groups-on-release.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-cluster-free-default-configfs-groups-on-release.patch

This patch will later appear in the mm-nonmm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: Heming Zhao <heming.zhao@suse.com>
Subject: ocfs2/cluster: free default configfs groups on release
Date: Wed, 30 Dec 2026 15:03:45 +0800

When a cluster directory is created in configfs,
o2nm_cluster_group_make_group() dynamically allocates both a struct
o2nm_node_group and a struct o2hb_heartbeat_group (via
o2hb_alloc_hb_set()) and attaches them as default subgroups of
cluster->cl_group.

When the cluster directory is removed, or when configfs_mkdir() unwinds
after link_group(), o2nm_cluster_group_drop_item() calls
configfs_remove_default_groups() to drop the default groups' references.

However, neither o2hb_heartbeat_group_type nor o2nm_node_group_type
defines ct_item_ops with a release callback, so config_item_cleanup()
clears ci_name and returns without freeing either object.  As a result,
both allocations are leaked on cluster teardown, triggering kmemleak
reports of unreferenced objects allocated in o2hb_alloc_hb_set() via
o2nm_cluster_group_make_group().

To fix this, Add release callbacks for o2hb_heartbeat_group_type and
o2nm_node_group_type, so both default groups are freed when their
config_item reference count drops to zero.  Also initialise the node group
before linking it as a default group, so the item is fully set up before
it becomes reachable.

Link: https://patch.msgid.link/20261230070347.10241-1-heming.zhao@suse.com
Fixes: a7f6a5fb4bde ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Signed-off-by: Heming Zhao <heming.zhao@suse.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: <syzbot+9920ce8b8f9a33afffaa@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=9920ce8b8f9a33afffaa
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/cluster/heartbeat.c   |   10 ++++++++++
 fs/ocfs2/cluster/nodemanager.c |   18 ++++++++++++++----
 2 files changed, 24 insertions(+), 4 deletions(-)

--- a/fs/ocfs2/cluster/heartbeat.c~ocfs2-cluster-free-default-configfs-groups-on-release
+++ a/fs/ocfs2/cluster/heartbeat.c
@@ -2374,7 +2374,17 @@ static const struct configfs_group_opera
 	.drop_item	= o2hb_heartbeat_group_drop_item,
 };
 
+static void o2hb_heartbeat_group_release(struct config_item *item)
+{
+	o2hb_free_hb_set(to_config_group(item));
+}
+
+static const struct configfs_item_operations o2hb_heartbeat_group_item_ops = {
+	.release	= o2hb_heartbeat_group_release,
+};
+
 static const struct config_item_type o2hb_heartbeat_group_type = {
+	.ct_item_ops	= &o2hb_heartbeat_group_item_ops,
 	.ct_group_ops	= &o2hb_heartbeat_group_group_ops,
 	.ct_attrs	= o2hb_heartbeat_group_attrs,
 	.ct_owner	= THIS_MODULE,
--- a/fs/ocfs2/cluster/nodemanager.c~ocfs2-cluster-free-default-configfs-groups-on-release
+++ a/fs/ocfs2/cluster/nodemanager.c
@@ -419,14 +419,12 @@ struct o2nm_node_group {
 	/* some stuff? */
 };
 
-#if 0
 static struct o2nm_node_group *to_o2nm_node_group(struct config_group *group)
 {
 	return group ?
 		container_of(group, struct o2nm_node_group, ns_group)
 		: NULL;
 }
-#endif
 
 static ssize_t o2nm_cluster_attr_write(const char *page, ssize_t count,
                                        unsigned int *val)
@@ -652,7 +650,19 @@ static const struct configfs_group_opera
 	.drop_item	= o2nm_node_group_drop_item,
 };
 
+static void o2nm_node_group_release(struct config_item *item)
+{
+	struct o2nm_node_group *ns = to_o2nm_node_group(to_config_group(item));
+
+	kfree(ns);
+}
+
+static const struct configfs_item_operations o2nm_node_group_item_ops = {
+	.release	= o2nm_node_group_release,
+};
+
 static const struct config_item_type o2nm_node_group_type = {
+	.ct_item_ops	= &o2nm_node_group_item_ops,
 	.ct_group_ops	= &o2nm_node_group_group_ops,
 	.ct_owner	= THIS_MODULE,
 };
@@ -712,10 +722,10 @@ static struct config_group *o2nm_cluster
 
 	config_group_init_type_name(&cluster->cl_group, name,
 				    &o2nm_cluster_type);
-	configfs_add_default_group(&ns->ns_group, &cluster->cl_group);
-
 	config_group_init_type_name(&ns->ns_group, "node",
 				    &o2nm_node_group_type);
+
+	configfs_add_default_group(&ns->ns_group, &cluster->cl_group);
 	configfs_add_default_group(o2hb_group, &cluster->cl_group);
 
 	rwlock_init(&cluster->cl_nodes_lock);
_

Patches currently in -mm which might be from heming.zhao@suse.com are

ocfs2-cluster-free-default-configfs-groups-on-release.patch

