Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795013;
	b=hy/T1/OfwDX98ac5AtxXvQ5SBnVvbJG9qUCAtX38487+Rb8IvgmEh24WlohiyXtORoZn
	 hvmOiYSvvqk5yKGUrxv7CRWtq5lE2FmxUcoNQVwSZNzFEa95pbTQ+WDyU2PBMAnJkbwxK
	 g27RZ5TvqdpO4ixOuZaryXCFZoMqXUuYG4Hm5ys1X2WBu6mMWhnmdY1oNsosh6zFs0dIe
	 WzvXZMs4YJehmBtBiVEQZaDyHr7vTX7PD28PqIagzUZtqXfb0RwCtJ00OxAthYXg9TXQn
	 MYMX2ncRu9ShixcdgTTmX7idrSRJnH+WId6PrYvLuOSDKG0+MwYrBtLzzNqczohIukA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795013;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=KJ7d6fadJcgmVwy7kwT5aJ5IBO+EKTquCUD0/cS4cMo=;
	b=cQ5hG9K+S0uUgokYBB6WiVoQtsSmA0CHBoSAxtsRy7V3OLsN9pmYl/AeoO+wwcU6PGDF
	 TviSbJ7lQMvrdOb1Slq+LbhMUS6b1nr7SEC/31UR991HeNQY9KjQ+VsuU83WQSNF0yNC1
	 JCnSsCckrsPfAD6P2HzbLcnqmOVRES9uh/jpi+U3bpAwYgjLHzwguBoIfgd2K2pUjyqHR
	 pmA6fa94Hp9dPxwiF04w/zm3xA7IzMQaOWmp9dnAgxO1QsWEt+u2rvWF6wu94GECz7ySw
	 xZVE53GvLOQSqUpXHGdjV8enMsrsDetpVUbHoroNuFnJYF/yTy48VsMZorcwYf5xbpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NQZTtAAz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A39606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NQZTtAAz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45AB91F0092B;
	Wed,  9 Dec 2026 05:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795013;
	bh=KJ7d6fadJcgmVwy7kwT5aJ5IBO+EKTquCUD0/cS4cMo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=NQZTtAAz2kqY5HMzsBQJIt1UuAmQ4cAa5ic+lVt/8u2iAnNYOiElz/8YdwJhU0uIP
	 ZHJlfBGJVn13fl/n5Lx+Bvlhv0jhr+8fzy0QLVTnYUfYMoMi5JiR9RywDbwMegLFI0
	 Q3R3Bc7qPmRtrSpG+q5nTevLniNhgbM3zljJjfXQ=
Date: Tue, 08 Dec 2026 21:43:32 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	vbabka@kernel.org,surenb@google.com,shakeel.butt@linux.dev,ryncsn@gmail.com,
	rppt@kernel.org,roman.gushchin@linux.dev,qi.zheng@linux.dev,
	muchun.song@linux.dev,mhocko@suse.com,ljs@kernel.org,liam@infradead.org,
	kasong@tencent.com,hannes@cmpxchg.org,david@kernel.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,balbirs@nvidia.com,
	axelrasmussen@google.com,tjmercier@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261028010611.3929937-2-tjmercier@google.com>
References: <20261028010611.3929937-2-tjmercier@google.com>
Subject: [merged mm-stable] mm-vmscan-remove-redundant-mem_cgroup_online-checks.patch removed from -mm tree
Message-Id: <20261209054333.45AB91F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vmscan: remove redundant !mem_cgroup_online() checks
has been removed from the -mm tree.  Its filename was
     mm-vmscan-remove-redundant-mem_cgroup_online-checks.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "T.J. Mercier" <tjmercier@google.com>
Subject: mm/vmscan: remove redundant !mem_cgroup_online() checks
Date: Tue, 27 Oct 2026 18:06:05 -0700

Patch series "mm/vmscan: remove obsolete offlined memcg reclaim handling".

Since commit f1cf8d2f36dc ("mm: memcontrol: eliminate the problem of
dying memory cgroup for LRU folios") and commit 0e0ac326c511 ("memcg:
move LRU size accounting on reparenting instead of copying it"), LRU
folios and their size accounting are reparented to the parent memcg
before a memcg is offlined, leaving the offlined memcg's lruvec
permanently empty.

This series removes the remaining reclaim special-casing for offlined
memcgs that assumed they could still hold LRU folios:
    1. Remove redundant !mem_cgroup_online() checks in vmscan.c
    2. Stop rotating offlined memcgs to the head of the old generation
       (MEMCG_LRU_OLD) in MGLRU.


This patch (of 2):

Since commit f1cf8d2f36dc ("mm: memcontrol: eliminate the problem of
dying memory cgroup for LRU folios") and commit 0e0ac326c511 ("memcg:
move LRU size accounting on reparenting instead of copying it"),
mem_cgroup_css_offline() reparents all LRU folios to the parent memcg
and zeroes the child's lrugen->nr_pages and lru_zone_size before the
memcg is offlined. Nothing can repopulate the offlined memcg's lruvec
afterwards. A folio that is off the LRU during reparenting looks up its
lruvec through its objcg, which now points to the parent so it is put
back on the parent's LRU.

As a result, lruvec_lru_size() and lruvec_evictable_size() are always 0
when !mem_cgroup_online(memcg) is true, making the offlined memcg special
cases in get_scan_count(), lruvec_is_sizable(), and shrink_one() dead
code. Remove them.

With the get_nr_to_scan() special case removed, an offlined memcg that
still has stale effective protection now has
apply_proportional_protection() applied like get_scan_count() does, so
the MGLRU and traditional LRU behavior is now the same.

Link: https://lore.kernel.org/20261028010611.3929937-1-tjmercier@google.com
Link: https://patch.msgid.link/20261028010611.3929937-2-tjmercier@google.com
Signed-off-by: T.J. Mercier <tjmercier@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Kairui Song <kasong@tencent.com>
Acked-by: Balbir Singh <balbirs@nvidia.com>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Kairui Song <ryncsn@gmail.com>

 include/linux/mmzone.h |    8 ++++----
 mm/vmscan.c            |   28 +++++-----------------------
 2 files changed, 9 insertions(+), 27 deletions(-)

--- a/include/linux/mmzone.h~mm-vmscan-remove-redundant-mem_cgroup_online-checks
+++ a/include/linux/mmzone.h
@@ -638,10 +638,10 @@ struct lru_gen_mm_walk {
  * The events that trigger the above operations are:
  * 1. The first attempt to reclaim a memcg below low, which triggers
  *    MEMCG_LRU_TAIL;
- * 2. The first attempt to reclaim a memcg offlined or below reclaimable size
- *    threshold, which triggers MEMCG_LRU_TAIL;
- * 3. The second attempt to reclaim a memcg offlined or below reclaimable size
- *    threshold, which triggers MEMCG_LRU_YOUNG;
+ * 2. The first attempt to reclaim a memcg below reclaimable size threshold,
+ *    which triggers MEMCG_LRU_TAIL;
+ * 3. The second attempt to reclaim a memcg below reclaimable size threshold,
+ *    which triggers MEMCG_LRU_YOUNG;
  * 4. Attempting to reclaim a memcg below min, which triggers MEMCG_LRU_YOUNG;
  * 5. Finishing the aging on the eviction path, which triggers MEMCG_LRU_YOUNG;
  * 6. Offlining a memcg, which triggers MEMCG_LRU_OLD.
--- a/mm/vmscan.c~mm-vmscan-remove-redundant-mem_cgroup_online-checks
+++ a/mm/vmscan.c
@@ -2755,13 +2755,6 @@ out:
 		scan = apply_proportional_protection(memcg, sc, lruvec_size);
 		scan >>= sc->priority;
 
-		/*
-		 * If the cgroup's already been deleted, make sure to
-		 * scrape out the remaining cache.
-		 */
-		if (!scan && !mem_cgroup_online(memcg))
-			scan = min(lruvec_size, SWAP_CLUSTER_MAX);
-
 		switch (scan_balance) {
 		case SCAN_EQUAL:
 			/* Scan lists relative to size */
@@ -2770,14 +2763,8 @@ out:
 			/*
 			 * Scan types proportional to swappiness and
 			 * their relative recent reclaim efficiency.
-			 * Make sure we don't miss the last page on
-			 * the offlined memory cgroups because of a
-			 * round-off error.
 			 */
-			scan = mem_cgroup_online(memcg) ?
-			       div64_u64(scan * fraction[file], denominator) :
-			       DIV64_U64_ROUND_UP(scan * fraction[file],
-						  denominator);
+			scan = div64_u64(scan * fraction[file], denominator);
 			break;
 		case SCAN_FILE:
 		case SCAN_ANON:
@@ -4336,12 +4323,11 @@ static bool lruvec_is_sizable(struct lru
 {
 	unsigned long total;
 	int swappiness = get_swappiness(lruvec, sc);
-	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
 
 	total = lruvec_evictable_size(lruvec, swappiness);
 
 	/* whether the size is big enough to be helpful */
-	return mem_cgroup_online(memcg) ? (total >> sc->priority) : total;
+	return total >> sc->priority;
 }
 
 static bool lruvec_is_reclaimable(struct lruvec *lruvec, struct scan_control *sc,
@@ -5186,10 +5172,6 @@ static long get_nr_to_scan(struct lruvec
 
 	evictable = lruvec_evictable_size(lruvec, swappiness);
 
-	/* try to scrape all its memory if this memcg was deleted */
-	if (!mem_cgroup_online(memcg))
-		return evictable;
-
 	nr_to_scan = apply_proportional_protection(memcg, sc, evictable);
 	nr_to_scan >>= sc->priority;
 
@@ -5312,13 +5294,13 @@ static int shrink_one(struct lruvec *lru
 
 	flush_reclaim_state(sc);
 
-	if (need_rotate && mem_cgroup_online(memcg))
+	if (need_rotate)
 		return MEMCG_LRU_YOUNG;
 
-	if (!need_rotate && lruvec_is_sizable(lruvec, sc))
+	if (lruvec_is_sizable(lruvec, sc))
 		return 0;
 
-	/* one retry if offlined or too small */
+	/* one retry if too small */
 	return READ_ONCE(lruvec->lrugen.seg) != MEMCG_LRU_TAIL ?
 	       MEMCG_LRU_TAIL : MEMCG_LRU_YOUNG;
 }
_

Patches currently in -mm which might be from tjmercier@google.com are

mm-workingset-compare-shadow-nodes-node-wide-without-kmem-accounting.patch

