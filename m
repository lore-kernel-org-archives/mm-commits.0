Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381618;
	b=MgLcImPuCqJclmnqpcHtU1Qwc0By/vV5ed7eDywmm8rVpTPch1oAjyzmcus/B80QqGIa
	 CGUxeKly0bRYmZMJxW7kkgbdB1QbMnqCMC9xJkqZjePDoSQuMfUL2cGvzFHDoGm8j431w
	 Mxo+ADHJSwJjK2bTHOIlq6ehXZ4X8NwT0vwP6FkknHC/Jhu8S+17yV3t2EzOe2F+a3LLG
	 sgvYlAIPIGJIkoydbvpmaxAjelgGRBu0GZYooWY22BPSGjrP620XNEJEatz6zm+hEMuQJ
	 67Wwy5uD8SqzuyHe59RxyfdTvu77LaSCHxTDQIOQZnbMA214fL2vvToFgtAN+qSRTxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381618;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=qNXYlfbktPyT3KQ206Z+P2jU46FwLt9B4kZfF7+e7c0=;
	b=kUUBwpVqSdiPboye1rR6h4e/vQ22g5KrdAxdnZ628XoR5Ooas1J52qtes8Y3wh2kwzU5
	 /+D74U6ydFccCxOP8tu6hauh7msCcet8acvNWAvxIEyw7dkCcsI6QmqXNJBeRW8v7rP3L
	 zYf1PKla9ypdsasu+plVsoFm8oamnBLfWY2rt15T4ytpeOOsiTIbT5esb+X2O527YsdRs
	 55iWQLOhjNXp4C5KS9JP2K3WKntIgXJEuP8U99FnUKCHsRU5+Q5gB++D73R9teG+T/gUi
	 LKQcN2gjDACej8yz85ZNgkXEmMEpHroq1D+jucWzHZl8cvJ3WXU6AeMYXCTkOgjOjVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="drQY4yQ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334EB606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=drQY4yQ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 011A51F00936;
	Wed, 16 Dec 2026 00:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381618;
	bh=qNXYlfbktPyT3KQ206Z+P2jU46FwLt9B4kZfF7+e7c0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=drQY4yQ/WJ/wvKyWLUr7BsKbBJ//NJnZlQcQYXoLUOjSDhAh4q5lXoTJBxWwGu+dM
	 vAFX4kTfWpJhst4r1EfyhJFMrzSrkAFOtwYmIn+C2x8upSq0RIV/voxYy8EZNBRLqh
	 8IVZbcHgNfJXuqSIxg4e/L4Q+J68qJiRdIp1VAgY=
Date: Tue, 15 Dec 2026 16:40:17 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	vbabka@kernel.org,tj@kernel.org,shakeel.butt@linux.dev,rppt@kernel.org,
	roman.gushchin@linux.dev,ridong.chen@linux.dev,qi.zheng@linux.dev,
	muchun.song@linux.dev,mkoutny@suse.com,mhocko@suse.com,liam@infradead.org,
	kunwu.chan@gmail.com,kasong@tencent.com,harry@kernel.org,hannes@cmpxchg.org,
	david@kernel.org,baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,
	baohua@kernel.org,axelrasmussen@google.com,mason@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261213223658.36553-1-baohua@kernel.org>
References: <20261213223658.36553-1-baohua@kernel.org>
Subject: [merged mm-stable] mm-mglru-reparent-without-aging-the-parent-memcg.patch removed from -mm tree
Message-Id: <20261216004018.011A51F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: reparent without aging the parent memcg
has been removed from the -mm tree.  Its filename was
     mm-mglru-reparent-without-aging-the-parent-memcg.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/mglru: reparent without aging the parent memcg
Date: Mon, 14 Dec 2026 06:36:58 +0800

With MGLRU, steady reclaim from a parent memcg can livelock the
offlining of a child and stall other cgroup operations behind
cgroup_mutex.

Reparenting splices each list of the child onto the same gen of the
parent, so the parent needs MAX_NR_GENS generations.
memcg_reparent_objcgs() runs under cgroup_mutex, ages the parent before
it takes the lru_locks, and starts over if the parent has fewer
generations once they are held. Nothing bounds that, and the aging
itself lets evict_folios() drop empty old generations again:

    memcg_reparent_objcgs()             evict_folios()
    =======================             ==============
    retry:
    max_lru_gen_memcg(parent)
      nr_gens == MAX_NR_GENS
                                        lruvec_lock_irq(parent)
                                        try_to_inc_min_seq()
                                          nr_gens < MAX_NR_GENS
                                        lruvec_unlock_irq(parent)
    reparent_locks()
    recheck_lru_gen_max_memcg(parent)
      fails
    reparent_unlocks()
    goto retry

With commit 9436a736a148 ("mm: mglru: splice all generations when
reparenting a memcg"), all generations are spliced regardless of
min_seq and max_seq. In addition, lruvec_evictable_size() now accounts
for all generations [1].

There is therefore no need to force the parent to have MAX_NR_GENS
generations before reparenting.

Although some reparented folios may initially reside outside the
parent's [min_seq, max_seq] range, they are still accounted for as
evictable pages and will become eligible for reclaim as subsequent
aging advances max_seq.

Remove the forced aging and the associated retry loop. lru_gen_seq_show()
may occasionally fail to reflect folios outside [min_seq, max_seq],
but this is a pre-existing issue with reparenting. There is no need
for debugfs to always reflect the instantaneous state of the LRU
generations, as aging is inherently dynamic.

Adjust lru_gen_imbalanced() to also account for folios reparented
into generations beyond max_seq. This allows aging to correct the
hotness of reparented folios when necessary and avoids potentially
undercounting folios in the parent memcg after reparenting.

With the help of ChatGPT, Barry developed a stress test [2] that creates a
three-level memcg hierarchy (a -> b -> c).  Each memcg is populated with
both anonymous and file-backed folios and is subject to a memory limit.

~/reparent # ./reparent 10000
MGLRU memcg reparent stress test
Root: /sys/fs/cgroup/mglru-reparent-76
Loops: 10000
Anon per worker: 8 MB
File per worker: 8 MB
Memory limit per memcg: 10 MB

Iteration 1:
  a: current=10004 KB, swap=23744 KB, anon=832 KB, file=8208 KB
  b: current=9640 KB, swap=15620 KB, anon=764 KB, file=8196 KB
  c: current=9084 KB, swap=7700 KB, anon=492 KB, file=8192 KB
  Reparenting c -> b ...
  Reparenting b -> a ...
  c -> b: 13.608 ms, b -> a: 4.758 ms, a -> root: 4.564 ms
  pgscan_anon:  7059
  pgscan_file:  8431
  pgsteal_anon: 6052
  pgsteal_file: 4475
  Max latency: 13.608 / 4.758 / 4.564 ms
...

The test repeatedly exercises multi-level memcg reparenting under
concurrent reclaim. No issues have been observed after running
many iterations.

Link: https://patch.msgid.link/20261213223658.36553-1-baohua@kernel.org
Link: https://lore.kernel.org/linux-mm/20261129143759.96221-2-baohua@kernel.org/ [1]
Link: https://github.com/21cnbao/mglru_testcases/blob/main/reparent.c [2]
Fixes: f1cf8d2f36dc ("mm: memcontrol: eliminate the problem of dying memory cgroup for LRU folios")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Co-developed-by: Barry Song (Xiaomi) <baohua@kernel.org>
Acked-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Kairui Song <kasong@tencent.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Harry Yoo <harry@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Michal Koutný <mkoutny@suse.com>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Tejun Heo <tj@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Wei Xu <weixugc@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Ridong Chen <ridong.chen@linux.dev>
Cc: Kunwu Chan <kunwu.chan@gmail.com>

 include/linux/mmzone.h |   11 ----
 mm/memcontrol.c        |    9 ---
 mm/vmscan.c            |   91 ++++++---------------------------------
 3 files changed, 14 insertions(+), 97 deletions(-)

--- a/include/linux/mmzone.h~mm-mglru-reparent-without-aging-the-parent-memcg
+++ a/include/linux/mmzone.h
@@ -733,8 +733,6 @@ void lru_gen_init_memcg(struct mem_cgrou
 void lru_gen_exit_memcg(struct mem_cgroup *memcg);
 void lru_gen_online_memcg(struct mem_cgroup *memcg);
 void lru_gen_release_memcg(struct mem_cgroup *memcg);
-void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid);
-bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid);
 void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
 
 #else /* !CONFIG_LRU_GEN */
@@ -769,15 +767,6 @@ static inline void lru_gen_release_memcg
 {
 }
 
-static inline void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
-{
-}
-
-static inline bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid)
-{
-	return true;
-}
-
 static inline
 void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
 {
--- a/mm/memcontrol.c~mm-mglru-reparent-without-aging-the-parent-memcg
+++ a/mm/memcontrol.c
@@ -297,18 +297,9 @@ static void memcg_reparent_objcgs(struct
 	int nid;
 
 	for_each_node(nid) {
-retry:
-		if (lru_gen_enabled())
-			max_lru_gen_memcg(parent, nid);
-
 		reparent_locks(memcg, parent, nid);
 
 		if (lru_gen_enabled()) {
-			if (!recheck_lru_gen_max_memcg(parent, nid)) {
-				reparent_unlocks(memcg, parent, nid);
-				cond_resched();
-				goto retry;
-			}
 			lru_gen_reparent_memcg(memcg, parent, nid);
 		} else {
 			lru_reparent_memcg(memcg, parent, nid);
--- a/mm/vmscan.c~mm-mglru-reparent-without-aging-the-parent-memcg
+++ a/mm/vmscan.c
@@ -4852,68 +4852,6 @@ unlock:
 	}
 }
 
-bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid)
-{
-	struct lruvec *lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
-	int type;
-
-	for (type = 0; type < ANON_AND_FILE; type++) {
-		if (get_nr_gens(lruvec, type) != MAX_NR_GENS)
-			return false;
-	}
-
-	return true;
-}
-
-static void try_to_inc_max_seq_nowalk(struct mem_cgroup *memcg,
-				      struct lruvec *lruvec)
-{
-	struct lru_gen_mm_list *mm_list = get_mm_list(memcg);
-	struct lru_gen_mm_state *mm_state = get_mm_state(lruvec);
-	int swappiness = mem_cgroup_swappiness(memcg);
-	DEFINE_MAX_SEQ(lruvec);
-	bool success = false;
-
-	/*
-	 * We are not iterating the mm_list here, updating mm_state->seq is just
-	 * to make mm walkers work properly.
-	 */
-	if (mm_state) {
-		spin_lock(&mm_list->lock);
-		VM_WARN_ON_ONCE(mm_state->seq + 1 < max_seq);
-		if (max_seq > mm_state->seq) {
-			mm_state->head = NULL;
-			mm_state->tail = NULL;
-			WRITE_ONCE(mm_state->seq, mm_state->seq + 1);
-			success = true;
-		}
-		spin_unlock(&mm_list->lock);
-	} else {
-		success = true;
-	}
-
-	if (success)
-		inc_max_seq(lruvec, max_seq, swappiness);
-}
-
-/*
- * We need to ensure that the folios of child memcg can be reparented to the
- * same gen of the parent memcg, so the gens of the parent memcg needed be
- * incremented to the MAX_NR_GENS before reparenting.
- */
-void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
-{
-	struct lruvec *lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
-	int type;
-
-	for (type = 0; type < ANON_AND_FILE; type++) {
-		while (get_nr_gens(lruvec, type) < MAX_NR_GENS) {
-			try_to_inc_max_seq_nowalk(memcg, lruvec);
-			cond_resched();
-		}
-	}
-}
-
 /*
  * Compared to traditional LRU, MGLRU faces the following challenges:
  *
@@ -4939,15 +4877,9 @@ void max_lru_gen_memcg(struct mem_cgroup
  * during reparenting.
  *
  * The same generation has different meanings in the parent and child memcg,
- * so this compromise method will cause the LRU inversion problem. But as the
- * system runs, this problem will be fixed automatically.
- *
- * Move all MAX_NR_GENS lists, not only the gens from min_seq to max_seq.
- * An earlier reparenting can leave a folio whose gen is older than the list
- * it is on. Once min_seq passes that gen, sort_folio() puts the folio on the
- * list for max_seq + 1, where it stays until the next aging. If that list
- * were skipped, the folio would stay behind on a memcg that is about to be
- * freed. The parent has MAX_NR_GENS gens here, so every index is valid in it.
+ * so this compromise method will cause the LRU inversion problem. Subsequent
+ * aging and reclaim will gradually correct this. For the same reason, move
+ * all MAX_NR_GENS lists regardless of the [min_seq, max_seq] range.
  */
 static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
 				     int zone, int type)
@@ -5444,13 +5376,18 @@ static bool lru_gen_imbalanced(struct lr
 		swappiness = MAX_SWAPPINESS + 1;
 
 	for_each_evictable_type(type, swappiness) {
-		unsigned long seq;
+		unsigned long seq = min_seq[type], end = seq + MAX_NR_GENS;
 
-		youngest += lruvec_gen_size(lrugen, type, max_seq,
-					    sc->reclaim_idx + 1);
-		for (seq = min_seq[type]; seq < max_seq; seq++)
-			old += lruvec_gen_size(lrugen, type, seq,
-					       sc->reclaim_idx + 1);
+		/* Reparenting may leave folios in generations beyond max_seq */
+		for (; seq < end; seq++) {
+			long size = lruvec_gen_size(lrugen, type, seq,
+					sc->reclaim_idx + 1);
+
+			if (seq < max_seq)
+				old += size;
+			else
+				youngest += size;
+		}
 	}
 
 	/* the vast majority of pages sit in the youngest gen */
_

Patches currently in -mm which might be from mason@kernel.org are

mm-mglru-fix-a-potential-memory-leak-in-reset_bloom_filter.patch
mm-mlock-dont-mlock-zone_device-folios.patch
mm-madvise-stop-madv_guard_install-on-a-fatal-signal.patch

