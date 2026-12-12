Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065583;
	b=SQ8jTLI3iQv4JFEvegazG15XLI1bH0ZDKmuY/5XgeDKm/AR+4GoMAOEF5Tgz372lOY8t
	 NA+C3FNjlB1dMuXoij24MiFbVJBRGs8jWPurfyJRI3aEIAzI+0l1/iYxNyNEd5b5wlZ6Q
	 cvncBo4dknhYgZNQemp9k0pW6SMe4zSzwb4RmkMSwKA8yZkeqPAqpf7150pR2s4oGMQ6O
	 DAAIwJN4BE00ElZDirCI6E8HMcMWTf24Oh95jSVKC3n4F2Zqtqte9FGc3uY5zpGE0x2uF
	 HOtkvzLy0yZWFkOjtjUsOKJyXBXYJHWn0z+tUyYgZ5pV3mIPxfGMN8+oC+8DoMsCHnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065583;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=DD14+3YSDcenbdIfdqbhH5dnlPwa94BUzkrcsaXaZeE=;
	b=WLGWKA132ahBxUifFwpNH8//vRNXPonKd4G2nMMUaWNHOKBL1Wcrf4XcfU0wOfkGSiRM
	 2vX798FaLiHp+UzNC3vZTt0DnnVBKSDKbQYLG/msadb/WDGZKbCX7CdnA+sFRASYnkmvA
	 HvuCrgZ3hYo1mViyFAXL8zU20SVPgmBHq0mJItE9GlfRLXS8was/XFPNuY8wKx7a6DCGN
	 wr0Ul3M/nKQ/mRi9gIaQ6/bMoO33667gxcXsI7mCiDz4NS31D06SHxHMoPtjVBni3EUMM
	 SNupWjN3oRSrb8e1s/Mg1xL+Fdfi4Eh7jkx88m/sgwCTxgM1jhuK8dPKAVNtk0zTONg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=f7P98f3h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1532E606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=f7P98f3h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD47E1F00936;
	Sat, 12 Dec 2026 08:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065582;
	bh=DD14+3YSDcenbdIfdqbhH5dnlPwa94BUzkrcsaXaZeE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=f7P98f3hMPo2DynBF0kvWi85JeMAjfFRk5d3FWGwv9mjpfOBrscTiM165UiA1RfZe
	 fxRWFI6QJoZaWdrv/emBcpJUd6c001cU6pf9807mHt2A20zAx3uvhuLrhLm+sz2cYd
	 90zxBHI8IzS94YXWj4fzpMmiV2blWwSz6k/bKT+Q=
Date: Sat, 12 Dec 2026 00:53:02 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,lienze@kylinos.cn,
	arijit.desai@crusoe.ai,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203153215.733163-3-sj@kernel.org>
References: <20261203153215.733163-3-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-reclaim-use-age_ms-filter-for-min_age.patch removed from -mm tree
Message-Id: <20261212085302.CD47E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/reclaim: use age_ms filter for min_age
has been removed from the -mm tree.  Its filename was
     mm-damon-reclaim-use-age_ms-filter-for-min_age.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Arijit Desai <arijit.desai@crusoe.ai>
Subject: mm/damon/reclaim: use age_ms filter for min_age
Date: Thu, 03 Dec 2026 07:32:14 -0800

DAMON_RECLAIM converts its min_age parameter (in microseconds) into
DAMOS min_age_region, which is in aggregation intervals, once when the
parameters are applied.  When autotune_monitoring_intervals is enabled,
the conversion uses the initial 100 ms aggregation interval, but the
auto-tuning soon grows the interval.  The region age threshold therefore
stays at the same number of aggregation intervals while each interval
becomes much longer.  For the default min_age of 120 seconds, the
threshold becomes 1,200 aggregation intervals, which is about 2.5 hours
once the aggregation interval grows to about 7.5 seconds.  As a result,
DAMON_RECLAIM reclaims almost nothing [1] in that setup.

Use a DAMOS_FILTER_TYPE_AGE_MS filter that rejects regions younger than
min_age instead, and set min_age_region to zero.  The filter compares
the region age converted with the current aggregation interval, so it
stays correct while the intervals change.  For fixed intervals, the
behavior is unchanged.  Regions rejected by the filter are not charged
to the quota and do not count as tried regions.

Keep accepting any min_age, as before.  If min_age is smaller than a
millisecond, add no filter, so every region is old enough.

Tested on a 16 vCPU / 62 GiB VM with a cold anonymous buffer plus 1 GiB
of hot anonymous memory, autotune_monitoring_intervals=Y, min_age=120 s
and watermarks forced active:

  kernel     cold buffer  10 min result
  unpatched  8 GiB        no region tried, nothing paged out
  unpatched  48 GiB       no region tried, nothing paged out
  patched    48 GiB       nothing paged out before 181 s, then
                          steady pageout (~1 GiB swapped out by
                          600 s, limited by the time quota)

The same age_ms filter based min_age was also tested with a DAMOS
pageout scheme set up via the DAMON sysfs interface, on a vLLM CPU
inference workload (3B model, 32 concurrent users, intervals
auto-tuning, min_age 120 s, 4 runs per setup).  Compared to no DAMON,
it reduced the vLLM worker's resident memory by about 1.8 GiB (of
18.4 GiB), at a cost of 0.2% output throughput and 0.3% inter-token
latency.  With the classic LRU instead of MGLRU, it reduced 1.55 GiB at
0.1% throughput and 0.1% latency cost.  The same scheme with min_age
converted to aggregation intervals once, as DAMON_RECLAIM does now,
reduced only 0.06 GiB.

Link: https://patch.msgid.link/20261203153215.733163-3-sj@kernel.org
Link: https://lore.kernel.org/20261121015324.83753-1-sj@kernel.org [1]
Signed-off-by: Arijit Desai <arijit.desai@crusoe.ai>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Enze Li <lienze@kylinos.cn>

 mm/damon/reclaim.c |   18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

--- a/mm/damon/reclaim.c~mm-damon-reclaim-use-age_ms-filter-for-min_age
+++ a/mm/damon/reclaim.c
@@ -164,7 +164,7 @@ DEFINE_DAMON_MODULES_DAMOS_STATS_PARAMS(
 static struct damon_ctx *ctx;
 static struct damon_target *target;
 
-static struct damos *damon_reclaim_new_scheme(unsigned long aggr_interval)
+static struct damos *damon_reclaim_new_scheme(void)
 {
 	struct damos_access_pattern pattern = {
 		/* Find regions having PAGE_SIZE or larger size */
@@ -173,8 +173,8 @@ static struct damos *damon_reclaim_new_s
 		/* and not accessed at all */
 		.min_nr_accesses = 0,
 		.max_nr_accesses = 0,
-		/* for min_age or more micro-seconds */
-		.min_age_region = min_age / aggr_interval,
+		/* min_age is applied via a DAMOS_FILTER_TYPE_AGE_MS filter */
+		.min_age_region = 0,
 		.max_age_region = UINT_MAX,
 	};
 
@@ -227,7 +227,7 @@ static int damon_reclaim_apply_parameter
 		goto out;
 
 	err = -ENOMEM;
-	scheme = damon_reclaim_new_scheme(attrs.aggr_interval);
+	scheme = damon_reclaim_new_scheme();
 	if (!scheme)
 		goto out;
 	damon_set_schemes(param_ctx, &scheme, 1);
@@ -249,6 +249,16 @@ static int damon_reclaim_apply_parameter
 		damos_add_quota_goal(&scheme->quota, goal);
 	}
 
+	if (min_age >= USEC_PER_MSEC) {
+		filter = damos_new_filter(DAMOS_FILTER_TYPE_AGE_MS, true,
+				false);
+		if (!filter)
+			goto out;
+		filter->range_min = 0;
+		filter->range_max = min_age / USEC_PER_MSEC - 1;
+		damos_add_filter(scheme, filter);
+	}
+
 	if (skip_anon) {
 		filter = damos_new_filter(DAMOS_FILTER_TYPE_ANON, true, false);
 		if (!filter)
_

Patches currently in -mm which might be from arijit.desai@crusoe.ai are


