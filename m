Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161767;
	b=s3H/JBEGqk5W8iUNQKP/4oWEMGOb4pU7jGdjPJA5mp75B+HZF72MDyReu5bfPMSHiVjs
	 KqhKykL0YY7YVZoBq+O442nOSOY2OLdCryNEzqTDWoyqztScHUVBmqlhEhLCOe7+9Y/0x
	 6oxcDYL7s+1PRhGvundQmbdX1SyrsmTXyTTU3FfMLQEQljompV0Mv5Ho7pq8U57FHcOj0
	 IwYwXNK8BQ/JLC9slk2zwwZCnjp48UhTLL07YTAhxVRSk1+FrMLoUZxRya3etrPZaF99C
	 SADUDnP1ReJAL/jPigW+S/TGtuAoYq/ZNhc3fL62ivZYdTsZhO+E/hnZIBFDas/sRNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161767;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=pAbcpTVIJeVSCKxfskfd8x6IEq2T6q79ZPt9max3vqI=;
	b=AJMXybB7ILmGOhmoAHP70/79THU3PN1jTlSiF24Z5ZkmHNHjq3b+Hba/1Vg4dhsBfQwq
	 gRmqanEIbAMp8FiygV4YDi0qcvIYZaCEHJMG5mXcSWYuvdxJVCfM2bOwyBvxqc3ZKB1dq
	 MV+e00NzM+8ndWGjHzm2MS52q1+AZ2Xg3cRL8JXsn12KuDTcfVAcoi2hieetopeWHdHT1
	 nyqRpTDS60EmErtpGgJtPaA7CUTJY6dr5U+4dSM33/iMPtqrGiW56Fj2Oi+AzBRW2UnyM
	 wePfWBisI1CIFX5hJJvG10XGwxu2JucXsaBkIyu/DHUomQTPKaGa81y3AQ/dziCKkGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="1/PAsSws";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2756C606A31A
	for <mm-commits@vger.kernel.org>; Fri, 25 Dec 2026 01:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1/PAsSws
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A18021F000D9;
	Fri, 25 Dec 2026 01:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798161766;
	bh=pAbcpTVIJeVSCKxfskfd8x6IEq2T6q79ZPt9max3vqI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=1/PAsSwsxmBV+p+P3wJpoeSdsokQkI/MjERWHo4H9v0IWnCfIqW8zo9vgM1Ff7b7+
	 yjR/3lOdVbNh26cJZOjWRIhD0sQ2I1EZYb8ojZZe5QzHgdK8FsT/sLiwaBin2u2IAw
	 MLllq91BM0vb0aQNPxEdxksrW0L5MyrPaOqig5zk=
Date: Thu, 24 Dec 2026 17:22:46 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,sashal@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261221132041.1884170-1-sashal@kernel.org>
References: <20261221132041.1884170-1-sashal@kernel.org>
Subject: + ocfs2-dlm-do-not-leave-a-block-mle-hashed-without-its-reference.patch added to mm-nonmm-unstable branch
Message-Id: <20261225012246.A18021F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2/dlm: do not leave a BLOCK MLE hashed without its reference
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-dlm-do-not-leave-a-block-mle-hashed-without-its-reference.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-dlm-do-not-leave-a-block-mle-hashed-without-its-reference.patch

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
Subject: ocfs2/dlm: do not leave a BLOCK MLE hashed without its reference
Date: Mon, 21 Dec 2026 08:20:40 -0500

When the node expected to master a lock name dies while a local task waits
for that mastery in dlm_get_lock_resource(), the task hangs, unkillable,
and when any node later masters the name the MLE is freed under it:

  BUG: KASAN: slab-use-after-free in dlm_get_lock_resource+0x2d61/0x3370
  Read of size 8 at addr ff1100001798c520 by task python3/441
   dlm_get_lock_resource+0x2d61/0x3370
   dlmlock+0x5e8/0x1d70
  Freed by task 441:
   __dlm_put_mle+0x3c7/0x5c0
   dlm_get_lock_resource+0x2d34/0x3370
  kernel BUG at fs/ocfs2/dlm/dlmmaster.c:224!

A BLOCK MLE holds a base reference for the assert_master of the node it
waits on.  When that node dies, dlm_clean_block_mle() drops the reference
but leaves the MLE hashed as a BLOCK MLE, so a restarted
dlm_clean_master_list() walk or a later assert_master drops it again.  It
also detaches the MLE from heartbeat events before the node down is
reported, so the waiter never restarts mastery.

Drop the base reference together with the BLOCK entry: unhash the MLE if
nobody waits on it, otherwise turn it into a MASTER MLE that stays
attached to heartbeat events, so the waiter restarts mastery among the
live nodes.

Found while reading the code around a lockdep report from slockdep.

Link: https://patch.msgid.link/20261221132041.1884170-1-sashal@kernel.org
Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/dlm/dlmmaster.c |   19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

--- a/fs/ocfs2/dlm/dlmmaster.c~ocfs2-dlm-do-not-leave-a-block-mle-hashed-without-its-reference
+++ a/fs/ocfs2/dlm/dlmmaster.c
@@ -3361,17 +3361,24 @@ static void dlm_clean_block_mle(struct d
 		     "master\n", dead_node);
 		spin_unlock(&mle->spinlock);
 	} else {
-		/* Must drop the refcount by one since the assert_master will
-		 * never arrive. This may result in the mle being unlinked and
-		 * freed, but there may still be a process waiting in the
-		 * dlmlock path which is fine. */
+		/*
+		 * The base ref of a BLOCK mle belongs to the assert_master
+		 * of the expected master, which will never arrive. Drop it
+		 * together with the BLOCK entry. A local waiter keeps the
+		 * mle as a MASTER mle, still attached to heartbeat events so
+		 * that it sees the node down and restarts mastery.
+		 */
 		mlog(0, "node %u was expected master\n", dead_node);
+		if (mle->inuse)
+			mle->type = DLM_MLE_MASTER;
 		atomic_set(&mle->woken, 1);
 		spin_unlock(&mle->spinlock);
 		wake_up(&mle->wq);
 
-		/* Do not need events any longer, so detach from heartbeat */
-		__dlm_mle_detach_hb_events(dlm, mle);
+		if (!mle->inuse) {
+			__dlm_unlink_mle(dlm, mle);
+			__dlm_mle_detach_hb_events(dlm, mle);
+		}
 		__dlm_put_mle(mle);
 	}
 }
_

Patches currently in -mm which might be from sashal@kernel.org are

rapidio-tsi721_dma-call-terminate_all-callbacks-without-the-channel-lock.patch
rapidio-tsi721_dma-reject-oversized-sg-entries-in-prep.patch
ocfs2-dlm-fix-lock-order-inversion-in-dlm_reset_mleres_owner.patch
ocfs2-dont-unlock-the-rw-lock-twice-when-remapping-within-one-file.patch
ocfs2-use-separate-lockdep-subclasses-for-the-remap-cluster-locks.patch
ocfs2-dlm-do-not-leave-a-block-mle-hashed-without-its-reference.patch
ocfs2-dlm-do-not-lose-a-node-death-to-a-quick-rejoin.patch

