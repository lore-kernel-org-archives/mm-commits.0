Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381560;
	b=5Qk0lEDQ6t7b8A8HGrWe/OiHJFnHAEBduBdClKwypG6gr76AliNwT7uPiGBCvEhDffCY
	 OXB30CJxj6oUWu1hoIM524DxMbaPZ4nBProjO/WnMYrElQ2xMkCvfwZJbRbgTk/CGcFq6
	 nbgK99/Tga7RbPosAKr+nFIrKa/acZqr4wsw404yTYlkDkmpL1IuN7OfQXsJUfMpzlZ8f
	 Zs7OE3mP6fYoxx1Qt/xlhIrRJytxSyjm8CobiyZ97zb39gtX9+VBvapF9KfBwB1ceb98w
	 EgC1SmepWBmLwyyeok7esCoUyaDAGJZr3uo91413qwDZ6M/56zHQ2UGZxynsrsVO/Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381560;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Rjx4fo1etolZ1cb8Rhsrll0mSu7RmHsEWUukLpmElvI=;
	b=O7yB5aXIvnlytVmnKvuzc9yPh+nReBgkDV6b/jyoGZ1g+Hxn1wbOIlEmqQDuamlPMxEA
	 5/q7xwTYwilCN8CZINT4yXCS6645v6+QIpLhfurirU/CE4AAfUGA5rBG88zXN1tJMcS+a
	 c5mqPR/f7LsIUFbSxHpMess/KTJTmIB0pON/RjeEHug9MFYJKeRKFXYV6XUM3EGZWJEr9
	 qMWqUnv6V/JjlQ43F8JZH3yznoXUjzvamfu57k2zuketyKUft6lQDB/7aA8WMCIto+cwR
	 V9Y1+wdDyJX/OoJ5o+dKGWn9VIgDAoHXXBxbHq7eRtank1y30etPxzmBQIxY53ork2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=z8mmOvYJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC1A606A31F
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=z8mmOvYJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1246E1F00936;
	Wed, 16 Dec 2026 00:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381560;
	bh=Rjx4fo1etolZ1cb8Rhsrll0mSu7RmHsEWUukLpmElvI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=z8mmOvYJLh7LUm+kluI1GXsolKo3WWX9QB1XN/w1U2lSKhKfcfn+Ywzk+B8Eil9gA
	 h1eWnuo2YsbUXrdcXaVfgmYpiilVellCh1TXOkns1VFFZTBw9qCzGzXnpU1PH7PqPx
	 9pH1ghaHZ/Xf5rUaOviR7RNooECdE6NqrVoh7ECQ=
Date: Tue, 15 Dec 2026 16:39:19 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,osalvador@suse.de,
	muchun.song@linux.dev,david@kernel.org,azpijr@gmail.com,jm5905938@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261125-hugetlb-subpool-release-v1-1-7398c24d09b0@gmail.com>
References: <20261125-hugetlb-subpool-release-v1-1-7398c24d09b0@gmail.com>
Subject: [merged mm-stable] mm-hugetlb-serialize-subpool-release-with-folio-reserve-restoration.patch removed from -mm tree
Message-Id: <20261216003920.1246E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: serialize subpool release with folio reserve restoration
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-serialize-subpool-release-with-folio-reserve-restoration.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Aveline Noir <jm5905938@gmail.com>
Subject: mm/hugetlb: serialize subpool release with folio reserve restoration
Date: Wed, 25 Nov 2026 19:28:49 +1100

Freeing the last folio of an unmounted min_size subpool can invoke
hugetlb_acct_memory() from atomic folio_put() context, where its IRQ and
bulk-freeing paths may enable interrupts, reschedule, or allocate vmemmap
pages.

In addition, the subpool minimum is released before the folio's
reservation is restored, transiently underflowing resv_huge_pages.  A
concurrent allocation can consume the refilled subpool reservation, or
unmount can release it, before the global counter is restored.  Under the
available_huge_pages() clamp, this underflow also prevents collecting
unused surplus folios.

For positive minima, take hugetlb_lock before dropping spool->lock and
restore the folio reservation, release the minimum, and collect surplus
folios in a single transaction.  Keep subpool accounting outside
hugetlb_lock, leave size-only and zero-minimum puts unnested, free
collected folios outside the locks via the atomic-safe path (which defers
HVO work), and skip zero-sized minimum releases that need no global
accounting.

The ordering came from 1c5ecae3a93f; the commit below made it reachable by
enabling min_size and releasing its reservation on subpool teardown.

Link: https://patch.msgid.link/20261125-hugetlb-subpool-release-v1-1-7398c24d09b0@gmail.com
Fixes: 7ca02d0ae586 ("hugetlbfs: accept subpool min_size mount option and setup accordingly")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>

 mm/hugetlb.c |  168 ++++++++++++++++++++++++++++++++-----------------
 1 file changed, 112 insertions(+), 56 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-serialize-subpool-release-with-folio-reserve-restoration
+++ a/mm/hugetlb.c
@@ -128,6 +128,9 @@ struct mutex *hugetlb_fault_mutex_table
 
 /* Forward declaration */
 static int hugetlb_acct_memory(struct hstate *h, long delta);
+static void collect_unused_surplus_pages(struct hstate *h,
+					 unsigned long unused_resv_pages,
+					 struct list_head *page_list);
 static unsigned int allowed_mems_nr(struct hstate *h);
 static void hugetlb_vma_lock_free(struct vm_area_struct *vma);
 static void hugetlb_vma_lock_alloc(struct vm_area_struct *vma);
@@ -168,7 +171,7 @@ static inline void unlock_or_release_sub
 	spin_unlock_irqrestore(&spool->lock, irq_flags);
 
 	if (free_subpool) {
-		if (spool->min_hpages != -1)
+		if (spool->min_hpages > 0)
 			hugetlb_acct_memory(spool->hstate,
 						-spool->min_hpages);
 		kfree(spool);
@@ -265,21 +268,17 @@ unlock_ret:
  * The return value may only be different than the passed value (delta)
  * in the case where a subpool minimum size must be maintained.
  */
-static long hugepage_subpool_put_pages(struct hugepage_subpool *spool,
-				       long delta)
+static long __hugepage_subpool_put_pages(struct hugepage_subpool *spool,
+					 long delta)
 {
 	long ret = delta;
-	unsigned long flags;
 
-	if (!spool)
-		return delta;
-
-	spin_lock_irqsave(&spool->lock, flags);
+	lockdep_assert_held(&spool->lock);
 
 	if (spool->max_hpages != -1)		/* maximum size accounting */
 		spool->used_hpages -= delta;
 
-	 /* minimum size accounting */
+	/* minimum size accounting */
 	if (spool->min_hpages != -1 && spool->used_hpages < spool->min_hpages) {
 		if (spool->rsv_hpages + delta <= spool->min_hpages)
 			ret = 0;
@@ -291,6 +290,20 @@ static long hugepage_subpool_put_pages(s
 			spool->rsv_hpages = spool->min_hpages;
 	}
 
+	return ret;
+}
+
+static long hugepage_subpool_put_pages(struct hugepage_subpool *spool,
+				       long delta)
+{
+	long ret;
+	unsigned long flags;
+
+	if (!spool)
+		return delta;
+
+	spin_lock_irqsave(&spool->lock, flags);
+	ret = __hugepage_subpool_put_pages(spool, delta);
 	/*
 	 * If hugetlbfs_put_super couldn't free spool due to an outstanding
 	 * quota reference, free it now.
@@ -300,6 +313,28 @@ static long hugepage_subpool_put_pages(s
 	return ret;
 }
 
+/*
+ * Return with hugetlb_lock held.  Take it before dropping spool->lock so
+ * a refilled subpool reservation cannot be consumed
+ * before free_huge_folio() restores the global reservation.  Keep subpool
+ * accounting and waiting for spool->lock outside the global critical section.
+ * The caller owns final subpool release if *free_subpool is set.
+ */
+static bool hugepage_subpool_put_folio(struct hugepage_subpool *spool,
+				       unsigned long *flags, bool *free_subpool)
+{
+	bool restore_reserve;
+
+	lockdep_assert_not_held(&hugetlb_lock);
+	spin_lock_irqsave(&spool->lock, *flags);
+	restore_reserve = !__hugepage_subpool_put_pages(spool, 1);
+	*free_subpool = subpool_is_free(spool);
+	spin_lock(&hugetlb_lock);
+	spin_unlock(&spool->lock);
+
+	return restore_reserve;
+}
+
 static inline struct hugepage_subpool *subpool_vma(struct vm_area_struct *vma)
 {
 	return subpool_inode(file_inode(vma->vm_file));
@@ -1770,6 +1805,9 @@ void free_huge_folio(struct folio *folio
 	struct hugepage_subpool *spool = hugetlb_folio_subpool(folio);
 	struct folio *surplus_folio = NULL;
 	bool restore_reserve;
+	bool free_subpool = false;
+	struct folio *free_folio, *tmp;
+	LIST_HEAD(page_list);
 	unsigned long flags;
 
 	VM_BUG_ON_FOLIO(folio_ref_count(folio), folio);
@@ -1790,18 +1828,22 @@ void free_huge_folio(struct folio *folio
 	 * reservation, do not call hugepage_subpool_put_pages() as this will
 	 * remove the reserved page from the subpool.
 	 */
-	if (!restore_reserve) {
+	if (!restore_reserve && spool && spool->min_hpages > 0) {
 		/*
 		 * A return code of zero implies that the subpool will be
 		 * under its minimum size if the reservation is not restored
 		 * after page is free.  Therefore, force restore_reserve
 		 * operation.
 		 */
-		if (hugepage_subpool_put_pages(spool, 1) == 0)
-			restore_reserve = true;
+		restore_reserve = hugepage_subpool_put_folio(spool, &flags,
+							     &free_subpool);
+	} else {
+		if (!restore_reserve)
+			hugepage_subpool_put_pages(spool, 1);
+		spin_lock_irqsave(&hugetlb_lock, flags);
 	}
 
-	spin_lock_irqsave(&hugetlb_lock, flags);
+	lockdep_assert_held(&hugetlb_lock);
 	folio_clear_hugetlb_migratable(folio);
 	hugetlb_cgroup_uncharge_folio(hstate_index(h),
 				     pages_per_huge_page(h), folio);
@@ -1815,42 +1857,49 @@ void free_huge_folio(struct folio *folio
 	if (folio_test_hugetlb_temporary(folio)) {
 		remove_hugetlb_folio(h, folio, false);
 		folio_clear_hugetlb_temporary(folio);
-		spin_unlock_irqrestore(&hugetlb_lock, flags);
-		update_and_free_hugetlb_folio(h, folio, true);
-		return;
+		list_add(&folio->lru, &page_list);
 	} else if (h->surplus_huge_pages_node[nid] &&
 		   h->free_huge_pages >= h->resv_huge_pages) {
 		/* Free this surplus folio that is not required globally. */
 		remove_hugetlb_folio(h, folio, true);
-		spin_unlock_irqrestore(&hugetlb_lock, flags);
-		update_and_free_hugetlb_folio(h, folio, true);
-		return;
-	}
+		list_add(&folio->lru, &page_list);
+	} else {
+		mod_node_page_state(folio_pgdat(folio), NR_HUGETLB,
+				    -(long)pages_per_huge_page(h));
+		arch_clear_hugetlb_flags(folio);
+		enqueue_hugetlb_folio(h, folio);
 
-	mod_node_page_state(folio_pgdat(folio), NR_HUGETLB,
-			    -(long)pages_per_huge_page(h));
-	arch_clear_hugetlb_flags(folio);
-	enqueue_hugetlb_folio(h, folio);
+		/*
+		 * This is not a surplus folio on this node, but we might have
+		 * surplus folios on other nodes that are no longer required,
+		 * as reservations are global and surplus folios are per node.
+		 * So free another folio instead.
+		 *
+		 * Don't do that if this folio cannot be allocated, because it
+		 * is hwpoisoned or in an isolated pageblock: we would replace
+		 * a usable free folio by an unusable one.
+		 */
+		if (h->surplus_huge_pages && !folio_test_hwpoison(folio) &&
+		    !is_migrate_isolate_page(&folio->page) &&
+		    h->free_huge_pages > h->resv_huge_pages)
+			surplus_folio = remove_pool_hugetlb_folio(h,
+						&node_states[N_MEMORY],
+						/* acct_surplus= */ true);
+		if (surplus_folio)
+			list_add(&surplus_folio->lru, &page_list);
+	}
 
-	/*
-	 * This is not a surplus folio on this node, but we might have surplus
-	 * folios on other nodes that are no longer required, as reservations
-	 * are global and surplus folios are per node. So free another folio
-	 * instead.
-	 *
-	 * Don't do that if this folio cannot be allocated, because it is
-	 * hwpoisoned or in an isolated pageblock: we would replace a usable
-	 * free folio by an unusable one.
-	 */
-	if (h->surplus_huge_pages && !folio_test_hwpoison(folio) &&
-	    !is_migrate_isolate_page(&folio->page) &&
-	    h->free_huge_pages > h->resv_huge_pages)
-		surplus_folio = remove_pool_hugetlb_folio(h, &node_states[N_MEMORY],
-							  /* acct_surplus= */ true);
+	if (free_subpool)
+		collect_unused_surplus_pages(h, spool->min_hpages, &page_list);
 	spin_unlock_irqrestore(&hugetlb_lock, flags);
+
 	/* We might be in atomic context, but freeing might need vmemmap pages. */
-	if (surplus_folio)
-		update_and_free_hugetlb_folio(h, surplus_folio, true);
+	list_for_each_entry_safe(free_folio, tmp, &page_list, lru) {
+		list_del(&free_folio->lru);
+		update_and_free_hugetlb_folio(h, free_folio, true);
+	}
+	if (free_subpool)
+		kfree(spool);
 }
 
 /*
@@ -2533,26 +2582,18 @@ free:
 	return ret;
 }
 
-/*
- * This routine has two main purposes:
- * 1) Decrement the reservation count (resv_huge_pages) by the value passed
- *    in unused_resv_pages.  This corresponds to the prior adjustments made
- *    to the associated reservation map.
- * 2) Free any unused surplus pages that may have been allocated to satisfy
- *    the reservation.  As many as unused_resv_pages may be freed.
- */
-static void return_unused_surplus_pages(struct hstate *h,
-					unsigned long unused_resv_pages)
+static void collect_unused_surplus_pages(struct hstate *h,
+					 unsigned long unused_resv_pages,
+					 struct list_head *page_list)
 {
 	unsigned long nr_pages;
-	LIST_HEAD(page_list);
 
 	lockdep_assert_held(&hugetlb_lock);
 	/* Uncommit the reservation */
 	h->resv_huge_pages -= unused_resv_pages;
 
 	if (hstate_is_gigantic_no_runtime(h))
-		goto out;
+		return;
 
 	/*
 	 * Part (or even all) of the reservation could have been backed
@@ -2574,12 +2615,27 @@ static void return_unused_surplus_pages(
 
 		folio = remove_pool_hugetlb_folio(h, &node_states[N_MEMORY], 1);
 		if (!folio)
-			goto out;
+			break;
 
-		list_add(&folio->lru, &page_list);
+		list_add(&folio->lru, page_list);
 	}
+}
+
+/*
+ * This routine has two main purposes:
+ * 1) Decrement the reservation count (resv_huge_pages) by the value passed
+ *    in unused_resv_pages.  This corresponds to the prior adjustments made
+ *    to the associated reservation map.
+ * 2) Free any unused surplus pages that may have been allocated to satisfy
+ *    the reservation.  As many as unused_resv_pages may be freed.
+ */
+static void return_unused_surplus_pages(struct hstate *h,
+					unsigned long unused_resv_pages)
+{
+	LIST_HEAD(page_list);
+
+	collect_unused_surplus_pages(h, unused_resv_pages, &page_list);
 
-out:
 	spin_unlock_irq(&hugetlb_lock);
 	update_and_free_pages_bulk(h, &page_list);
 	spin_lock_irq(&hugetlb_lock);
_

Patches currently in -mm which might be from jm5905938@gmail.com are

mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout.patch
mm-damon-core-skip-apply_probes-when-no-probes-are-installed.patch
selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds.patch

