Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381398;
	b=d3GVu57RSgK2G1OMnNWV2JbNEiNogQYS4+gvk00hiD9Y62w8P8OuMHMI8ZAK3ERb9Fl9
	 nh2S01z8EwHP5yxlIsQs+MV2ij7pF2uRnfvzXWKwA7W6WHcpKY5Ci9bd26pv78vuzxFOp
	 uo9FLlfQBH0+t7z+qzFO34+Vh80MiItUSlE0J7StLPA5z873jzkws1hY5HKrvErHpMWff
	 9Xcczb9u5MFwVu/ZbLaNVPLuxnmAgNst/7ajJKFNukGPG8j571rIvGFymii7945Dqlw2S
	 E53lOridoCoLK3iFy/c4fI+YFAKq5T+0tdbNnbVokcXXPVsnJThxSkhzJwzqS9h4HRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381398;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Ics+vgY0gFJfInkgmGXXj9to3yrJ9VdpP04bE9cyw1Q=;
	b=hRAzB9I3OQH07Ugsi9pqqQgKqqL74EMBgwZQ2ySwz1w+nIN5hlyrSzH8Ro24aT1Tcs0o
	 eyf2CIVhC9lvTGKH3lWqTGv1sSrmFt1gCq7DaD61NVoMJG//kgNwgr64g3juCcX/tGK5Y
	 Bwjx+TEqEsQPvlU1Le8LgTVkz8YTaA/Z/U3hDs4/+y7H/eM4mQMTetq254TVSR0NyObTY
	 V2s4p6tidZtD7pvq6OjTSuHporyzpL/2A1Rl1ArKtdieKv7H6hLIsgKue+LVnGR8VeuNq
	 VG+6XywrlnXzHFOzz+eOljBfe9g0GqWHeFEDXrD6AprPj9wwO3LLgVYBuXJQQQ9fZhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lzja7TUk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D575A606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lzja7TUk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C8E51F00936;
	Wed, 16 Dec 2026 00:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381398;
	bh=Ics+vgY0gFJfInkgmGXXj9to3yrJ9VdpP04bE9cyw1Q=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=lzja7TUksn7ioc5CvteeNEEZhd71M2jbD8MjRmHxNvSJmYLsHJBa0L6gRLuZSkzQF
	 HTLQvFWgcXJ99yQJ0lfBaL6JWDi+ShZadJpbYjVSgcwysD6qyf9kkNCFG7ZBZhnHyx
	 tJIp/lc55XwI0IorQ7z3usN0mO9wF3nOQc+tLsa0=
Date: Tue, 15 Dec 2026 16:36:38 -0800
To: mm-commits@vger.kernel.org,zhuhui@kylinos.cn,zhangbo0325@gmail.com,
	yuanchu@google.com,weixugc@google.com,wangzicheng@honor.com,
	surenb@google.com,sidchintamaneni@gmail.com,shakeel.butt@linux.dev,
	rppt@kernel.org,ridong.chen@linux.dev,qi.zheng@linux.dev,mhocko@kernel.org,
	lyugaofei@xiaomi.com,liuxiang.277@bytedance.com,lianux.mm@gmail.com,
	liam@infradead.org,kunwu.chan@gmail.com,kasong@tencent.com,hui.zhu@linux.dev,
	hannes@cmpxchg.org,chentao@kylinos.cn,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	zhangbo56@xiaomi.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261114200803.23129-17-baohua@kernel.org>
References: <20261114200803.23129-17-baohua@kernel.org>
Subject: [merged mm-stable] mm-mglru-avoid-scan-anon-while-swapcache-is-low-for-gfp_noio-allocation.patch removed from -mm tree
Message-Id: <20261216003638.9C8E51F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: avoid scan anon while swapcache is low for GFP_NOIO allocation
has been removed from the -mm tree.  Its filename was
     mm-mglru-avoid-scan-anon-while-swapcache-is-low-for-gfp_noio-allocation.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Bo Zhang <zhangbo56@xiaomi.com>
Subject: mm/mglru: avoid scan anon while swapcache is low for GFP_NOIO allocation
Date: Sun, 15 Nov 2026 04:08:03 +0800

With GFP_NOIO, we cannot reclaim anon folios unless they are in the swap
cache.  CLRU skips anon reclaim when the swap cache is very low by commit
74d9aa0d8e98 ("mm: vmscan: avoid anon scanning for GFP_NOIO with low
swapcache").  Apply the same logic to MGLRU.

The new scan-budget-based mechanism makes this straightforward to
implement.  Thanks also to Xiang Liu, who previously attempted to fix this
before we had the scan-budget-based model [1].

One thing worth noting is that, for GFP_NOIO allocations, the lruvec size
accounted for by lruvec_evictable_size() may be underestimated during
lru_gen_age_node(), even though we count all zones for the min_ttl check.

As explained in the commit message, the proper solution is to decouple the
size check from min_ttl handling.  We leave that improvement to a separate
patch series.

Link: https://patch.msgid.link/20261114200803.23129-17-baohua@kernel.org
Link: https://lore.kernel.org/linux-mm/179248830836.1744016.8424217811286616919.noio-mglru-rfc-v2@bytedance.com/ [1]
Signed-off-by: Bo Zhang <zhangbo56@xiaomi.com>
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Co-developed-by: Barry Song (Xiaomi) <baohua@kernel.org>
Reviewed-by: Kunwu Chan <chentao@kylinos.cn>
Cc: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: <hui.zhu@linux.dev>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kunwu Chan <kunwu.chan@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: wang lian <lianux.mm@gmail.com>
Cc: <lyugaofei@xiaomi.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Ridong Chen <ridong.chen@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: wangzicheng <wangzicheng@honor.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Hui Zhu <zhuhui@kylinos.cn>
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Bo Zhang <zhangbo0325@gmail.com>

 mm/vmscan.c |   27 ++++++++++-----------------
 1 file changed, 10 insertions(+), 17 deletions(-)

--- a/mm/vmscan.c~mm-mglru-avoid-scan-anon-while-swapcache-is-low-for-gfp_noio-allocation
+++ a/mm/vmscan.c
@@ -272,13 +272,6 @@ static inline bool reclaimable_anon_is_l
 	if (!sc || (sc->gfp_mask & __GFP_IO))
 		return false;
 
-	/*
-	 * FIXME: MGLRU doesn't fully respect can_reclaim_anon_pages() for the
-	 * scanning type, so only apply this to the traditional LRU for now.
-	 */
-	if (lru_gen_enabled())
-		return false;
-
 	if (memcg) {
 		struct lruvec *lruvec = mem_cgroup_lruvec(memcg, pgdat);
 
@@ -4214,6 +4207,8 @@ static void lruvec_evictable_size(struct
 	int type;
 	unsigned long seq;
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
+	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
+	int nid = lruvec_pgdat(lruvec)->node_id;
 	DEFINE_MAX_SEQ(lruvec);
 	DEFINE_MIN_SEQ(lruvec);
 
@@ -4221,6 +4216,8 @@ static void lruvec_evictable_size(struct
 	nr[LRU_GEN_FILE] = 0;
 
 	for_each_evictable_type(type, swappiness) {
+		if (type == LRU_GEN_ANON && !can_reclaim_anon_pages(memcg, nid, sc))
+			continue;
 		for (seq = min_seq[type]; seq <= max_seq; seq++)
 			nr[type] += lruvec_gen_size(lrugen, type, seq, max_zone);
 	}
@@ -4908,23 +4905,19 @@ static void lru_gen_balance_scan(struct
 {
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
 	u64 refault_rate[ANON_AND_FILE], anon_factor, file_factor;
-	u64 anon_scan, file_scan, total;
+	u64 anon_scan, file_scan;
 	u64 anon_weight, file_weight;
 	int size_bias;
 
-	total = nr[LRU_GEN_ANON] + nr[LRU_GEN_FILE];
-	if (!total)
-		return;
-
-	if (swappiness <= MIN_SWAPPINESS) {
+	if (swappiness <= MIN_SWAPPINESS)
 		nr[LRU_GEN_ANON] = 0;
-		nr[LRU_GEN_FILE] = min_t(u64, total_scan, nr[LRU_GEN_FILE]);
-		return;
-	}
 
-	if (swappiness == SWAPPINESS_ANON_ONLY) {
+	if (swappiness == SWAPPINESS_ANON_ONLY)
 		nr[LRU_GEN_FILE] = 0;
+
+	if (!nr[LRU_GEN_ANON] || !nr[LRU_GEN_FILE]) {
 		nr[LRU_GEN_ANON] = min_t(u64, total_scan, nr[LRU_GEN_ANON]);
+		nr[LRU_GEN_FILE] = min_t(u64, total_scan, nr[LRU_GEN_FILE]);
 		return;
 	}
 
_

Patches currently in -mm which might be from zhangbo56@xiaomi.com are


