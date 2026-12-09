Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798421;
	b=YCjrycwZOKr3al2pUv21agbRCymlgRrge9ys3CEmXH1/pevQavmek78n1cmz4WeIYg7B
	 Mf1GVdAvXKiqWse+3r3VDU8FepTs12XoyP3ll4sVj3gzFy7XofEcLvEUeprtwfyEaoJcT
	 uqUaLxCOSG8XWGauLfVcS/nSNZKRrCaaDJDx71hZ9dW6FU395OH/k4dLiRDzR3yLleG/b
	 L7j0kXsvSGL/cu7Pq0q68iegVeR/yb/Q9Ig5HJotTFFqSZ3ZJ2PZTk3So2yiUCAKKzWs8
	 nwjiGYrHFxRnoNlHyOyu8DB4j8bBuoHdphMK3XYFu7v5rDgUDW3tIn1h2sL3uxoheCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798421;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=fm7K7wjf3baH965U24LIeo6LGsqcfO7AbA88GTpaSWg=;
	b=LBvxdE5H0nOj2uigiTqkeiy88KAbAyzHnszbZtjoioJtnmIFj4FSHw+jA2DkwT2/bMpE
	 wyCIP1zcJIfRzidTNBefpeeczFvfW5YOWoY7RMQvEZzzbMQF1S1Dt3OS9vwLPuatNIgiG
	 uJxvi26WdnOwVgAF46Gg//bHyWwawNrdVdiLSAwPUWVWI+5DjsccQHp7RktZwNyUOWJtl
	 K/ZrU+jX7+MoBCzB8tpg3td2OgTRjr/l7Zefos69+g3gZvnhQQ+FBwONhr1vy5eYjayKQ
	 pex3V4Sr18znWaiQjVpu5v19TO3XWxTHhxe+Coni+NP60vo60OaSb8YqIecOmbUicsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vz9BCAt4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5B1606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 06:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vz9BCAt4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2A761F00936;
	Wed,  9 Dec 2026 06:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796798421;
	bh=fm7K7wjf3baH965U24LIeo6LGsqcfO7AbA88GTpaSWg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=vz9BCAt4VIFeT7k23m2j23FiMR6/rBOaYhF8qqV+vDg7MLgBgY6d6TTcWslroreU7
	 Fx7DjEnGWHVgoYWFOuLrU7WnzUxHzookGCjUHeXTjb/11QviV3hzAK9OxSZKOJYS+j
	 A79REH9xBGTPMpzbWOir62qNRCMfTdrZ7oERw59M=
Date: Tue, 08 Dec 2026 22:40:20 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,ritesh.list@gmail.com,
	qi.zheng@linux.dev,pavrampu@linux.ibm.com,mpe@ellerman.id.au,
	maddy@linux.ibm.com,lance.yang@linux.dev,david@kernel.org,
	chris@chrisdown.name,aneesh.kumar@linux.ibm.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205032627.4745-8-songmuchun@bytedance.com>
References: <20261205032627.4745-8-songmuchun@bytedance.com>
Subject: + powerpc-mm-reuse-generic-hvo-vmemmap-population.patch added to mm-unstable branch
Message-Id: <20261209064020.E2A761F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: powerpc/mm: reuse generic HVO vmemmap population
has been added to the -mm mm-unstable branch.  Its filename is
     powerpc-mm-reuse-generic-hvo-vmemmap-population.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/powerpc-mm-reuse-generic-hvo-vmemmap-population.patch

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
Subject: powerpc/mm: reuse generic HVO vmemmap population
Date: Sat, 05 Dec 2026 11:26:27 +0800

PowerPC radix has a PMD-sized vmemmap mapping that can cover more than
one sparsemem section, so its HVO populate path handled preexisting
ordinary PMD mappings while populating an HVO-capable range.

Now that the generic sparse-vmemmap helper supports that case, switch the
PowerPC HVO path to vmemmap_populate_hugepages() and remove the duplicate
local page-table walk.

Link: https://patch.msgid.link/20261205032627.4745-8-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
Cc: Pavithra <pavrampu@linux.ibm.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>

 arch/powerpc/mm/book3s64/radix_pgtable.c |  148 ++-------------------
 1 file changed, 15 insertions(+), 133 deletions(-)

--- a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-reuse-generic-hvo-vmemmap-population
+++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -980,8 +980,7 @@ int __meminit radix__vmemmap_create_mapp
 
 static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long addr,
 						     int node,
-						     struct vmem_altmap *altmap,
-						     struct page *reuse)
+						     struct vmem_altmap *altmap)
 {
 	pte_t *pte = pte_offset_kernel(pmdp, addr);
 
@@ -989,44 +988,22 @@ static pte_t * __meminit radix__vmemmap_
 		pte_t entry;
 		void *p;
 
-		if (!reuse) {
-			/*
-			 * make sure we don't create altmap mappings
-			 * covering things outside the device.
-			 */
-			if (altmap && altmap_cross_boundary(altmap, addr, PAGE_SIZE))
-				altmap = NULL;
+		/*
+		 * make sure we don't create altmap mappings
+		 * covering things outside the device.
+		 */
+		if (altmap && altmap_cross_boundary(altmap, addr, PAGE_SIZE))
+			altmap = NULL;
 
-			p = vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
-			if (!p && altmap)
-				p = vmemmap_alloc_block_buf(PAGE_SIZE, node, NULL);
-			if (!p)
-				return NULL;
-			pr_debug("PAGE_SIZE vmemmap mapping\n");
-		} else {
-			/*
-			 * When a PTE/PMD entry is freed from the init_mm
-			 * there's a free_pages() call to this page allocated
-			 * above. Thus this try_get_page() is paired with the
-			 * put_page_testzero() on the freeing path.
-			 * This can only called by certain ZONE_DEVICE path,
-			 * and through vmemmap_populate_compound_pages() when
-			 * slab is available.
-			 *
-			 * Use try_get_page() to prevent the shared page refcount
-			 * from overflowing.
-			 */
-			if (!try_get_page(reuse))
-				return NULL;
-			p = page_to_virt(reuse);
-			pr_debug("Tail page reuse vmemmap mapping\n");
-		}
+		p = vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
+		if (!p && altmap)
+			p = vmemmap_alloc_block_buf(PAGE_SIZE, node, NULL);
+		if (!p)
+			return NULL;
+		pr_debug("PAGE_SIZE vmemmap mapping\n");
 
 		VM_BUG_ON(!PAGE_ALIGNED(addr));
 		entry = pfn_pte(__pa(p) >> PAGE_SHIFT, PAGE_KERNEL);
-		/* Map the shared tail page as read-only to catch illegal writes. */
-		if (reuse)
-			entry = pte_wrprotect(entry);
 		set_pte_at(&init_mm, addr, pte, entry);
 	}
 	return pte;
@@ -1081,10 +1058,6 @@ static inline pte_t *vmemmap_pte_alloc(p
 	return pte_offset_kernel(pmdp, address);
 }
 
-static int __meminit vmemmap_populate_compound_pages(unsigned long start_pfn,
-						     unsigned long start,
-						     unsigned long end, int node);
-
 int __meminit radix__vmemmap_populate(unsigned long start, unsigned long end, int node,
 				      struct vmem_altmap *altmap)
 {
@@ -1098,7 +1071,7 @@ int __meminit radix__vmemmap_populate(un
 	unsigned long pfn = page_to_pfn((struct page *)start);
 
 	if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
-		return vmemmap_populate_compound_pages(pfn, start, end, node);
+		return vmemmap_populate_hugepages(start, end, node, NULL);
 	/*
 	 * If altmap is present, Make sure we align the start vmemmap addr
 	 * to PAGE_SIZE so that we calculate the correct start_pfn in
@@ -1184,7 +1157,7 @@ base_mapping:
 		if (!pte)
 			return -ENOMEM;
 
-		pte = radix__vmemmap_pte_populate(pmd, addr, node, altmap, NULL);
+		pte = radix__vmemmap_pte_populate(pmd, addr, node, altmap);
 		if (!pte)
 			return -ENOMEM;
 
@@ -1193,97 +1166,6 @@ base_mapping:
 	}
 	return 0;
 }
-
-static int __meminit vmemmap_populate_compound_pages(unsigned long start_pfn,
-						     unsigned long start,
-						     unsigned long end, int node)
-{
-	/*
-	 * we want to map things as base page size mapping so that
-	 * we can save space in vmemmap. We could have huge mapping
-	 * covering out both edges.
-	 */
-	unsigned long addr;
-	unsigned long next;
-	pgd_t *pgd;
-	p4d_t *p4d;
-	pud_t *pud;
-	pmd_t *pmd;
-	pte_t *pte;
-	struct page *tail_page;
-	unsigned int order = pfn_to_section_compound_order(start_pfn);
-
-	tail_page = vmemmap_shared_tail_page(order, device_zone(node));
-	if (!tail_page)
-		return -ENOMEM;
-
-	for (addr = start; addr < end; addr = next) {
-
-		pgd = pgd_offset_k(addr);
-		p4d = p4d_offset(pgd, addr);
-		pud = vmemmap_pud_alloc(p4d, node, addr);
-		if (!pud)
-			return -ENOMEM;
-		pmd = vmemmap_pmd_alloc(pud, node, addr);
-		if (!pmd)
-			return -ENOMEM;
-
-		if (pmd_leaf(READ_ONCE(*pmd))) {
-			unsigned long addr_pfn = page_to_pfn((struct page *)addr);
-			struct mem_section *ms = __pfn_to_section(addr_pfn);
-
-			/*
-			 * Existing PMD mappings can cover the edges of a valid
-			 * HVO populate range. They are ordinary vmemmap mappings,
-			 * so the current section must not be treated as HVO-backed
-			 * when its struct pages are initialized later.
-			 */
-			section_set_compound_order(ms, 0);
-			next = pmd_addr_end(addr, end);
-			continue;
-		}
-		pte = vmemmap_pte_alloc(pmd, node, addr);
-		if (!pte)
-			return -ENOMEM;
-		if (!pte_none(*pte)) {
-			/*
-			 * This could be because we already have a compound
-			 * page whose retained vmemmap page was mapped and
-			 * this request fall in those pages.
-			 */
-			next = addr + PAGE_SIZE;
-			continue;
-		} else {
-			unsigned long nr_pages = 1UL << order;
-			unsigned long addr_pfn = page_to_pfn((struct page *)addr);
-			unsigned long pfn_offset = addr_pfn - ALIGN_DOWN(addr_pfn, nr_pages);
-
-			/*
-			 * if the address is aligned to huge page size it is the
-			 * head mapping.
-			 */
-			if (pfn_offset == 0) {
-				/* Populate the head page vmemmap page */
-				pte = radix__vmemmap_pte_populate(pmd, addr, node, NULL, NULL);
-				if (!pte)
-					return -ENOMEM;
-				vmemmap_verify(pte, node, addr, addr + PAGE_SIZE);
-
-				next = addr + PAGE_SIZE;
-				continue;
-			}
-
-			pte = radix__vmemmap_pte_populate(pmd, addr, node, NULL, tail_page);
-			if (!pte)
-				return -ENOMEM;
-			vmemmap_verify(pte, node, addr, addr + PAGE_SIZE);
-
-			next = addr + PAGE_SIZE;
-			continue;
-		}
-	}
-	return 0;
-}
 
 
 #ifdef CONFIG_MEMORY_HOTPLUG
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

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
mm-sparse-vmemmap-use-page-table-constructors-for-runtime-tables.patch
mm-sparse-vmemmap-align-page-table-helpers-with-core-mm.patch
mm-sparse-vmemmap-introduce-vmemmap_optimizable_pte_populate.patch
mm-sparse-vmemmap-support-pmd-mappings-spanning-sections.patch
powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides.patch
powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix.patch
powerpc-mm-fix-uninitialized-zone_device-struct-pages-with-pmds.patch
powerpc-mm-reuse-generic-hvo-vmemmap-population.patch

