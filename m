Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836971;
	b=ZYHcPmzjVBQPxeZADbU06YIlWQoDT3/Yg2Ozb6y4zNZsIFq8KcE1iwYqZsWJSXNnjE/4
	 8Y7T8z81KNR+QFkiyKJtHeUxPMsSPWZXA3+U25lxzGLuPKL6mLSCh7kzaDXsZF9y3M0iE
	 XuwR5c3AS4xEdIuMGS89jAY4eyVJlRDFvVGj3V0wsuS2sMSImbxmvCdXQ5dAGDQCryX2o
	 blPr7c4AEZBCkSbxIb8p1CpEJgW3EtOnVlveAHz6S8OLFPzA27L2wECrqtCBSpeLyX0lZ
	 RF7Go+cGZWqa7xMq2xeiJr5QcOkX+70qsf/P6rlQOEWbPlSnZ5MNzHUALYD++Glc4fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836971;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=PszW0Ok4+pL9Mmt6x1z5+D1bOCGTT30MTCkRrH5aa7s=;
	b=HPGKCXuv9vnOCOliS3P2UpczR/ypJ1xfrFc6Yd9XUcAVXA24AwbJnh0aSF222qMyKKie
	 l9Ozg7ONizT/JY1o4gktKAe+Nn5vXo997mNjQpQZ5hXgVZDXIiEi1S2qgkzr8qyScNi3j
	 VLKnEv4dyHrbxl01FYe5raea1jd5s0VcC9iRxXOs9tV80Z4C/2TIRMbHalMjBmbFOU/sX
	 3BuUF8ACNX909+DdDwUI7Is+PpU4FQEXt6RB3k7+yUYgGgYf8m8YV2jQdlQ7Ie2izuzRT
	 lGOJdO3ayt4ejgtgrGS4tNAzrMYcwIzjlOTZaNl8fNMUzUgGZPscz+czm8Nu91JFs2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gDMASajR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373A0606A33F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gDMASajR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B52A51F0092B;
	Wed,  9 Dec 2026 17:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836970;
	bh=PszW0Ok4+pL9Mmt6x1z5+D1bOCGTT30MTCkRrH5aa7s=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=gDMASajRvvzTiB5rFfrY0fpCWpeml8Y9wnSY4fTkxZRGVmHhtNTXw6l7dsotgP/mi
	 Ji7KWGVa1smXy4DHVnQ/1c6cHR2D5jshq0YktwG5C5JlCRac1Mzwh1GMUHTpShVh4S
	 soBCxADdsbH07ZNMjiub74UkIsjRpMvGR9VDc9o4=
Date: Wed, 09 Dec 2026 09:22:50 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,richard.weiyang@gmail.com,
	reddybalavignesh9979@gmail.com,christian.gellermann@codasip.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20260902085030.1378789-1-christian.gellermann@codasip.com>
References: <20260902085030.1378789-1-christian.gellermann@codasip.com>
Subject: [merged mm-nonmm-stable] selftests-uevent-gracefully-handle-receive-buffer-overrun.patch removed from -mm tree
Message-Id: <20261209172250.B52A51F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/uevent: gracefully handle receive buffer overrun
has been removed from the -mm tree.  Its filename was
     selftests-uevent-gracefully-handle-receive-buffer-overrun.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Gellermann <christian.gellermann@codasip.com>
Subject: selftests/uevent: gracefully handle receive buffer overrun
Date: Wed,  2 Sep 2026 10:50:30 +0200

Due to udevd rebroadcasting uevents, the receiver's socket buffer may
overrun and the kernel has to drop messages.  Instead of failing on the
overrun, continue listening for the remaining copies if we expect a uevent
until killed by the timeout.

For each subtest do_test() of the uevent_filtering test case, the sender
triggers uevents that a receiver should listen for.  These uevents may
also be received and rebroadcasted by udevd.  This can happen with some
delay, so uevents from an earlier do_test() subtest may generate
rebroadcasted uevents for a subsequent subtest.  Both, uevents triggered
by the sender and rebroadcasted ones are queued by the kernel to the
receiver socket buffer.  The buffer may overrun forcing the kernel to drop
uevents.  This causes the recvmsg() call by the receiver to fail with
ENOBUFS.  To fix this, do not treat ENOBUFS as a fatal receive error and,
if we expect a uevent, keep listening for one of the ten triggered by the
sender.  If the receiver is in a namespace where it should not receive any
uevents, a dropped package may be the one it should never reach.  So we
defensively fail in this case.  The wait is bounded by the sender that
kills the receiver after a timeout.

The rebroadcast can be observed in the udev logs:
udevd[115]:  seq 6774 queued, 'add' 'mem'
udevd[2436]: seq 6774 running
udevd[2436]: handling device node '/dev/full', devnum=c1:7
udevd[2436]: passed 200 byte device to netlink monitor
udevd[2436]: seq 6774 processed

Link: https://patch.msgid.link/20260902085030.1378789-1-christian.gellermann@codasip.com
Fixes: 9d3df886d17b ("selftests: uevent filtering")
Signed-off-by: Chris Gellermann <christian.gellermann@codasip.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Bala-Vignesh-Reddy <reddybalavignesh9979@gmail.com>
Cc: Wei Yang <richard.weiyang@gmail.com>

 tools/testing/selftests/uevent/uevent_filtering.c |   24 ++++++++++++
 1 file changed, 24 insertions(+)

--- a/tools/testing/selftests/uevent/uevent_filtering.c~selftests-uevent-gracefully-handle-receive-buffer-overrun
+++ a/tools/testing/selftests/uevent/uevent_filtering.c
@@ -158,6 +158,30 @@ static int uevent_listener(unsigned long
 		ssize_t r;
 
 		r = recvmsg(sk_fd, &hdr, 0);
+		if (r < 0 && errno == ENOBUFS) {
+			/*
+			 * The socket receive buffer overran and the kernel
+			 * dropped uevents. This may happen due to udev
+			 * rebroadcasting kernel uevents that end up in the
+			 * receive buffer as we are subscribed to all groups.
+			 *
+			 * When a uevent is expected, we trigger it multiple
+			 * times to tolerate drops, so keep listening for one
+			 * of the remaining copies. The parent bounds this
+			 * wait by killing us on a timeout.
+			 *
+			 * When no uevent is expected, our socket sits in a
+			 * namespace that should not receive any, so a drop
+			 * means traffic reached it, or that we can no longer
+			 * prove it did not. Rather fail.
+			 */
+			if (!expect_uevent) {
+				fprintf(stderr, "Unexpected buffer overrun\n");
+				ret = -1;
+				break;
+			}
+			continue;
+		}
 		if (r <= 0) {
 			fprintf(stderr, "%s - Failed to receive uevent\n", strerror(errno));
 			ret = -1;
_

Patches currently in -mm which might be from christian.gellermann@codasip.com are


