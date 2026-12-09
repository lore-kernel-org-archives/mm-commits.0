Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798409;
	b=e57EBjO7JHDvfr1KEyDEZpw2/qIjOdmsw95PA4oT3Lv72DAoKsuAM7l5YOGoWoMHGBzg
	 oBQ1wACCg4RRfiO/rDLnsJqiIOnOqxQkJxP+5q26M+eVe/hbj6QtRFaxDAjfKeevLMVEA
	 mfGam1gsAsnjHO1kb4Rxvynxkv8USsOUIi8PxCRznvTYV1GQEhOO7wPsWFQPj12+DAmoD
	 WX5z4A5mQd2o5AwzT8AGS4R3UNGNfxQdWispB2wLX9yXUcDLSSPLQSMsxYPD7j24XlJR4
	 lGJjn4Eey67T9ZVGlByp8SdNuqSjX/ia6Lrhf1djrnouy5Fs0dQevH7zY/Aso8PomOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798409;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=m3FSiKBD0KPMK0xl2xQmFPf/yQfG0+jfl2V94Xu6TYU=;
	b=yNAr1ofjs12cRlIZohsqx70pjLhyezrP0dZsJw6TACCg8xSGGeAyce5hfa0BJCuT0BGi
	 5Boka3pHiS4Vk8i/2a3SAroFGgBR9O+xKdIeLnSLq+zOuOZ4UCIDWJ1zfjRHqHMosDSkd
	 MELzZxsxxSWsfwL7ds8wjoTutOM/OgcJJsoQ3yj179nkfk9ajw/Tt7S30fiVMkTuuF59n
	 tK/+Yop4tqOMSKi0StjjzCCaBAECn77yd+PgOk948Z5J/aICvY92vEALQU9A82oToodlt
	 myrcPDlQcpFpnVbD0Wf9sgqKMNoZgFuk1bdmljRUQvji15WPMKqqNgFeOu13cTnKRRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RcyuW+Ee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C003A606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 06:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RcyuW+Ee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C24E1F00936;
	Wed,  9 Dec 2026 06:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796798409;
	bh=m3FSiKBD0KPMK0xl2xQmFPf/yQfG0+jfl2V94Xu6TYU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=RcyuW+EedbWbgll7h9lDI5gLbKiT2+PQKjxgKU9R9KjX0BCh1+AsD8rF4pZ3wKrbP
	 LvUCU7uvRdcLuLF5s3USSNRE8CMn9rZKDxuLdbNbocL4RCIeVWocRIvLX/sj4JsMGd
	 e8XeLITstf2fSEUUPT2yS96ii3hXLlEgmYbLBMXc=
Date: Tue, 08 Dec 2026 22:40:09 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,ritesh.list@gmail.com,
	qi.zheng@linux.dev,pavrampu@linux.ibm.com,mpe@ellerman.id.au,
	maddy@linux.ibm.com,lance.yang@linux.dev,david@kernel.org,
	chris@chrisdown.name,aneesh.kumar@linux.ibm.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205032627.4745-4-songmuchun@bytedance.com>
References: <20261205032627.4745-4-songmuchun@bytedance.com>
Subject: + mm-sparse-vmemmap-introduce-vmemmap_optimizable_pte_populate.patch added to mm-unstable branch
Message-Id: <20261209064009.7C24E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
has been added to the -mm mm-unstable branch.  Its filename is
     mm-sparse-vmemmap-introduce-vmemmap_optimizable_pte_populate.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-sparse-vmemmap-introduce-vmemmap_optimizable_pte_populate.patch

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
Subject: mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
Date: Sat, 05 Dec 2026 11:26:23 +0800

Generic vmemmap population rejects existing PTEs in optimized tail
ranges, even when they already map the expected shared tail page.
On PowerPC with 64 KiB pages, multiple sparsemem sections can share
one vmemmap PTE, so successive section population may encounter an
existing shared tail mapping.

Allow an existing optimized PTE to be reused only when it maps the
expected shared tail page, without acquiring another reference.
This is needed before PowerPC radix can switch to the generic HVO
vmemmap population path.

Factor this handling into a separate helper to ease a later move of
the generic vmemmap optimization code into a dedicated source file.

Link: https://patch.msgid.link/20261205032627.4745-4-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Tested-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
Cc: Pavithra <pavrampu@linux.ibm.com>

 mm/sparse-vmemmap.c |   52 +++++++++++++++++++++++-------------------
 1 file changed, 29 insertions(+), 23 deletions(-)

--- a/mm/sparse-vmemmap.c~mm-sparse-vmemmap-introduce-vmemmap_optimizable_pte_populate
+++ a/mm/sparse-vmemmap.c
@@ -241,15 +241,14 @@ void __meminit section_vmemmap_optimizat
 }
 #endif
 
-static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
-		struct vmem_altmap *altmap)
+static int __meminit vmemmap_optimizable_pte_populate(pte_t *pte,
+		unsigned long addr, int node)
 {
+	const unsigned long pfn = page_to_pfn((struct page *)addr);
+	const unsigned int order = pfn_to_section_compound_order(pfn);
+	pte_t entry = ptep_get(pte);
 	struct zone *zone;
 	struct page *page;
-	const unsigned int order = pfn_to_section_compound_order(pfn);
-
-	if (!vmemmap_optimizable_pfn(pfn, order))
-		return vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
 
 	/*
 	 * Before slab is available, vmemmap optimization is used for early
@@ -263,7 +262,10 @@ static __meminit void *vmemmap_alloc_pte
 	zone = slab_is_available() ? device_zone(node) : pfn_to_zone(pfn, node);
 	page = vmemmap_shared_tail_page(order, zone);
 	if (!page)
-		return NULL;
+		return -ENOMEM;
+
+	if (!pte_none(entry))
+		return WARN_ON_ONCE(pte_page(entry) != page) ? -EOPNOTSUPP : 0;
 
 	/*
 	 * During early vmemmap population, the shared tail vmemmap backing
@@ -283,31 +285,35 @@ static __meminit void *vmemmap_alloc_pte
 	 * vmemmap if another reference cannot be acquired.
 	 */
 	if (slab_is_available() && !try_get_page(page))
-		return NULL;
+		return -EOVERFLOW;
 
-	return page_address(page);
+	/* Map the shared tail page as read-only to catch illegal writes. */
+	entry = pfn_pte(page_to_pfn(page), PAGE_KERNEL_RO);
+	set_pte_at(&init_mm, addr, pte, entry);
+
+	return 0;
 }
 
 static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
 		int node, struct vmem_altmap *altmap)
 {
-	unsigned long pfn = page_to_pfn((struct page *)addr);
+	const unsigned long pfn = page_to_pfn((struct page *)addr);
 	const unsigned int order = pfn_to_section_compound_order(pfn);
+	pte_t entry;
+	void *vaddr;
+
+	if (vmemmap_optimizable_pfn(pfn, order))
+		return vmemmap_optimizable_pte_populate(pte, addr, node);
 
-	if (pte_none(ptep_get(pte))) {
-		pte_t entry;
-		void *p = vmemmap_alloc_pte(pfn, node, altmap);
-
-		if (!p)
-			return -ENOMEM;
-
-		entry = pfn_pte(PHYS_PFN(__pa(p)), PAGE_KERNEL);
-		/* Map the shared tail page as read-only to catch illegal writes. */
-		if (vmemmap_optimizable_pfn(pfn, order))
-			entry = pte_wrprotect(entry);
-		set_pte_at(&init_mm, addr, pte, entry);
-	} else if (WARN_ON_ONCE(vmemmap_optimizable_pfn(pfn, order)))
+	if (!pte_none(ptep_get(pte)))
+		return 0;
+
+	vaddr = vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
+	if (!vaddr)
 		return -ENOMEM;
+	entry = pfn_pte(PHYS_PFN(__pa(vaddr)), PAGE_KERNEL);
+	set_pte_at(&init_mm, addr, pte, entry);
+
 	return 0;
 }
 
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

