Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609040;
	b=cpr5ukX5qKKpgQcxHsnw0+AnCWbgnPdpM6/lXZB3hrKOV4ptEnNKCFn33hDNXrvOLfLj
	 M5m5uAlnrPUjuvR18Zly2tbQMICGbnYFl/N6OkFEkIyt9a35H0VDNTqNESTYlTdzOxdZJ
	 6mWQPn/2ebZmm0DUxnHv1WIorCA6riXFvDGFMlUNiiI2I6F6fFbgFTZ2MV0P6/E0JP7pC
	 lQC70jT6dF5W1BaVxqxncLQsbx+sMBy5D6qsexiVfIshTYBKftudO64fxeL04x2PaG+pv
	 FCA1IwzB2oG+rBWTBAxgX2tcl4JPv2vmAK+BA4LlG6rDbF2lcyCLDZ5LxtA/8GXo5Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609040;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=0LNqw9hkcsSPd5yurrNvDU2mMJRE3tdtJi9+HUhSdTk=;
	b=UvK/Bq/qVY3CbZwaoVc/qwOfqeEL70CMp1g2zVCq+ayQ6aXNI4LxeLPH1lrjLWjqKk9H
	 38p6VzE9bWiFm3aHHDGfNR1pX9EmHPCq+z5domr1V9UH5VVGzDZMVHxfU1AcsMHlY5VZz
	 W3lg9D6YSB39tqH/9Im0RpohOPYdYX19KqFGu+i8TsFc8Q2F6G2J9S8xYNNdRmjxCA8Mg
	 223b8N0A8VxXQZCL7C6ol5Fd/58lbwIVhusPvlc4HMYhpiba++5krAzraQV1ZwsxVx5/O
	 ZgYXhvsn1T3Arc6AhasiCAngPhQRAi2P7HB59QnYSNtmUB7KhPXzQPYUmC541o46T6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DhuDsZUF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA3A606A31F;
	Mon,  7 Dec 2026 02:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DhuDsZUF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C403C1F0093B;
	Mon,  7 Dec 2026 02:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796609039;
	bh=0LNqw9hkcsSPd5yurrNvDU2mMJRE3tdtJi9+HUhSdTk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DhuDsZUFZToPLuGpZlfrrmDIQrGueXIqmuHC3QVoHTLUvxl4AIqFnxoRdvo0WIw96
	 o9GZDOLUvG86QuFqCJbWXbzn7+272+AXXCHBBOs5mkSWboqzyT1EbnGrjUzHRy4AbV
	 A+VZA/V+3OAdW3EPQafiVeW3jU0n35oo70ErtnGQ=
Date: Sun, 06 Dec 2026 18:03:59 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,mark@fasheh.com,
	joseph.qi@linux.alibaba.com,jlbec@evilplan.org,heming.zhao@suse.com,
	r772577952@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205142347.3563105-1-r772577952@gmail.com>
References: <20261205142347.3563105-1-r772577952@gmail.com>
Subject: + ocfs2-release-system-inodes-when-loading-system_dir-fails.patch added to mm-nonmm-unstable branch
Message-Id: <20261207020359.C403C1F0093B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: release system inodes when loading system_dir fails
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-release-system-inodes-when-loading-system_dir-fails.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-release-system-inodes-when-loading-system_dir-fails.patch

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
From: Jiaming Zhang <r772577952@gmail.com>
Subject: ocfs2: release system inodes when loading system_dir fails
Date: Sat, 05 Dec 2026 22:23:47 +0800

During mount, ocfs2_initialize_super() loads the root directory, system
directory, and global system inodes via ocfs2_init_global_system_inodes().
Since commit a8a986db6493 ("ocfs2: ocfs2_initialize_super does cleanup
job before return error"), it assumes none stay loaded if that helper
fails, jumping to out_dlm_out past ocfs2_release_system_inodes():

	status = ocfs2_init_global_system_inodes(osb);
	if (status < 0) {
		mlog_errno(status);
		goto out_dlm_out;
	}

In ocfs2_init_global_system_inodes(), ocfs2_iget() first loads the root
inode at s_root_blkno, hashes it in the VFS inode cache under (sb, i_ino),
and saves it in osb->root_inode.  If ocfs2_iget() then fails on a corrupt
or unreadable s_system_dir_blkno block, the function jumps to bail without
calling ocfs2_release_system_inodes(), never passing root_inode to iput().

Because the mount fails before sb->s_root is set, generic_shutdown_super()
skips its sb->s_root teardown and busy-inode poisoning, freeing sb while
osb->root_inode stays hashed.  When a later mount reuses that super_block
address, iget_locked() on the same inode number returns the stale OCFS2
inode attached to the new filesystem's superblock.

VFS operations on that file then run OCFS2 callbacks against the new
filesystem's s_fs_info, corrupting foreign superblock memory or crashing
the kernel (for example, openat() hits spinlock bad magic and an oops in
ocfs2_permission() when locking osb->osb_lock).  Triggering this requires
CAP_SYS_ADMIN to mount a corrupted OCFS2 volume and a second filesystem.

Call ocfs2_release_system_inodes() when loading s_system_dir_blkno fails
in ocfs2_init_global_system_inodes(), matching the cleanup in the global
system inode loop below so failed calls leave no system inodes behind.

Link: https://patch.msgid.link/20261205142347.3563105-1-r772577952@gmail.com
Fixes: a8a986db6493 ("ocfs2: ocfs2_initialize_super does cleanup job before return error")
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://lore.kernel.org/lkml/CANypQFYAkHt6ARjeVAEb7pBeAroaHhqVm_1BL6gqQdKV4rAv1Q@mail.gmail.com/
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: <stable@vger.kernel.org>

 fs/ocfs2/super.c |    1 +
 1 file changed, 1 insertion(+)

--- a/fs/ocfs2/super.c~ocfs2-release-system-inodes-when-loading-system_dir-fails
+++ a/fs/ocfs2/super.c
@@ -449,6 +449,7 @@ static int ocfs2_init_global_system_inod
 
 	new = ocfs2_iget(osb, osb->system_dir_blkno, OCFS2_FI_FLAG_SYSFILE, 0);
 	if (IS_ERR(new)) {
+		ocfs2_release_system_inodes(osb);
 		status = PTR_ERR(new);
 		mlog_errno(status);
 		goto bail;
_

Patches currently in -mm which might be from r772577952@gmail.com are

ocfs2-release-system-inodes-when-loading-system_dir-fails.patch

