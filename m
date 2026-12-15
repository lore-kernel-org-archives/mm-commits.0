Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334227;
	b=E1+OdfCP7NaQY479Lp01D1HGSC/QJJ8rGu9HJByILihk5SDEncBClkspeqJB/sf6gqgg
	 pQQoGuWyc4lC7tn6r0+dvhmciPM9H+M5cAewHgonFJrHAv4yEsPJZ8fAHIYdQGDZhX6cV
	 IyliAoQUeYiipfhKknXpfde38UeOv0l8thZCZTByV69rVfUrX6KoK/AcXVvR0eO6NL/K5
	 haHN2sdfwdg9kEaz8ubQL5zoEJok7/00nUoSqcqjR6+f8nza653L4PuLMblP1noRPXEub
	 +EvwJBhIOeixZlB6zmBZgqLxKetfNxJh5MtOmz59J4mgm+MMB2aDFIB463ft3o+XXnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334227;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CWbMSU3f1tQhY549uIGeiFsaw0x/XqQcKC1sqkjCRAE=;
	b=1ykY32ixHB/snycOCq/n5A7MUecsVJlBdgVNws0bH6kLc3Eq9HXhJj/eyYW74Ab+J8VA
	 oqSvO9kYBbUfeb1PcJ4fu4xa6kPXHQ5k04vcNvgKrzEk/3QRjpcre3JAHUcp3GDHACOgU
	 0m9+yQNrqzscOzntoRfcgwwMtB2QzM7ce7ksigxqaNjSapnd2w3wyDUHvlRUUHDTczZIT
	 QEAZpLcpSrTL3aGfVFaRxQckBGH9hu047WCwctOMljOPPrqU2ryNOl02GrSY3r9wgtPKc
	 tbsaJOkfnXM4yooELpOKCjxCaJkwW6KJH/97rFBcrz/SZP6HZwigtTUgecdP5oOGPXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U+5sZjDQ;
	arc=none smtp.remote-ip=91.218.175.33
Received: from mta0.migadu.com (out-33.mta0.migadu.com [91.218.175.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86BB606A32C
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 11:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A86BB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U+5sZjDQ
X-Envelope-To: mm-commits@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=N478W5W1ZK0uecFlR3pIODFfcdmuNAQ0s/16S+3Iaqc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797334224; v=1; x=1797939024;
 b=U+5sZjDQBR6b+Wd7F+AYaLIQ7x2tG7MgdXcj+Sjv6RbwdvphePphQzVL2Y/gEv7sikwVr7SF
 2LqaFCr3uCTgLMljG617S4H5I/QDGTof10pLKy1C0p/D7Zbk/NtdLsKuKSIZtO7kgERutfMhAcW
 b09ujNIRjBJR/4xiMt1zr20U=
X-Envelope-To: mm-commits@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 01f0afb2b3acaaa1;
	Tue, 15 Dec 2026 11:30:24 +0000
X-Mizu-Trace-ID: 01f0afb2b3acaaa1
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 11:30:20 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, mm-commits@vger.kernel.org,
 yaozhenguo1@gmail.com, yaoma@linux.alibaba.com, tglx@kernel.org,
 stable@vger.kernel.org, pmladek@suse.com, mrungta@google.com,
 liusong@linux.alibaba.com, dianders@chromium.org, thnkslprpt@gmail.com,
 akpm@linux-foundation.org
Subject: =?US-ASCII?Q?Re=3A_=5Bmerged_mm-nonmm-stable=5D_w?=
 =?US-ASCII?Q?atchdog-softlockup-fix-cpu-util?=
 =?US-ASCII?Q?ization-across-counter-wraparo?=
 =?US-ASCII?Q?und=2Epatch_removed_from_-mm_tree?=
In-Reply-To: <20261215054710.55F7D1F00936@smtp.kernel.org>
References: <20261206044337.93661-1-thnkslprpt@gmail.com> <20261215054710.55F7D1F00936@smtp.kernel.org>
Message-ID: <1218B564-E821-4878-9A23-AAC25620AD41@linux.dev>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 15 December 2026 05:47:09 GMT, Andrew Morton <akpm@linux-foundation.org>
wrote:
>
>The quilt patch titled
>     Subject: watchdog/softlockup: fix CPU utilization across counter wraparound
>has been removed from the -mm tree.  Its filename was
>     watchdog-softlockup-fix-cpu-utilization-across-counter-wraparound.patch
>
>This patch was dropped because it was merged into the mm-nonmm-stable
>branch
>of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
>
>------------------------------------------------------
>From: Avi Weiss <thnkslprpt@gmail.com>
>Subject: watchdog/softlockup: fix CPU utilization across counter wraparound
>Date: Sun,  6 Dec 2026 06:43:37 +0200
>
>update_cpustat() keeps the low 16 bits of each quantized CPU time counter.
>Subtracting two u16 values promotes them to int, so a counter that wraps
>gives a negative delta.
>
>For the sample that spans the wraparound, the softlockup report can show
>100% utilization instead of 58%, for example when the counter advances
>from 65500 to 100 over the default four-second sample period.
>
>Store the difference in a u16 to recover the modular delta before scaling
>it.  Keep the percentage in an unsigned int until after applying the 100%
>cap.
>
>Link: https://patch.msgid.link/20261206044337.93661-1-thnkslprpt@gmail.com
>Fixes: d7037381d002 ("watchdog/softlockup: Low-overhead detection of interrupt storm")
>Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>

I r-bED this!!! :(

>Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
>Cc: Petr Mladek <pmladek@suse.com>
>Cc: Douglas Anderson <dianders@chromium.org>
>Cc: Thomas Gleixner <tglx@kernel.org>
>Cc: Bitao Hu <yaoma@linux.alibaba.com>
>Cc: ZhenguoYao <yaozhenguo1@gmail.com>
>Cc: Mayank Rungta <mrungta@google.com>
>Cc: Bradley Morgan <bradley.morgan@linux.dev>
>Cc: <liusong@linux.alibaba.com>
>Cc: <stable@vger.kernel.org> # v6.18+
>
> kernel/watchdog.c |    8 +++++---
> 1 file changed, 5 insertions(+), 3 deletions(-)
>
>--- a/kernel/watchdog.c~watchdog-softlockup-fix-cpu-utilization-across-counter-wraparound
>+++ a/kernel/watchdog.c
>@@ -489,8 +489,8 @@ static u16 get_16bit_precision(u64 data_
> static void update_cpustat(void)
> {
> 	int i;
>-	u8 util;
>-	u16 old_stat, new_stat;
>+	unsigned int util;
>+	u16 old_stat, new_stat, delta;
> 	struct kernel_cpustat kcpustat;
> 	u64 *cpustat = kcpustat.cpustat;
> 	u8 tail = __this_cpu_read(cpustat_tail);
>@@ -501,7 +501,9 @@ static void update_cpustat(void)
> 	for (i = 0; i < NUM_STATS_PER_GROUP; i++) {
> 		old_stat = __this_cpu_read(cpustat_old[i]);
> 		new_stat = get_16bit_precision(cpustat[tracked_stats[i]]);
>-		util = DIV_ROUND_UP(100 * (new_stat - old_stat), sample_period_16);
>+		/* Take the delta modulo 2^16 before scaling it. */
>+		delta = new_stat - old_stat;
>+		util = DIV_ROUND_UP(100U * delta, sample_period_16);
> 		/*
> 		 * Since we use 16-bit precision, the raw data will undergo
> 		 * integer division, which may sometimes result in data loss,
>_
>
>Patches currently in -mm which might be from thnkslprpt@gmail.com are
>
>
>

--- Thanks!
