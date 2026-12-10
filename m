Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946189;
	b=Z6hQRlpmnTwIX7Gab+4nsufE3bFrk/CpEO1F70he/B9y5KqvxOkBwihG5rFl2yIMrKOw
	 v34dhDw5Xz+dpVO14tvJungsQNNOlWR34KCHTvVemkpDITU8H7w9uF0px/MLVZKSR/cWs
	 OOYjrCfzZi417915yghNB29ug0WGECQSzGF78ORlUMiB5QHbGYh6DT7NxBifQ+Yor/224
	 e7L4c9GZ3p7HlVHLg6fhf3gWoZo4DQU3MagnvvTcKQoAQ3/iXhufMT1pywOfQ9nCI7NFp
	 22rbkPxHRiVODs9a1LMmO5lDEPQmGdKxuFc96jxHk+RSXpEatpj4/pTk6tp6xiqrIYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946189;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=UNa7QicOtkPSebAdsGiJDX9EIwSgQs3y2/u8lz34FZo=;
	b=dT260CAWG144rC6J9uK+cDRa/1atO4MZcwSIO8qprGUzmvjOZXy9Yh20YnixruUl5c2I
	 xDmdRexrLTw/mn0sI0Yf3XAQ0MqoKud7cSGElxLWKf1f4iVPPOov9Nw1Je5aqjLvSR5Ev
	 xRY/Ko8m0Zu2eif+ZPHyb4Hhh7IXJmqd6J91KF7bWCHmrP+ga14yNn2Ay7Qb6WSFy3snE
	 NF7OFbpysu/QvtFVd4BNxF3Jz/UCbBZlDFfJjAdx9UCrkP5ph9v8I40eC1ML6gCHW2/sY
	 WnLJHNtuZr+80bGojJULb6NWAyVCGLDw5BkjTkDODkl5Yf7LasJY4L4loVbH7QlUtRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RR22Ol6i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A39606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RR22Ol6i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83A121F00A04;
	Thu, 10 Dec 2026 23:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946189;
	bh=UNa7QicOtkPSebAdsGiJDX9EIwSgQs3y2/u8lz34FZo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=RR22Ol6ipdgWacWfHPTqGCt0LaA4/WF9eFZBfl71FnJ672sVfuHmoeBN6Ph2h0Yic
	 YN4eE5m62DEY7Cs7oqBlSqmCOIuGvLbg0zsuF78QPeSP8qgrRY7b5m1AXOhJNRQ80c
	 dRCT/uecNYhXe3liGBxRWa3FA0Hfi+5/7g9KiL3Y=
Date: Thu, 10 Dec 2026 15:43:09 -0800
To: mm-commits@vger.kernel.org,wfelipe@google.com,ryan.roberts@arm.com,
	rppt@kernel.org,mhiramat@kernel.org,leitao@debian.org,ekffu200098@gmail.com,
	david.laight.linux@gmail.com,brauner@kernel.org,blum@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261114110531.26138-2-blum@kernel.org>
References: <20261114110531.26138-2-blum@kernel.org>
Subject: [merged mm-nonmm-stable] init-remove-strlcat-and-sprintf-from-do_one_initcall.patch removed from -mm tree
Message-Id: <20261210234309.83A121F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: init: remove strlcat() and sprintf() from do_one_initcall()
has been removed from the -mm tree.  Its filename was
     init-remove-strlcat-and-sprintf-from-do_one_initcall.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Thorsten Blum <blum@kernel.org>
Subject: init: remove strlcat() and sprintf() from do_one_initcall()
Date: Sat, 14 Nov 2026 12:05:31 +0100

In preparation for removing strlcat() from the kernel [1], format the
warning directly in WARN().  This also removes the temporary 64-byte
buffer and the sprintf() call while preserving the warning text.

Link: https://patch.msgid.link/20261114110531.26138-2-blum@kernel.org
Link: https://github.com/KSPP/linux/issues/370 [1]
Signed-off-by: Thorsten Blum <blum@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: David Laight <david.laight.linux@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Breno Leitao <leitao@debian.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Wilson Felipe Pereira <wfelipe@google.com>

 init/main.c |   21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

--- a/init/main.c~init-remove-strlcat-and-sprintf-from-do_one_initcall
+++ a/init/main.c
@@ -1422,7 +1422,8 @@ static inline void do_trace_initcall_lev
 int __init_or_module do_one_initcall(initcall_t fn)
 {
 	int count = preempt_count();
-	char msgbuf[64];
+	bool preempt_imbalanced;
+	bool irqs_left_disabled;
 	int ret;
 
 	if (initcall_blacklisted(fn))
@@ -1432,17 +1433,17 @@ int __init_or_module do_one_initcall(ini
 	ret = fn();
 	do_trace_initcall_finish(fn, ret);
 
-	msgbuf[0] = 0;
-
-	if (preempt_count() != count) {
-		sprintf(msgbuf, "preemption imbalance ");
+	preempt_imbalanced = preempt_count() != count;
+	if (preempt_imbalanced)
 		preempt_count_set(count);
-	}
-	if (irqs_disabled()) {
-		strlcat(msgbuf, "disabled interrupts ", sizeof(msgbuf));
+
+	irqs_left_disabled = irqs_disabled();
+	if (irqs_left_disabled)
 		local_irq_enable();
-	}
-	WARN(msgbuf[0], "initcall %pS returned with %s\n", fn, msgbuf);
+
+	WARN(preempt_imbalanced || irqs_left_disabled, "initcall %pS returned with %s%s\n", fn,
+	     preempt_imbalanced ? "preemption imbalance " : "",
+	     irqs_left_disabled ? "disabled interrupts " : "");
 
 	add_latent_entropy();
 	return ret;
_

Patches currently in -mm which might be from blum@kernel.org are


