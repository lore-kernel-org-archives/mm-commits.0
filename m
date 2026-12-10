Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946227;
	b=Gcfn4v1Yy0zTUkPWn3GIuxTWJ+P+y+j8sspPpzmDIcmkW8Q0vIAypoHOEq8V24Y6KXsf
	 gJHgCrYR7UGSTadkJFXKagw0tTJL1TKG+nQN5qblF1enjMSSITUpPZdMT6IaZw7CrhMLW
	 g45wxhxr9d/Sf0S547Aapv7d6s5wfN4NmQ6ITsInjWAxVcGs33ESpr0iPf2LLNsrMGhc5
	 wjmLBvhlghE2AmrJEJFBt1NCN+7A7qWp/JSbBxGUSxnP7GvD1hfvb9vH887I+im+wtDJe
	 Qm41qBwYvV2IW65kpEt4e8d0jJGPemtmc/T1/+/7ytTvhoVlRCSFAYfXllV2ra2quOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946227;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=NEhOeAA3KfsP6sbQPmKNlmb1RHo7/TgnWo87P6xHWgw=;
	b=MXXEnmN3yi+AKuJ9Z0Uhv5YP41p+sKMuhYoUrK1AhsfKDde4gtu6k0zNfb34BZJfLfvc
	 rNj3mFZcYGiidf9DC/R4Qhc+XImbOK1s9cltbc1x38N+B3bIMhn93rgvvcPQ2BxQdzRZP
	 YIKfG4eljnJWw21EHfB7VWZvzNsrSE2JJd12rqR/+g/zWjh7I1ZTeXiqvnjFtzCcdGND8
	 ecuO0rG8dj6BgIwoddqXfImWnXZcmx08xKbqM4jXuhn/T7iCpPdVl7qcHhcy1FGh3mMSJ
	 G1VemNIYlAPQsVC0X+oGvzKxcspv8Hid6zitiLouUAwoxbTN7S+VdskD5z5qqultwMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ndcgLtYG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5628606A31A;
	Thu, 10 Dec 2026 23:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ndcgLtYG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E6ED1F00936;
	Thu, 10 Dec 2026 23:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946227;
	bh=NEhOeAA3KfsP6sbQPmKNlmb1RHo7/TgnWo87P6xHWgw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ndcgLtYGSZkMq6fBS2+vpJ513+s86hFJLeCGTevHKYjrB5yEUHO27g4+7tV8Se7GA
	 lMGs9nSW5QWEBwQAgalqKrvqLuCjlCrAIciMqL/pdqPJdxoJs7LvXlxu2fP32Id3z0
	 Ca34nGP5TDWSIpk3DRsk8ksCwybdGARDdngKPxqo=
Date: Thu, 10 Dec 2026 15:43:47 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,mark@fasheh.com,
	joseph.qi@linux.alibaba.com,jlbec@evilplan.org,jjzuming@gmail.com,
	heming.zhao@suse.com,baijiaju1990@gmail.com,zzzccc427@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <pm-ocfs2-objects-candidate-0003-v8-8fb510a5c52b337960c9@gmail.com>
References: <pm-ocfs2-objects-candidate-0003-v8-8fb510a5c52b337960c9@gmail.com>
Subject: [merged mm-nonmm-stable] ocfs2-drain-fs_state-readers-before-journal-teardown.patch removed from -mm tree
Message-Id: <20261210234347.8E6ED1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: drain fs_state readers before journal teardown
has been removed from the -mm tree.  Its filename was
     ocfs2-drain-fs_state-readers-before-journal-teardown.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Cen Zhang <zzzccc427@gmail.com>
Subject: ocfs2: drain fs_state readers before journal teardown
Date: Sat, 21 Nov 2026 15:51:57 +0800

The fs_state debugfs open callback builds a snapshot from mount state,
including the journal and cluster connection.  The file is published
before ocfs2_mount_volume() and removed after journal and DLM shutdown, so
an open can overlap teardown on unmount or mount failure.

Publish fs_state at the successful end of ocfs2_fill_super(), after the
last fallible mount step.  Remove it in ocfs2_put_super() before calling
ocfs2_dismount_volume().  Debugfs removal excludes new opens and drains
active callbacks.  The release callback only frees the per-open snapshot.

KASAN reported:

    BUG: KASAN: slab-use-after-free in ocfs2_osb_debug_open+0x967/0x15e0
    Read of size 4 at addr ffff888116a56028 by task cat/502
    ...
    Freed by task 504:
     kfree+0x308/0x580
     ocfs2_journal_shutdown+0x10a/0xc20
     ocfs2_dismount_volume+0x315/0x940

Link: https://patch.msgid.link/pm-ocfs2-objects-candidate-0003-v8-8fb510a5c52b337960c9@gmail.com
Fixes: da5e7c87827e ("ocfs2: cleanup journal init and shutdown")
Signed-off-by: Cen Zhang <zzzccc427@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Jia-Ju Bai <baijiaju1990@gmail.com>
Cc: <jjzuming@gmail.com>
Cc: <stable@vger.kernel.org>

 fs/ocfs2/super.c |   12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

--- a/fs/ocfs2/super.c~ocfs2-drain-fs_state-readers-before-journal-teardown
+++ a/fs/ocfs2/super.c
@@ -1072,9 +1072,6 @@ static int ocfs2_fill_super(struct super
 	osb->osb_debug_root = debugfs_create_dir(osb->uuid_str,
 						 ocfs2_debugfs_root);
 
-	debugfs_create_file("fs_state", S_IFREG|S_IRUSR, osb->osb_debug_root,
-			    osb, &ocfs2_osb_debug_fops);
-
 	if (ocfs2_meta_ecc(osb)) {
 		ocfs2_initialize_journal_triggers(sb, osb->s_journal_triggers);
 		ocfs2_blockcheck_stats_debugfs_install( &osb->osb_ecc_stats,
@@ -1158,6 +1155,10 @@ static int ocfs2_fill_super(struct super
 	/* Start this when the mount is almost sure of being successful */
 	ocfs2_orphan_scan_start(osb);
 
+	/* Publish fs_state only after all fallible mount steps. */
+	debugfs_create_file("fs_state", 0400, osb->osb_debug_root,
+			    osb, &ocfs2_osb_debug_fops);
+
 	return status;
 
 out_dismount:
@@ -1555,8 +1556,13 @@ static void __exit ocfs2_exit(void)
 
 static void ocfs2_put_super(struct super_block *sb)
 {
+	struct ocfs2_super *osb = OCFS2_SB(sb);
+
 	trace_ocfs2_put_super(sb);
 
+	/* Drain fs_state opens before releasing their backing state. */
+	debugfs_lookup_and_remove("fs_state", osb->osb_debug_root);
+
 	ocfs2_sync_blockdev(sb);
 	ocfs2_dismount_volume(sb, 0);
 }
_

Patches currently in -mm which might be from zzzccc427@gmail.com are


