Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946249;
	b=DSME6YDxlEH4oz1Knqb5o9NdDLvlfmUhmazDGfLd8LSNCC5X8wUVLe1Yiw00JtLHxpXg
	 sfbCPBry4YHu1PI8zlWsmOCuno/tc1uX/ogI/kN72vk13crtC1FmSm3SalNGzPSbzCw6x
	 ljE4J5HwrpdUo3vfHLbSyhnzjNe9GZe7Jms7/vPa1NzZ3gGiVHa9eZTIUs+DaR62JUF4x
	 pl0Eqzo1EN1x3Udl4E+rBz5I3Qr6nQz0AP0ktTBdjLSnsq00r01RaFokX7ZA68fesspaq
	 8cW0nEubH+bGlqegHPyg/MDTJn0oyIwxCYR60fSJpOcLKRamt16MQ5DE6MjkMUlZcTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946249;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=S5MIw6Biu5D1Q/PfZtGOnXBz0T6Pkmtt/22uifyGS00=;
	b=AF+qBSC44Kfza8vTMfuhAO27r+Y+QLBdsByzLsmrhcr35KG5Q/DtTZ4Yw0nX3+QruuN2
	 1ETdWIdkdSyyjBTajirkBq2RpcnlY84Rx2/fe6F8G53U3ONqzgbAFsFXhTI3kDHeeJYhm
	 TuOIwano25i5FqrxsZRJbipki3rEUOt3YQXsJSZO+jmvSGxKLr49dG34YMnfd2gCRopYb
	 0+qmq5MzRp5ndznp602+ilOUTAvWJKTPfuEmPjGGKFcSxdIDCcIeHYj+/yarMFVCYe1FY
	 0LKUVoGVGDQroqUYr+nFUWXhx4jdsAIG7k+hk75MKIVcE0HTWRPtYxcq/9sIsEU80Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MFxvAgOm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD59606A330
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MFxvAgOm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 123651F00936;
	Thu, 10 Dec 2026 23:44:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946249;
	bh=S5MIw6Biu5D1Q/PfZtGOnXBz0T6Pkmtt/22uifyGS00=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=MFxvAgOmZkNRN28F0IB7cH/OyEsDMPur/Kmkj/91KOH+svLaEJ8w+uVeblKgyB6WF
	 LaAKbINt2UhchalZ3P5YrYFnSjdIxaoKQ9K96KpVnRRuJ9SfD/BtVBlvtxOyhGDuog
	 2l4tUP4EPac03XlKxNgNsu0kgaUk6qXAHpJ8gd/w=
Date: Thu, 10 Dec 2026 15:44:08 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,paul.white.kernel@gmail.com,
	manfred@colorfullife.com,dave@stgolabs.net,ndokutovich@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129005656.52865-1-ndokutovich@gmail.com>
References: <20261129005656.52865-1-ndokutovich@gmail.com>
Subject: [merged mm-nonmm-stable] selftests-ipc-restore-enosys-handling-for-msg_copy-and-clean-up.patch removed from -mm tree
Message-Id: <20261210234409.123651F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/ipc: restore ENOSYS handling for MSG_COPY and clean up
has been removed from the -mm tree.  Its filename was
     selftests-ipc-restore-enosys-handling-for-msg_copy-and-clean-up.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: selftests/ipc: restore ENOSYS handling for MSG_COPY and clean up
Date: Sun, 29 Nov 2026 03:56:56 +0300

msgrcv(MSG_COPY) is rejected with -ENOSYS by do_msgrcv() when the kernel
is built without CONFIG_CHECKPOINT_RESTORE: prepare_copy() is stubbed to
return ERR_PTR(-ENOSYS) in ipc/msg.c.  The test used to skip on that
error, but commit fd3c1fd8baf4 ("selftests: ipc: change operation not
supported error number") changed the check to EOPNOTSUPP, which is not
what this kernel path returns, so the suite now reports

    not ok 1 Failed to copy IPC message: Function not implemented (38)

on every kernel without CONFIG_CHECKPOINT_RESTORE.

While here, stop skipping from dump_queue(): ksft_exit_skip() leaves the
queue allocated, and a rerun in the same IPC namespace then fails at
msgget(IPC_CREAT | IPC_EXCL) with -EEXIST.  Return the error to main(),
remove the queue and only then skip.

Reproduced on a kernel without CONFIG_CHECKPOINT_RESTORE: before the fix,
a run failed with the message above and a second run failed with "Can't
create queue: -17"; after it, both runs report

    1..0 # SKIP MSG_COPY not supported

Link: https://patch.msgid.link/20261129005656.52865-1-ndokutovich@gmail.com
Fixes: fd3c1fd8baf4 ("selftests: ipc: change operation not supported error number")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Paul White <paul.white.kernel@gmail.com>
Cc: Manfred Spraul <manfred@colorfullife.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>

 tools/testing/selftests/ipc/msgque.c |   13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

--- a/tools/testing/selftests/ipc/msgque.c~selftests-ipc-restore-enosys-handling-for-msg_copy-and-clean-up
+++ a/tools/testing/selftests/ipc/msgque.c
@@ -161,8 +161,8 @@ int dump_queue(struct msgque_data *msgqu
 		ret = msgrcv(msgque->msq_id, &msgque->messages[i].mtype,
 				MAX_MSG_SIZE, i, IPC_NOWAIT | MSG_COPY);
 		if (ret < 0) {
-			if (errno == EOPNOTSUPP)
-				ksft_exit_skip("MSG_COPY not supported\n");
+			if (errno == ENOSYS)
+				return -ENOSYS;
 
 			ksft_test_result_fail("Failed to copy IPC message: %m (%d)\n", errno);
 			return -errno;
@@ -222,6 +222,15 @@ int main(int argc, char **argv)
 	}
 
 	err = dump_queue(&msgque);
+	if (err == -ENOSYS) {
+		/*
+		 * MSG_COPY is not available. Remove the queue before leaving:
+		 * a leftover queue makes a rerun fail at msgget(IPC_EXCL).
+		 */
+		if (msgctl(msgque.msq_id, IPC_RMID, NULL))
+			ksft_exit_fail_msg("Failed to destroy queue: %d\n", -errno);
+		ksft_exit_skip("MSG_COPY not supported\n");
+	}
 	if (err) {
 		ksft_test_result_fail("Failed to dump queue: %d\n", err);
 		goto err_destroy;
_

Patches currently in -mm which might be from ndokutovich@gmail.com are


