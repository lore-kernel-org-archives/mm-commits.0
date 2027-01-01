Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798771907;
	b=DeNEC1PJTCr2HQjOuUiuSOK1pvryTuxI+6H0wADunnHEnhWUZLji2BmTDfFQiqPany/Q
	 tAab3WePAZijPujQ/H+cXIbizqf9o/jT8cy0D0TJtcOIwiQc0FUEA0w+CIAPF7BAFIb9R
	 WDrqmo4jL+Nt9hoW9BMOWDc4x1mXpyRv03LygmgPDg2H4be72M0Zc1wpvHwuMsCzZ3XgP
	 1GQVuWGn8npTnlCZqej04qQpc7UXOLeKmMHK/09tPxwDkgXtQIBc1myUjBMvG0nZAB0ed
	 su2snepq4F3rxcSVeGlWGUrhok1O+cmLyqXRw9W5ZM+613s6y4CfzTeidXh6QT2X/0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798771907;
	h=Received:DKIM-Signature:To:From:Date:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Dg2WsspXtb7+zaHqwqr6zEtVqFwkq91dZlYUzd+bpzg=;
	b=pSTFrIpzyjMoultjPUlBk02iaFH7deew+UoIq8afzycxf1A9bfLPlrYLHp2CgTfTDiku
	 +nzJFKzVqdDTMBkVUMbrjEdmt/h6+tulZUheRsmIXT9a92q2oqFSsdcjZAZeP9GVMAUvt
	 qObtu5OqA2r3sHx78r6+IUEWaVwe82lLW64SBTl67UnQNUL1ohepzSQZypysVWREEN1yl
	 jC6ISHlHT3hHeIOwaO98/xW9Qc/oTWE8kR1hWO4if/y55LVvF9p43+s82WCh2VtXKyVKv
	 XEDd99P+LUC8zS/RRY1vFn+kWs+AMpZTFEj8U5NR4cGBomzLlruLMKrUcrEol+A8cSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CtNs6EPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E14606A31F
	for <mm-commits@vger.kernel.org>; Fri,  1 Jan 2027 02:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CtNs6EPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BC891F000CA;
	Fri,  1 Jan 2027 02:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798771907;
	bh=Dg2WsspXtb7+zaHqwqr6zEtVqFwkq91dZlYUzd+bpzg=;
	h=To:From:Date:In-Reply-To:References:Subject;
	b=CtNs6EPh1sSMZDrh54SkKBdNkMPtmACnfuvFWR/TME4LM7K33H1wubU0iuJ4JAd8I
	 Bx9a8yA8aQuWgeUATeUF91Y4f0Q9lV+EJfltmUodJNsucZUdZSwjLGRlAiX29+ppQl
	 i0Af/zHTcVTGzjwHHRgDidbt2qgocuGafwnvAcgk=
To: mm-commits@vger.kernel.org,manfred@colorfullife.com,dave@stgolabs.net,
	akpm@linux-foundation.org,peder.bergan@gmail.com
From: Andrew Morton <akpm@linux-foundation.org>
Date: Thu, 31 Dec 2026 18:51:46 -0800
In-Reply-To: <20261231-perf-msg-sender-order-v1-1-f9bb08f0055e@gmail.com>
References: <20261231-perf-msg-sender-order-v1-1-f9bb08f0055e@gmail.com>
Subject: + ipc-msg-avoid-rotating-the-sender-list-when-no-message-fits.patch added to mm-nonmm-unstable branch
Message-Id: <20270101025147.0BC891F000CA@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ipc/msg: avoid rotating the sender list when no message fits
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ipc-msg-avoid-rotating-the-sender-list-when-no-message-fits.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ipc-msg-avoid-rotating-the-sender-list-when-no-message-fits.patch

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
From: Peder Bergan <peder.bergan@gmail.com>
Subject: ipc/msg: avoid rotating the sender list when no message fits
Date: Thu, 31 Dec 2026 16:05:28 +0100

If a receive frees too little space for any sender, ss_wakeup() moves
every sender to the tail under the queue lock and ends up with the
original list.

Move eligible senders before the first blocked sender instead.  This
preserves wakeup order and avoids all moves when none fit.  It can move
more entries when only the first sender is blocked.

I filled a 4 KiB queue and repeatedly received and replaced a one-byte
message while larger sends waited.  Across 12 pairs of single-vCPU x86-64
KVM boots, median paired time per receive and send fell by 12% with 64
senders and 15% with 128.

Link: https://patch.msgid.link/20261231-perf-msg-sender-order-v1-1-f9bb08f0055e@gmail.com
Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Manfred Spraul <manfred@colorfullife.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>

 ipc/msg.c |   30 ++++++++----------------------
 1 file changed, 8 insertions(+), 22 deletions(-)

--- a/ipc/msg.c~ipc-msg-avoid-rotating-the-sender-list-when-no-message-fits
+++ a/ipc/msg.c
@@ -214,33 +214,19 @@ static void ss_wakeup(struct msg_queue *
 		      struct wake_q_head *wake_q, bool kill)
 {
 	struct msg_sender *mss, *t;
-	struct task_struct *stop_tsk = NULL;
+	struct list_head *first_blocked = NULL;
 	struct list_head *h = &msq->q_senders;
 
 	list_for_each_entry_safe(mss, t, h, list) {
-		if (kill)
+		if (kill) {
 			mss->list.next = NULL;
-
-		/*
-		 * Stop at the first task we don't wakeup,
-		 * we've already iterated the original
-		 * sender queue.
-		 */
-		else if (stop_tsk == mss->tsk)
-			break;
-		/*
-		 * We are not in an EIDRM scenario here, therefore
-		 * verify that we really need to wakeup the task.
-		 * To maintain current semantics and wakeup order,
-		 * move the sender to the tail on behalf of the
-		 * blocked task.
-		 */
-		else if (!msg_fits_inqueue(msq, mss->msgsz)) {
-			if (!stop_tsk)
-				stop_tsk = mss->tsk;
-
-			list_move_tail(&mss->list, &msq->q_senders);
+		} else if (!msg_fits_inqueue(msq, mss->msgsz)) {
+			if (!first_blocked)
+				first_blocked = &mss->list;
 			continue;
+		} else if (first_blocked) {
+			/* Preserve order within each group, eligible first. */
+			list_move_tail(&mss->list, first_blocked);
 		}
 
 		wake_q_add(wake_q, mss->tsk);
_

Patches currently in -mm which might be from peder.bergan@gmail.com are

ipc-msg-avoid-rotating-the-sender-list-when-no-message-fits.patch

