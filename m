Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681540;
	b=Ep3Gcnn7EiglL17FJ4NC4yKtUg2CgCi77M33f6igTaoHGy4GWt3w8v27hirWOQVjzIJl
	 LgjnYbMlp94tasiliUmQFtR4pizOZFj3id6ptSJiVTkjorMDvkPvkdBDp+Ehe09I9e8P+
	 RYhgcGftYStdZfs8saeBqM1ezrh7SqtvetGcckJoTOkglT4eDlieHevpltkf/KksCTYvu
	 RCd+tXczBmVQdzebWYmDMC2X727+Hiqy41pS6VMh5e9adtJy+Ym3seA1nie2Qp8PcMPAY
	 cw9RWrr/qyCwlIsPbvN4LWuIXTtx6ypyX/a/5NolApjU4rUqDct3MNCw/7XLYJtHYng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681540;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=xPBEDkDBfxiSQG7VoqdjFB5tqX0afcSsKsJkkvkzZ1Y=;
	b=0aRVqZ+qGXqlKtNX4jATOfkwYDFLSxsdvWzlSoY4jFv1xn52xj/eRnWd5OHV0BUUUahh
	 ILC9kn4QXN0MVbqSdAbJPY713iwcGN09bGWzM5JdtOL2k5zCDrhX5nu90MKX5G6dMnuK/
	 ZRJb/9i7zbgFqRY8NtCCcAw1eS89h1M7UpA3sfQ7JVWONhY+kMz9klx56qU2PM0CjEjnp
	 VvkM/evVSmYL1Vec7HY5xTuLLiJ+nn6v38FX/8W15bhuqT34+BwggEpq5ihY46K7QEiXo
	 zl64ZdNZ/96v+SXRwTXD7vTUn4BT6FpS7IG0xHLPcGm9oHPKdOA6UIDXVRAMbYiQgvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FTFVWE+j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5008D606A31F;
	Thu, 31 Dec 2026 01:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FTFVWE+j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D01681F000DA;
	Thu, 31 Dec 2026 01:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798681539;
	bh=xPBEDkDBfxiSQG7VoqdjFB5tqX0afcSsKsJkkvkzZ1Y=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=FTFVWE+jQuZlz0QRYa3t7w41IJxUMudkBgd5PziSaPBwOoyeeefdrDS22TADT6IkG
	 +qAKAy5FxAO6O0MfY4fatFjyAFS8+DRpJ+nN1fIK8Khkh7qFUueMWlCWQGx7ECsM4H
	 OGa2iK8gbjdwdHM2MawzSpfCaYyeYrLLCTsuQWZs=
Date: Wed, 30 Dec 2026 17:45:39 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,mark@fasheh.com,
	joseph.qi@linux.alibaba.com,jlbec@evilplan.org,heming.zhao@suse.com,
	sashal@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261230204332.4149380-1-sashal@kernel.org>
References: <20261230204332.4149380-1-sashal@kernel.org>
Subject: + ocfs2-dlm-dont-bug-on-a-lock-without-an-lvb-in-a-migration.patch added to mm-nonmm-hotfixes-unstable branch
Message-Id: <20261231014539.D01681F000DA@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2/dlm: don't BUG() on a lock without an LVB in a migration
has been added to the -mm mm-nonmm-hotfixes-unstable branch.  Its filename is
     ocfs2-dlm-dont-bug-on-a-lock-without-an-lvb-in-a-migration.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-dlm-dont-bug-on-a-lock-without-an-lvb-in-a-migration.patch

This patch will later appear in the mm-nonmm-hotfixes-unstable branch at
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
Subject: ocfs2/dlm: don't BUG() on a lock without an LVB in a migration
Date: Wed, 30 Dec 2026 15:43:32 -0500

A node that leaves an o2dlm domain, as ocfs2 does on unmount, can hit the
BUG() in dlm_prepare_lvb_for_migration() ("Mismatched lvb").  If it stays
up, the lock resource stays in the migrating state, and tasks on other
nodes can hang waiting for their locks on it.

A node that becomes master through recovery or migration rebuilds the
locks of the other nodes in dlm_process_recovery_data().  It saves the LVB
that came with them in the lock resource but, unless the holder was
writing it, not in the rebuilt locks.  A PR lock that it grants later gets
the LVB from the lock resource.  If a rebuilt PR lock then waits for EX on
the converting list and the master leaves, the migration looks at the
granted lock with the LVB first, and then at the rebuilt one without. 
Removing a dlmfs directory in that state gives

 kernel BUG at fs/ocfs2/dlm/dlmrecovery.c:1200!
 RIP: 0010:dlm_send_one_lockres+0x114e/0x1160
 Call Trace:
  dlm_empty_lockres+0x17f1/0x2500
  dlm_unregister_domain+0x40a/0x11d0
  o2cb_cluster_disconnect+0xa8/0xe0
  ocfs2_cluster_disconnect+0x75/0x170
  dlmfs_evict_inode+0x15f/0x270
  evict+0x487/0x8b0
  vfs_rmdir+0x380/0x5a0

Ignore a lock without an LVB instead.  That is already what happens if it
comes before the locks with one.

Don't copy the LVB to the rebuilt locks, as that changes migrations that
work today: while the nodes are updated one by one, a node without this
change would then get the LVB, and could hit the BUG() when it leaves.

Found while analysing a report from slockdep, a static lock-order checker.

Link: https://patch.msgid.link/20261230204332.4149380-1-sashal@kernel.org
Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: <stable@vger.kernel.org>

 fs/ocfs2/dlm/dlmrecovery.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/fs/ocfs2/dlm/dlmrecovery.c~ocfs2-dlm-dont-bug-on-a-lock-without-an-lvb-in-a-migration
+++ a/fs/ocfs2/dlm/dlmrecovery.c
@@ -1190,6 +1190,10 @@ static void dlm_prepare_lvb_for_migratio
 	if (!memcmp(mres->lvb, lock->lksb->lvb, DLM_LVB_LEN))
 		return;
 
+	/* A lock that was rebuilt on a new master can be without an lvb */
+	if (dlm_lvb_is_empty(lock->lksb->lvb))
+		return;
+
 	mlog(ML_ERROR, "Mismatched lvb in lock cookie=%u:%llu, name=%.*s, "
 	     "node=%u\n",
 	     dlm_get_lock_cookie_node(be64_to_cpu(lock->ml.cookie)),
_

Patches currently in -mm which might be from sashal@kernel.org are

ocfs2-dlm-dont-bug-on-a-lock-without-an-lvb-in-a-migration.patch
rapidio-tsi721_dma-call-terminate_all-callbacks-without-the-channel-lock.patch
rapidio-tsi721_dma-reject-oversized-sg-entries-in-prep.patch
ocfs2-dlm-fix-lock-order-inversion-in-dlm_reset_mleres_owner.patch
ocfs2-dont-unlock-the-rw-lock-twice-when-remapping-within-one-file.patch
ocfs2-use-separate-lockdep-subclasses-for-the-remap-cluster-locks.patch
ocfs2-dlm-do-not-leave-a-block-mle-hashed-without-its-reference.patch
ocfs2-dlm-do-not-lose-a-node-death-to-a-quick-rejoin.patch
ocfs2-dlm-move-the-mle-count-when-a-block-mle-becomes-a-master-mle.patch
ocfs2-dlm-do-not-grant-a-new-lock-twice-when-its-master-dies.patch

