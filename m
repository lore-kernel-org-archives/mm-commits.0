Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756310;
	b=LW452iGqOstVz8BC3WHbV7YuhpP9IdeNCJ4LPSVNy6D65iX017BDCftil/lXh3JZec5M
	 CoB6tpUSXvFpc6jLWYmGQXYOXh6oFoc4tflehGrpJy3GKYLc38o6HDLznfrUhBv0Ddkik
	 SoWujMr5j7qJRSX28L9LEJPyP+tvKsAQAkpDq/atXvp/0LLnyqU0kdjCyLCX22A8+jXSd
	 rlmL3XEpsmKBXX7zG6ex6KvLLV/2oQ4OH07oM7PAlJzr1Qh7b4+Sm3g4wHnsh2PLx7J/n
	 1EGymLqRbM6wq1wv9nYRrlfv0RfOpCof1SAghpQ3NFTI8BiK0g0Xdw+lQ5x+bdLPACQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756310;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=HI28cT003cJ0DvNAPvsY+8hdJkJmlkkLk/6fqaAER2U=;
	b=ajBP2bmhkqhYppUuGHWgImT+DGQJUp2L3UbaI72Rv1eVN0Bl1RA8VMnPyQgoqoQ9FVsy
	 neCn0LsX+OLscZuw8YRbhZRFoJfcv8UUFIaAfaUUJMM2i4Ih06EytFwPDPQ7Xx3CsJw2r
	 7x+Tgr/b5vdGDL9cGxAC+3+rejiI/b41D5g2i1m/Pewc8XJVFt6Vw6nkAIXyy0aN7/DWe
	 nKP4JlE1d6dtgFIv3+ePCo9ZRlsA8feDaUclFcFu2F6RJ8Mg7L87CroHTPt2JFZO+MeH+
	 gijEtXZ+rg4K9iDSEw4K6qfcx5Lq4/pGAEKHBgXgcJmtbtoYyym+kM5izkDnlyT8GKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bXv9gshu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5B9606A31A
	for <mm-commits@vger.kernel.org>; Sun, 20 Dec 2026 08:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bXv9gshu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A0C21F000D9;
	Sun, 20 Dec 2026 08:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797756309;
	bh=HI28cT003cJ0DvNAPvsY+8hdJkJmlkkLk/6fqaAER2U=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=bXv9gshuB36xii383N6qoYR+qTWiJtUunUnXTO8eS9oSD37EAEC+IDNCAgDRZbh29
	 D+b4AY+rMDm9ymA3AA8XVvGImeoYfXd9NlKRFmWLF1uIAEc/Trex1Nvmmkro2lhFmx
	 A1v+hyHbssrzTDH4w1tSZVphdRL8AzjaDwSoLm3o=
Date: Sun, 20 Dec 2026 00:45:09 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,djwong@kernel.org,sashal@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261219235051.3716192-2-sashal@kernel.org>
References: <20261219235051.3716192-2-sashal@kernel.org>
Subject: + ocfs2-use-separate-lockdep-subclasses-for-the-remap-cluster-locks.patch added to mm-nonmm-unstable branch
Message-Id: <20261220084509.9A0C21F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: use separate lockdep subclasses for the remap cluster locks
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-use-separate-lockdep-subclasses-for-the-remap-cluster-locks.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-use-separate-lockdep-subclasses-for-the-remap-cluster-locks.patch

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
From: Sasha Levin <sashal@kernel.org>
Subject: ocfs2: use separate lockdep subclasses for the remap cluster locks
Date: Sat, 19 Dec 2026 18:50:51 -0500

ocfs2_reflink_inodes_lock() takes the RW cluster locks of two inodes, both
at subclass 0, and then their inode cluster locks, both at
OI_LS_REFLINK_TARGET.  On a cluster mount lockdep sees one class taken
twice and reports recursive locking on the first clone, dedupe or
copy_file_range() between two files, then turns itself off:

  WARNING: possible recursive locking detected
  remap/573 is trying to acquire lock:
  ff11000111a581d8 (Write/Read){+.+.}-{0:0}, at: ocfs2_reflink_inodes_lock+0x142/0x770
  but task is already holding lock:
  ff11000111a58fd8 (Write/Read){+.+.}-{0:0}, at: ocfs2_reflink_inodes_lock+0xb1/0x770

Both pairs are always taken in i_ino order, so this is a false positive. 
Sharing OI_LS_REFLINK_TARGET with the new inode of OCFS2_IOC_REFLINK also
joins the two paths in lockdep: a clone within a file followed by
OCFS2_IOC_REFLINK reports a circular dependency through ip_alloc_sem.  The
ioctl holds the source's i_rwsem throughout, which a remap of that file
takes first, so this cannot deadlock either.

Add ocfs2_rw_lock_nested(), take the second RW lock with
SINGLE_DEPTH_NESTING, and give the two inode locks subclasses of their
own, OI_LS_REMAP1 and OI_LS_REMAP2.

Found with slockdep.

Link: https://patch.msgid.link/20261219235051.3716192-2-sashal@kernel.org
Fixes: 29ac8e856cb3 ("ocfs2: implement the VFS clone_range, copy_range, and dedupe_range features")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Darrick J. Wong <djwong@kernel.org>

 fs/ocfs2/dlmglue.c      |    5 +++--
 fs/ocfs2/dlmglue.h      |    5 ++++-
 fs/ocfs2/refcounttree.c |    8 +++-----
 3 files changed, 10 insertions(+), 8 deletions(-)

--- a/fs/ocfs2/dlmglue.c~ocfs2-use-separate-lockdep-subclasses-for-the-remap-cluster-locks
+++ a/fs/ocfs2/dlmglue.c
@@ -1755,7 +1755,7 @@ bail:
 	return ret;
 }
 
-int ocfs2_rw_lock(struct inode *inode, int write)
+int ocfs2_rw_lock_nested(struct inode *inode, int write, int subclass)
 {
 	int status, level;
 	struct ocfs2_lock_res *lockres;
@@ -1772,7 +1772,8 @@ int ocfs2_rw_lock(struct inode *inode, i
 
 	level = write ? DLM_LOCK_EX : DLM_LOCK_PR;
 
-	status = ocfs2_cluster_lock(osb, lockres, level, 0, 0);
+	status = __ocfs2_cluster_lock(osb, lockres, level, 0, 0, subclass,
+				      _RET_IP_);
 	if (status < 0)
 		mlog_errno(status);
 
--- a/fs/ocfs2/dlmglue.h~ocfs2-use-separate-lockdep-subclasses-for-the-remap-cluster-locks
+++ a/fs/ocfs2/dlmglue.h
@@ -100,6 +100,8 @@ enum {
 	OI_LS_RENAME1,
 	OI_LS_RENAME2,
 	OI_LS_REFLINK_TARGET,
+	OI_LS_REMAP1,
+	OI_LS_REMAP2,
 };
 
 int ocfs2_dlm_init(struct ocfs2_super *osb);
@@ -123,7 +125,8 @@ void ocfs2_refcount_lock_res_init(struct
 void ocfs2_lock_res_free(struct ocfs2_lock_res *res);
 int ocfs2_create_new_inode_locks(struct inode *inode);
 int ocfs2_drop_inode_locks(struct inode *inode);
-int ocfs2_rw_lock(struct inode *inode, int write);
+int ocfs2_rw_lock_nested(struct inode *inode, int write, int subclass);
+#define ocfs2_rw_lock(i, w) ocfs2_rw_lock_nested(i, w, 0)
 int ocfs2_try_rw_lock(struct inode *inode, int write);
 void ocfs2_rw_unlock(struct inode *inode, int write);
 int ocfs2_open_lock(struct inode *inode);
--- a/fs/ocfs2/refcounttree.c~ocfs2-use-separate-lockdep-subclasses-for-the-remap-cluster-locks
+++ a/fs/ocfs2/refcounttree.c
@@ -4883,7 +4883,7 @@ int ocfs2_reflink_inodes_lock(struct ino
 		goto out_i1;
 	}
 	if (!same_inode) {
-		status = ocfs2_rw_lock(inode2, 1);
+		status = ocfs2_rw_lock_nested(inode2, 1, SINGLE_DEPTH_NESTING);
 		if (status) {
 			mlog_errno(status);
 			goto out_i2;
@@ -4902,8 +4902,7 @@ int ocfs2_reflink_inodes_lock(struct ino
 		mlog_errno(-ENOLCK);
 
 	/* lock id1 */
-	status = ocfs2_inode_lock_nested(inode1, &bh1, 1,
-					 OI_LS_REFLINK_TARGET);
+	status = ocfs2_inode_lock_nested(inode1, &bh1, 1, OI_LS_REMAP1);
 	if (status < 0) {
 		if (status != -ENOENT)
 			mlog_errno(status);
@@ -4912,8 +4911,7 @@ int ocfs2_reflink_inodes_lock(struct ino
 
 	/* lock id2 */
 	if (!same_inode) {
-		status = ocfs2_inode_lock_nested(inode2, &bh2, 1,
-						 OI_LS_REFLINK_TARGET);
+		status = ocfs2_inode_lock_nested(inode2, &bh2, 1, OI_LS_REMAP2);
 		if (status < 0) {
 			if (status != -ENOENT)
 				mlog_errno(status);
_

Patches currently in -mm which might be from sashal@kernel.org are

rapidio-tsi721_dma-call-terminate_all-callbacks-without-the-channel-lock.patch
rapidio-tsi721_dma-reject-oversized-sg-entries-in-prep.patch
ocfs2-dont-unlock-the-rw-lock-twice-when-remapping-within-one-file.patch
ocfs2-use-separate-lockdep-subclasses-for-the-remap-cluster-locks.patch

