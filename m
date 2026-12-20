Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756307;
	b=em/FcyIq3TfKB+j4KY4S+Hypa9l+7GL4gL9ca4uUXBrcgpakVuYdsdzWDqJj+AmWswJT
	 yuqneU3PSd3we5WOeXDkNQcfOrjQlOs7GGDmyEt4y7ybSQBs3TUTbaAHdLOqORJ2vKzJG
	 d1Z93wSQzuri4pGoCGjLiJSf44OqvBMFkFlTDEtBD/kawM2CADVKHqM5LYfXkJC1OJxEH
	 W8SWdK6CLIsxJ7k0a4gEP1R6+XEfeIgS8ehZc2g/GBWaC4jlW3URXSETgSKBEFxfY3EU1
	 kfGH1TjJkS9zlxt/btCRrBCXlPh0pyGkOqz8ltI4YOlbjZwLXDV+J7i9bjiIASSTW2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756307;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=lhhbqLrbnziILETnAin/vY6/i69tFea5NvDPdKbI0xA=;
	b=huuvtCKo54uMskqNDOBifJe44kmoRPLrFScphcn2CRFipfjBFld9cvmpqKi0QrpSGzgZ
	 hs84YQhkJevXIRi96oH5kZZpH7qWsitJ5aDNMxCaJsDSV6JizooKmX4lll9bgiov+M9k0
	 s3ZmTbPq64aALhMr0cw9hREkwP0H0v80q+LB/MPETXrSjdTnWRnjhQWq9mQAD48ctmJEJ
	 eavgRiY0bsBOEAl1VruiP1dbRljvfUokgGyZFMXalG/qNBuYTgIlV0JmFmht0QRa9tDBV
	 fnDCvmTsYFmcu8eiYJZAWwVto4KOYQxUEWRjK8XM/hYFOgXiM8lEr0SDpIeftFJcXiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="uempS/Rh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92FC606A31A
	for <mm-commits@vger.kernel.org>; Sun, 20 Dec 2026 08:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uempS/Rh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 598AB1F000D9;
	Sun, 20 Dec 2026 08:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797756307;
	bh=lhhbqLrbnziILETnAin/vY6/i69tFea5NvDPdKbI0xA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uempS/Rh7VSs71/bJ3KNK/eD3dTfZgyLSgAuth+2SvxwQPZJZNCkl6vJZUqKQNIrP
	 UoFdSgSiakiwjeWKH8s/gH2ERas+RwupLJAIdbefny0Xlvz7EUytXM2UXihRoLBGm4
	 aL1SGHITS3wnTZswfOJ3YeIpunkh5x6V7YHlUxjw=
Date: Sun, 20 Dec 2026 00:45:06 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,djwong@kernel.org,sashal@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261219235051.3716192-1-sashal@kernel.org>
References: <20261219235051.3716192-1-sashal@kernel.org>
Subject: + ocfs2-dont-unlock-the-rw-lock-twice-when-remapping-within-one-file.patch added to mm-nonmm-unstable branch
Message-Id: <20261220084507.598AB1F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: don't unlock the RW lock twice when remapping within one file
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-dont-unlock-the-rw-lock-twice-when-remapping-within-one-file.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-dont-unlock-the-rw-lock-twice-when-remapping-within-one-file.patch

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
Subject: ocfs2: don't unlock the RW lock twice when remapping within one file
Date: Sat, 19 Dec 2026 18:50:50 -0500

When a remap within one file fails to take the inode cluster lock,
ocfs2_reflink_inodes_lock() releases the inode's RW cluster lock at
out_rw2 and again at out_i2, although it took that lock only once.  On a
cluster mount the second release can hit BUG_ON(!lockres->l_ex_holders) in
ocfs2_dec_holders(), for example when a signal interrupts a FICLONERANGE
within one file on a mount with the "intr" option:

  kernel BUG at fs/ocfs2/dlmglue.c:857!
  RIP: 0010:ocfs2_cluster_unlock+0x352/0x360
  Call Trace:
   ocfs2_rw_unlock+0xff/0x140
   ocfs2_reflink_inodes_lock+0x42f/0x770
   ocfs2_remap_file_range+0x16a/0x450
   vfs_clone_file_range+0x2fc/0x540

Release the second RW lock only when two inodes were locked.

Found while reading the code around a lockdep report from slockdep.

Link: https://patch.msgid.link/20261219235051.3716192-1-sashal@kernel.org
Fixes: 29ac8e856cb3 ("ocfs2: implement the VFS clone_range, copy_range, and dedupe_range features")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Darrick J. Wong <djwong@kernel.org>

 fs/ocfs2/refcounttree.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/ocfs2/refcounttree.c~ocfs2-dont-unlock-the-rw-lock-twice-when-remapping-within-one-file
+++ a/fs/ocfs2/refcounttree.c
@@ -4942,7 +4942,8 @@ out_cl1:
 	ocfs2_inode_unlock(inode1, 1);
 	brelse(bh1);
 out_rw2:
-	ocfs2_rw_unlock(inode2, 1);
+	if (!same_inode)
+		ocfs2_rw_unlock(inode2, 1);
 out_i2:
 	ocfs2_rw_unlock(inode1, 1);
 out_i1:
_

Patches currently in -mm which might be from sashal@kernel.org are

rapidio-tsi721_dma-call-terminate_all-callbacks-without-the-channel-lock.patch
rapidio-tsi721_dma-reject-oversized-sg-entries-in-prep.patch
ocfs2-dont-unlock-the-rw-lock-twice-when-remapping-within-one-file.patch
ocfs2-use-separate-lockdep-subclasses-for-the-remap-cluster-locks.patch

