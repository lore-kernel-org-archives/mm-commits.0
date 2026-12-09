Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794998;
	b=fzi5CoIi7QJHz1meY0WU3oysasEieCBD4a+f83t8Kry56iYpmzCMSnf0Sn+6UQ84/qyZ
	 PWe1p/ynDnh0KDj6HEYsIZ96roew/qdqqf/NC1P6xPJAn5QT+tbxiAk4lwcfEZQeqZ/1y
	 i7BUY44uxOmg+Hmch8w/H4VsxJ3rV+6bltH4smFj9qS5lzF3G36PENXFw6CPHiGy/b7jV
	 9+mlk21k4SX9aFJqvfKVMUN5D7MP2FR98uNgHWQyAQrIZpM5Bnq6J+1Gou++fZyXhxw2q
	 0gJcf3P2AhgbPJM298p2+rgzKB4AmxSH6TIGSeHOM0Xx1dOgNi8wOC50IMsUbOmpPbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794998;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=hEv4+eTaKdSRkcxRfWP8bDnXvXAfXQNvS58BghdoLHs=;
	b=OorwzsRfvw43RHYLCfszmbELstJTC7vGqPxp4MUqZ1UtxPCMFCQGnxxaSejmzZeKX64z
	 V6+LTpfIaCnqF9TURruX/EmqE1ELTLyYJ3ODJaJilKfxNPYg6KNXlDv9YNaI1uUgZrbxd
	 uGeDYrZ/+KFPM54rl/YnEAwgPEWqyCqkj94yiAHmlhpInf2nxmkX3aYh0IU4nvaMiK8CB
	 QBXgPPJndaCJB4//RFbI+3W5qYfxEkSfO1f1yaECc52l7uIYQyuBU4avL5/xjfqQDzEpl
	 Ytm/sWqSgiAtWJrzU/cBmPTiW2Ygv511P4XAPaBfF1322kp5AzuqnthlrnaGF6ttxHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wst5ISeW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60639606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wst5ISeW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A9E61F00936;
	Wed,  9 Dec 2026 05:43:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794998;
	bh=hEv4+eTaKdSRkcxRfWP8bDnXvXAfXQNvS58BghdoLHs=;
	h=Date:To:From:Subject;
	b=wst5ISeWaQ3VkKkOw2K7CrmTLdFzvIC8yR/kbc3Y3cdvmxtCNIyE5bCY5WoBkgQPE
	 QQYzeKGKVbvS+VTU23y6pwst1zFiBrFchMWIg+ju3pTcrqUm+UJuL1+cozxfhiGKf5
	 h1jjDSdjPSBUNHsj9D8GPTDGBW8M1HZ1ippUNd9o=
Date: Tue, 08 Dec 2026 21:43:17 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,sh@gentwo.org,
	ruanjinjie@huawei.com,manuelebnerli@mailbox.org,lienze@kylinos.cn,
	jaeyeon.lee.dev@gmail.com,adrianhuang0701@gmail.com,jm5905938@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] mm-damon-stat-avoid-32-bit-overflow-in-idle-percentiles.patch removed from -mm tree
Message-Id: <20261209054318.2A9E61F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/stat: avoid 32-bit overflow in idle percentiles
has been removed from the -mm tree.  Its filename was
     mm-damon-stat-avoid-32-bit-overflow-in-idle-percentiles.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Aveline Noir <jm5905938@gmail.com>
Subject: mm/damon/stat: avoid 32-bit overflow in idle percentiles
Date: Mon, 02 Nov 2026 07:07:51 -0800

On 32-bit, accounted_bytes * 100 can wrap before division by total_sz.
Some entries in memory_idle_ms_percentiles then keep their old values
instead of being updated.

For example, a 256 MiB i386 QEMU guest reported p0=19200 ms, but p50 and
p100 were both zero.  The issue was also shared with another mail [1].

Cast accounted_bytes to u64 before multiplying and use div64_ul() for
the division. Compute the percentage once per region.

Link: https://lore.kernel.org/20261102150757.93058-5-sj@kernel.org
Link: https://lore.kernel.org/r/CANOyQmHad1vamnZT12M5yPrJ69==Pt1U0+MGw6u0MuNtr-DRCw@mail.gmail.com [1]
Link: https://lore.kernel.org/179207592479.3.11595453180868898703@gmail.com
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>
Cc: Enze Li <lienze@kylinos.cn>
Cc: Jaeyeon Lee <jaeyeon.lee.dev@gmail.com>
Cc: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: "Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>
Cc: "Shubhang Kaushik (Ampere)" <sh@gentwo.org>

 mm/damon/stat.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/mm/damon/stat.c~mm-damon-stat-avoid-32-bit-overflow-in-idle-percentiles
+++ a/mm/damon/stat.c
@@ -117,7 +117,7 @@ static void damon_stat_set_idletime_perc
 {
 	struct damon_region **sorted_regions, *region;
 	int nr_regions;
-	unsigned long total_sz, accounted_bytes = 0;
+	unsigned long total_sz, accounted_bytes = 0, percentile;
 	int err, i, next_percentile = 0;
 
 	err = damon_stat_sort_regions(c, &sorted_regions, &nr_regions,
@@ -127,7 +127,8 @@ static void damon_stat_set_idletime_perc
 	for (i = 0; i < nr_regions; i++) {
 		region = sorted_regions[i];
 		accounted_bytes += region->ar.end - region->ar.start;
-		while (next_percentile <= accounted_bytes * 100 / total_sz)
+		percentile = div64_ul((u64)accounted_bytes * 100, total_sz);
+		while (next_percentile <= percentile)
 			memory_idle_ms_percentiles[next_percentile++] =
 				div_s64((s64)damon_stat_idletime(region) *
 				c->attrs.aggr_interval, USEC_PER_MSEC);
_

Patches currently in -mm which might be from jm5905938@gmail.com are

mm-damon-paddr-add-kunit-tests-for-addr_unit-conversion.patch
mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout.patch
mm-damon-core-skip-apply_probes-when-no-probes-are-installed.patch
selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds.patch
mm-hugetlb-serialize-subpool-release-with-folio-reserve-restoration.patch

