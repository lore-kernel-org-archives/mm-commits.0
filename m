Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760731;
	b=lEIBsL2sAnLyypHX2Q+PBU7UZGrTtXa8c46HDMYrxPX/urgYOHmVXtyXa40TtZNKYxsb
	 i1f0mSRiHKh3B+Y5q9fOX+hiPsSwvbmMtyqegjuZEMC5R7SizOC6oNkzHCClVzruTfsAj
	 qkQt6jFoFCPUX9lFHJWYHiDNqJiL1RlklWpQ+y239J0OpwMS0rVQ0hSbW6aY5dKqraU5Q
	 +UwBtmehBAZ93ALnyypCC1ZN3YY9GtKjvPdbjPjIp5lIEX5C0meQ+qluJ+sDlyT4H9I3x
	 5jASvLhM0/N8tsT/UhoDTWl3UvDU1BkUkvey8umvK+hUVOTAGwYkRxE946HurHruMuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760731;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=r5gt7S736nFSiLuUQtglkzBfUQ2UePvwJuwRxw4bhHc=;
	b=h3EMX4ua16umPtPNRR9OniZ/aNMgA04iUGWhkfonNIPZ9PN8IOkNvapwJ95B6AKcrJPN
	 +uKBaXJFu0fjdJ+tuXLJvtV+5XcerVrVO5Yz3Oug+HPOqhHWyMpIcCAv4KoiNIvVkxnSG
	 PyGXrPhqRuw7UBqYTttprbfrNChNQEGN3ori+7HsWzrpVEZY75PvXI3g36qTMs0KX2EX3
	 ZZ3dp/3/EVN8CL0WoGugLAd6/nX9yI8FzQfXmQZ81KE2/GGOtTrV9lf/75rSt/1VGxZfr
	 gCg6GQZMj5UJYPZrIg+/qXiEeuBILULf9crBwxfOZDcglbp8fYS40yoNy2PgsCfX/TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=P7j948sq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E26606A32D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 20:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=P7j948sq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E00951F0092B;
	Tue,  8 Dec 2026 20:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796760731;
	bh=r5gt7S736nFSiLuUQtglkzBfUQ2UePvwJuwRxw4bhHc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=P7j948sqBBoTG5oL0D5ncXzJomYYAqsocY2ThDdA/lx/YgGDZ0kmo+6K/zzBlncs1
	 zoeG/ngHrIIOS00xQjK8Daxo1Iib99kVVtYYgkY1EHH0gXX94nLM9e79P/kh1kyraB
	 zP+sS+imqXn9YOLihg+TRUpFvbrCpH2scNBDxS7o=
Date: Tue, 08 Dec 2026 12:12:10 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,sstabellini@kernel.org,
	rppt@kernel.org,qi.zheng@linux.dev,osalvador@suse.de,
	oleksandr_tyshchenko@epam.com,mhocko@suse.com,liam@infradead.org,
	lance.yang@linux.dev,jgross@suse.com,david@kernel.org,azpijr@gmail.com,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208034431.2106799-4-songmuchun@bytedance.com>
References: <20261208034431.2106799-4-songmuchun@bytedance.com>
Subject: + mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages.patch added to mm-new branch
Message-Id: <20261208201210.E00951F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/vmemmap-optimization: track optimization state in shared vmemmap pages
has been added to the -mm mm-new branch.  Its filename is
     mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages.patch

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
Subject: mm/vmemmap-optimization: track optimization state in shared vmemmap pages
Date: Tue, 08 Dec 2026 11:44:30 +0800

Updating HPG_vmemmap_optimized in __hugetlb_vmemmap_optimize_folio()
is subtle and counterintuitive.  The flag cannot simply be set after
optimization succeeds.  When TLB flushing is deferred, accesses can
continue using the old head page after remapping.  The flag must
therefore be set before remapping so that it is copied to the
replacement head page, then cleared if optimization fails.  This
couples the flag update to vmemmap remapping and TLB behavior.

A separate state transfer is required in gather_bootmem_prealloc_node(),
which derives the optimization state from section metadata and copies it
into HPG_vmemmap_optimized before the section state is cleared.  This
extra action is needed only to keep the two representations synchronized.

Reuse PG_owner_priv_1 in the first struct page slot of each shared
backing page to record the optimization state, and provide
folio_test_vmemmap_optimized() as the common query.  This lets consumers
determine the state from the folio's vmemmap instead of maintaining and
transferring a separate copy.

Link: https://patch.msgid.link/20261208034431.2106799-4-songmuchun@bytedance.com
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

 include/linux/page-flags.h           |    3 +++
 include/linux/vmemmap-optimization.h |   12 +++++++++++-
 mm/hugetlb_vmemmap.c                 |   12 ++++++++++--
 mm/sparse-vmemmap.c                  |    6 ++++++
 4 files changed, 30 insertions(+), 3 deletions(-)

--- a/include/linux/page-flags.h~mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages
+++ a/include/linux/page-flags.h
@@ -132,6 +132,9 @@ enum pageflags {
 	/* Some filesystems */
 	PG_checked = PG_owner_priv_1,
 
+	/* Set on the first struct page in a shared vmemmap backing page. */
+	PG_vmemmap_optimized = PG_owner_priv_1,
+
 	/*
 	 * Depending on the way an anonymous folio can be mapped into a page
 	 * table (e.g., single PMD/PUD/CONT of the head page vs. PTE-mapped
--- a/include/linux/vmemmap-optimization.h~mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages
+++ a/include/linux/vmemmap-optimization.h
@@ -11,8 +11,8 @@
 
 #include <linux/align.h>
 #include <linux/log2.h>
+#include <linux/mm.h>
 #include <linux/mmdebug.h>
-#include <linux/mmzone.h>
 
 /* The number of retained vmemmap pages with HVO enabled. */
 #define VMEMMAP_OPTIMIZATION_PAGES		1
@@ -106,4 +106,14 @@ static inline bool vmemmap_optimizable_p
 
 	return (pfn & (nr_pages - 1)) >= VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES;
 }
+
+static inline bool folio_test_vmemmap_optimized(const struct folio *folio)
+{
+	const struct page *page = folio_page(folio, VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES);
+
+	if (!vmemmap_optimizable_order(folio_order(folio)))
+		return false;
+
+	return test_bit(PG_vmemmap_optimized, &page->flags.f);
+}
 #endif /* _LINUX_VMEMMAP_OPTIMIZATION_H */
--- a/mm/hugetlb_vmemmap.c~mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages
+++ a/mm/hugetlb_vmemmap.c
@@ -209,6 +209,11 @@ free_pages:
 	return -ENOMEM;
 }
 
+static inline void ClearPageVmemmapOptimized(struct page *page)
+{
+	clear_bit(PG_vmemmap_optimized, &page->flags.f);
+}
+
 static struct page *vmemmap_dup_page_from_list(const struct page *src,
 		struct list_head *vmemmap_pages)
 {
@@ -216,6 +221,7 @@ static struct page *vmemmap_dup_page_fro
 
 	list_del(&dst->lru);
 	copy_page(page_address(dst), page_address(src));
+	ClearPageVmemmapOptimized(page_address(dst));
 
 	/* Ensure updates to @dst page are visible before set_pte_at(). */
 	smp_wmb();
@@ -331,7 +337,8 @@ static int vmemmap_pteify_folio(const st
  * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is deferred,
  * the lock must remain held until the final TLB flush.
  *
- * Return: %0 on success, negative error code otherwise.
+ * Return: %0 on success, with folio_test_vmemmap_optimized(@folio) returning
+ * true once the TLB flush has completed, or a negative error code otherwise.
  */
 static int vmemmap_optimize_folio(const struct folio *folio,
 		struct list_head *vmemmap_pages, unsigned long flags)
@@ -382,7 +389,8 @@ static int vmemmap_optimize_folio(const
  * tail page back to distinct backing pages allocated for @folio, while
  * non-optimizable entries remain unchanged.
  *
- * Return: %0 on success, negative error code otherwise.
+ * Return: %0 on success, with folio_test_vmemmap_optimized(@folio) returning
+ * false once the TLB flush has completed, or a negative error code otherwise.
  */
 static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 {
--- a/mm/sparse-vmemmap.c~mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages
+++ a/mm/sparse-vmemmap.c
@@ -189,6 +189,11 @@ static __ref struct page **vmemmap_tails
 	return pages;
 }
 
+static inline void SetPageVmemmapOptimized(struct page *page)
+{
+	set_bit(PG_vmemmap_optimized, &page->flags.f);
+}
+
 struct page __ref *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
 {
 	const unsigned int idx = order - VMEMMAP_OPTIMIZATION_MIN_ORDER;
@@ -215,6 +220,7 @@ struct page __ref *vmemmap_shared_tail_p
 		memmap_init_page(page, zone_idx(zone), zone_to_nid(zone));
 		prep_compound_tail(page, NULL, order);
 	}
+	SetPageVmemmapOptimized((struct page *)addr);
 
 	page = virt_to_page(addr);
 	if (cmpxchg(&pages[idx], NULL, page) != NULL) {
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

