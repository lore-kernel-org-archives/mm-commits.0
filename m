Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161816;
	b=wl0B3NaEublwTPPrE8wlo3T+kYl4bYAL3J1Z1pj7AUHNNq1QSvvDeLNq0FffC0enPzmg
	 tUzusr4uQacwbQAcKr4itfLrexzZ+ra4xUXY+EWc1zqsZQoONDFnlJIMmsNX6Tmg/K4GY
	 GJ+fyNQFhPPG/N0LrFG2/fX15YI8iNoZ4bPlVhSRvXa8gR0tb3KcV+TCIsNvut7w259dc
	 cL0CuNz6foxS5U6/Vgr4MGFWtAEWr4ftEDwuO//0i8NmT6yL/bfBzvUmF/Tlk7wVhLUTe
	 bf2u1yakDLKJwMUPgfRzWQvq7vsMNloruHZXCPoCUrXuSsISEgxUAfQYsF+nd/AOJtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161816;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=a71NGTUBxoQj4g2TaYn8ISn5DTNrWXae3j/pyw8sfoU=;
	b=lahmalc3WdtjIcwNUWwl0TnrKXD+Bpp/BFkJBfpkncSw5hP/S3ZBU11g/ULZbKyYCXE8
	 2nwz8OVaF17shoIwbd6eqbCcr95CNldQ6NBk8pu+gi20BPAlzqyAd1s0fqfS5hm7ZT85A
	 CVPsK4a9KS+TMSMXEzsAuUWASkHNYDy58flBfqFzqfKrCXoEyfHknWnWABeh5wTpUY4E7
	 1usKEsI0p2ycQjRNeiMCzsBYrdQ4/xq8HCn8oQDUNuv+7mrSdZws1ynd488E7SyhODawW
	 KxZI2r95+44bJRqIU1cdYmLJLKLCtedQF7ioUwzdMdIfXJgfLgLYmQYdBPcCoQegZYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BfdmIumO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCED5606A31A
	for <mm-commits@vger.kernel.org>; Fri, 25 Dec 2026 01:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BfdmIumO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 692981F000D9;
	Fri, 25 Dec 2026 01:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798161816;
	bh=a71NGTUBxoQj4g2TaYn8ISn5DTNrWXae3j/pyw8sfoU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=BfdmIumOyS7LYg08pHVw7XIE7vK3JqAL2zuV6jOT0cxLZ6x3weVYm5zmWJRWA4GeC
	 luiFx+pkrqF7JZQdFyNMf7pxCuDvgCvYlTFE4+5MyYb6jKMsZKC/+7uqCyY6SZ57As
	 eJVK333dWU9HV0a56hQRkMwFeLJbsWdGNyKkE32M=
Date: Thu, 24 Dec 2026 17:23:36 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,sashal@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261222103021.2405353-1-sashal@kernel.org>
References: <20261222103021.2405353-1-sashal@kernel.org>
Subject: + ocfs2-dlm-move-the-mle-count-when-a-block-mle-becomes-a-master-mle.patch added to mm-nonmm-unstable branch
Message-Id: <20261225012336.692981F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2/dlm: move the MLE count when a BLOCK MLE becomes a MASTER MLE
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-dlm-move-the-mle-count-when-a-block-mle-becomes-a-master-mle.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-dlm-move-the-mle-count-when-a-block-mle-becomes-a-master-mle.patch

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
Subject: ocfs2/dlm: move the MLE count when a BLOCK MLE becomes a MASTER MLE
Date: Tue, 22 Dec 2026 05:30:21 -0500

When a DLM_MLE_BLOCK entry becomes a DLM_MLE_MASTER entry, debugfs
dlm_state keeps counting it under Blocking.  After its release Blocking
stays one too high and Mastery one too low, so a domain with no entries
left can show a negative Mastery count.  dlm_clean_block_mle() makes this
conversion when the expected master of a name dies while a local task
waits on it, and dlm_restart_lock_mastery() makes it too.

dlm_init_mle() counts an entry in dlm->mle_cur_count[] under its type and
dlm_mle_release() removes it under the type it has then, but neither
conversion moves the count.  Move it where the type changes, in one helper
used at both places.  The helper leaves an entry that is already a MASTER
entry alone, since the waiter of an entry converted by
dlm_clean_block_mle() can still reach the conversion in
dlm_restart_lock_mastery().

Found while reviewing a fix for a report from slockdep.

Link: https://patch.msgid.link/20261222103021.2405353-1-sashal@kernel.org
Fixes: 2041d8fdcec7 ("ocfs2/dlm: Track number of mles")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/dlm/dlmmaster.c |   15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

--- a/fs/ocfs2/dlm/dlmmaster.c~ocfs2-dlm-move-the-mle-count-when-a-block-mle-becomes-a-master-mle
+++ a/fs/ocfs2/dlm/dlmmaster.c
@@ -1216,6 +1216,17 @@ static void dlm_mle_reset_votes(struct d
 		set_bit(dlm->node_num, mle->maybe_map);
 }
 
+static void dlm_mle_block_to_master(struct dlm_ctxt *dlm,
+				    struct dlm_master_list_entry *mle)
+{
+	if (mle->type != DLM_MLE_BLOCK)
+		return;
+
+	atomic_dec(&dlm->mle_cur_count[DLM_MLE_BLOCK]);
+	atomic_inc(&dlm->mle_cur_count[DLM_MLE_MASTER]);
+	mle->type = DLM_MLE_MASTER;
+}
+
 static int dlm_restart_lock_mastery(struct dlm_ctxt *dlm,
 				    struct dlm_lock_resource *res,
 				    struct dlm_master_list_entry *mle,
@@ -1282,7 +1293,7 @@ static int dlm_restart_lock_mastery(stru
 						     dlm->name,
 						     res->lockname.len,
 						     res->lockname.name);
-						mle->type = DLM_MLE_MASTER;
+						dlm_mle_block_to_master(dlm, mle);
 						mle->mleres = res;
 					}
 				}
@@ -3383,7 +3394,7 @@ static void dlm_clean_block_mle(struct d
 		 */
 		mlog(0, "node %u was expected master\n", dead_node);
 		if (mle->inuse)
-			mle->type = DLM_MLE_MASTER;
+			dlm_mle_block_to_master(dlm, mle);
 		atomic_set(&mle->woken, 1);
 		spin_unlock(&mle->spinlock);
 		wake_up(&mle->wq);
_

Patches currently in -mm which might be from sashal@kernel.org are

rapidio-tsi721_dma-call-terminate_all-callbacks-without-the-channel-lock.patch
rapidio-tsi721_dma-reject-oversized-sg-entries-in-prep.patch
ocfs2-dlm-fix-lock-order-inversion-in-dlm_reset_mleres_owner.patch
ocfs2-dont-unlock-the-rw-lock-twice-when-remapping-within-one-file.patch
ocfs2-use-separate-lockdep-subclasses-for-the-remap-cluster-locks.patch
ocfs2-dlm-do-not-leave-a-block-mle-hashed-without-its-reference.patch
ocfs2-dlm-do-not-lose-a-node-death-to-a-quick-rejoin.patch
ocfs2-dlm-move-the-mle-count-when-a-block-mle-becomes-a-master-mle.patch

