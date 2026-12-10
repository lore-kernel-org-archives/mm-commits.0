Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942339;
	b=clhLiP7HJoECdqx1hRGjhp7BsMJvOPvoZNNBwYh1AiwFMnSvtDUfNqT1G9PqaAsnawpQ
	 Ca5hZT9ZuGAsv4rXKOmXCZ4VJrGsL95ZLkYe1oLQ7q+NBgLdIw05I66hX6cywwNNa1Zml
	 FETkxi32Ybj5UHQlo4Nw70lfcGwIeZoQIVmDHUDCedPyWVOm0dzdUlv8WEBvsv99qp6iw
	 LkXpJUoV2KbeyPWpVrvo9RRbvLgSM06EvFciK1BG3reLUEcgsh4dicqNU9C7Tefex9UUF
	 uwsMDlPqv1T7sdfizFrgyeTrbyxpBUIJhaOtBoICTjGE1UXa99UtLUqNrgyvMxyHQSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942339;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=VVQzTvfKRxo2EAR3XOIHOZ13dbdEe91PQYjgktjPlkU=;
	b=iZINbmv3dCp60o0GcLr1DnlNNQa7gOn6+mVruMMmT8isrOD5sllNgld1ScfXx699+VWN
	 ZK/DO/hxV+UhMKwXlVcTBtPnkwfR9j1Ox0B53C724qV19QZkc1I3iPyYLuvJqvZeHdBai
	 bCN4GXTqYIdINf38wnDGe6dISh2qcHaIMjeJdjm4EG7ID76TF5LeTFQ9RoHDf/yR+avvx
	 Z3jbylJxUdyW8EaUtjhbeBoCH82iwn7nlwzZtTKkFpNJp/mdOubJ/sr5XZ0vBmq9e9v+i
	 vXPMRWOzKYS7bTWJj/LZUReS6WvUlTMBX5NbKUmJpBbXzb8UrVpegkaVD2Xo0nh1O6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="wyRsA9F/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD3C606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wyRsA9F/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B243D1F00936;
	Thu, 10 Dec 2026 22:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942338;
	bh=VVQzTvfKRxo2EAR3XOIHOZ13dbdEe91PQYjgktjPlkU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=wyRsA9F/50xfTUQY6br8nWqrxyAMHpXArseCHZOGvuppVDAqBHTAnLvCzVS2+oxgz
	 IjNHwfr+JvuFhknV7+TntL+wZ0n61eYx4vMEmoFcNx/AeswpxthU1k4hQNMFDuaA3+
	 LTrrvh0ubVcfRo/reo/TAGoXNSjaLGmTwRLRtlrY=
Date: Thu, 10 Dec 2026 14:38:58 -0800
To: mm-commits@vger.kernel.org,vlad.wing@gmail.com,harry@kernel.org,
	catalin.marinas@arm.com,leitao@debian.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261112-kmemleak-scan-lock-break-v1-1-95808108d03c@debian.org>
References: <20261112-kmemleak-scan-lock-break-v1-1-95808108d03c@debian.org>
Subject: [merged mm-stable] mm-kmemleak-drop-kmemleak_lock-in-scan_block-when-it-is-contended.patch removed from -mm tree
Message-Id: <20261210223858.B243D1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: kmemleak: drop kmemleak_lock in scan_block() when it is contended
has been removed from the -mm tree.  Its filename was
     mm-kmemleak-drop-kmemleak_lock-in-scan_block-when-it-is-contended.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Breno Leitao <leitao@debian.org>
Subject: mm: kmemleak: drop kmemleak_lock in scan_block() when it is contended
Date: Thu, 12 Nov 2026 03:48:01 -0800

kmemleak_lock is a damn hot lock, used on allocations, free, NET_RX, etc. 
It is also used on the scan, so, while scanning, most of the system is
mostly waiting for the lock.

On meta fleet, this is, by far, the most contented lock.  This is not a
big deal, because very few hosts run with kmemleak enabled, but, I think
we can do better here.

scan_block() takes kmemleak_lock once per block and keeps it, with
interrupts disabled, for up to MAX_SCAN_SIZE bytes: 512 words, each
needing up to two object tree lookups. Every allocation and free in the
system needs the same lock to insert or remove its object, so each of
them can wait for a whole block.

Keep taking the lock once per block, but in auto scan mode, check every
64 words whether anybody is waiting for it and, if so, breathe (aka
release it and take it again so that the waiters go first)

Releasing the lock seems safe because it only keeps the object trees
stable during each lookup, and scan_block() does not use an object found
under it past the word being processed.

Tested in an arm64 KVM guest with 48 vCPUs, KASAN and lockdep, running
stress-ng sock, fork and dentry workers on 8 CPUs during five scans.
The kmemleak_lock wait times of the other CPUs, from the lock_contended
and lock_acquired tracepoints:

                   average     p99     p99.9
  no scan            3.7us    <16us    <32us
  scan, before      15.8us   <256us   <512us
  scan, after       11.7us    <64us   <256us

The cost is a slower scan, as the scanner now queues behind the
waiters: the five scans took 179s instead of 118s.

This patch does not change interactive users (echo scan > kmemleak in
debugfs), given current != scan_thread, and scan_breathe() will not be
called.

Link: https://patch.msgid.link/20261112-kmemleak-scan-lock-break-v1-1-95808108d03c@debian.org
Signed-off-by: Breno Leitao <leitao@debian.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
Cc: Vlad Poenaru <vlad.wing@gmail.com>
Cc: Harry Yoo <harry@kernel.org>

 mm/kmemleak.c |   21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

--- a/mm/kmemleak.c~mm-kmemleak-drop-kmemleak_lock-in-scan_block-when-it-is-contended
+++ a/mm/kmemleak.c
@@ -112,6 +112,7 @@
 #define SECS_FIRST_SCAN		60	/* delay before the first scan */
 #define SECS_SCAN_WAIT		600	/* subsequent auto scanning delay */
 #define MAX_SCAN_SIZE		4096	/* maximum size of a scanned block */
+#define SCAN_LOCK_BATCH		64	/* words between lock waiter checks */
 
 #define BYTES_PER_POINTER	sizeof(void *)
 
@@ -1540,6 +1541,18 @@ static int scan_should_stop(void)
 }
 
 /*
+ * Release kmemleak_lock and take it again if anybody is waiting for it, so
+ * that allocations and frees do not have to wait for a whole block.
+ */
+static void scan_breathe(unsigned long *flags)
+{
+	if (raw_spin_is_contended(&kmemleak_lock)) {
+		raw_spin_unlock_irqrestore(&kmemleak_lock, *flags);
+		raw_spin_lock_irqsave(&kmemleak_lock, *flags);
+	}
+}
+
+/*
  * Scan a memory block (exclusive range) for valid pointers and add those
  * found to the gray list. Return non-zero if the scan was interrupted.
  */
@@ -1561,6 +1574,14 @@ static int scan_block(void *_start, void
 			break;
 		}
 
+		/*
+		 * Only the background scan thread breathes, scans requested
+		 * through debugfs keep the lock and finish sooner.
+		 */
+		if (current == scan_thread && ptr != start &&
+		    !((ptr - start) % SCAN_LOCK_BATCH))
+			scan_breathe(&flags);
+
 		kasan_disable_current();
 		pointer = *(unsigned long *)kasan_reset_tag((void *)ptr);
 		kasan_enable_current();
_

Patches currently in -mm which might be from leitao@debian.org are

reboot-halt-when-power-off-fails.patch

