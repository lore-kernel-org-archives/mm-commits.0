Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313634;
	b=wVxuDmv8Dss1yne3ic5ZpuWDCGShn88TyCNLZsM6ckFCpm3ZsJM0mS18H/owS/fgXiLG
	 eo8wblM1Vm6/L8vwmrp/SfhbjfywxdfaYpRjEJtdR6K+A0wwjwUhX3dHQqCrHGhLIbAMe
	 h2UgEUkW2EKxIEn/MPY+/qdRxCC8RnIerh9U4+65QIPZ0VQTezvL8iMWwCrpdtxJsU1G/
	 HVICl5KucMKONFBGjFe3XGYmwjPCUPwqhnJUPE7+wZW7AwSYFIQUn47/OUHFwaUUfwEB+
	 9Zp9+NiFzHUu54kurFJEl7wxQojBwhsrATiPEeoBjhqjr7XbOZbR1owDjUXAvF24frQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313634;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Pk7KDS37KCwZLJ4pHIIP9Q3o1hydH1UQEJ5G3ncx6TI=;
	b=2iOn94KGdGFWf3kD6n/AArPMGapm9tajMrhu10cU8wJZfOBetxraKVQRDLqc3gKbGjwk
	 1UEn96V26F1p4UjFjOLw+XJ+AXpubFigmDf45T6BWzWblMybzAXilwL9XY/AsORWq80f4
	 z45ERQGxL6IiQIzS0uyG1quwJGh3mqDzx7FvZHXSWxyr76t4rbG/5D7xATavfUSBd+j6o
	 zxFOLkuwR+7+YY6m9i74jdQ1oRoXGfV1Yce80EZGlzS+dIgDTyavbMUP/SS+rs/xkRCl/
	 ByM1aMTUky0Ek6PmHS4asA4EtxIhGxEIQ3t3PdCusups5JdlpRfmaN7CIAYnS/6JdjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0cw4oZU6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69061606A31D
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 05:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0cw4oZU6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32B181F00936;
	Tue, 15 Dec 2026 05:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313634;
	bh=Pk7KDS37KCwZLJ4pHIIP9Q3o1hydH1UQEJ5G3ncx6TI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0cw4oZU6ceFglW+ZkxcHtUf+DMHz7dVCbdeHvUD2D1f6Re1DbeH0Hc1JCRVnKX9e9
	 X5eMeeELob9m+fmcqIxROwCYL3KLD3JiQNh5/oiCUYDZWryFB243JyN9JJTwS8l4XY
	 1vvAwiZVCpzfLAAEOiYeb9aaa/JFPjF8ir+rFTg4=
Date: Mon, 14 Dec 2026 21:47:13 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,ndokutovich@gmail.com,
	asiyee994@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261101194814.188536-1-asiyee994@gmail.com>
References: <20261101194814.188536-1-asiyee994@gmail.com>
Subject: [merged mm-nonmm-stable] selftests-ipc-use-ipc_stat-to-get-queue-information.patch removed from -mm tree
Message-Id: <20261215054714.32B181F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/ipc: use IPC_STAT to get queue information
has been removed from the -mm tree.  Its filename was
     selftests-ipc-use-ipc_stat-to-get-queue-information.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
Tested-by: Nikolai Dokutovich <ndokutovich@gmail.com>
  Link: https://lore.kernel.org/0e376ae141a7b8308af63f7c4e3bbdf3.ndokutovich@gmail.com
Cc: Shuah Khan <shuah@kernel.org>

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


