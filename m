Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797106351;
	b=x3jP2v9JivFGfwaHSeXrcX3RCUV7MNFPcUvbIsWJ0Qu8tnPM9bvdOpzKyS6VTFsxNDAS
	 TiPF6hI/Gz9YLM51+QT7Z/RP9g+Oxk7/B7wHUIyFXZqmCzk241lEB2Sx5/ewroGD+wNp7
	 Rpnd/rCAlrSOYs+WlRtwuWyO82vgTx1PLc2hjhZPbBZlpmUMUxzjBlS+dxHJwP8W6qK5F
	 puk54/Yk6ulPT1XF4igM+wvySN53WbxU7G5Nz4IAsJN3iCYyYcnke9y9FNMx/+gJErp/o
	 OlRS1rPBCD4YGmZTwLUFKNK6PrZ2XzqMuPp2mZ1oMrOFogCR83nn3dcQ0m+EmtamyUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797106351;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=0GarGIJ637JXlOdrPFX7WsBU0Bj8YEkOp23TLHtmhNo=;
	b=OiPQ/iEuyBaM8KpjYYDhK3yYZs5KdvLkpwm7SPuTiDH/3LfCZoB0GseajZLiiC2H3byg
	 3Xcn5L3C6bv3AF1DEAQunjbwzL6e6HVG+kaviDJ18lhk67tWLxHzILEt/Rz7fKJLBtRS3
	 BnP9mOH4icqJdcS8dg8qCVVNXnirZRhPnN2YGXADv+0dQGoVLiVJTeB8+HSx+HQ5NFT2z
	 GAijZz06P1pbmjdl4Iz5kWania99mZTTxbnWC7FFjY6lnuF5FYmRAWvxMMPo98OqTBg8F
	 DcOE9+MFqeL0Kx56ClHE7lNrZnT0PTien+AfbQF+4UsntO6LLTjON2A/qj7bVFbikPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=X07cGvFR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A24606A31A
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 20:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=X07cGvFR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99C941F01562;
	Sat, 12 Dec 2026 20:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797106350;
	bh=0GarGIJ637JXlOdrPFX7WsBU0Bj8YEkOp23TLHtmhNo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=X07cGvFR3fwHfTMNsJR6NdaiFNC7eGYy5frZs/jzXYR6XO23b1tFIFm7yPLjMG63b
	 SDw2Odxtnpx7IF6FVitAkSbiU37TyQtvAFyjsDL4q+I8+JfW8bqoZunbwTdgLI3vvR
	 Jgf8VTF5VlAqWs9KjbGifk60lz5f4Y2mPInpC/Io=
Date: Sat, 12 Dec 2026 12:12:30 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,ndokutovich@gmail.com,
	asiyee994@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261101194814.188536-1-asiyee994@gmail.com>
References: <20261101194814.188536-1-asiyee994@gmail.com>
Subject: + selftests-ipc-use-ipc_stat-to-get-queue-information.patch added to mm-nonmm-unstable branch
Message-Id: <20261212201230.99C941F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests/ipc: use IPC_STAT to get queue information
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     selftests-ipc-use-ipc_stat-to-get-queue-information.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-ipc-use-ipc_stat-to-get-queue-information.patch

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
From: Muhammed Sariyildiz <asiyee994@gmail.com>
Subject: selftests/ipc: use IPC_STAT to get queue information
Date: Sun,  1 Nov 2026 22:48:14 +0300

dump_queue() finds the message queue's stats by brute-forcing kernel
indexes 0..255 with MSG_STAT and comparing the returned identifier with
msgque->msq_id.  This misses queues whose index is 256 or larger, and if
no match is found the loop ends and the code goes on using a stale or
uninitialized struct msqid_ds.

The identifier is already known, so query it directly with IPC_STAT.
This removes the loop and reports a failure if the queue cannot be
queried.

Link: https://patch.msgid.link/20261101194814.188536-1-asiyee994@gmail.com
Signed-off-by: Muhammed Sariyildiz <asiyee994@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Nikolai Dokutovich <ndokutovich@gmail.com>

 tools/testing/selftests/ipc/msgque.c |   18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

--- a/tools/testing/selftests/ipc/msgque.c~selftests-ipc-use-ipc_stat-to-get-queue-information
+++ a/tools/testing/selftests/ipc/msgque.c
@@ -130,21 +130,13 @@ err:
 int dump_queue(struct msgque_data *msgque)
 {
 	struct msqid_ds ds;
-	int kern_id;
 	int i, ret;
 
-	for (kern_id = 0; kern_id < 256; kern_id++) {
-		ret = msgctl(kern_id, MSG_STAT, &ds);
-		if (ret < 0) {
-			if (errno == EINVAL)
-				continue;
-			ksft_test_result_fail("Failed to get stats for IPC queue with id %d\n",
-					kern_id);
-			return -errno;
-		}
-
-		if (ret == msgque->msq_id)
-			break;
+	ret = msgctl(msgque->msq_id, IPC_STAT, &ds);
+	if (ret < 0) {
+		ksft_test_result_fail("Failed to get stats for IPC queue with id %d\n",
+				      msgque->msq_id);
+		return -errno;
 	}
 
 	msgque->messages = malloc(sizeof(struct msg1) * ds.msg_qnum);
_

Patches currently in -mm which might be from asiyee994@gmail.com are

selftests-ipc-use-ipc_stat-to-get-queue-information.patch

