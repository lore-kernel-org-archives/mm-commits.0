Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946296;
	b=W+SU7lYzSPJ1eIGFiJXucE29tVL/NJ0Qx2fgr3bEoDN6vLzKFKhI9XwX2+kBnXvAQeiN
	 M62IsBmDf/fA1Jo7m+trSws77+k2myw7ZtgRHVqb7cZM1oBAbyhak+r9qYR/70QwzN1AB
	 60GhcI1Xd5UQfA32KFKYqv0qFEuvcWIZ9x8tx6iZNuKS5BAEnhYftw8MO5gG1drTV69Ej
	 6D42JwXoJY1Y+2YquP5yPACSH8e3RnIOpMIw3TZnkCaVy5KinOrj6nrFFIXRccjXH7aGF
	 Rrdjg6NDGpkGHP3b1NcrkOg8xKsZNh+PhIwhf0g5EV5PX7h+jzjbX1y5ABQj73qAZEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946296;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=K1ozG4gK9lLCcUlLdxIi8NiCLHLlstIXF9F0aVeJ1Kc=;
	b=wI8SBvPr9ac1z6GulWMMN+YBsCpgrufSinoaEzHzRnR/6KTZ7Ph2oCOaMCmJjMJY5wKc
	 Gr3eHooeJC5C85wnJbM6Vf1qKBGB9US96ELEZiG8Ed4uFMsOW7xT0ZIKr4hekwieqhsnF
	 pErx1QVOuVubUdUugko2o9dzfNcQ/3pl6qCh7NRR5pTIDx8c/55ami8slZfRDFlZhVICO
	 ZqVHR8UwF7iBtZLhV01sg+Jp+fflfw77ihMOJfjMqv3mGSgKvw6TFGF1UH84gGMpfLqGE
	 K2guJFfeq7UUyo0B8uRLqXchf9yP3zMfijYCcxOOjFTUGKx4sdPbySR0qp617bWgckg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aOrZ3dm1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 697D7606A31A;
	Thu, 10 Dec 2026 23:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aOrZ3dm1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33AFD1F00936;
	Thu, 10 Dec 2026 23:44:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946296;
	bh=K1ozG4gK9lLCcUlLdxIi8NiCLHLlstIXF9F0aVeJ1Kc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=aOrZ3dm18ra4RzgbbXn6KbFlW6sYAbK6dpjeSyfhjDA9NXzDD24eRWZ1jlKejxWFS
	 YU5lh2MmiF/C+dj5c4Zp541baDw59MgEKeMSuNAP1C8R+4NebkeNPY43AR1mkrtzCT
	 kvtZ1r+WFSPoTUN9DTub/gxo0G09/KInw7uh7I0I=
Date: Thu, 10 Dec 2026 15:44:55 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,mark@fasheh.com,
	joseph.qi@linux.alibaba.com,jlbec@evilplan.org,heming.zhao@suse.com,
	r772577952@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205142347.3563105-1-r772577952@gmail.com>
References: <20261205142347.3563105-1-r772577952@gmail.com>
Subject: [merged mm-nonmm-stable] ocfs2-release-system-inodes-when-loading-system_dir-fails.patch removed from -mm tree
Message-Id: <20261210234456.33AFD1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: release system inodes when loading system_dir fails
has been removed from the -mm tree.  Its filename was
     ocfs2-release-system-inodes-when-loading-system_dir-fails.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


