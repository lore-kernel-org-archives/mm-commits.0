Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161866;
	b=nCLgEyjohh1cXjVoRz0ghsRBae0kTEIZUBL0YeZuLDc5W/Ox0CafcpeOegELYjpt+XNy
	 tkUKyC9NQPrZA6YI98CZ3Aqa5fJRFD7Zau0qUCDUwEC7Wa6kdfv3YjEqsmm1QeGgBTSeg
	 X5pidy2fS/Yg+hrOrN/Yu3tlgioaVyusnWGUMtW9dvcDX8D/pSZQcsFl8vNQLlbh46+F5
	 JQ0JcJAiFc5iFC7Cn4z8cMmTvzudoqGYT6pDOm9sSNDF636YIT/CxmakGNG+cPz1U2gJf
	 AYFUIkdnLm3UHAzTsrZYYEcUBLDARvJp11hY9cqEn2Ir7is03XuluJ8h3dKJ3tPPAAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161866;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=GtdJnOiTRBrlh3DIQu7Os4g/CfX1MIleG/OF9Q78uxk=;
	b=hyid69kCcAQ+Wso1YtDKt8cq0lh1MuSUKO8yoNNlJP4J30mxPbFmyCaaH7wguH/wgjNl
	 KRPyIgVbdJPqb+KKWPEkqksW48ikBf2gJr2Jlb8T031B6GomsJ+d64WFwjYaVz5Tuim88
	 79kqktryhzBMfH8eue+4CkB+Fyvi6871swS0ZT6AmEKXKPNSwlTygDGiGtopXNz32O4/o
	 KzIyWadyfOwz+qRScOagdaXeuXGqiDiHNQd4mw1O7XOqWZfsNX5r9YqouJUpHYHaSCEc4
	 SOonWm6mNSvzDthFO7p4OVYeDbBeHHQJ/IX4SELHY+PRtcpa8Gg7rFgqPu+X6MjtQJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PKns2QUY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BECB2606A31A
	for <mm-commits@vger.kernel.org>; Fri, 25 Dec 2026 01:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PKns2QUY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D3B91F000D9;
	Fri, 25 Dec 2026 01:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798161866;
	bh=GtdJnOiTRBrlh3DIQu7Os4g/CfX1MIleG/OF9Q78uxk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=PKns2QUYch8nkoSJ2CmxNomZ1Q82dMUFCvUZhto1EEsRskxB7FToFXJ6m8utiQ5N8
	 OqLaE9vXl9tfCOi/D88X0c1kxH+ATIWU4Re6TVKw8q69K2HLnZF6YSn0nkrs6sy3kd
	 XqGgBIvOEnNTvjEMzY3IcT5hyqTujknc6krJc374=
Date: Thu, 24 Dec 2026 17:24:25 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,sashal@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261222103019.2405322-1-sashal@kernel.org>
References: <20261222103019.2405322-1-sashal@kernel.org>
Subject: + ocfs2-dlm-do-not-grant-a-new-lock-twice-when-its-master-dies.patch added to mm-nonmm-unstable branch
Message-Id: <20261225012426.4D3B91F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2/dlm: do not grant a new lock twice when its master dies
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-dlm-do-not-grant-a-new-lock-twice-when-its-master-dies.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-dlm-do-not-grant-a-new-lock-twice-when-its-master-dies.patch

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
Subject: ocfs2/dlm: do not grant a new lock twice when its master dies
Date: Tue, 22 Dec 2026 05:30:19 -0500

When the master of an o2dlm lock resource dies right after granting a new
lock to another node, that node can get two ASTs for one dlmlock() call. 
ocfs2_dlmfs then hits the BUG in user_ast() and ocfs2 can hit the BUG() in
ocfs2_locking_ast(), so the surviving node oopses as well.

The master queues the AST of a lock it grants at once before it sends the
CREATE reply, and the two are sent by different threads, so the AST can
arrive first.  If the master then dies before the reply goes out,
dlm_proxy_ast_handler() has already moved the lock to the granted list and
runs the AST, but dlmlock_remote() sees the request fail, takes the lock
off the granted list and dlmlock() retries, so the new master can grant it
again.  If recovery scans the lock before dlmlock_remote() gets to it, it
hits the BUG_ON() in dlm_move_lockres_to_recovery_list() instead.

Treat such a lock as granted: recovery keeps it on the granted list, and
dlmlock_remote() keeps it when the reply was lost or recovery kept it.

 (dlm-d8,388,0):user_ast:132 ERROR: Lockres h0_17, requested ivmode. flags 0x1
 kernel BUG at fs/ocfs2/dlmfs/userdlm.c:132!
 RIP: 0010:user_ast+0x4fb/0x500
 Call Trace:
  dlm_do_local_ast+0x2dc/0x440
  dlm_thread+0x2ec1/0x3910
  kthread+0x31b/0x3f0

Found while reviewing a fix for a report from slockdep.

Link: https://patch.msgid.link/20261222103019.2405322-1-sashal@kernel.org
Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/dlm/dlmlock.c     |   20 +++++++++++++++++---
 fs/ocfs2/dlm/dlmrecovery.c |    3 +++
 2 files changed, 20 insertions(+), 3 deletions(-)

--- a/fs/ocfs2/dlm/dlmlock.c~ocfs2-dlm-do-not-grant-a-new-lock-twice-when-its-master-dies
+++ a/fs/ocfs2/dlm/dlmlock.c
@@ -42,7 +42,8 @@ static u64 dlm_next_cookie = 1;
 
 static enum dlm_status dlm_send_remote_lock_request(struct dlm_ctxt *dlm,
 					       struct dlm_lock_resource *res,
-					       struct dlm_lock *lock, int flags);
+					       struct dlm_lock *lock, int flags,
+					       bool *reply_lost);
 static void dlm_init_lock(struct dlm_lock *newlock, int type,
 			  u8 node, u64 cookie);
 static void dlm_lock_release(struct kref *kref);
@@ -204,6 +205,7 @@ static enum dlm_status dlmlock_remote(st
 {
 	enum dlm_status status = DLM_DENIED;
 	int lockres_changed = 1;
+	bool reply_lost = false;
 
 	mlog(0, "type=%d, lockres %.*s, flags = 0x%x\n",
 	     lock->ml.type, res->lockname.len,
@@ -229,10 +231,19 @@ static enum dlm_status dlmlock_remote(st
 
 	/* spec seems to say that you will get DLM_NORMAL when the lock
 	 * has been queued, meaning we need to wait for a reply here. */
-	status = dlm_send_remote_lock_request(dlm, res, lock, flags);
+	status = dlm_send_remote_lock_request(dlm, res, lock, flags,
+					      &reply_lost);
 
 	spin_lock(&res->spinlock);
 	res->state &= ~DLM_LOCK_RES_IN_PROGRESS;
+	/*
+	 * The proxy AST can grant the lock before the reply comes.  Keep
+	 * that grant if the reply was then lost, or if recovery already
+	 * kept the lock as granted and cleared lock_pending.
+	 */
+	if ((reply_lost || !lock->lock_pending) &&
+	    dlm_lock_on_list(&res->granted, lock))
+		status = DLM_NORMAL;
 	lock->lock_pending = 0;
 	if (status != DLM_NORMAL) {
 		if (status == DLM_RECOVERING &&
@@ -286,7 +297,8 @@ static enum dlm_status dlmlock_remote(st
  */
 static enum dlm_status dlm_send_remote_lock_request(struct dlm_ctxt *dlm,
 					       struct dlm_lock_resource *res,
-					       struct dlm_lock *lock, int flags)
+					       struct dlm_lock *lock, int flags,
+					       bool *reply_lost)
 {
 	struct dlm_create_lock create;
 	int tmpret, status = 0;
@@ -320,6 +332,8 @@ static enum dlm_status dlm_send_remote_l
 			ret = DLM_RECOVERING;
 		else
 			ret = dlm_err_to_dlm_status(tmpret);
+		/* the only error after which the master may have granted it */
+		*reply_lost = tmpret == -EHOSTDOWN;
 	}
 
 	return ret;
--- a/fs/ocfs2/dlm/dlmrecovery.c~ocfs2-dlm-do-not-grant-a-new-lock-twice-when-its-master-dies
+++ a/fs/ocfs2/dlm/dlmrecovery.c
@@ -2081,6 +2081,9 @@ void dlm_move_lockres_to_recovery_list(s
 				     res->lockname.len, res->lockname.name);
 				dlm_revert_pending_convert(res, lock);
 				lock->convert_pending = 0;
+			} else if (lock->lock_pending &&
+				   i == DLM_GRANTED_LIST) {
+				lock->lock_pending = 0;
 			} else if (lock->lock_pending) {
 				/* remove pending lock requests completely */
 				BUG_ON(i != DLM_BLOCKED_LIST);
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
ocfs2-dlm-do-not-grant-a-new-lock-twice-when-its-master-dies.patch

