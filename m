Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836925;
	b=G4LWZdfHTUDo1Tfhrn9OF47Peq8patsutjICXkN8t2KK4PlO6wV1TOnOqRMRriuImBiv
	 g3v98M29sBhLNpUoDBfApII0ApUPP34b54HuyZup+IOUNNoiV28TBAj8VEPEtrL8QCXR6
	 PEvj+PVOpk9j+SdOj+NtA4EQ6l3v/ebN8jiUevfyJKKqR4CM3oImA0EwYGRbi3+b3fSQo
	 Qq7L/ZKviKwZ5jBt54gzx3FPl2jPD+igNdhle/Ir88vkbJqzZaL9jJWSjuH1VBscNtIiL
	 Cqnk/ZImwTt+cJ/17ybFxKhDa5o8pa03UhZdmjPyGNI1l9HHBs6QutYHGEg7ncO66xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836925;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=0fZaGZLuKMo8hsQFtAU+KsI9hXarDfjuRIrkibaa8Uw=;
	b=dcP4bCWWBK8ZJgBrEEEbUP835xy0uLZXOtc2xuz5mP/NPAcx4QIs69anIFh/dizZjgiQ
	 U5pA2/gmaen1B7M4MElQSims4SuDFr40tuzCvxui3fEcBBopzDzJJlGCyvqCh+xmcmMfA
	 ebcuq4iQZNOdUmjKnjgGyrNfQ6YTohlmLvkJ74vp5/97Qso974XrPhgyyJz8fRQ79u85V
	 DAhBjFGCNdFfX1Bd90tkXh1fr3U2NNYMgFTn5xraPo0+7l0+OO3h7pbLEwqXZM5IA7wq3
	 +y+902gQ2h0+d2kOPzl7wLfQALDjN0GZCTNWJkhnHyyA5qaXurOpC82EHVNhZFX++rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RFbVEiif;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F50606A68D;
	Wed,  9 Dec 2026 17:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RFbVEiif
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E46361F00A12;
	Wed,  9 Dec 2026 17:22:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836925;
	bh=0fZaGZLuKMo8hsQFtAU+KsI9hXarDfjuRIrkibaa8Uw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=RFbVEiifOyirmukc1oQ2T4H1hYLipcbiLETJAT5TkhbMkzcwpdmOznUcrQ+88LKH/
	 gJLhfVKBQwfDJ1WKTNBR/R+jVWLx4xGynczSIctip9jYLPKPg9IMG6rVLvcc9LFssN
	 VS1qqHT4bNw/nmjV4o6/GTmObyYrwUlfoSsr34DA=
Date: Wed, 09 Dec 2026 09:22:04 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,
	manfred@colorfullife.com,dave@stgolabs.net,david.laight.linux@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20251119224140.8616-6-david.laight.linux@gmail.com>
References: <20251119224140.8616-6-david.laight.linux@gmail.com>
Subject: [merged mm-nonmm-stable] ipc-msg-fix-saturation-of-percpu-counts-in-msgctl_info.patch removed from -mm tree
Message-Id: <20261209172204.E46361F00A12@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ipc/msg: fix saturation of percpu counts in msgctl_info()
has been removed from the -mm tree.  Its filename was
     ipc-msg-fix-saturation-of-percpu-counts-in-msgctl_info.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: David Laight <david.laight.linux@gmail.com>
Subject: ipc/msg: fix saturation of percpu counts in msgctl_info()
Date: Wed, 19 Nov 2025 22:41:01 +0000

While the percpu_counter_sum() values are unlikely to be large the code
tries to saturate them using min_t(int, percpu_counter_sum(), INT_MAX)
This just doesn't work since the high bits are all masked and then the
(possibly negative) value assigned.

When aggregate System V message queue usage exceeds INT_MAX, MSG_INFO
returns wrapped statistics instead of saturating them.  At 2 GiB of queued
data the byte count becomes negative, and at 4 GiB it becomes zero. 
Consequently, ipcs -q -u can display an enormous used-space value or
report no queued data despite substantial usage.  Monitoring programs
using this interface can therefore substantially underreport or overreport
resource consumption.  The bug affects statistics; it does not corrupt
queued messages or alter queue-limit enforcement.

Replace the min_t() with a plain min().

Link: https://patch.msgid.link/20251119224140.8616-6-david.laight.linux@gmail.com
Fixes: 72d1e611082e ("ipc/msg: mitigate the lock contention with percpu counter")
Signed-off-by: David Laight <david.laight.linux@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: Manfred Spraul <manfred@colorfullife.com>
Cc: <stable@vger.kernel.org>

 ipc/msg.c |    6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

--- a/ipc/msg.c~ipc-msg-fix-saturation-of-percpu-counts-in-msgctl_info
+++ a/ipc/msg.c
@@ -504,11 +504,9 @@ static int msgctl_info(struct ipc_namesp
 	max_idx = ipc_get_maxidx(&msg_ids(ns));
 	up_read(&msg_ids(ns).rwsem);
 	if (cmd == MSG_INFO) {
-		msginfo->msgmap = min_t(int,
-				     percpu_counter_sum(&ns->percpu_msg_hdrs),
+		msginfo->msgmap = min(percpu_counter_sum(&ns->percpu_msg_hdrs),
 				     INT_MAX);
-		msginfo->msgtql = min_t(int,
-		                     percpu_counter_sum(&ns->percpu_msg_bytes),
+		msginfo->msgtql = min(percpu_counter_sum(&ns->percpu_msg_bytes),
 				     INT_MAX);
 	} else {
 		msginfo->msgmap = MSGMAP;
_

Patches currently in -mm which might be from david.laight.linux@gmail.com are


