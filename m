Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795031;
	b=dHFzA1GzkZRaXIGi5lvbgDxCaFHBaisLsKKooL/VL3rrcP2lS4bo0kHcVUGq3ZWlirzJ
	 aNS9CbPPKlReQc7/bxDh57XbCtQXcyc+llkKNn45+AAlkOOK3Wrpa1XFnDj8NCFKv0wT1
	 paEPwTH91G+Su1r+T8O6Fgcb7OgJ2bUfEoqtLddGYybBM0vyflUMAp7i3uhDZnQYl2OSy
	 BJS2itQAb2CL+7K6k2RJ6teiDbOnnk2/lZMASDZAeTgpAbNnmq4qSCyP5iLFwCA7T3Ii6
	 3tazqV52ME/Zp3khO6JV6h4ezpT6ZE8nUvZr52uDGdgpPpOe5b2BKvSSFQVF0aT8fUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795031;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ur6TcH2mGRL0Kex5dNaoi4Zfd1bTAV2dm4+vMo3uUGc=;
	b=iVS0GBObPMm3K2GGBkFnP2jxb/Q6Bmcxpc7pL7ukyCekUuQX08XYPbXb5TZ5d4TqHym1
	 /TlHC7dQVJUHS5FhE6GAbqQX556VQi4BcRddEKBIGsUILflbon5Fq4T2xhMGfrbFY5W+K
	 eiKwB7WnP041NnOET4/TD99poETXS5Jh+gcGF4OS/gDFO4oI3ARG+tdDRKGJIFfMs7rLF
	 gjNrCw+kK/2+aMcVaMxBUenGJjvceWtSmP0lI7X8ITwoZ1FUWwz3xaeK2ym7/XJNLdYEL
	 UWdzDtkqm/9BqGHMwpecwbFz4WwJ/a/UL4h6myCCe0IOZqu3BfaODH0/x4TLSmXbF4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AHdkHwMl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE92606A330
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AHdkHwMl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B59151F0092B;
	Wed,  9 Dec 2026 05:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795030;
	bh=ur6TcH2mGRL0Kex5dNaoi4Zfd1bTAV2dm4+vMo3uUGc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=AHdkHwMlfuJZe5rhseWKcyali5mWj0YKWI2gChmghKGJTPiz1+OoCGVD7ZpGL3Seo
	 JMbpXXibdffCIRFepVYNblrm/tEhSw8EwxnZdWkLzR73+hw/Uo38d4Bjs40Zpi177E
	 2Hj/lgeQaHQU/gJ+UCuzYaXm5Tlb+re6Ihp7X/9Y=
Date: Tue, 08 Dec 2026 21:43:50 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,sj@kernel.org,
	rdunlap@infradead.org,manuelebnerli@mailbox.org,corbet@lwn.net,
	jm5905938@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103005940.91432-9-sj@kernel.org>
References: <20261103005940.91432-9-sj@kernel.org>
Subject: [merged mm-stable] docs-mm-damon-monitoring_intervals_tuning_example-fix-grammar-and-typos.patch removed from -mm tree
Message-Id: <20261209054350.B59151F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/mm/damon/monitoring_intervals_tuning_example: fix grammar and typos
has been removed from the -mm tree.  Its filename was
     docs-mm-damon-monitoring_intervals_tuning_example-fix-grammar-and-typos.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Aveline Noir <jm5905938@gmail.com>
Subject: Docs/mm/damon/monitoring_intervals_tuning_example: fix grammar and typos
Date: Mon, 02 Nov 2026 16:59:38 -0800

Fix a few typos, including "Moniting" in the title, and some grammar in
the interval tuning example.

"starts looking degrading" should be "start looking degraded for", as I
think the sentence means the cold region detection starts to look worse.
Rewrap where the lines got too long.

Link: https://patch.msgid.link/20261103005940.91432-9-sj@kernel.org
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>

 Documentation/mm/damon/monitoring_intervals_tuning_example.rst |   28 +++++-----
 1 file changed, 14 insertions(+), 14 deletions(-)

--- a/Documentation/mm/damon/monitoring_intervals_tuning_example.rst~docs-mm-damon-monitoring_intervals_tuning_example-fix-grammar-and-typos
+++ a/Documentation/mm/damon/monitoring_intervals_tuning_example.rst
@@ -1,8 +1,8 @@
 .. SPDX-License-Identifier: GPL-2.0
 
-=================================================
-DAMON Moniting Interval Parameters Tuning Example
-=================================================
+===================================================
+DAMON Monitoring Interval Parameters Tuning Example
+===================================================
 
 DAMON's monitoring parameters need tuning based on given workload and the
 monitoring purpose.  There is a :ref:`tuning guide
@@ -38,7 +38,7 @@ access-hotness of a region.  It is calcu
 frequency and the age of the region.  If the access frequency is 0 %, the
 temperature is multiplied by minus one.  That is, if a region is not accessed,
 it gets minus temperature and it gets lower as not accessed for longer time.
-The sorting is in temperature-ascendint order, so the region at the top of the
+The sorting is in temperature-ascending order, so the region at the top of the
 list is the coldest, and the one at the bottom is the hottest one. ::
 
     # damo report access --sort_regions_by temperature
@@ -56,7 +56,7 @@ list is the coldest, and the one at the
     total size: 62.000 GiB
 
 The list shows not seemingly hot regions, and only minimum access pattern
-diversity.  Every region has zero access frequency.  The number of region is
+diversity.  Every region has zero access frequency.  The number of regions is
 10, which is the default ``min_nr_regions value``.  Size of each region is also
 nearly identical.  We can suspect this is because “adaptive regions adjustment”
 mechanism was not well working.  As the guide suggested, we can get relative
@@ -91,7 +91,7 @@ aggregation interval.
 100ms/2s intervals: Starts Showing Small Hot Regions
 ====================================================
 
-Following the guide, increase the interval 20 times (100 milliseocnds and 2
+Following the guide, increase the interval 20 times (100 milliseconds and 2
 seconds for sampling and aggregation intervals, respectively). ::
 
     # damo start -s 100ms -a 2s
@@ -129,17 +129,17 @@ seconds for sampling and aggregation int
     [50,400,010,000, 59,720,011,000)   4.000 KiB  |*                   |
     total size: 62.000 GiB
 
-DAMON found two distinct 4 KiB regions that pretty hot.  The regions are also
-well aged.  The hottest 4 KiB region was keeping the access frequency for about
-8 minutes, and the coldest region was keeping no access for about 7 minutes.
-The distribution on the histogram also looks like having a pattern.
+DAMON found two distinct 4 KiB regions that are pretty hot.  The regions are
+also well aged.  The hottest 4 KiB region was keeping the access frequency for
+about 8 minutes, and the coldest region was keeping no access for about 7
+minutes.  The distribution on the histogram also looks like having a pattern.
 
 Especially, the finding of the 4 KiB regions among the 62 GiB total memory
 shows DAMON’s adaptive regions adjustment is working as designed.
 
 Still the number of regions is close to the ``min_nr_regions``, and sizes of
 cold regions are similar, though.  Apparently it is improved, but it still has
-rooms to improve.
+room to improve.
 
 400ms/8s intervals: Pretty Improved Results
 ===========================================
@@ -196,8 +196,8 @@ good enough to make some meaningful memo
 =================================
 
 Further double the intervals (800 milliseconds and 16 seconds for sampling
-and aggregation intervals, respectively).  The results is more improved for the
-hot regions detection, but starts looking degrading cold regions detection. ::
+and aggregation intervals, respectively).  The results are more improved for the
+hot regions detection, but start looking degraded for cold regions detection. ::
 
     # damo start -s 800ms -a 16s
     # sleep 600
@@ -243,5 +243,5 @@ Conclusion
 ==========
 
 With the above experimental tuning results, we can conclude the theory and the
-guide makes sense to at least this workload, and could be applied to similar
+guide make sense to at least this workload, and could be applied to similar
 cases.
_

Patches currently in -mm which might be from jm5905938@gmail.com are

mm-damon-paddr-add-kunit-tests-for-addr_unit-conversion.patch
mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout.patch
mm-damon-core-skip-apply_probes-when-no-probes-are-installed.patch
selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds.patch
mm-hugetlb-serialize-subpool-release-with-folio-reserve-restoration.patch

