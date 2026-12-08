Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760735;
	b=eRx+C8SCqOfVn1tIO6uLLQ6fzGlhETRq5w71ysEd7OOBxQevigNueK9/S9wpIAlZzPZ6
	 nmYc7ZoFn3TGhGWD8Tq5LursUxZsqmRVRUafx7Y8BOjYLO/0d9RawKivyZKwLMyjIFpgb
	 dzNVU5K7GytFihS5i6ePE0HRhtsAgthO0pvfCgnBzusETXZI6Q/RZSFHWydJTz/ECDfyK
	 uh3HdqCElDRsB/vUKrWNJt2RVB8FuPtjg9H2ZbDXHPMJClkeaF28w/Ercxi/BRgzKqTTc
	 kBzo5//AVtaRVrkHcLnVxNQpcFqqOVJy/0qP9n309fBBwOwk8Y4FN8na17IFQ8V6XOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760735;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=aVPP3xpHksgiZKaG5H22X5B+Mk/g5zqRVVXDCXUzs4E=;
	b=R9o4ZR9JyYg9KXXh0jACWui9xNZXiw9j6zX/pNAKvnW7JnIA5NeNOCD3SrW+jC+GuPv3
	 E3inzWWQnce1m8b78q2lCdZniQxbNw9453x1hEBUOVoVw5aiPNl2XqsJKOGIgLwUZuFvA
	 ybPOEa8CRh+ZoMD5pPIOHmbq0KCu1tzV2i/SRncUbnO3DtAj7BYG7xfDOpsFPPTeq/aSn
	 BWij0nGKolPUX04bvWcOCq9c23SIrAP0H3Y3HasKz1wqIeNubdsrF3HjdabgyNaeJ2e8y
	 MgfRPQaM5UnzN+pRJ6BdGSXh3c91z4sS25Wmux+KprNBKbkfWTniJP7ySUeGKnuPjgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="LeXT/KjZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A001606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 20:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LeXT/KjZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B89DC1F0092B;
	Tue,  8 Dec 2026 20:12:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796760734;
	bh=aVPP3xpHksgiZKaG5H22X5B+Mk/g5zqRVVXDCXUzs4E=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=LeXT/KjZZWR/0PkRLuhGwckpCMzWpKPSlDTyIuytG2uB+y/YgbPLwFfbFaB3jAkSP
	 7Kt/+Yuiv2FUXHK+LE7Wgzf0mROjtHikqud6BIqM9B61CQn8pge6BvWCeiHp8Mted4
	 uxP9pE5dMTh3O6O2oYfJuJdjmjnlwkwUu00hxQZU=
Date: Tue, 08 Dec 2026 12:12:14 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,sstabellini@kernel.org,
	rppt@kernel.org,qi.zheng@linux.dev,osalvador@suse.de,
	oleksandr_tyshchenko@epam.com,mhocko@suse.com,liam@infradead.org,
	lance.yang@linux.dev,jgross@suse.com,david@kernel.org,azpijr@gmail.com,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208034431.2106799-5-songmuchun@bytedance.com>
References: <20261208034431.2106799-5-songmuchun@bytedance.com>
Subject: + mm-hugetlb_vmemmap-remove-hpg_vmemmap_optimized.patch added to mm-new branch
Message-Id: <20261208201214.B89DC1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized
has been added to the -mm mm-new branch.  Its filename is
     mm-hugetlb_vmemmap-remove-hpg_vmemmap_optimized.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb_vmemmap-remove-hpg_vmemmap_optimized.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/hugetlb_vmemmap: remove HPG_vmemmap_optimized
Date: Tue, 08 Dec 2026 11:44:31 +0800

HPG_vmemmap_optimized duplicates the state recorded in the shared vmemmap
backing page and must be updated on every mapping transition.  Derive the
state with folio_test_vmemmap_optimized() instead and remove the flag and
its explicit updates to simplify the code.

Link: https://patch.msgid.link/20261208034431.2106799-5-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Juergen Gross <jgross@suse.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>

 include/linux/hugetlb.h |    3 --
 mm/hugetlb.c            |   15 +++++--------
 mm/hugetlb_vmemmap.c    |   43 ++++++--------------------------------
 mm/memory-failure.c     |    4 +--
 4 files changed, 15 insertions(+), 50 deletions(-)

--- a/include/linux/hugetlb.h~mm-hugetlb_vmemmap-remove-hpg_vmemmap_optimized
+++ a/include/linux/hugetlb.h
@@ -612,7 +612,6 @@ hugetlb_get_unmapped_area(struct file *f
  *	modifications require hugetlb_lock.
  * HPG_freed - Set when page is on the free lists.
  *	Synchronization: hugetlb_lock held for examination and modification.
- * HPG_vmemmap_optimized - Set when the vmemmap pages of the page are freed.
  * HPG_raw_hwp_unreliable - Set when the hugetlb page has a hwpoison sub-page
  *     that is not tracked by raw_hwp_page list.
  */
@@ -621,7 +620,6 @@ enum hugetlb_page_flags {
 	HPG_migratable,
 	HPG_temporary,
 	HPG_freed,
-	HPG_vmemmap_optimized,
 	HPG_raw_hwp_unreliable,
 	HPG_cma,
 	__NR_HPAGEFLAGS,
@@ -681,7 +679,6 @@ HPAGEFLAG(RestoreReserve, restore_reserv
 HPAGEFLAG(Migratable, migratable)
 HPAGEFLAG(Temporary, temporary)
 HPAGEFLAG(Freed, freed)
-HPAGEFLAG(VmemmapOptimized, vmemmap_optimized)
 HPAGEFLAG(RawHwpUnreliable, raw_hwp_unreliable)
 HPAGEFLAG(Cma, cma)
 
--- a/mm/hugetlb.c~mm-hugetlb_vmemmap-remove-hpg_vmemmap_optimized
+++ a/mm/hugetlb.c
@@ -1510,7 +1510,7 @@ void remove_hugetlb_folio(struct hstate
 	 * pages.  Otherwise, someone (memory error handling) may try to write
 	 * to tail struct pages.
 	 */
-	if (!folio_test_hugetlb_vmemmap_optimized(folio))
+	if (!folio_test_vmemmap_optimized(folio))
 		__folio_clear_hugetlb(folio);
 
 	h->nr_huge_pages--;
@@ -1522,14 +1522,13 @@ void add_hugetlb_folio(struct hstate *h,
 {
 	int nid = folio_nid(folio);
 
-	VM_BUG_ON_FOLIO(!folio_test_hugetlb_vmemmap_optimized(folio), folio);
+	VM_BUG_ON_FOLIO(!folio_test_vmemmap_optimized(folio), folio);
 
 	lockdep_assert_held(&hugetlb_lock);
 
 	/* Callers must clear transient flags before returning to the pool. */
 	VM_WARN_ON_ONCE_FOLIO((unsigned long)folio->private &
-			      ~(BIT(HPG_vmemmap_optimized) |
-				BIT(HPG_raw_hwp_unreliable) |
+			      ~(BIT(HPG_raw_hwp_unreliable) |
 				BIT(HPG_cma)), folio);
 
 	INIT_LIST_HEAD(&folio->lru);
@@ -1550,7 +1549,7 @@ void add_hugetlb_folio(struct hstate *h,
 static void __update_and_free_hugetlb_folio(struct hstate *h,
 						struct folio *folio)
 {
-	bool clear_flag = folio_test_hugetlb_vmemmap_optimized(folio);
+	bool clear_flag = folio_test_vmemmap_optimized(folio);
 
 	if (hstate_is_gigantic_no_runtime(h)) {
 		/* Callers must filter gigantic_no_runtime upstream. */
@@ -1658,7 +1657,7 @@ static inline void flush_free_hpage_work
 static void update_and_free_hugetlb_folio(struct hstate *h, struct folio *folio,
 				 bool atomic)
 {
-	if (!folio_test_hugetlb_vmemmap_optimized(folio) || !atomic) {
+	if (!folio_test_vmemmap_optimized(folio) || !atomic) {
 		__update_and_free_hugetlb_folio(h, folio);
 		return;
 	}
@@ -3480,8 +3479,6 @@ static void __init gather_bootmem_preall
 		memmap_init_compound_page(page, pfn, zone, huge_page_order(h));
 		init_new_hugetlb_folio(folio);
 
-		if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
-			folio_set_hugetlb_vmemmap_optimized(folio);
 		section_set_compound_order_range(pfn, nr_pages, 0);
 
 		list_add(&folio->lru, &folio_list);
@@ -4114,7 +4111,7 @@ static long demote_free_hugetlb_folios(s
 		int i;
 		bool cma;
 
-		if (folio_test_hugetlb_vmemmap_optimized(folio))
+		if (folio_test_vmemmap_optimized(folio))
 			continue;
 
 		cma = folio_test_hugetlb_cma(folio);
--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-remove-hpg_vmemmap_optimized
+++ a/mm/hugetlb_vmemmap.c
@@ -399,6 +399,9 @@ static int vmemmap_restore_folio(const s
 	int ret, nid = folio_nid(folio);
 	LIST_HEAD(vmemmap_pages);
 
+	if (!folio_test_vmemmap_optimized(folio))
+		return 0;
+
 	start += VMEMMAP_OPTIMIZATION_SIZE;
 	ret = alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
 				      nid, GFP_KERNEL);
@@ -418,18 +421,8 @@ early_param("hugetlb_free_vmemmap", huge
 
 static int __hugetlb_vmemmap_restore_folio(struct folio *folio, unsigned long flags)
 {
-	int ret;
-
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
-
-	if (!folio_test_hugetlb_vmemmap_optimized(folio))
-		return 0;
-
-	ret = vmemmap_restore_folio(folio, flags);
-	if (!ret)
-		folio_clear_hugetlb_vmemmap_optimized(folio);
-
-	return ret;
+	return vmemmap_restore_folio(folio, flags);
 }
 
 /**
@@ -467,7 +460,7 @@ long hugetlb_vmemmap_restore_folios(stru
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
 	list_for_each_entry_safe(folio, t_folio, folio_list, lru) {
-		if (folio_test_hugetlb_vmemmap_optimized(folio)) {
+		if (folio_test_vmemmap_optimized(folio)) {
 			ret = __hugetlb_vmemmap_restore_folio(folio, flags);
 			if (ret)
 				break;
@@ -489,37 +482,15 @@ static int __hugetlb_vmemmap_optimize_fo
 					    struct list_head *vmemmap_pages,
 					    unsigned long flags)
 {
-	int ret;
-
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
-
-	/*
-	 * Very Subtle
-	 * If VMEMMAP_DEFER_TLB_FLUSH is set, TLB flushing is not performed
-	 * immediately after remapping.  As a result, subsequent accesses
-	 * and modifications to struct pages associated with the hugetlb
-	 * page could be to the OLD struct pages.  Set the vmemmap optimized
-	 * flag here so that it is copied to the new head page.  This keeps
-	 * the old and new struct pages in sync.
-	 * If there is an error during optimization, we will immediately FLUSH
-	 * the TLB and clear the flag below.
-	 */
-	folio_set_hugetlb_vmemmap_optimized(folio);
-	ret = vmemmap_optimize_folio(folio, vmemmap_pages, flags);
-	if (ret)
-		folio_clear_hugetlb_vmemmap_optimized(folio);
-
-	return ret;
+	return vmemmap_optimize_folio(folio, vmemmap_pages, flags);
 }
 
 /**
  * hugetlb_vmemmap_optimize_folio - optimize @folio's vmemmap pages.
  * @folio:     the folio whose vmemmap pages will be optimized.
  *
- * This function only tries to optimize @folio's vmemmap pages and does not
- * guarantee that the optimization will succeed after it returns. The caller
- * can use folio_test_hugetlb_vmemmap_optimized(@folio) to detect if @folio's
- * vmemmap pages have been optimized.
+ * On success, folio_test_vmemmap_optimized(@folio) returns true.
  */
 void hugetlb_vmemmap_optimize_folio(struct folio *folio)
 {
--- a/mm/memory-failure.c~mm-hugetlb_vmemmap-remove-hpg_vmemmap_optimized
+++ a/mm/memory-failure.c
@@ -2028,7 +2028,7 @@ static unsigned long folio_free_raw_hwp(
 	 * hugetlb_vmemmap_optimized hugepages can't be freed because struct
 	 * pages for tail pages are required but they don't exist.
 	 */
-	if (move_flag && folio_test_hugetlb_vmemmap_optimized(folio))
+	if (move_flag && folio_test_vmemmap_optimized(folio))
 		return 0;
 
 	/*
@@ -2045,7 +2045,7 @@ void folio_clear_hugetlb_hwpoison(struct
 {
 	if (folio_test_hugetlb_raw_hwp_unreliable(folio))
 		return;
-	if (folio_test_hugetlb_vmemmap_optimized(folio))
+	if (folio_test_vmemmap_optimized(folio))
 		return;
 	folio_clear_hwpoison(folio);
 	folio_free_raw_hwp(folio, true);
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

powerpc-mm-make-vmemmap_populate_compound_pages-static.patch
powerpc-mm-drop-powerpc-vmemmap_can_optimize.patch
mm-sparse-vmemmap-drop-vmemmap_can_optimize.patch
mm-sparse-vmemmap-drop-pgmap-from-vmemmap-population-apis.patch
mm-hugetlb_vmemmap-fix-hwpoison-state-races-during-optimization.patch
mm-hugetlb_vmemmap-fix-pmd-split-tlb-flush-race.patch
mm-hugetlb_vmemmap-fix-deadlock-during-pmd-split.patch
mm-list_lru-fix-potential-infinite-loop-on-xa-node-allocation-failure.patch
mm-mm_init-verify-zones-for-template-initialized-pages.patch
mm-mm_init-factor-out-common-struct-page-initialization.patch
mm-mm_init-simplify-zone-device-page-initialization.patch
mm-mm_init-factor-out-compound-page-initialization.patch
mm-hugetlb-drop-boot-time-hvo-handling-for-gigantic-folios.patch
mm-hugetlb-initialize-all-struct-pages-for-bootmem-hugepages.patch
mm-hugetlb-use-common-compound-page-initialization-helper.patch
mm-mm_init-make-__init_single_page-static.patch
mm-cma-centralize-cma-pageblock-initialization.patch
mm-cma-localize-init_cma_pageblock-to-cmac.patch
mm-mm_init-move-pageblock-migratetype-init-to-memmap-helpers.patch
kmsan-encapsulate-per-page-metadata-access.patch
mm-page_ext-fix-client-data-alignment.patch
mm-page_ext-always-use-vmalloc-for-section-page-extensions.patch
mm-page_ext-use-common-allocation-and-initialization-entry-points.patch
mm-page_ext-allocate-page-extensions-early-for-sparsemem.patch
mm-page_ext-inline-unchecked-page-extension-lookup.patch
kmsan-fix-metadata-loss-during-hugetlb-struct-page-reinitialization.patch
mm-hugetlb_vmemmap-remove-the-vmemmap-savings-boot-message.patch
mm-hugetlb_vmemmap-fold-vmemmap_should_optimize-into-its-callers.patch
mm-hugetlb_vmemmap-drop-the-redundant-hstate-argument.patch
mm-hugetlb_vmemmap-open-code-free_vmemmap_page.patch
mm-hugetlb_vmemmap-drop-obsolete-restore-refcount-warning.patch
mm-vmemmap-optimization-centralize-the-vmemmap-optimization-support-check.patch
mm-memory-failure-fix-races-when-handling-free-hugetlb-folios.patch
mm-move-max_folio_vmemmap_align-to-mmzoneh.patch
xen-grant-table-reject-compound-pages-in-xen_page_foreign.patch
mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages.patch
mm-hugetlb_vmemmap-remove-hpg_vmemmap_optimized.patch

