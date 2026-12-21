Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826922;
	b=HdtebEcavA6+pupZouuNjevaupFs8F2rr52vV0tbVPZckONUYXgpMA9cpfNTPPks6IN/
	 ap7dTFiONZOqqmWLfRUzYqt7IYs0RNy3TIjvKVMhvcUGW+tuTnBvXqJFNChVchIJgVyot
	 etSqGj+8AdLXr81x0zMMODd3JvdtMCfF4xz4H/fLKGZ/bdyUyTTLxjJ0tDANaN32XR7+c
	 Bwl2S4uOKAoxPwTmXeNk7ksdjsgfAUm3kLq8Cr/H8WEDD2KBttKa+OvEMT+KlV5sm8Y9T
	 FnY8U6QHSpyt7/9E0JJi13lef8YKBl/aW8zJdIP5kBAPzcIEy5DM6pHNBwFbIt+kpww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826922;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=QJPtxsjOBDVYaMdlGBz65nPakTK3OmSFTh9CV2E7IRk=;
	b=g5l+2y0n7UhZAd52c6TFR95EeXIWu0uxb7Wg3OowP3j0ChJXsaMGDyYzsniB1SjMJOPU
	 WWLSgk0JfzEwHvQTvptvLuDF0hBI7ngvtriQZnZGuNBrlvLE69/e2SGpqm+Bqn7aJqWDh
	 OqtxdC7vlZs9/XJaD6ExXBuCON42icQkBaNOnNlxIIhaXDDB5z+6gTFRI4cIaliMVfgCx
	 v+sJMY9ANVxUZ5z79jgMjd3MEde0fomM3VRNK6KOgrczgBtHCgdPBnx/qCrBjQ5zMwk60
	 J52MGkB16l6MTzhXhoVc+sD/7ZfCJq0WStBUkWXFEk/GEbArh7BJHZj50DxLZMBPDMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="G3Cq24/J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51DB8606A31A
	for <mm-commits@vger.kernel.org>; Mon, 21 Dec 2026 04:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=G3Cq24/J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 523F01F000DA;
	Mon, 21 Dec 2026 04:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797826921;
	bh=QJPtxsjOBDVYaMdlGBz65nPakTK3OmSFTh9CV2E7IRk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=G3Cq24/Jl5CM5otcfGRjfhD1IRREandfWoZr4vMp/T/t0xxpI2TdjvHTtqdS0DOBt
	 lgGD0CyzJqQRfRgdmUdmguTVLj0FinKZktVZvw8IyO13l4BMuC2avGhOQCJSPjHxTI
	 a/S+tRJU0wCnFczv0Ac7rosdYfbFAfR9cEuM1swI=
Date: Sun, 20 Dec 2026 20:22:00 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,junxiao.bi@oracle.com,
	joseph.qi@linux.alibaba.com,jlbec@evilplan.org,jack@suse.com,
	heming.zhao@suse.com,bailuyao1997@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261220165959.3834244-1-bailuyao1997@gmail.com>
References: <20261220165959.3834244-1-bailuyao1997@gmail.com>
Subject: + ocfs2-fix-unlock-of-unheld-dir-lock-in-ocfs2_symlink-error-path.patch added to mm-nonmm-unstable branch
Message-Id: <20261221042201.523F01F000DA@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: fix unlock of unheld dir lock in ocfs2_symlink() error path
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-fix-unlock-of-unheld-dir-lock-in-ocfs2_symlink-error-path.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-fix-unlock-of-unheld-dir-lock-in-ocfs2_symlink-error-path.patch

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
From: Luyao Bai <bailuyao1997@gmail.com>
Subject: ocfs2: fix unlock of unheld dir lock in ocfs2_symlink() error path
Date: Sun, 20 Dec 2026 16:59:59 +0000

When dquot_initialize(dir) fails, ocfs2_symlink() jumps to bail.  The bail
path always calls ocfs2_inode_unlock(dir, 1), but the parent directory
cluster lock is only taken later with ocfs2_inode_lock().

On a cluster mount this drops an EX holder that was never taken: it hits
BUG_ON(!lockres->l_ex_holders) in ocfs2_dec_holders(), or, if another task
holds the lock, steals its holder count.

Return the error directly, as ocfs2_mknod(), ocfs2_link() and
ocfs2_unlink() do for the same failure, and as ocfs2_symlink() itself does
when taking the lock fails.

This was found with an experimental script that looks for error gotos
whose cleanup chain releases something the function has not acquired yet. 
We wrote it for a research project that turns review feedback on earlier
kernel patches into search rules.  The hit was then checked by an AI code
review agent, and I confirmed it by reading the code.

The bug was then reproduced in a QEMU guest on v7.4-rc7-58-gdb76e4b3b62c:
an ocfs2 volume with usrquota and grpquota on a one-node o2cb cluster, and
symlink(2) in a directory whose owner has no quota structure in memory
yet, with the allocation in dquot_initialize() made to fail by fault
injection (fail-nth):

  (p43_symlink,514,1):ocfs2_symlink:1846 ERROR: status = -12
  kernel BUG at fs/ocfs2/dlmglue.c:857!
  RIP: 0010:__ocfs2_cluster_unlock+0x108/0x110 [ocfs2]
  Call Trace:
   ocfs2_symlink+0x174/0x1910 [ocfs2]
   vfs_symlink+0x86/0x180

With this patch the same test gets -ENOMEM from symlink(2) each time
the allocation fails there, and the kernel keeps running.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Link: https://patch.msgid.link/20261220165959.3834244-1-bailuyao1997@gmail.com
Fixes: 9c89fe0af826 ("ocfs2: Handle error from dquot_initialize()")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Reviewed-by: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Jan Kara <jack@suse.com>
Cc: Junxiao Bi <junxiao.bi@oracle.com>

 fs/ocfs2/namei.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/fs/ocfs2/namei.c~ocfs2-fix-unlock-of-unheld-dir-lock-in-ocfs2_symlink-error-path
+++ a/fs/ocfs2/namei.c
@@ -1851,7 +1851,7 @@ static int ocfs2_symlink(const struct mn
 	status = dquot_initialize(dir);
 	if (status) {
 		mlog_errno(status);
-		goto bail;
+		return status;
 	}
 
 	sb = dir->i_sb;
_

Patches currently in -mm which might be from bailuyao1997@gmail.com are

ocfs2-fix-unlock-of-unheld-dir-lock-in-ocfs2_symlink-error-path.patch

