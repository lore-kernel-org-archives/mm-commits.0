Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381427;
	b=VYVNQjr6x5mvhs3O0xNiGLgvd9VLoeVXyjSVcaYe8johVLQ6B6FNdcAa82ClKu4TdLpr
	 R4U2tCh23zbEf4SAH6d5+NyuXkrNVLVpo8lgByXLpVJSujYs0sXOjeUhyJEc8MNN/tbzH
	 3/pZ1Emd4kGWQvXDq1Nz7TpZen4fz1Qkib21MTmFBdwhzr/d1kkJ9DKeovPeSfgsWag2r
	 igmXSu7wC22yOAOttQGfLNWsLKQp1PJ1qNhsbSoSmNdZKE93cqyJqOhf2rA4L/ADNl6nN
	 JO61mje8UfpvSeP/4sDvNe1jslL68GEgBtreD3dxWPFGYbefi4m590pTH738rjJkzTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381427;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=PZIqnGx60pkPU3oINQeOMmUW8nSPc7Iei5FirmsQx1s=;
	b=Hvq+FBeKUy3SjrNwDoSfSZcevYRF7sND6GXNNs86MqA5lEhdBSxlCr+8QaCGhzF5tnlN
	 a+Zep3lvdT5cZwccwg+RMPDGN2f/bWLrp0KTgezh+0sr9MoCazdg42SXnDSgIhtG6dtU3
	 J/lrdvSgTGyz1joz0sz/n6CoZIRVDsfIMZLhVJ2cwSHzs1jGQD4JdZIY/eCkk0G0tAMhs
	 GVcMtrQNg2dvqZqNVYcB4hyFyJRyJfqIJWM25d+Cm1Ia5S+YNKHeNGJgFi7XW5wykeojX
	 OOPvtIWSaFQzkV9PbnKKeV8BwIRQk1Z+W4RwLFL1AvqPeyGiZVVGrT36eVBVcGcModQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gsVLejQe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6342606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gsVLejQe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 833ED1F00936;
	Wed, 16 Dec 2026 00:37:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381427;
	bh=PZIqnGx60pkPU3oINQeOMmUW8nSPc7Iei5FirmsQx1s=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=gsVLejQe3B7azaHbaLF15CRIYpjGHwwZMqDmM6lfIrzxsNyZMgGU/XEqu94TQfTkj
	 YizFbiSRdtvPDgbKgRhPyr4ELCy/xXhUOzNcXtUo5+B+xEJFzwb5cB029ZkOuiGqGT
	 GQWhqRUJXB0OOg2ddLVro3rRWhE53UqVFVX5doag=
Date: Tue, 15 Dec 2026 16:37:07 -0800
To: mm-commits@vger.kernel.org,yuzhao@google.com,yuanchu@google.com,
	weixugc@google.com,vbabka@kernel.org,shakeel.butt@linux.dev,ryncsn@gmail.com,
	rppt@kernel.org,qi.zheng@linux.dev,mhocko@suse.com,liam@infradead.org,
	kasong@tencent.com,hannes@cmpxchg.org,david@kernel.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	chenridong@xiaomi.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261127031110.1034854-2-ridong.chen@linux.dev>
References: <20261127031110.1034854-2-ridong.chen@linux.dev>
Subject: [merged mm-stable] mm-mglru-pass-a-seq-range-to-lru_gen_add_folio.patch removed from -mm tree
Message-Id: <20261216003707.833ED1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: pass a seq range to lru_gen_add_folio()
has been removed from the -mm tree.  Its filename was
     mm-mglru-pass-a-seq-range-to-lru_gen_add_folio.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Ridong Chen <chenridong@xiaomi.com>
Subject: mm/mglru: pass a seq range to lru_gen_add_folio()
Date: Fri, 27 Nov 2026 11:11:09 +0800

Patch series "mm/mglru: deactivate anon folios into the oldest generation",
v4.

With MGLRU, folio_deactivate() puts anon folios that are not in the swap
cache into max_seq - 1, the second youngest generation, so MADV_COLD and
DAMOS_LRU_DEPRIO move them away from eviction instead of towards it.

Patch 1 lets lru_gen_add_folio() take a [min_seq, max_seq] range for the
target generation and renames "reclaiming" to "tail", as Kairui suggested.
No functional change intended.

Patch 2 uses it in lru_deactivate() to add the folio to the head of the
oldest generation, which matches the classic LRU, as Barry suggested.


This patch (of 2):

lru_gen_add_folio() and lru_gen_add_rejected_folio() are wrappers around
__lru_gen_add_folio(), which can only raise the generation picked by
lru_gen_folio_seq(), through scanned_seq.  There is no way for a caller to
lower it, e.g.  to put a folio into the oldest generation without also
adding it to the tail.

Let lru_gen_add_folio() take a range [min_seq, max_seq] that the target
generation is capped to, and drop the two wrappers.  MIN_SEQ_UNBOUNDED (0)
and MAX_SEQ_UNBOUNDED (ULONG_MAX) mean no limit on that side.  They leave
the seq unchanged when capped to, so no special case is needed for them. 
move_folios_to_lru() passes scanned_seq + 1 as min_seq for rejected
folios, as before.

Also rename "reclaiming" to "tail", and make it only pick which end of the
list the folio is added to.  The generation is now only decided by
lru_gen_folio_seq() and the range, so lru_gen_folio_seq() no longer needs
the argument.  The two callers that add to the tail of the oldest
generation, lruvec_add_folio_tail() and fill_evictable() for inactive
folios, pass min_seq[type] as max_seq instead.

This does not change behavior.  lru_gen_folio_seq() never returns a seq
below min_seq[type], so capping it to min_seq[type] gives min_seq[type],
which is what the old reclaiming branch resulted in.  That branch was only
skipped for active folios, and none of the callers that pass true add an
active folio.

No functional change intended.

Link: https://lore.kernel.org/20261127031110.1034854-1-ridong.chen@linux.dev
Link: https://patch.msgid.link/20261127031110.1034854-2-ridong.chen@linux.dev
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Kairui Song <kasong@tencent.com>
Suggested-by: Barry Song <baohua@kernel.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Yu Zhao <yuzhao@google.com>
Cc: Kairui Song <ryncsn@gmail.com>

 include/linux/mm_inline.h |   57 +++++++++++++++++-------------------
 mm/vmscan.c               |   16 +++++-----
 2 files changed, 36 insertions(+), 37 deletions(-)

--- a/include/linux/mm_inline.h~mm-mglru-pass-a-seq-range-to-lru_gen_add_folio
+++ a/include/linux/mm_inline.h
@@ -106,6 +106,10 @@ static __always_inline enum lru_list fol
 	return lru;
 }
 
+/* no limit on that side of the seq range for lru_gen_add_folio() */
+#define MIN_SEQ_UNBOUNDED	0UL
+#define MAX_SEQ_UNBOUNDED	ULONG_MAX
+
 #ifdef CONFIG_LRU_GEN
 
 static inline bool lru_gen_switching(void)
@@ -299,8 +303,7 @@ static inline void lru_gen_update_size(s
 }
 
 static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
-					      const struct folio *folio,
-					      bool reclaiming)
+					      const struct folio *folio)
 {
 	int gen;
 	int type = folio_is_file_lru(folio);
@@ -320,8 +323,6 @@ static inline unsigned long lru_gen_foli
 	 */
 	if (folio_test_active(folio))
 		gen = MIN_NR_GENS - folio_test_workingset(folio);
-	else if (reclaiming)
-		gen = MAX_NR_GENS;
 	else if ((!folio_is_file_lru(folio) && !folio_test_swapcache(folio)) ||
 		 (folio_test_reclaim(folio) &&
 		  (folio_test_dirty(folio) || folio_test_writeback(folio))))
@@ -332,8 +333,14 @@ static inline unsigned long lru_gen_foli
 	return max(READ_ONCE(lrugen->max_seq) - gen + 1, READ_ONCE(lrugen->min_seq[type]));
 }
 
-static inline bool __lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
-		unsigned long scanned_seq, bool reclaiming)
+/*
+ * Cap the seq to [min_seq, max_seq], see MIN_SEQ_UNBOUNDED and
+ * MAX_SEQ_UNBOUNDED for no limit. tail only picks which end of the list
+ * the folio is added to.
+ */
+static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
+				     unsigned long min_seq, unsigned long max_seq,
+				     bool tail)
 {
 	unsigned long seq;
 	unsigned long flags;
@@ -347,9 +354,9 @@ static inline bool __lru_gen_add_folio(s
 	if (folio_test_unevictable(folio) || !lrugen->enabled)
 		return false;
 
-	seq = lru_gen_folio_seq(lruvec, folio, reclaiming);
-	if (scanned_seq != -1UL)
-		seq = max(seq, min(scanned_seq + 1, lrugen->max_seq));
+	seq = lru_gen_folio_seq(lruvec, folio);
+	seq = max(seq, min(min_seq, lrugen->max_seq));
+	seq = min(seq, max_seq);
 	gen = lru_gen_from_seq(seq);
 	flags = (gen + 1UL) << LRU_GEN_PGOFF;
 	/* see the comment on MIN_NR_GENS about PG_active */
@@ -357,7 +364,7 @@ static inline bool __lru_gen_add_folio(s
 
 	lru_gen_update_size(lruvec, folio, -1, gen);
 	/* for folio_rotate_reclaimable() */
-	if (reclaiming)
+	if (tail)
 		list_add_tail(&folio->lru, &lrugen->folios[gen][type][zone]);
 	else
 		list_add(&folio->lru, &lrugen->folios[gen][type][zone]);
@@ -365,17 +372,6 @@ static inline bool __lru_gen_add_folio(s
 	return true;
 }
 
-static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio, bool reclaiming)
-{
-	return __lru_gen_add_folio(lruvec, folio, -1UL, reclaiming);
-}
-
-static inline bool lru_gen_add_rejected_folio(struct lruvec *lruvec, struct folio *folio,
-		unsigned long scanned_seq)
-{
-	return __lru_gen_add_folio(lruvec, folio, scanned_seq, false);
-}
-
 static inline bool lru_gen_del_folio(struct lruvec *lruvec, struct folio *folio, bool reclaiming)
 {
 	unsigned long flags;
@@ -429,13 +425,9 @@ static inline bool lru_gen_in_fault(void
 	return false;
 }
 
-static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio, bool reclaiming)
-{
-	return false;
-}
-
-static inline bool lru_gen_add_rejected_folio(struct lruvec *lruvec, struct folio *folio,
-		unsigned long scanned_seq)
+static inline bool lru_gen_add_folio(struct lruvec *lruvec, struct folio *folio,
+				     unsigned long min_seq, unsigned long max_seq,
+				     bool tail)
 {
 	return false;
 }
@@ -459,7 +451,7 @@ void lruvec_add_folio(struct lruvec *lru
 
 	VM_WARN_ON_ONCE_FOLIO(!folio_matches_lruvec(folio, lruvec), folio);
 
-	if (lru_gen_add_folio(lruvec, folio, false))
+	if (lru_gen_add_folio(lruvec, folio, MIN_SEQ_UNBOUNDED, MAX_SEQ_UNBOUNDED, false))
 		return;
 
 	update_lru_size(lruvec, lru, folio_zonenum(folio),
@@ -475,8 +467,13 @@ void lruvec_add_folio_tail(struct lruvec
 
 	VM_WARN_ON_ONCE_FOLIO(!folio_matches_lruvec(folio, lruvec), folio);
 
-	if (lru_gen_add_folio(lruvec, folio, true))
+#ifdef CONFIG_LRU_GEN
+	/* the tail of the LRU is the tail of the oldest gen */
+	if (lru_gen_add_folio(lruvec, folio, MIN_SEQ_UNBOUNDED,
+			      READ_ONCE(lruvec->lrugen.min_seq[folio_is_file_lru(folio)]),
+			      true))
 		return;
+#endif
 
 	update_lru_size(lruvec, lru, folio_zonenum(folio),
 			folio_nr_pages(folio));
--- a/mm/vmscan.c~mm-mglru-pass-a-seq-range-to-lru_gen_add_folio
+++ a/mm/vmscan.c
@@ -1968,7 +1968,8 @@ static unsigned int move_folios_to_lru(s
 		    !folio_test_referenced(folio) &&
 		    folio_ref_count(folio) == folio_expected_ref_count(folio))
 			lruvec_add_folio_tail(lruvec, folio);
-		else if (seq == -1UL || !lru_gen_add_rejected_folio(lruvec, folio, seq))
+		else if (seq == -1UL ||
+			 !lru_gen_add_folio(lruvec, folio, seq + 1, MAX_SEQ_UNBOUNDED, false))
 			lruvec_add_folio(lruvec, folio);
 
 		nr_pages = folio_nr_pages(folio);
@@ -5567,10 +5568,11 @@ static bool fill_evictable(struct lruvec
 		while (!list_empty(head)) {
 			bool success;
 			struct folio *folio;
+			unsigned long max_seq;
 
 			/*
 			 * lru_gen_add_folio() uses list_add_tail() rather
-			 * than list_add() when reclaiming is true.  Match
+			 * than list_add() when tail is true.  Match
 			 * its ordering to avoid cold/hot inversion.
 			 */
 			if (active)
@@ -5584,11 +5586,11 @@ static bool fill_evictable(struct lruvec
 			VM_WARN_ON_ONCE_FOLIO(folio_lru_gen(folio) != -1, folio);
 
 			lruvec_del_folio(lruvec, folio);
-			/*
-			 * Borrow reclaiming=true to place inactive folios in
-			 * the older gens.
-			 */
-			success = lru_gen_add_folio(lruvec, folio, !active);
+			/* inactive folios go to the tail of the oldest gen */
+			max_seq = active ? MAX_SEQ_UNBOUNDED :
+				  READ_ONCE(lruvec->lrugen.min_seq[type]);
+			success = lru_gen_add_folio(lruvec, folio, MIN_SEQ_UNBOUNDED,
+						    max_seq, !active);
 			VM_WARN_ON_ONCE(!success);
 
 			if (!--remaining)
_

Patches currently in -mm which might be from chenridong@xiaomi.com are

mm-mglru-account-refaults-regardless-of-the-evicting-memcg.patch

