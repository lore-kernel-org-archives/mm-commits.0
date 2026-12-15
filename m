Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313630;
	b=aJ3q2KsYfvsJubjN/r5OGA/nDB6yBaodDOUIY7yqqT+f2g2Y6+8p9uSMdfXUarE2r1d0
	 6y1ESR3PdXP42JT7zOG6JzTWyBFUInht03w27gyxhDh7tYyNv3ibmiFNvANdjl+OWJGoN
	 zo0VQilHdt5q6NQ9ohK00hyeUljiXRtddiwhxysYyHPyvm+SBdClYYV2Iyhde14w16jlL
	 JeZE7zn+I7fca7e2IC0soqr+w/iWIYJFLJA9rPt5ZBEJZTEi1fmMCQoRlXiTChoA60sju
	 8wj43TGJ3Zt5oAlfLYxLbefEbqK9zUxLwLW45i5q8fVryHWtnmDLusPzSQZR0vLeUVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313630;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=kEfqMWjfebNW+sJj8PtVV4Ol3Hlj/er1yzZLJSu/Jy0=;
	b=m41ioy2Y2bGtFs5pwOeVrvGCGt9YPX8zCqj5SZs3dusClHJYIpBQtO8/iAKuGzRwjUE7
	 mKWj69d3YEewL7NAh6NzVOubc+RB9yyqE6zfwGx2hmQJkt+6A//Ng9c75WTGKU91ZJue9
	 2MBjbS40YSsiSMfHd2TliM+CmsTLCDrVlQbhH4+KK8bD4bGi1oLNjJpALlZLlSFL18g3v
	 o6KfDd7RsIYcZpCLWDr9PMeqhGz3sakR2jWw4BR54gDvhXp58FWQ0VjGLE7wPX6og3sVE
	 CwKiFkNowvmOyQ9dH6GD0+tKGuFkI4+0k27g2mhHr+Rd43+IAzZTgI9L5hJJx5PcXZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VzWmfl09;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7C8606A322;
	Tue, 15 Dec 2026 05:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VzWmfl09
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55F7D1F00936;
	Tue, 15 Dec 2026 05:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313630;
	bh=kEfqMWjfebNW+sJj8PtVV4Ol3Hlj/er1yzZLJSu/Jy0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=VzWmfl090WGK4a9dssY9E0D8AZcnuiuxs4YrH3juF+jVjRLarGtivZeRRdicUH9wn
	 r2srFWX46MmsZkrJs+XTmoGRF0UhumWc4GEQ0ymUjnHSVjvRd+dbGF5TkurKPDI1W3
	 Gt9ITAdmA0jyU+qUl35ggrYy7pPQ6jp4BkarodbY=
Date: Mon, 14 Dec 2026 21:47:09 -0800
To: mm-commits@vger.kernel.org,yaozhenguo1@gmail.com,yaoma@linux.alibaba.com,
	tglx@kernel.org,stable@vger.kernel.org,pmladek@suse.com,mrungta@google.com,
	liusong@linux.alibaba.com,dianders@chromium.org,bradley.morgan@linux.dev,
	thnkslprpt@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261206044337.93661-1-thnkslprpt@gmail.com>
References: <20261206044337.93661-1-thnkslprpt@gmail.com>
Subject: [merged mm-nonmm-stable] watchdog-softlockup-fix-cpu-utilization-across-counter-wraparound.patch removed from -mm tree
Message-Id: <20261215054710.55F7D1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: watchdog/softlockup: fix CPU utilization across counter wraparound
has been removed from the -mm tree.  Its filename was
     watchdog-softlockup-fix-cpu-utilization-across-counter-wraparound.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


