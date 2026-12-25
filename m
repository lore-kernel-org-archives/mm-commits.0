Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161769;
	b=uMxD2z8X1Ua5lJTmXHQhUu2qrB+DE2mZllszwOHtnZXo8y/LvnRIEfAHTMGHAzh/85AY
	 ysYqXLFCgu9cFj31xlb5EklSRpMeiSyWnzZOJ7V/ChPaDzQysNxZlPpfFZQ68oEF4fu1D
	 WfylMBTZ0ihdqKmNNjnjBdAZSRhcHvi/EOL3Zr8HP5PDsw4wpgvxKCg0RonVknrK62I+4
	 nCRVe63C7pJoYXDqK2XFxt8yN5jGLSBcaXLVbcWPCuhJz793KgsxIqcUHfyyB7L6u14M2
	 LoRNNCBosIKlCoh9nrxHi3/an4PTPjp41WVd9Nh2r90Pc/7rg4QlLBDURcPSQoHE3Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161769;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Xtvxba8sDeA/KUinpR5kTN+vcQbeOTB9Vjk0nRSQuVg=;
	b=BwdVpvcG1OgKC09wBCBppAlXW7dV6fwMif8Bddw04vRMEf8W06t06jnK/v3F5JYbhSyD
	 6Tn5ZxGKz8a5b0ls4SkTEWEW4eHCGmKEykYxjtj8Ztdf7h5sUKSqGpE9QHYcbvJ2Dn7iN
	 JnvU2UBH1jGS32YWXgOG893rUDA2EL3P9xAJTr6M6Mf0GAmYN7rO+kodeP+KRz2uIgNZq
	 b7KSHeoa4a5Ubqg1cqwIz4rC7+wVZDEW1RbfHlLTk/2RrHq5O9QpaQR9FLw/ZCBAqe8Ds
	 Na+Mq++pK9NTG+OscZuuciKNYuUhmxJ4fdLleOruEcEK0NaqiY0X10+DzIo/YvvTp7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="D/UtCgHc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E878606A31A
	for <mm-commits@vger.kernel.org>; Fri, 25 Dec 2026 01:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=D/UtCgHc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA6221F000D9;
	Fri, 25 Dec 2026 01:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798161769;
	bh=Xtvxba8sDeA/KUinpR5kTN+vcQbeOTB9Vjk0nRSQuVg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=D/UtCgHcVhsE9otTQn0F3jZtzu3rAgtvb6atWBy81d1z1EmC8bnLYaX2dgReRt6HO
	 Cf53Ipei0JpMZAqO8mzCNOD9p5PwLq3eO11tKWdk4CrsKM+4S3eR89Sg6eQiBtuVwr
	 qu7hu5C5PTP9dNY/qMPBqFYzA0hpgXmQ4dAyTzNg=
Date: Thu, 24 Dec 2026 17:22:48 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,sashal@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261221132041.1884170-2-sashal@kernel.org>
References: <20261221132041.1884170-2-sashal@kernel.org>
Subject: + ocfs2-dlm-do-not-lose-a-node-death-to-a-quick-rejoin.patch added to mm-nonmm-unstable branch
Message-Id: <20261225012248.EA6221F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2/dlm: do not lose a node death to a quick rejoin
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-dlm-do-not-lose-a-node-death-to-a-quick-rejoin.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-dlm-do-not-lose-a-node-death-to-a-quick-rejoin.patch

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
Subject: ocfs2/dlm: do not lose a node death to a quick rejoin
Date: Mon, 21 Dec 2026 08:20:41 -0500

On an o2cb cluster, a task mastering a lock resource can hang in D state
when a node it waits for dies and joins the domain again between two of
the task's rechecks, which are up to five seconds apart.  Now that a BLOCK
MLE whose expected master dies becomes a MASTER MLE, so can a task that
was blocked on that master.  A later request for the same name from a
higher-numbered node, which can be the restarted node, then hangs behind
it, and both can stay stuck indefinitely.

dlm_wait_for_lock_mastery() notices a node death only because the dead
node is missing from the MLE's node_map but still in its vote_map.  The
join sets the node_map bit again, so a death and a join between two
rechecks leave both maps equal, and the waiter keeps waiting for a
response or an assert that may never come.

Record in a MASTER MLE that a node left its node_map, which a join does
not undo, and have a waiter with no master yet restart mastery with the
reset it already does for a node that went down.

Found while reviewing a fix for a report from slockdep.

Link: https://patch.msgid.link/20261221132041.1884170-2-sashal@kernel.org
Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/dlm/dlmcommon.h |    1 +
 fs/ocfs2/dlm/dlmmaster.c |   35 ++++++++++++++++++++++++-----------
 2 files changed, 25 insertions(+), 11 deletions(-)

--- a/fs/ocfs2/dlm/dlmcommon.h~ocfs2-dlm-do-not-lose-a-node-death-to-a-quick-rejoin
+++ a/fs/ocfs2/dlm/dlmcommon.h
@@ -51,6 +51,7 @@ struct dlm_master_list_entry {
 	unsigned long node_map[BITS_TO_LONGS(O2NM_MAX_NODES)];
 	u8 master;
 	u8 new_master;
+	u8 node_gone;
 	enum dlm_mle_type type;
 	struct o2hb_callback_func mle_hb_up;
 	struct o2hb_callback_func mle_hb_down;
--- a/fs/ocfs2/dlm/dlmmaster.c~ocfs2-dlm-do-not-lose-a-node-death-to-a-quick-rejoin
+++ a/fs/ocfs2/dlm/dlmmaster.c
@@ -266,6 +266,7 @@ static void dlm_init_mle(struct dlm_mast
 	bitmap_zero(mle->response_map, O2NM_MAX_NODES);
 	mle->master = O2NM_MAX_NODES;
 	mle->new_master = O2NM_MAX_NODES;
+	mle->node_gone = 0;
 	mle->inuse = 0;
 
 	BUG_ON(mle->type != DLM_MLE_BLOCK &&
@@ -361,10 +362,13 @@ static void dlm_mle_node_down(struct dlm
 {
 	spin_lock(&mle->spinlock);
 
-	if (!test_bit(idx, mle->node_map))
+	if (!test_bit(idx, mle->node_map)) {
 		mlog(0, "node %u already removed from nodemap!\n", idx);
-	else
+	} else {
 		clear_bit(idx, mle->node_map);
+		if (mle->type == DLM_MLE_MASTER)
+			mle->node_gone = 1;
+	}
 
 	spin_unlock(&mle->spinlock);
 }
@@ -1036,7 +1040,8 @@ recheck:
 	spin_lock(&mle->spinlock);
 	m = mle->master;
 	map_changed = !bitmap_equal(mle->vote_map, mle->node_map,
-				    O2NM_MAX_NODES);
+				    O2NM_MAX_NODES) ||
+		      (mle->node_gone && m == O2NM_MAX_NODES);
 	voting_done = bitmap_equal(mle->vote_map, mle->response_map,
 				   O2NM_MAX_NODES);
 
@@ -1201,6 +1206,15 @@ static int dlm_bitmap_diff_iter_next(str
 	return bit;
 }
 
+static void dlm_mle_reset_votes(struct dlm_ctxt *dlm,
+				struct dlm_master_list_entry *mle)
+{
+	bitmap_zero(mle->maybe_map, O2NM_MAX_NODES);
+	bitmap_zero(mle->response_map, O2NM_MAX_NODES);
+	bitmap_copy(mle->vote_map, mle->node_map, O2NM_MAX_NODES);
+	if (mle->type != DLM_MLE_BLOCK)
+		set_bit(dlm->node_num, mle->maybe_map);
+}
 
 static int dlm_restart_lock_mastery(struct dlm_ctxt *dlm,
 				    struct dlm_lock_resource *res,
@@ -1276,18 +1290,17 @@ static int dlm_restart_lock_mastery(stru
 
 			/* now blank out everything, as if we had never
 			 * contacted anyone */
-			bitmap_zero(mle->maybe_map, O2NM_MAX_NODES);
-			bitmap_zero(mle->response_map, O2NM_MAX_NODES);
-			/* reset the vote_map to the current node_map */
-			bitmap_copy(mle->vote_map, mle->node_map,
-				    O2NM_MAX_NODES);
-			/* put myself into the maybe map */
-			if (mle->type != DLM_MLE_BLOCK)
-				set_bit(dlm->node_num, mle->maybe_map);
+			dlm_mle_reset_votes(dlm, mle);
 		}
 		ret = -EAGAIN;
 		node = dlm_bitmap_diff_iter_next(&bdi, &sc);
 	}
+
+	if (mle->node_gone) {
+		mle->node_gone = 0;
+		dlm_mle_reset_votes(dlm, mle);
+		ret = -EAGAIN;
+	}
 	return ret;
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

