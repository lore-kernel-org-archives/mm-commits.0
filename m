Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033971;
	b=pxleC6fvvuCeZpxIHKT8Dz/TV4crW76UVCp2j4+5HfBNMj3atXia7oLvULVFOSxELUhY
	 8HWCH9jN7SC6GBMf0Nh76jXr2F0hCtXM16tO96rc/z/B7BxXqBDb6vAbuzJeXQjc5bUqo
	 FPuJjlbncfeSkh5N3q53SthK6TxdBjL0HXjiU1ZyqaiyyTv/f3kTq3b1GnGBN4rB/SrlI
	 XTd4HpTw9JSpvqcJdEbSrIttN1ZaknmnixSyTEOrE67L1pp0pmVVg4urZd5ted+zqHo6O
	 fraVAlgZ2dU+n0KCcG/UElQZQHeo+Lcp2uxbvZoHBdWoZuLrRboWlkJfprKzKjWVdOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033971;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=nJhF4Z4idIlhhirWYnerTrja6BaPY/3qS8l3ZTvx7zU=;
	b=NY+iDLsl7uHRzMh0icsYiWPasJs+Ad1WbXxHsajrP+eE88dmR1EPxD0yILECBld4RNB+
	 eCP+Z2V4YNGSzbKEU03nYJiWOb9KE9pZOlVdGj5bMDtknlPDo1aPh8prTz2OMYa2e//L/
	 QbCLj/YamXAn4ZD6gIFvUai413AJvc/MmygKdyZyjSt25iRJE8ybKEfNoIjV10KoDfxlf
	 mUzgowVyjeyfmRPweYlVANtMGS57Dwyy5F3rQKy9puW8alHWT7RS59VUDHrAC2PracWhe
	 tPAHAUdt6HoKWRHdwLpHxkm+0MOVZUHh8U0ubiMcJqxkFdo3qAHyOQeI0preuDqhF1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=J1DTOosy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC1A606A31D;
	Sat, 12 Dec 2026 00:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=J1DTOosy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E1A31F01566;
	Sat, 12 Dec 2026 00:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797033970;
	bh=nJhF4Z4idIlhhirWYnerTrja6BaPY/3qS8l3ZTvx7zU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=J1DTOosyvwN64b5wZY5PZt2Ooz7FPCpb4TZ4M5PrtYojplPestRuUS0osQJQGJxj+
	 BOD3j2y8KRklW8tDD14sO399JYn5mNmYNPS10oek48c55TXLHe/KV+apUV08M2QaDn
	 fsmcFuujsVQQvnOxGXtKHZmMKTGVJsZgViVQWy9o=
Date: Fri, 11 Dec 2026 16:06:09 -0800
To: mm-commits@vger.kernel.org,yaozhenguo1@gmail.com,yaoma@linux.alibaba.com,
	tglx@kernel.org,stable@vger.kernel.org,pmladek@suse.com,mrungta@google.com,
	liusong@linux.alibaba.com,dianders@chromium.org,bradley.morgan@linux.dev,
	thnkslprpt@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261206044337.93661-1-thnkslprpt@gmail.com>
References: <20261206044337.93661-1-thnkslprpt@gmail.com>
Subject: + watchdog-softlockup-fix-cpu-utilization-across-counter-wraparound.patch added to mm-nonmm-unstable branch
Message-Id: <20261212000610.5E1A31F01566@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: watchdog/softlockup: fix CPU utilization across counter wraparound
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     watchdog-softlockup-fix-cpu-utilization-across-counter-wraparound.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/watchdog-softlockup-fix-cpu-utilization-across-counter-wraparound.patch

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
From: Avi Weiss <thnkslprpt@gmail.com>
Subject: watchdog/softlockup: fix CPU utilization across counter wraparound
Date: Sun,  6 Dec 2026 06:43:37 +0200

update_cpustat() keeps the low 16 bits of each quantized CPU time counter.
Subtracting two u16 values promotes them to int, so a counter that wraps
gives a negative delta.

For the sample that spans the wraparound, the softlockup report can show
100% utilization instead of 58%, for example when the counter advances
from 65500 to 100 over the default four-second sample period.

Store the difference in a u16 to recover the modular delta before scaling
it.  Keep the percentage in an unsigned int until after applying the 100%
cap.

Link: https://patch.msgid.link/20261206044337.93661-1-thnkslprpt@gmail.com
Fixes: d7037381d002 ("watchdog/softlockup: Low-overhead detection of interrupt storm")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Petr Mladek <pmladek@suse.com>
Cc: Douglas Anderson <dianders@chromium.org>
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Bitao Hu <yaoma@linux.alibaba.com>
Cc: ZhenguoYao <yaozhenguo1@gmail.com>
Cc: Mayank Rungta <mrungta@google.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>
Cc: <liusong@linux.alibaba.com>
Cc: <stable@vger.kernel.org> # v6.18+

 kernel/watchdog.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--- a/kernel/watchdog.c~watchdog-softlockup-fix-cpu-utilization-across-counter-wraparound
+++ a/kernel/watchdog.c
@@ -489,8 +489,8 @@ static u16 get_16bit_precision(u64 data_
 static void update_cpustat(void)
 {
 	int i;
-	u8 util;
-	u16 old_stat, new_stat;
+	unsigned int util;
+	u16 old_stat, new_stat, delta;
 	struct kernel_cpustat kcpustat;
 	u64 *cpustat = kcpustat.cpustat;
 	u8 tail = __this_cpu_read(cpustat_tail);
@@ -501,7 +501,9 @@ static void update_cpustat(void)
 	for (i = 0; i < NUM_STATS_PER_GROUP; i++) {
 		old_stat = __this_cpu_read(cpustat_old[i]);
 		new_stat = get_16bit_precision(cpustat[tracked_stats[i]]);
-		util = DIV_ROUND_UP(100 * (new_stat - old_stat), sample_period_16);
+		/* Take the delta modulo 2^16 before scaling it. */
+		delta = new_stat - old_stat;
+		util = DIV_ROUND_UP(100U * delta, sample_period_16);
 		/*
 		 * Since we use 16-bit precision, the raw data will undergo
 		 * integer division, which may sometimes result in data loss,
_

Patches currently in -mm which might be from thnkslprpt@gmail.com are

watchdog-softlockup-fix-cpu-utilization-across-counter-wraparound.patch

