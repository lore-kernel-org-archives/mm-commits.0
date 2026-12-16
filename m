Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381374;
	b=buUhE6RaImKTn1OhAGVQLlhfS5zau0vwkd2o7+O2czw05EEOPBWc8WY5WwXJ1AvlOIp9
	 qJlL+FVBkuMdR2FJgZPWT+08+oR5R9rHKOZzkr86fsEEEtNnTUarKV8tFIxyyjvYB6nt0
	 5fz4nFIMyCXDxq/BIRhQkkS/UnZGl04NtnljivjCPgaIRFb6Xvznkq0nomww1m/cmkDQA
	 XHR92eH53izPsS7BKnIL3KyJPIXtPaGtdL7Om5Yht35WLZK/neqtdeIP8tVaJcKquOmHV
	 VDuaCriicIbBXX6gOJWlREzxJKAPsSlLUhbBPhm1AwED1hSXiQo9SN2Otw94GhW9Klw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381374;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ctUA7z+glNfIKe10g5S6pD1EKAEMmowAtHdMcTpYvVo=;
	b=UrbZmpdoYmN80AF6/35LovxvGHbYUvUwaqlpoXIb0/wMbs5PiFiyBNA+NrzeS+o6r26O
	 qHHsPopNhAsldlhqA1208U2RfOjMij7iMpqT1Uy5cAHJp76jS67nbRib3TKIGkYDhve1K
	 W90xM7+4VqhG6BBZh5g2OGzAqVPuRzbWMm36PdGsugjZO433yrJghzJ1ExSCnBUYVLsXP
	 T6FlzHQbcguLpQ0KuUe3sSYv5oE+Gk36WQFl9/ItBjnaFLl6x/p0gkhpV6xaQ0FGSIxOB
	 0M0yTjmXO9ki0OCbSaVY4DBC6E609VR8bUnJBRuD3rx6iGIvt5h4irGRFgK85miEhGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mLL9cgvx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFDA606A31F
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mLL9cgvx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D490E1F00936;
	Wed, 16 Dec 2026 00:36:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381373;
	bh=ctUA7z+glNfIKe10g5S6pD1EKAEMmowAtHdMcTpYvVo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mLL9cgvxs67rp43bRmO/BCFWyORkOvZjJzFdDQTb3H4WKWFMLiaLu4zZW2pYFE9/m
	 zdXIsmI93VRkXL3fiErDDI5v3pvmSDoSig6V9hh3vDnoQwpEnD6g6lX+1HU9IozNxd
	 E96txI9m5bsLJlkxOFaAH38OvB0RsyHjSL0FlpPs=
Date: Tue, 15 Dec 2026 16:36:13 -0800
To: mm-commits@vger.kernel.org,zhuhui@kylinos.cn,zhangbo56@xiaomi.com,
	yuanchu@google.com,weixugc@google.com,wangzicheng@honor.com,
	surenb@google.com,sidchintamaneni@gmail.com,shakeel.butt@linux.dev,
	rppt@kernel.org,ridong.chen@linux.dev,qi.zheng@linux.dev,mhocko@kernel.org,
	lyugaofei@xiaomi.com,liuxiang.277@bytedance.com,lianux.mm@gmail.com,
	liam@infradead.org,kunwu.chan@gmail.com,kasong@tencent.com,hui.zhu@linux.dev,
	hannes@cmpxchg.org,baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,
	axelrasmussen@google.com,baohua@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261114200803.23129-12-baohua@kernel.org>
References: <20261114200803.23129-12-baohua@kernel.org>
Subject: [merged mm-stable] mm-mglru-run-aging-when-one-type-is-drained.patch removed from -mm tree
Message-Id: <20261216003613.D490E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: run aging when one type is drained
has been removed from the -mm tree.  Its filename was
     mm-mglru-run-aging-when-one-type-is-drained.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: mm/mglru: run aging when one type is drained
Date: Sun, 15 Nov 2026 04:07:58 +0800

We may have remaining scan budget for anon or file but no folios in
populatable generations to scan.  In this case, `scan_folios()` may
repeatedly scan that type without making progress, even when the other
type still has populatable folios.

Run aging when a type is drained to make more folios available for
reclaim.  This also helps honor the scan budget distribution determined by
swappiness.

Move aging after eviction to detect a lack of scan progress and avoid
unnecessary aging when eviction can still make progress.

To avoid excessive aging, allow drained aging only once per
`try_to_shrink_lruvec()` invocation.  Also skip drained aging if another
reclaimer has advanced `max_seq` during eviction.

At extreme swappiness values such as 1 and 200, reclaim initially focuses
on the preferred type.  Rely on imbalanced aging once `sc->priority`
reaches `DEF_PRIORITY / 2`, rather than triggering drained aging for the
unpreferred type.  This avoids unnecessary aging and has shown better
performance in testing.

If `evict_folio_lists()` returns zero, retry eviction once if `max_seq`
has advanced since the aging decision.

[baohua@kernel.org: address Sashiko issues]
  Link: https://patch.msgid.link/20261114214438.70148-1-baohua@kernel.org
Link: https://patch.msgid.link/20261114200803.23129-12-baohua@kernel.org
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: <hui.zhu@linux.dev>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kunwu Chan <kunwu.chan@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: wang lian <lianux.mm@gmail.com>
Cc: <liuxiang.277@bytedance.com>
Cc: <lyugaofei@xiaomi.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: wangzicheng <wangzicheng@honor.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Bo Zhang <zhangbo56@xiaomi.com>
Cc: Hui Zhu <zhuhui@kylinos.cn>
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

 mm/vmscan.c |   52 ++++++++++++++++++++++++++++++++++++++------------
 1 file changed, 40 insertions(+), 12 deletions(-)

--- a/mm/vmscan.c~mm-mglru-run-aging-when-one-type-is-drained
+++ a/mm/vmscan.c
@@ -4790,6 +4790,9 @@ static int scan_folios(unsigned long nr_
 		seq = lrugen->max_seq;
 
 	seq = lruvec_populated_min_seq(lruvec, type, sc->reclaim_idx + 1, seq);
+	if (seq < lrugen->min_seq[type])
+		return 0;
+
 	*scanned_seq = seq;
 	gen = lru_gen_from_seq(seq);
 	max_gen = lru_gen_from_seq(max_seq);
@@ -5176,7 +5179,8 @@ static bool should_abort_scan(struct lru
 }
 
 static long evict_folio_lists(unsigned long nr_to_scan[], struct lruvec *lruvec,
-			     struct scan_control *sc, int swappiness, unsigned long max_batch)
+			     struct scan_control *sc, int swappiness,
+			     unsigned long max_batch, bool *drained)
 {
 	int type;
 	unsigned long batch, scanned, total_scanned = 0;
@@ -5192,6 +5196,8 @@ static long evict_folio_lists(unsigned l
 		batch = min(nr_to_scan[type], max_batch);
 		scanned = evict_folios(batch, lruvec, sc, type, swappiness);
 
+		if (drained && !scanned)
+			*drained = true;
 		nr_to_scan[type] -= min(nr_to_scan[type], scanned);
 		total_scanned += scanned;
 	}
@@ -5207,9 +5213,15 @@ static long evict_folio_lists(unsigned l
 static bool try_to_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
 {
 	unsigned long nr[ANON_AND_FILE];
-	bool need_rotate = false, should_age = false;
+	bool need_rotate = false, should_age = false, retried = false;
 	int swappiness = get_swappiness(lruvec, sc);
 	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
+	/*
+	 * Avoid aging the lagging, unpreferred type at extreme swappiness;
+	 * rely on imbalanced aging once priority reaches AGING_PRIORITY
+	 */
+	bool allow_drained_age = sc->priority < DEF_PRIORITY &&
+		swappiness > MIN_SWAPPINESS + 1 && swappiness < MAX_SWAPPINESS;
 
 	/*
 	 * Proactive reclaim initiated by userspace for anonymous memory only.
@@ -5227,22 +5239,17 @@ static bool try_to_shrink_lruvec(struct
 	lru_gen_prepare_scan(lruvec, sc, memcg, swappiness, nr);
 
 	while (nr[LRU_GEN_ANON] > 0 || nr[LRU_GEN_FILE] > 0) {
+		bool drained = false, do_drained_age;
 		DEFINE_MAX_SEQ(lruvec);
+		unsigned long new_seq;
+		long scanned;
 
 		if (mem_cgroup_below_min(sc->target_mem_cgroup, memcg)) {
 			need_rotate = true;
 			break;
 		}
 
-		if (should_run_aging(lruvec, max_seq, sc, swappiness)) {
-			trace_mm_mglru_aging(lruvec, sc, swappiness);
-			if (try_to_inc_max_seq(lruvec, max_seq, swappiness, false))
-				need_rotate = true;
-			should_age = true;
-		}
-
-		if (!evict_folio_lists(nr, lruvec, sc, swappiness, MIN_LRU_BATCH))
-			break;
+		scanned = evict_folio_lists(nr, lruvec, sc, swappiness, MIN_LRU_BATCH, &drained);
 
 		if (should_abort_scan(lruvec, sc))
 			break;
@@ -5254,6 +5261,27 @@ static bool try_to_shrink_lruvec(struct
 		if (root_reclaim(sc) && should_age)
 			break;
 
+		/*
+		 * Allow drained aging only once per invocation and skip it if
+		 * max_seq advanced concurrently during eviction
+		 */
+		new_seq = READ_ONCE(lruvec->lrugen.max_seq);
+		do_drained_age = drained && allow_drained_age && max_seq == new_seq;
+		allow_drained_age &= !do_drained_age;
+		if (do_drained_age || should_run_aging(lruvec, new_seq, sc, swappiness)) {
+			trace_mm_mglru_aging(lruvec, sc, swappiness);
+			if (try_to_inc_max_seq(lruvec, new_seq, swappiness, false))
+				need_rotate = true;
+			should_age = true;
+		}
+
+		if (!scanned) {
+			/* Retry once if aging advanced max_seq */
+			if (retried || max_seq == READ_ONCE(lruvec->lrugen.max_seq))
+				break;
+			retried = true;
+		}
+
 		cond_resched();
 	}
 
@@ -5886,7 +5914,7 @@ static int run_eviction(struct lruvec *l
 		lru_gen_balance_scan(lruvec, swappiness,
 				     nr_to_reclaim - sc->nr_reclaimed, nr_to_scan);
 
-		if (!evict_folio_lists(nr_to_scan, lruvec, sc, swappiness, MAX_LRU_BATCH))
+		if (!evict_folio_lists(nr_to_scan, lruvec, sc, swappiness, MAX_LRU_BATCH, NULL))
 			return 0;
 
 		cond_resched();
_

Patches currently in -mm which might be from baohua@kernel.org are

mm-swap-update-stale-comments-in-get_swap_device.patch
tools-mm-thp_swap_allocator_test-also-print-swapin-counters.patch

