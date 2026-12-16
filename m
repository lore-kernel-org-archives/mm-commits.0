Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381546;
	b=mbGBq4ujkaIiqZKOGcSb+jakjtiSUbSnIwH0SbtaA7JGEy69x9eyNTbk3BuA1tL8ObVw
	 e19/0fiK53Z94ajWQL+52TDvom6tEMu1cPTTeuSClt23UE67oqx9/qbUbpBiQqRvR/Iec
	 gO+EDWqjOtmLn28ACbXyS93SlBp3IkOpq+ULGq4gAi99jQ+NyVf2+7XVYDtbfMF5CRhz1
	 e+S+K5GkZOSp9Bh+DRuJ+skPgq10J75I6hznAnExVW/o2p5aU23V4ie+ewRiUPuNEDEa8
	 hbpwnS3A09pEpG6lBA0JMDJ3I+My4cwhtkLSm4jfe44GIG8U0MeJQ7oIvG3iuN/Xpyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381546;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=1DmJ8eAMRlTHWNNCNYGCzQbMBpw5PvQLMcT+xMYVFIc=;
	b=l12XtMNAiMypJebGr0Y06R+6I7Pz/ygCkBIg0d12HrQa+153UikPnEwc/RfGMMQ0XJM+
	 oO/JRBTVWjOY1zE8ojL7LbxxF3fyGE61iXQUGF2a05sFrUhEJ1wTHnsL859iTU6PTVv//
	 kHU9uIyR/oVoX8Z+TqiV0vU9OJovD0yg7AuMgwuD4x+TzWgNW5aIqLclWwmC2YoLdbdSf
	 yRv+/qvw39ytj8x/DyIM3QJJ+gNVVellfqJVtlJ1mfZheK0PwCH8ouS1FWC+Oak9WHlDO
	 HLmcYJS59V2nYu2v45l964bWS8L5ezDYrFVjg3JkIrZiN0lD7jJ7tWpZbF/KPiIH7Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dQ34Bp2l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6883606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dQ34Bp2l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 945D81F00936;
	Wed, 16 Dec 2026 00:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381546;
	bh=1DmJ8eAMRlTHWNNCNYGCzQbMBpw5PvQLMcT+xMYVFIc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=dQ34Bp2l/XisTxyJRI9rFzfg/5zmE26FDe+SmD+XOl2on1HrNsNBh3MKmpx5wNLDE
	 Y34fLQMNw7FGR0ORuWmPncKVuCyM2wDB47rXDXYyd/PlkDJsrAl1mSg8nRlDJqCL34
	 vUkdDGOJe8a/mMg7nveLtJeKjFvziHu9tZEbtZOU=
Date: Tue, 15 Dec 2026 16:39:06 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	vbabka@kernel.org,surenb@google.com,shakeel.butt@linux.dev,rppt@kernel.org,
	ridong.chen@linux.dev,qi.zheng@linux.dev,paulmck@kernel.org,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,kasong@tencent.com,hannes@cmpxchg.org,
	david@kernel.org,baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,
	baohua@kernel.org,axelrasmussen@google.com,max.kellermann@ionos.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123135200.4086519-4-max.kellermann@ionos.com>
References: <20261123135200.4086519-4-max.kellermann@ionos.com>
Subject: [merged mm-stable] mm-mglru-cache-the-last-memcg-node-make-tail-insertion-constant-time.patch removed from -mm tree
Message-Id: <20261216003906.945D81F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: cache the last memcg node, make tail insertion constant time
has been removed from the -mm tree.  Its filename was
     mm-mglru-cache-the-last-memcg-node-make-tail-insertion-constant-time.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Max Kellermann <max.kellermann@ionos.com>
Subject: mm/mglru: cache the last memcg node, make tail insertion constant time
Date: Mon, 23 Nov 2026 14:51:58 +0100

Rotating or onlining a memcg currently uses hlist_nulls_add_tail_rcu()
which walks the destination bin to find its tail while holding
`memcg_lru.lock` with interrupts disabled.  With thousands of cgroups,
this takes a long time and causes severe lock contention.

Cache a pointer to each bin's last node, making tail insertion O(1).  This
requires remembering the bin number (but the new struct field occupies a
hole, so it does not grow).

In a micro benchmark that creates 1500 cgroups and repeatedly writes
`1024M swappiness=0` to `memory.reclaim` in 8 threads, the request rate
increases by a factor of 9.5 and the average duration of each write
request is reduced by 89%.

All writes return EAGAIN in both runs; the benchmark measures the cost of
reclaim attempts that cannot meet their requested target, not reclaimed
throughput.

Link: https://patch.msgid.link/20261123135200.4086519-4-max.kellermann@ionos.com
Fixes: e4dde56cd208 ("mm: multi-gen LRU: per-node lru_gen_folio lists")
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Kairui Song <kasong@tencent.com>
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
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Ridong Chen <ridong.chen@linux.dev>

 include/linux/mmzone.h |    4 ++++
 mm/vmscan.c            |   26 ++++++++++++++++++++++++--
 2 files changed, 28 insertions(+), 2 deletions(-)

--- a/include/linux/mmzone.h~mm-mglru-cache-the-last-memcg-node-make-tail-insertion-constant-time
+++ a/include/linux/mmzone.h
@@ -624,6 +624,8 @@ struct lru_gen_folio {
 	u8 gen;
 	/* the list segment this lru_gen_folio belongs to */
 	u8 seg;
+	/* the memcg bin, protected by memcg_lru.lock */
+	u8 bin;
 	/* per-node lru_gen_folio list for global reclaim */
 	struct hlist_nulls_node list;
 };
@@ -717,6 +719,8 @@ struct lru_gen_memcg {
 	unsigned long nr_memcgs[MEMCG_NR_GENS];
 	/* per-node lru_gen_folio list for global reclaim */
 	struct hlist_nulls_head	fifo[MEMCG_NR_GENS][MEMCG_NR_BINS];
+	/* last entry in each bin, or NULL if empty */
+	struct hlist_nulls_node *tail[MEMCG_NR_GENS][MEMCG_NR_BINS];
 	/* protects the above */
 	spinlock_t lock;
 };
--- a/mm/vmscan.c~mm-mglru-cache-the-last-memcg-node-make-tail-insertion-constant-time
+++ a/mm/vmscan.c
@@ -4717,18 +4717,38 @@ static void lru_gen_add_memcg(struct lru
 			      int gen, int bin)
 {
 	struct hlist_nulls_head *head = &memcg_lru->fifo[gen][bin];
+	struct hlist_nulls_node *last = memcg_lru->tail[gen][bin];
 
 	lockdep_assert_held(&memcg_lru->lock);
 
-	hlist_nulls_add_tail_rcu(&lrugen->list, head);
+	VM_WARN_ON_ONCE((!last) != hlist_nulls_empty(head));
+
+	lrugen->bin = bin;
+
+	if (!last)
+		hlist_nulls_add_head_rcu(&lrugen->list, head);
+	else
+		hlist_nulls_add_behind_last_rcu(&lrugen->list, last);
+
+	memcg_lru->tail[gen][bin] = &lrugen->list;
 }
 
 static void lru_gen_del_memcg(struct lru_gen_memcg *memcg_lru,
 			      struct lru_gen_folio *lrugen,
 			      int gen)
 {
+	const int bin = lrugen->bin;
+	struct hlist_nulls_head *head = &memcg_lru->fifo[gen][bin];
+
 	lockdep_assert_held(&memcg_lru->lock);
 
+	/* pprev points to head->first for the only entry, otherwise prev->next. */
+	if (memcg_lru->tail[gen][bin] == &lrugen->list)
+		memcg_lru->tail[gen][bin] = lrugen->list.pprev == &head->first
+			? NULL
+			: container_of(lrugen->list.pprev, struct hlist_nulls_node, next);
+
+	/* Keep next intact for readers that still hold this entry. */
 	hlist_nulls_del_init_rcu(&lrugen->list);
 }
 
@@ -6401,8 +6421,10 @@ void lru_gen_init_pgdat(struct pglist_da
 	spin_lock_init(&pgdat->memcg_lru.lock);
 
 	for (i = 0; i < MEMCG_NR_GENS; i++) {
-		for (j = 0; j < MEMCG_NR_BINS; j++)
+		for (j = 0; j < MEMCG_NR_BINS; j++) {
 			INIT_HLIST_NULLS_HEAD(&pgdat->memcg_lru.fifo[i][j], i);
+			pgdat->memcg_lru.tail[i][j] = NULL;
+		}
 	}
 }
 
_

Patches currently in -mm which might be from max.kellermann@ionos.com are


