Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313623;
	b=TRLc0cgLUF+/DWY2hV5DOBxQAuJwACbs9H9XFyjaECIuJNiWrWzv2SvQdmWFxFUNT2ns
	 eFEyDdQ4yWNcgMZD9iTcroZ63JoSkeSv9AksTFle+3k73xjhjIxqgVEiZCdbSSKNR+YJb
	 ae3bYOoP6h2opVewAlxlvDHQMg+UKO2lQHHgiYHW+N27/2beHGPxn6WJG9IcPC39fnBtL
	 BJSlu3KKr2njVUaCeMBxigmu3y9mD/Ck7V+v6uSFCgGIny7HmfA+nvNv81a/Z6tTVCZpJ
	 aTLkI+uSdyRXt/oixB5eZr17ouHxuQDSPQz4zg49nxvJK5D2Xq4aLOfz4TwPpCu1CvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313623;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=sDFIQP6ZivtYS/64iAokHb8P3+znPtkXKTI7BgtFinU=;
	b=TV6I7IddsqHi9RvmZcJRTBEF+CP8BsYFZE8VytjotiSHLtibtpqnzm9O3hOOKPTi9unq
	 BRSQMqaQ1xRZE6410KezHjE3mwRbJNbooSYCEuw/kjvc5zCmpci5nYYCA/UFD+aXL1xdl
	 i8k+C6xZEK19Yur2W6x3Ak3DgBeMBb3b12S/3dh4qVl8S9Bt/95hqLZIo9Qf/4FxZil2V
	 zx7D0RD1BMqg4qpjaJiDZy8Vy8wjvtHf3p5OT+0WvNjBKbjBKVqjQGeji8zEiXOD1NT4Y
	 55hWBo39J35M7JyHcFpC1uB0Oi/vd3ov3VGOQbz5yNc6jddSk6mGRb9EEuCO+h3ZJqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RZ0IK8kq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA3B606A329;
	Tue, 15 Dec 2026 05:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RZ0IK8kq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69EA91F00936;
	Tue, 15 Dec 2026 05:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313623;
	bh=sDFIQP6ZivtYS/64iAokHb8P3+znPtkXKTI7BgtFinU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=RZ0IK8kqyDS7hElkzOCoK1kI4pEdRZEU7rjZ+albTqoOiqsxspamnNAR2V4G2mBDV
	 EPgD7EbrP8x8q1cnrYwhvrsmuKU3nGo+xHFGc3+X0DKPGeLA8UxFdkR7uLkk/STPNZ
	 Z1SYYpX4GV4+/DpIUs4YbOtbJxxYu9wEoh38YqJk=
Date: Mon, 14 Dec 2026 21:47:03 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,mark@fasheh.com,
	joseph.qi@linux.alibaba.com,jlbec@evilplan.org,heming.zhao@suse.com,
	petegeeg@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209193359.c112a36fd1763c69@gmail.com>
References: <20261209193359.c112a36fd1763c69@gmail.com>
Subject: [merged mm-nonmm-stable] ocfs2-check-target-superblock-in-ocfs2_reflink_ioctl.patch removed from -mm tree
Message-Id: <20261215054703.69EA91F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: check target superblock in ocfs2_reflink_ioctl()
has been removed from the -mm tree.  Its filename was
     ocfs2-check-target-superblock-in-ocfs2_reflink_ioctl.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Peter Graham <petegeeg@gmail.com>
Subject: ocfs2: check target superblock in ocfs2_reflink_ioctl()
Date: Wed, 09 Dec 2026 14:33:59 -0500

ocfs2_reflink_ioctl() resolves the user-supplied oldname and newname paths
and checks only that both reside on the same mount, without verifying that
they belong to the OCFS2 superblock of the ioctl file descriptor.  On an
OCFS2 mount with refcount support enabled, passing paths on another
filesystem causes ocfs2_reflink() to interpret the foreign superblock's
s_fs_info as struct ocfs2_super, resulting in a slab-out-of-bounds read in
ocfs2_refcount_tree() (or further type-confused superblock and inode
access if the refcount feature bit happens to be set).  Reject
cross-superblock paths with -EXDEV by checking old_path.dentry->d_sb !=
inode->i_sb alongside the mount check.

Link: https://patch.msgid.link/20261209193359.c112a36fd1763c69@gmail.com
Fixes: bd50873dc725 ("ocfs2: Add ioctl for reflink.")
Signed-off-by: Peter Graham <petegeeg@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: <stable@vger.kernel.org>

 fs/ocfs2/refcounttree.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/ocfs2/refcounttree.c~ocfs2-check-target-superblock-in-ocfs2_reflink_ioctl
+++ a/fs/ocfs2/refcounttree.c
@@ -4487,7 +4487,8 @@ int ocfs2_reflink_ioctl(struct inode *in
 	}
 
 	error = -EXDEV;
-	if (old_path.mnt != new_path.mnt) {
+	if (old_path.mnt != new_path.mnt ||
+	    old_path.dentry->d_sb != inode->i_sb) {
 		mlog_errno(error);
 		goto out_dput;
 	}
_

Patches currently in -mm which might be from petegeeg@gmail.com are


