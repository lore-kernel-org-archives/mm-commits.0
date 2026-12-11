Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028907;
	b=45dKe+zdkq6B5Fobn0LO/tK0a9Y2Vd6VbNq9kibMcP0o5RcZSTY24NFWGcSKBSkrOCZE
	 e7Bs7Ay0nr74Tmz1YB0/1DRBWT9TZlGoG8rPFm3KVmeeOvoZ+HwxYyYaLKbTaBR/WXTZv
	 eyyGQvxjzci3seODMyitf19DpnGuD3pBgsqopvKCID01xaWo5txGBdyf5aLSRi/tah0Pb
	 Q6b5bFR8SGGlhidMoi+xU7tXto1qn0cIQv6rp6ZiS81hlVjW+kMqisKKvpsJyXKFcokuN
	 /h9BEf4yipYf9Rv5Hyau2hic2MMAQJ+PUoYFNjWKdGvQJo5+rIaxHgEtgl63hpRV1XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028907;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=IdJzRs23RLkk6P5Ua03479c0oHYqqGSatRl5ifxz5L4=;
	b=MOEKILQztW8xlsOf4o7hy6yMHrPEWOScEZ+sfbdGVXxrNLpviTfUfOmu57ifEnACUokf
	 Up8AEyvYgaPYhx8zeIV5YhiaNikal4i9v6bhTYs2wmOOK8knWtlu/TuGJfekx4hhxg3ks
	 5lGB79EOVQc1rZjDxjoDs4VczozQUgkvC2/L3bHpr8N9Z5Kv6xCVat5uAh/Q6316vLIEi
	 qUcHjO6ByvG175Qhh02e405eXw49pFE/IWLCmQErPzDBknBHDcBNBRXAPK9ToG+oWMqio
	 WXGG/9LXdriM4HtSyo/31AsGeMYf5ST8F9bAmNpYm4E0qbD+0DgocGHpJza780M04cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Vv6CkuU5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D87606A327
	for <mm-commits@vger.kernel.org>; Fri, 11 Dec 2026 22:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Vv6CkuU5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A4921F01562;
	Fri, 11 Dec 2026 22:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797028907;
	bh=IdJzRs23RLkk6P5Ua03479c0oHYqqGSatRl5ifxz5L4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Vv6CkuU5Gzkwic/AFWPXToDUVAFUc4TYQPqOwSt+JNL7aPReiOn6+qTUtoBqECH1j
	 h48HjCfvl5rbB21nIYZ0m8/8BvNMuIN1ELv2x/DNE3rHjWjTfP17xmMP3TlC72+Um2
	 uXQIXOBrjwm6iVsyLo6U+nOMdb9O9uoruj5kb6vk=
Date: Fri, 11 Dec 2026 14:41:46 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211094320.1731184-6-songmuchun@bytedance.com>
References: <20261211094320.1731184-6-songmuchun@bytedance.com>
Subject: + mm-vmemmap-optimization-move-common-helpers-out-of-sparse-vmemmap.patch added to mm-unstable branch
Message-Id: <20261211224147.4A4921F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/vmemmap-optimization: move common helpers out of sparse-vmemmap
has been added to the -mm mm-unstable branch.  Its filename is
     mm-vmemmap-optimization-move-common-helpers-out-of-sparse-vmemmap.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-vmemmap-optimization-move-common-helpers-out-of-sparse-vmemmap.patch

This patch will later appear in the mm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
Subject: mm/vmemmap-optimization: move common helpers out of sparse-vmemmap
Date: Fri, 11 Dec 2026 17:43:18 +0800

The shared tail page allocation, optimized PTE population and section
state helpers are common vmemmap optimization mechanics rather than sparse
vmemmap page-table construction.

Move them to vmemmap-optimization.c so the common implementation has a
single home and sparse-vmemmap.c keeps only the integration points.

No functional change intended.

Link: https://patch.msgid.link/20261211094320.1731184-6-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Lance Yang <lance.yang@linux.dev>

 include/linux/vmemmap-optimization.h |    7 +
 mm/sparse-vmemmap.c                  |  144 ------------------------
 mm/vmemmap-optimization.c            |  149 +++++++++++++++++++++++++
 3 files changed, 156 insertions(+), 144 deletions(-)

--- a/include/linux/vmemmap-optimization.h~mm-vmemmap-optimization-move-common-helpers-out-of-sparse-vmemmap
+++ a/include/linux/vmemmap-optimization.h
@@ -84,6 +84,7 @@ int vmemmap_optimize_folio(const struct
 int vmemmap_restore_folio(const struct folio *folio, unsigned long flags);
 void vmemmap_free_page_list(struct list_head *list);
 struct page *vmemmap_shared_tail_page(unsigned int order, struct zone *zone);
+int vmemmap_optimizable_pte_populate(pte_t *pte, unsigned long addr, int node);
 void section_vmemmap_optimization_disable(unsigned long start, unsigned long end);
 #else
 static inline unsigned int section_compound_order(const struct mem_section *section)
@@ -106,6 +107,12 @@ static inline void section_vmemmap_optim
 {
 }
 
+static inline int vmemmap_optimizable_pte_populate(pte_t *pte, unsigned long addr,
+		int node)
+{
+	return -EOPNOTSUPP;
+}
+
 static inline unsigned int pfn_to_section_compound_order(unsigned long pfn)
 {
 	return 0;
--- a/mm/sparse-vmemmap.c~mm-vmemmap-optimization-move-common-helpers-out-of-sparse-vmemmap
+++ a/mm/sparse-vmemmap.c
@@ -150,150 +150,6 @@ int __meminit section_nr_vmemmap_pages(u
 	return 0;
 }
 
-#ifdef CONFIG_VMEMMAP_OPTIMIZATION
-#define VMEMMAP_OPTIMIZATION_NR_ORDERS	(MAX_FOLIO_ORDER - VMEMMAP_OPTIMIZATION_MIN_ORDER + 1)
-
-static __ref struct page **vmemmap_tails(struct zone *zone)
-{
-	const size_t size = array_size(VMEMMAP_OPTIMIZATION_NR_ORDERS,
-				       sizeof(*zone->vmemmap_tails));
-	struct page **pages = READ_ONCE(zone->vmemmap_tails);
-
-	if (pages)
-		return pages;
-
-	pages = slab_is_available() ? kzalloc_objs(*pages, VMEMMAP_OPTIMIZATION_NR_ORDERS) :
-		memblock_alloc(size, __alignof__(*pages));
-	if (!pages)
-		return NULL;
-
-	if (cmpxchg(&zone->vmemmap_tails, NULL, pages) != NULL) {
-		if (slab_is_available())
-			kfree(pages);
-		else
-			memblock_free(pages, size);
-		pages = READ_ONCE(zone->vmemmap_tails);
-	}
-
-	return pages;
-}
-
-static inline void SetPageVmemmapOptimized(struct page *page)
-{
-	set_bit(PG_vmemmap_optimized, &page->flags.f);
-}
-
-struct page __ref *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
-{
-	const unsigned int idx = order - VMEMMAP_OPTIMIZATION_MIN_ORDER;
-	struct page *page, **pages;
-	void *addr;
-
-	if (WARN_ON_ONCE(idx >= VMEMMAP_OPTIMIZATION_NR_ORDERS))
-		return NULL;
-
-	pages = vmemmap_tails(zone);
-	if (!pages)
-		return NULL;
-
-	page = READ_ONCE(pages[idx]);
-	if (page)
-		return page;
-
-	addr = vmemmap_alloc_block(PAGE_SIZE, zone_to_nid(zone));
-	if (!addr)
-		return NULL;
-
-	for (int i = 0; i < PAGE_SIZE / sizeof(struct page); i++) {
-		page = (struct page *)addr + i;
-		memmap_init_page(page, zone_idx(zone), zone_to_nid(zone));
-		prep_compound_tail(page, NULL, order);
-	}
-	SetPageVmemmapOptimized((struct page *)addr);
-
-	page = virt_to_page(addr);
-	if (cmpxchg(&pages[idx], NULL, page) != NULL) {
-		if (slab_is_available())
-			__free_page(page);
-		else
-			memblock_free(addr, PAGE_SIZE);
-		page = READ_ONCE(pages[idx]);
-	}
-
-	return page;
-}
-
-void __meminit section_vmemmap_optimization_disable(unsigned long start,
-		unsigned long end)
-{
-	unsigned long pfn = page_to_pfn((struct page *)start);
-	unsigned long nr_pages = (end - start) / sizeof(struct page);
-	struct mem_section *section = __pfn_to_section(pfn);
-
-	if (nr_pages < PAGES_PER_SECTION) {
-		VM_WARN_ON_ONCE(section_vmemmap_optimizable(section));
-		return;
-	}
-
-	VM_WARN_ON_ONCE(!IS_ALIGNED(pfn, PAGES_PER_SECTION));
-	VM_WARN_ON_ONCE(nr_pages != PAGES_PER_SECTION);
-	section_set_compound_order(section, 0);
-}
-#endif
-
-static int __meminit vmemmap_optimizable_pte_populate(pte_t *pte,
-		unsigned long addr, int node)
-{
-	const unsigned long pfn = page_to_pfn((struct page *)addr);
-	const unsigned int order = pfn_to_section_compound_order(pfn);
-	pte_t entry = ptep_get(pte);
-	struct zone *zone;
-	struct page *page;
-
-	/*
-	 * Before slab is available, vmemmap optimization is used for early
-	 * system RAM, whose zone can be determined from the PFN.
-	 *
-	 * Once slab is available, only ZONE_DEVICE memory reaches this
-	 * optimized population path. Its zone span has not been initialized
-	 * while its vmemmap is being populated, so pfn_to_zone() cannot be
-	 * used. Obtain ZONE_DEVICE directly from the node instead.
-	 */
-	zone = slab_is_available() ? device_zone(node) : pfn_to_zone(pfn, node);
-	page = vmemmap_shared_tail_page(order, zone);
-	if (!page)
-		return -ENOMEM;
-
-	if (!pte_none(entry))
-		return WARN_ON_ONCE(pte_page(entry) != page) ? -EOPNOTSUPP : 0;
-
-	/*
-	 * During early vmemmap population, the shared tail vmemmap backing
-	 * page is allocated from memblock before its struct page can safely
-	 * participate in page refcounting. Therefore, no reference can be
-	 * held for each shared PTE mapping, and the mappings must be unshared
-	 * before the vmemmap is depopulated.
-	 *
-	 * Once slab is available, the shared backing page is allocated from
-	 * the buddy allocator and can be refcounted. Hold one reference for
-	 * each shared PTE mapping. The architecture vmemmap teardown drops
-	 * the reference through __free_pages() when removing the mapping,
-	 * preventing the backing page from being freed while it is shared.
-	 *
-	 * The backing page may be shared by enough PTE mappings to exhaust
-	 * the positive range of its reference count. Stop populating the
-	 * vmemmap if another reference cannot be acquired.
-	 */
-	if (slab_is_available() && !try_get_page(page))
-		return -EOVERFLOW;
-
-	/* Map the shared tail page as read-only to catch illegal writes. */
-	entry = pfn_pte(page_to_pfn(page), PAGE_KERNEL_RO);
-	set_pte_at(&init_mm, addr, pte, entry);
-
-	return 0;
-}
-
 static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
 		int node, struct vmem_altmap *altmap)
 {
--- a/mm/vmemmap-optimization.c~mm-vmemmap-optimization-move-common-helpers-out-of-sparse-vmemmap
+++ a/mm/vmemmap-optimization.c
@@ -6,15 +6,22 @@
  *
  * See Documentation/mm/vmemmap_dedup.rst
  */
+#include <linux/memblock.h>
 #include <linux/mmdebug.h>
+#include <linux/mmzone.h>
 #include <linux/pagewalk.h>
 #include <linux/pgalloc.h>
 #include <linux/rwsem.h>
+#include <linux/slab.h>
 #include <linux/vmemmap-optimization.h>
 #include <linux/vmstat.h>
 
 #include <asm/tlbflush.h>
 
+#include "internal.h"
+#include "mm_init.h"
+#include "sparse.h"
+
 /**
  * struct vmemmap_remap_walk - walk vmemmap page table
  *
@@ -33,8 +40,150 @@ struct vmemmap_remap_walk {
 	unsigned long		flags;
 };
 
+#define VMEMMAP_OPTIMIZATION_NR_ORDERS	(MAX_FOLIO_ORDER - VMEMMAP_OPTIMIZATION_MIN_ORDER + 1)
+
 DECLARE_RWSEM(vmemmap_remap_rwsem);
 
+static __ref struct page **vmemmap_tails(struct zone *zone)
+{
+	const size_t size = array_size(VMEMMAP_OPTIMIZATION_NR_ORDERS,
+				       sizeof(*zone->vmemmap_tails));
+	struct page **pages = READ_ONCE(zone->vmemmap_tails);
+
+	if (pages)
+		return pages;
+
+	pages = slab_is_available() ? kzalloc_objs(*pages, VMEMMAP_OPTIMIZATION_NR_ORDERS) :
+		memblock_alloc(size, __alignof__(*pages));
+	if (!pages)
+		return NULL;
+
+	if (cmpxchg(&zone->vmemmap_tails, NULL, pages) != NULL) {
+		if (slab_is_available())
+			kfree(pages);
+		else
+			memblock_free(pages, size);
+		pages = READ_ONCE(zone->vmemmap_tails);
+	}
+
+	return pages;
+}
+
+static inline void SetPageVmemmapOptimized(struct page *page)
+{
+	set_bit(PG_vmemmap_optimized, &page->flags.f);
+}
+
+struct page __ref *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
+{
+	const unsigned int idx = order - VMEMMAP_OPTIMIZATION_MIN_ORDER;
+	struct page *page, **pages;
+	void *addr;
+
+	if (WARN_ON_ONCE(idx >= VMEMMAP_OPTIMIZATION_NR_ORDERS))
+		return NULL;
+
+	pages = vmemmap_tails(zone);
+	if (!pages)
+		return NULL;
+
+	page = READ_ONCE(pages[idx]);
+	if (page)
+		return page;
+
+	addr = vmemmap_alloc_block(PAGE_SIZE, zone_to_nid(zone));
+	if (!addr)
+		return NULL;
+
+	for (int i = 0; i < PAGE_SIZE / sizeof(struct page); i++) {
+		page = (struct page *)addr + i;
+		memmap_init_page(page, zone_idx(zone), zone_to_nid(zone));
+		prep_compound_tail(page, NULL, order);
+	}
+	SetPageVmemmapOptimized((struct page *)addr);
+
+	page = virt_to_page(addr);
+	if (cmpxchg(&pages[idx], NULL, page) != NULL) {
+		if (slab_is_available())
+			__free_page(page);
+		else
+			memblock_free(addr, PAGE_SIZE);
+		page = READ_ONCE(pages[idx]);
+	}
+
+	return page;
+}
+
+void __meminit section_vmemmap_optimization_disable(unsigned long start,
+		unsigned long end)
+{
+	unsigned long pfn = page_to_pfn((struct page *)start);
+	unsigned long nr_pages = (end - start) / sizeof(struct page);
+	struct mem_section *section = __pfn_to_section(pfn);
+
+	if (nr_pages < PAGES_PER_SECTION) {
+		VM_WARN_ON_ONCE(section_vmemmap_optimizable(section));
+		return;
+	}
+
+	VM_WARN_ON_ONCE(!IS_ALIGNED(pfn, PAGES_PER_SECTION));
+	VM_WARN_ON_ONCE(nr_pages != PAGES_PER_SECTION);
+	section_set_compound_order(section, 0);
+}
+
+int __meminit vmemmap_optimizable_pte_populate(pte_t *pte, unsigned long addr,
+		int node)
+{
+	const unsigned long pfn = page_to_pfn((struct page *)addr);
+	const unsigned int order = pfn_to_section_compound_order(pfn);
+	pte_t entry = ptep_get(pte);
+	struct zone *zone;
+	struct page *page;
+
+	/*
+	 * Before slab is available, vmemmap optimization is used for early
+	 * system RAM, whose zone can be determined from the PFN.
+	 *
+	 * Once slab is available, only ZONE_DEVICE memory reaches this
+	 * optimized population path. Its zone span has not been initialized
+	 * while its vmemmap is being populated, so pfn_to_zone() cannot be
+	 * used. Obtain ZONE_DEVICE directly from the node instead.
+	 */
+	zone = slab_is_available() ? device_zone(node) : pfn_to_zone(pfn, node);
+	page = vmemmap_shared_tail_page(order, zone);
+	if (!page)
+		return -ENOMEM;
+
+	if (!pte_none(entry))
+		return WARN_ON_ONCE(pte_page(entry) != page) ? -EOPNOTSUPP : 0;
+
+	/*
+	 * During early vmemmap population, the shared tail vmemmap backing
+	 * page is allocated from memblock before its struct page can safely
+	 * participate in page refcounting. Therefore, no reference can be
+	 * held for each shared PTE mapping, and the mappings must be unshared
+	 * before the vmemmap is depopulated.
+	 *
+	 * Once slab is available, the shared backing page is allocated from
+	 * the buddy allocator and can be refcounted. Hold one reference for
+	 * each shared PTE mapping. The architecture vmemmap teardown drops
+	 * the reference through __free_pages() when removing the mapping,
+	 * preventing the backing page from being freed while it is shared.
+	 *
+	 * The backing page may be shared by enough PTE mappings to exhaust
+	 * the positive range of its reference count. Stop populating the
+	 * vmemmap if another reference cannot be acquired.
+	 */
+	if (slab_is_available() && !try_get_page(page))
+		return -EOVERFLOW;
+
+	/* Map the shared tail page as read-only to catch illegal writes. */
+	entry = pfn_pte(page_to_pfn(page), PAGE_KERNEL_RO);
+	set_pte_at(&init_mm, addr, pte, entry);
+
+	return 0;
+}
+
 static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 			     struct vmemmap_remap_walk *walk)
 {
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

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
mm-sparse-vmemmap-use-page-table-constructors-for-runtime-tables.patch
mm-sparse-vmemmap-align-page-table-helpers-with-core-mm.patch
mm-sparse-vmemmap-introduce-vmemmap_optimizable_pte_populate.patch
mm-sparse-vmemmap-support-pmd-mappings-spanning-sections.patch
powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides.patch
powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix.patch
powerpc-mm-fix-uninitialized-zone_device-struct-pages-with-pmds.patch
powerpc-mm-reuse-generic-hvo-vmemmap-population.patch
mm-hugetlb_vmemmap-generalize-the-self-hosted-vmemmap-comment.patch
mm-hugetlb_vmemmap-rename-vmemmap-page-list-helpers.patch
mm-hugetlb_vmemmap-rename-vmemmap-remap-lock-helpers.patch
mm-vmemmap-optimization-move-folio-vmemmap-remapping-helpers.patch
mm-vmemmap-optimization-move-common-helpers-out-of-sparse-vmemmap.patch
mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static.patch
maintainers-add-vmemmap-optimization-reviewers.patch

