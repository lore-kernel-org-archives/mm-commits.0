Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183460;
	b=mZ6AsImFns2eLQLmY2AfRuBKaxeF+t34nMpDU/XiasN9F/fLKXOdfNy6J5Y7pUY7dFa2
	 eHdFzvhvL4QUXRZWs7npVuggInaG4TB655Fv0iKyLFFENB7AQXZXUbMmiL8KQ62AX2/GM
	 XkkWX46OQpS+dHm9xX+9Z2lVylW7Nho316N8HqteqdbRwE38eriani9IQCk8GKl6P1Hqp
	 JVNaqDZmuWoJGCQ4jg9f/GjGOT5mTkrxHT6cUfhQ0BGNof/DrPwDYnm58RWAqWIQn+Mg/
	 /PZEass5TOqmYFDdQbuf49mzXpW+fDhOdibVAX34U2RSspDdXtKAe+UQXcId8CKvIdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183460;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=staYANqsXK7A5uE78vlIou9J46FroEFZVOuMrrYsV9w=;
	b=pDYwmfHGsr8jzpdg4ocJb4eICoEYa3QLt0me7x0PnyglzRtMQ3IhyHQFb1jPRggVlubR
	 1h9jIA8gvvNPcTZun1RhEkSInidD7Vrng4y1qbvDXvZu/q2bDjVS82vmBZtBT+geOz+M7
	 n/J1bWe9CRvsA3SI5YuKNKGffV+/FqrYz4apFH2jYk89yT+nxnrtGdXZg7YhlifFQvC1+
	 By48jpLmIw8tQuZWDTJFH42OInEXidZ1OI33extu7AUy+rFGTvnvBZdtPrrQzfKplv4wo
	 P0/2YWK2+9m9qEb1nfbF6h6pYFcElTW5q+p7oe+BwVWgpnvjlXzIaubmAZUHW6qQW3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iS4+AsJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28DA606A31A;
	Wed,  2 Dec 2026 03:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iS4+AsJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0AFD1F000C1;
	Wed,  2 Dec 2026 03:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796183459;
	bh=staYANqsXK7A5uE78vlIou9J46FroEFZVOuMrrYsV9w=;
	h=Date:To:From:Subject;
	b=iS4+AsJz07g1uBuJiB3pImMTKdBe8X9Bax0uiEVm+8EeGtfU8W9LpHw+M9GHUm7hC
	 qlgjHoatFXfjjDwkDWS3YuyIhA2nqfLYYLbNQ1X1E+uNBltuSAGZmO8l2POz/hzUUD
	 /GSCh2pnfbIZ/LUpPKuxsFK+eqS39TlyeUW3MzgA=
Date: Tue, 01 Dec 2026 19:50:59 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,
	manfred@colorfullife.com,dave@stgolabs.net,akpm@linux-foundation.org,
	songhh06101@gmail.com
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-nonmm-hotfixes-stable] ipc-msg-serialize-receive-permission-checks-with-ipc_set.patch removed from -mm tree
Message-Id: <20261202035059.B0AFD1F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ipc/msg: serialize receive permission checks with IPC_SET
has been removed from the -mm tree.  Its filename was
     ipc-msg-serialize-receive-permission-checks-with-ipc_set.patch

This patch was dropped because it was merged into the mm-nonmm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hyunho Song <songhh06101@gmail.com>
Subject: ipc/msg: serialize receive permission checks with IPC_SET
Date: Sun, 22 Nov 2026 18:37:35 -0800

do_msgrcv() checks read permission before taking the queue lock.  IPC_SET
can revoke access after that check and before the receiver joins
q_receivers.  It then misses the IPC_SET wakeup and can receive a later
message despite losing access.

Take the queue lock before the receive loop so the permission check,
message lookup and insertion into q_receivers are serialized with IPC_SET.
The receiver releases the lock before sleeping.  On an -EAGAIN wakeup it
reacquires the lock, removes itself from q_receivers, and keeps the lock
for the next permission check.  The earlier revision [1] unlocked at the
bottom of the loop only to lock again at the top.

Signed-off-by: Hyunho Song <songhh06101@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Hyunho Song <songhh06101@gmail.com>
Suggested-by: Manfred Spraul <manfred@colorfullife.com>
Reviewed-by: Manfred Spraul <manfred@colorfullife.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: <stable@vger.kernel.org>

 ipc/msg.c |    7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

--- a/ipc/msg.c~ipc-msg-serialize-receive-permission-checks-with-ipc_set
+++ a/ipc/msg.c
@@ -1132,14 +1132,13 @@ static long do_msgrcv(int msqid, void __
 		return PTR_ERR(msq);
 	}
 
+	ipc_lock_object(&msq->q_perm);
 	for (;;) {
 		struct msg_receiver msr_d;
 
 		msg = ERR_PTR(-EACCES);
 		if (ipcperms(ns, &msq->q_perm, S_IRUGO))
-			goto out_unlock1;
-
-		ipc_lock_object(&msq->q_perm);
+			goto out_unlock0;
 
 		/* raced with RMID? */
 		if (!ipc_valid_object(&msq->q_perm)) {
@@ -1248,8 +1247,6 @@ static long do_msgrcv(int msqid, void __
 			msg = ERR_PTR(-ERESTARTNOHAND);
 			goto out_unlock0;
 		}
-
-		ipc_unlock_object(&msq->q_perm);
 	}
 
 out_unlock0:
_

Patches currently in -mm which might be from songhh06101@gmail.com are


