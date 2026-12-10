Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942425;
	b=XsRDFof8CEjrHKylWISKjYte2tsB7tgDApaSuzpQaEFy79bXE03cROHQSrEkBPDDRuZB
	 PYEvqn3Bsb+7hHhOxhc1AyLEwR5afc6cYZdwuRgIEBJAo0S+4YjxAf/TRQBVCbUdqNEZ4
	 bjm9x0bnzzHSVkamGHdc8ByfPsO2p4pYtK083fbw/IETUk21XIlTp+iNos9NGYqK3AJ+Z
	 UeJvTPFpMAlSJ62v0BCghp97V3HZcOulCPEDkg8BaOokzNQIokTY0JllsY4CU1VketXfo
	 v3rgFLCmybcHvxl41F5VYQmobRyr9xgWBhhP4/q+Bhwtg1vqgj5SCdk00NEYLdQtbfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942425;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=bm061bC7pWWGs4/1DEDCaip6mKLiiqAw3uAYS5+Q5FM=;
	b=30BuuXm6tmzbmT3odnUcS2c4FrXyhRfpC7Trg/deT4pwzT1ukEMrHim6f2Vz1wMFcMyl
	 zENnxYngM3oKEjVj5ZixGyexR0zYVbJT8PE/UaQizMNr3jd8JaSj9HlJlbWD1obZgiz+7
	 uFjKcABQJTQHoA2uzrmJSCFkkEcN+Tf/8teQUShYiG3cU5BaxPYA0+rMBo4FIuWej3VTc
	 8QfV1zjmlD1VUDpkcq1xgWVSxoukAu2FJ/wscptOOkBosXMoAQ/HQg30FsyPjWjDX1YBm
	 hu0V8GICgWRTsKtBH9x7YswIwWiB+ElGV0jRGFUN5CVe7zRE+xeEutCS8TRnissk8lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="iYWyD/mr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51054606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iYWyD/mr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A7771F0092B;
	Thu, 10 Dec 2026 22:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942425;
	bh=bm061bC7pWWGs4/1DEDCaip6mKLiiqAw3uAYS5+Q5FM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=iYWyD/mrD+DE7MUz3pzQEt814n3tbd/UPoBdHXyR9iXap0Rvn9N2Klf5o8V5bXgXo
	 LDaSmyuqJ2+HMIVobkF7Mqw2K2zkWXEEVfIEZHZzYsnehUZFVrgtyh8dYVg5wdKPvU
	 nwsQi05i8ogLCz9SbMT+wZze4zn8+ZvT7R3t3Dxk=
Date: Thu, 10 Dec 2026 14:40:24 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	rppt@kernel.org,qi.zheng@linux.dev,osalvador@suse.de,osalvador@kernel.org,
	mhocko@suse.com,ljs@kernel.org,lizhe.67@bytedance.com,liam@infradead.org,
	lance.yang@linux.dev,jthoughton@google.com,david@kernel.org,
	balbirs@nvidia.com,apopple@nvidia.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261120100856.16929-8-songmuchun@bytedance.com>
References: <20261120100856.16929-8-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb-use-common-compound-page-initialization-helper.patch removed from -mm tree
Message-Id: <20261210224025.1A7771F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: use common compound page initialization helper
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-use-common-compound-page-initialization-helper.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/hugetlb: use common compound page initialization helper
Date: Fri, 20 Nov 2026 18:08:52 +0800

Boot-time gigantic hugetlb folios currently use a separate path to
initialize their compound struct pages.

Use memmap_init_compound_page() for these folios so that HugeTLB and
ZONE_DEVICE share the common compound page initialization path. This
removes the HugeTLB-specific implementation and improves initialization
performance.

ZONE_DEVICE initializes struct pages by walking one contiguous memory
range. Boot-time HugeTLB instead initializes multiple disjoint ranges,
one for each contiguous hugepage. Measurements showed that memcpy()
performed better than memcpy_nontemporal() for the latter access pattern.
Therefore, use memcpy() for normal memory while retaining
memcpy_nontemporal() for ZONE_DEVICE.

The initialization time for 64 boot-time 1G hugepages with 4K base
pages was measured as follows:

  arch    without this patch  with this patch  reduction
  x86-64          195.60 ms          170.40 ms      12.88%
  arm64           374.40 ms          237.60 ms      36.54%

Link: https://patch.msgid.link/20261120100856.16929-8-songmuchun@bytedance.com
Signed-off-by: Li Zhe <lizhe.67@bytedance.com>
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Co-developed-by: Li Zhe <lizhe.67@bytedance.com>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: James Houghton <jthoughton@google.com>
Cc: Lance Yang <lance.yang@linux.dev>

 mm/hugetlb.c |   52 +------------------------------------------------
 mm/mm_init.c |   10 +++++----
 2 files changed, 8 insertions(+), 54 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-use-common-compound-page-initialization-helper
+++ a/mm/hugetlb.c
@@ -3337,50 +3337,6 @@ static bool __init alloc_bootmem_huge_pa
 	return true;
 }
 
-/* Initialize [start_page:end_page_number] tail struct pages of a hugepage */
-static void __init hugetlb_folio_init_tail_vmemmap(struct folio *folio,
-					struct hstate *h,
-					unsigned long start_page_number,
-					unsigned long end_page_number)
-{
-	enum zone_type zone = folio_zonenum(folio);
-	int nid = folio_nid(folio);
-	struct page *page = folio_page(folio, start_page_number);
-	unsigned long head_pfn = folio_pfn(folio);
-	unsigned long pfn, end_pfn = head_pfn + end_page_number;
-	unsigned int order = huge_page_order(h);
-
-	/*
-	 * As we marked all tail pages with memblock_reserved_mark_noinit(),
-	 * we must initialize them ourselves here.
-	 */
-	for (pfn = head_pfn + start_page_number; pfn < end_pfn; page++, pfn++) {
-		__init_single_page(page, pfn, zone, nid);
-		prep_compound_tail(page, &folio->page, order);
-		set_page_count(page, 0);
-	}
-}
-
-static void __init hugetlb_folio_init_vmemmap(struct folio *folio,
-					      unsigned long pfn,
-					      struct hstate *h,
-					      enum zone_type zone, int nid,
-					      unsigned long nr_pages)
-{
-	struct page *head = &folio->page;
-
-	/*
-	 * This is an open-coded prep_compound_page() whereby we avoid
-	 * walking pages twice by initializing/preparing+freezing them in the
-	 * same go.
-	 */
-	__init_single_page(head, pfn, zone, nid);
-	__folio_set_head(folio);
-	set_page_count(head, 0);
-	hugetlb_folio_init_tail_vmemmap(folio, h, 1, nr_pages);
-	prep_compound_head(head, huge_page_order(h));
-}
-
 /*
  * memblock-allocated pageblocks might not have the migrate type set
  * if marked with the 'noinit' flag. Set it to the default (MIGRATE_MOVABLE)
@@ -3438,8 +3394,7 @@ static void __init gather_bootmem_preall
 		struct folio *folio = (void *)page;
 		const unsigned long pfn = PHYS_PFN(__pa(m));
 		const unsigned long nr_pages = pages_per_huge_page(m->hstate);
-		const enum zone_type zone = zone_idx(pfn_to_zone(pfn, nid));
-		unsigned long nr_struct_pages = nr_pages;
+		const struct zone *zone = pfn_to_zone(pfn, nid);
 
 		h = m->hstate;
 		/*
@@ -3451,10 +3406,7 @@ static void __init gather_bootmem_preall
 		prev_h = h;
 
 		VM_BUG_ON(!hstate_is_gigantic(h));
-
-		if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
-			nr_struct_pages = VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES;
-		hugetlb_folio_init_vmemmap(folio, pfn, h, zone, nid, nr_struct_pages);
+		memmap_init_compound_page(page, pfn, zone, huge_page_order(h));
 		init_new_hugetlb_folio(folio);
 
 		if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
--- a/mm/mm_init.c~mm-hugetlb-use-common-compound-page-initialization-helper
+++ a/mm/mm_init.c
@@ -722,16 +722,18 @@ static void __meminit memmap_init_page_f
 		unsigned long pfn, const struct zone *zone, struct page *template)
 {
 	/*
-	 * Refresh PFN-dependent fields in the template before the non-temporal
-	 * copy, so the destination page does not need cached stores after
-	 * memcpy_nontemporal().
+	 * Refresh PFN-dependent fields in the template before copying it, so
+	 * the destination page does not need follow-up stores.
 	 */
 	set_page_section_from_pfn(template, pfn);
 #ifdef WANT_PAGE_VIRTUAL
 	if (!is_highmem_idx(zone_idx(zone)))
 		set_page_address(template, __va(pfn << PAGE_SHIFT));
 #endif
-	memcpy_nontemporal(page, template, sizeof(*page));
+	if (zone_is_zone_device(zone))
+		memcpy_nontemporal(page, template, sizeof(*page));
+	else
+		memcpy(page, template, sizeof(*page));
 	vmemmap_optimization_verify_zone(page);
 }
 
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

