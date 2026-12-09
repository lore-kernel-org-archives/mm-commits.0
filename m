Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795014;
	b=hCn3J22BIhD7K2Ex3yQ0I0lI0QJAMhkFJOYKMWd6zX7fYvEgJQmFiQceGLnmugApUTY4
	 HETQ4OTjQzldLubIPLSURzVTodb3CNMpPiiJ+x5Al0SpwGmf6Thgk2lDNA6ejdYhzF6Ao
	 Dsmn+Y0faq+qfny5kHF0jNIaoA6JSfgP4azoVyL5veJtB6cxTzYKDsfXtJqYMEwOL9E/R
	 WgVSIhC284igxkt0WDQaFG1xBan29+lfldzvcSf3eB+AeO7K0Nd7yfQjHiNZwNom9Ugl+
	 yaCHaXl/KMNPyiSVjlDFXZiLADG+Y4uCCEPGi366kj6P4Fod3iV8aZ/VZGsKuOOhfNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795014;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=3zacg9VN37UP0XBSRDfXxARo5eWPOZL8KkIpp5GJcbI=;
	b=xKu/Fadperz8P0PHNL3M1+pi70KC0OGTnPPh5knYjH662qKhQ84zexpOjY74l9VWZ9Qe
	 c0+7qo9LqAkzy0fPNSMRiSBQMCb8PfF+O5tsC7HoHRMgSJWFXHrBQD8GqyVHYmaLZpyDn
	 NxpBGF8ZB40KoNP1S3nXoy+EiObrqA3sknjSXlOaELCe45i2/kDRtPdWI1ykkjpZyKcVr
	 z8WqKVTDlmN4QRat6eYjtHIiLteERZ8WoTkubVwz6cr1vypj6WjBZCwAnPnpuLfbilITl
	 L/tDwl81yHAHLG8HUdYXaKCpguw4zWBMolB2vnxTRU651V352rcDxVgHP7dq4HpOIDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EANcz41O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30EA606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EANcz41O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A8DC1F0092B;
	Wed,  9 Dec 2026 05:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795014;
	bh=3zacg9VN37UP0XBSRDfXxARo5eWPOZL8KkIpp5GJcbI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=EANcz41OUodjL5cbCRLh5+O313s0znZVcZ2Sxe2vz/ntNtNovBD3z4fxkGATm7qwo
	 c8fHn1lN4sZx7j4ZcLgv4YCQDHnqvAoRNC8Nqs0I3q8qPFWNc14gBfv6wRLe+NRtox
	 QTgBycUIYqAGwtKr7i495vzjRz/9n3NdYU9z//uk=
Date: Tue, 08 Dec 2026 21:43:34 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	vbabka@kernel.org,surenb@google.com,skhan@linuxfoundation.org,
	shakeel.butt@linux.dev,ryncsn@gmail.com,rppt@kernel.org,
	roman.gushchin@linux.dev,rdunlap@infradead.org,qi.zheng@linux.dev,
	muchun.song@linux.dev,mhocko@suse.com,ljs@kernel.org,liam@infradead.org,
	kasong@tencent.com,hannes@cmpxchg.org,david@kernel.org,corbet@lwn.net,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	balbirs@nvidia.com,axelrasmussen@google.com,tjmercier@google.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261028010611.3929937-3-tjmercier@google.com>
References: <20261028010611.3929937-3-tjmercier@google.com>
Subject: [merged mm-stable] mm-mglru-stop-rotating-offlined-memcgs-to-the-old-generation.patch removed from -mm tree
Message-Id: <20261209054334.6A8DC1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: stop rotating offlined memcgs to the old generation
has been removed from the -mm tree.  Its filename was
     mm-mglru-stop-rotating-offlined-memcgs-to-the-old-generation.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "T.J. Mercier" <tjmercier@google.com>
Subject: mm/mglru: stop rotating offlined memcgs to the old generation
Date: Tue, 27 Oct 2026 18:06:06 -0700

lru_gen_offline_memcg() moves an offlining memcg to the head of the old
generation of the memcg LRU (MEMCG_LRU_OLD), so that global reclaim
visits it first and evicts the folios it left behind.

Since commit f1cf8d2f36dc ("mm: memcontrol: eliminate the problem of
dying memory cgroup for LRU folios"), those folios are reparented to the
parent before lru_gen_offline_memcg() runs, and nothing can be added
back to the offlined memcg's lruvec afterwards. Putting an empty
offlined memcg at the head of the old generation no longer serves any
purpose and only delays reclaim from the memcgs that still have memory
due to additional shrink_many() iteration.

Remove lru_gen_offline_memcg(), so that an offlined memcg is rotated
like any other memcg below the reclaimable size threshold until
lru_gen_release_memcg() takes it off the memcg LRU. MEMCG_LRU_OLD has no
other user, so remove the op and update the memcg LRU comment as well.

Link: https://patch.msgid.link/20261028010611.3929937-3-tjmercier@google.com
Signed-off-by: T.J. Mercier <tjmercier@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Kairui Song <kasong@tencent.com>
Acked-by: Balbir Singh <balbirs@nvidia.com>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Kairui Song <ryncsn@gmail.com>

 Documentation/mm/multigen_lru.rst |    4 +---
 include/linux/mmzone.h            |   14 +++-----------
 mm/memcontrol.c                   |    1 -
 mm/vmscan.c                       |   20 +-------------------
 4 files changed, 5 insertions(+), 34 deletions(-)

--- a/Documentation/mm/multigen_lru.rst~mm-mglru-stop-rotating-offlined-memcgs-to-the-old-generation
+++ a/Documentation/mm/multigen_lru.rst
@@ -234,9 +234,7 @@ the active/inactive LRU (of folios):
 1. It has the young and the old (generations), i.e., the counterparts
    to the active and the inactive;
 2. The increment of ``max_seq`` triggers promotion, i.e., the
-   counterpart to activation;
-3. Other events trigger similar operations, e.g., offlining an memcg
-   triggers demotion, i.e., the counterpart to deactivation.
+   counterpart to activation.
 
 In terms of global reclaim, it has two distinct features:
 
--- a/include/linux/mmzone.h~mm-mglru-stop-rotating-offlined-memcgs-to-the-old-generation
+++ a/include/linux/mmzone.h
@@ -626,12 +626,10 @@ struct lru_gen_mm_walk {
  * per-node memcg generation counter, whose reminder (mod MEMCG_NR_GENS) indexes
  * the old generation, is incremented when all its bins become empty.
  *
- * There are three operations:
+ * There are two operations:
  * 1. MEMCG_LRU_TAIL, which moves a memcg to the tail of a random bin in its
  *    current generation (old or young) and updates its "seg" to "tail";
- * 2. MEMCG_LRU_OLD, which moves a memcg to the head of a random bin in the old
- *    generation, updates its "gen" to "old" and resets its "seg" to "default";
- * 3. MEMCG_LRU_YOUNG, which moves a memcg to the tail of a random bin in the
+ * 2. MEMCG_LRU_YOUNG, which moves a memcg to the tail of a random bin in the
  *    young generation, updates its "gen" to "young" and resets its "seg" to
  *    "default".
  *
@@ -643,8 +641,7 @@ struct lru_gen_mm_walk {
  * 3. The second attempt to reclaim a memcg below reclaimable size threshold,
  *    which triggers MEMCG_LRU_YOUNG;
  * 4. Attempting to reclaim a memcg below min, which triggers MEMCG_LRU_YOUNG;
- * 5. Finishing the aging on the eviction path, which triggers MEMCG_LRU_YOUNG;
- * 6. Offlining a memcg, which triggers MEMCG_LRU_OLD.
+ * 5. Finishing the aging on the eviction path, which triggers MEMCG_LRU_YOUNG.
  *
  * Notes:
  * 1. Memcg LRU only applies to global reclaim, and the round-robin incrementing
@@ -675,7 +672,6 @@ bool lru_gen_look_around(struct page_vma
 void lru_gen_init_memcg(struct mem_cgroup *memcg);
 void lru_gen_exit_memcg(struct mem_cgroup *memcg);
 void lru_gen_online_memcg(struct mem_cgroup *memcg);
-void lru_gen_offline_memcg(struct mem_cgroup *memcg);
 void lru_gen_release_memcg(struct mem_cgroup *memcg);
 void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid);
 bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid);
@@ -709,10 +705,6 @@ static inline void lru_gen_online_memcg(
 {
 }
 
-static inline void lru_gen_offline_memcg(struct mem_cgroup *memcg)
-{
-}
-
 static inline void lru_gen_release_memcg(struct mem_cgroup *memcg)
 {
 }
--- a/mm/memcontrol.c~mm-mglru-stop-rotating-offlined-memcgs-to-the-old-generation
+++ a/mm/memcontrol.c
@@ -4511,7 +4511,6 @@ static void mem_cgroup_css_offline(struc
 	memcg_reparent_objcgs(memcg);
 	reparent_shrinker_deferred(memcg);
 	wb_memcg_offline(memcg);
-	lru_gen_offline_memcg(memcg);
 
 	drain_all_stock(memcg);
 
--- a/mm/vmscan.c~mm-mglru-stop-rotating-offlined-memcgs-to-the-old-generation
+++ a/mm/vmscan.c
@@ -4519,7 +4519,6 @@ bool lru_gen_look_around(struct page_vma
 enum {
 	MEMCG_LRU_NOP,
 	MEMCG_LRU_TAIL,
-	MEMCG_LRU_OLD,
 	MEMCG_LRU_YOUNG,
 };
 
@@ -4541,8 +4540,6 @@ static void lru_gen_rotate_memcg(struct
 	/* see the comment on MEMCG_NR_GENS */
 	if (op == MEMCG_LRU_TAIL)
 		seg = MEMCG_LRU_TAIL;
-	else if (op == MEMCG_LRU_OLD)
-		new = get_memcg_gen(pgdat->memcg_lru.seq);
 	else if (op == MEMCG_LRU_YOUNG)
 		new = get_memcg_gen(pgdat->memcg_lru.seq + 1);
 	else
@@ -4552,11 +4549,7 @@ static void lru_gen_rotate_memcg(struct
 	WRITE_ONCE(lruvec->lrugen.gen, new);
 
 	hlist_nulls_del_rcu(&lruvec->lrugen.list);
-
-	if (op == MEMCG_LRU_OLD)
-		hlist_nulls_add_head_rcu(&lruvec->lrugen.list, &pgdat->memcg_lru.fifo[new][bin]);
-	else
-		hlist_nulls_add_tail_rcu(&lruvec->lrugen.list, &pgdat->memcg_lru.fifo[new][bin]);
+	hlist_nulls_add_tail_rcu(&lruvec->lrugen.list, &pgdat->memcg_lru.fifo[new][bin]);
 
 	pgdat->memcg_lru.nr_memcgs[old]--;
 	pgdat->memcg_lru.nr_memcgs[new]++;
@@ -4594,17 +4587,6 @@ void lru_gen_online_memcg(struct mem_cgr
 	}
 }
 
-void lru_gen_offline_memcg(struct mem_cgroup *memcg)
-{
-	int nid;
-
-	for_each_node(nid) {
-		struct lruvec *lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
-
-		lru_gen_rotate_memcg(lruvec, MEMCG_LRU_OLD);
-	}
-}
-
 void lru_gen_release_memcg(struct mem_cgroup *memcg)
 {
 	int gen;
_

Patches currently in -mm which might be from tjmercier@google.com are

mm-workingset-compare-shadow-nodes-node-wide-without-kmem-accounting.patch

