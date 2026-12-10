Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942423;
	b=zRrfVwgXcFUPrPc/uAhgdxJIrv3oYTt5F6Pd9Ox8vzBmMwzBuqBq0BZ6K5ms+iuTi0sE
	 BcBVmB8mXEQwLDxJL/U8tJirzWnloLYvWjBl5ZE/mSrDX9gW4Z9EPHze9owH9XIDYl64J
	 I2VLX2lNE6vk8pf4AL7j8Z7d/E/rDocmQb51QXfvjKmcquxUkLX+VIlM+zWvLeEAIlIAN
	 ORU2mTNgtTNHAHO9ANF2n8oFHWf+LOpWyzlR1MBaeJ1JN2Yps3HhvyZnO+7OTJ3vM7fl4
	 9W+dt2UY0gz7WzC4J/R/0CVSVVk6VlWDvjp16jnmdCU9KmN3U5QrStwvXqQ5rUnzamA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942423;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=uA8//yhf2rooTsxQIJVw3kPmwmEf7/NnCaOVGlFDFo4=;
	b=wamI34WsMYULGPKhBGoDGdqm1pgCt6KMmbmo8Vt+tHXuRobc+KACt2gH3h3tFF3v3FJE
	 nBr9zGgbqgY7vENxfUcLy3PZKr32LlWVOIGKLuvwGKOTdy8r2wbECZx/IdjOo4RXiE8ar
	 4nvRh6IdD3omRrHjECOGvjAKoHNh8hPVGIrCNPK/u9t/Hh4+f1pwW/9ZolvcbKS7zHgGJ
	 oJvUy6O9VQ5osu9f09CTYkDlTHBd9r2V+I7P+BJVwWgVYrq+7q/CcCJWzzuVW1J/Oq29U
	 /nQ8BFAveegWFTqwCkp/UWkrdTr44ubW1RforJp3tafDZt8NtXc9j87wGdx78lJbFdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zw5xorWy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03AF606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zw5xorWy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE8801F0092B;
	Thu, 10 Dec 2026 22:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942422;
	bh=uA8//yhf2rooTsxQIJVw3kPmwmEf7/NnCaOVGlFDFo4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=zw5xorWyYd8dkz+zg71+UCoksFxBwZB9Zovzeii4bSENIcuPu5cHaotNIUOl2mniS
	 WCZtivPDhpJsEcAFipAHYdTA7+W+bEH7jaW+w5BxeHnkZVq2WV5N6whQZb/Jqlq/lI
	 yMM+V0cxljIjoDVkL4RnaUFjTI+lnP4AGoPpNg7w=
Date: Thu, 10 Dec 2026 14:40:22 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	rppt@kernel.org,qi.zheng@linux.dev,osalvador@suse.de,osalvador@kernel.org,
	mhocko@suse.com,ljs@kernel.org,lizhe.67@bytedance.com,liam@infradead.org,
	lance.yang@linux.dev,jthoughton@google.com,david@kernel.org,
	balbirs@nvidia.com,apopple@nvidia.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261120100856.16929-6-songmuchun@bytedance.com>
References: <20261120100856.16929-6-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb-drop-boot-time-hvo-handling-for-gigantic-folios.patch removed from -mm tree
Message-Id: <20261210224022.BE8801F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: drop boot-time HVO handling for gigantic folios
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-drop-boot-time-hvo-handling-for-gigantic-folios.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/hugetlb: drop boot-time HVO handling for gigantic folios
Date: Fri, 20 Nov 2026 18:08:50 +0800

HugeTLB HVO is currently supported on x86-64, riscv64, and LoongArch.
On x86-64 and riscv64, gigantic HugeTLB pages are larger than the
section size, so the existing section-based vmemmap optimization
infrastructure is already sufficient to cover the whole folio.  On
LoongArch, HugeTLB HVO is supported without gigantic HugeTLB pages.

Therefore, boot-time HugeTLB HVO folios can rely on the section-based
vmemmap optimization infrastructure directly, without the extra bulk
optimization and fallback handling.

Link: https://patch.msgid.link/20261120100856.16929-6-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Li Zhe <lizhe.67@bytedance.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: James Houghton <jthoughton@google.com>
Cc: Lance Yang <lance.yang@linux.dev>

 mm/hugetlb.c         |   25 +++++++------------------
 mm/hugetlb_vmemmap.c |   19 +------------------
 2 files changed, 8 insertions(+), 36 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-drop-boot-time-hvo-handling-for-gigantic-folios
+++ a/mm/hugetlb.c
@@ -3420,21 +3420,7 @@ static void __init prep_and_add_bootmem_
 	unsigned long flags;
 	struct folio *folio, *tmp_f;
 
-	/* Send list for bulk vmemmap optimization processing */
-	hugetlb_vmemmap_optimize_folios(h, folio_list);
-
 	list_for_each_entry_safe(folio, tmp_f, folio_list, lru) {
-		if (!folio_test_hugetlb_vmemmap_optimized(folio)) {
-			/*
-			 * If HVO fails, initialize all tail struct pages
-			 * We do not worry about potential long lock hold
-			 * time as this is early in boot and there should
-			 * be no contention.
-			 */
-			hugetlb_folio_init_tail_vmemmap(folio, h,
-					VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES,
-					pages_per_huge_page(h));
-		}
 		hugetlb_bootmem_init_migratetype(folio, h);
 		/* Subdivide locks to achieve better parallel performance */
 		spin_lock_irqsave(&hugetlb_lock, flags);
@@ -3458,6 +3444,8 @@ static void __init gather_bootmem_preall
 		struct page *page = virt_to_page(m);
 		struct folio *folio = (void *)page;
 		const unsigned long pfn = folio_pfn(folio);
+		const unsigned long nr_pages = pages_per_huge_page(m->hstate);
+		unsigned long nr_struct_pages = nr_pages;
 
 		h = m->hstate;
 		/*
@@ -3471,13 +3459,14 @@ static void __init gather_bootmem_preall
 		VM_BUG_ON(!hstate_is_gigantic(h));
 		WARN_ON(folio_ref_count(folio) != 1);
 
-		hugetlb_folio_init_vmemmap(folio, h,
-					   VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES);
+		if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
+			nr_struct_pages = VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES;
+		hugetlb_folio_init_vmemmap(folio, h, nr_struct_pages);
 		init_new_hugetlb_folio(folio);
 
 		if (vmemmap_optimizable_order(pfn_to_section_compound_order(pfn)))
 			folio_set_hugetlb_vmemmap_optimized(folio);
-		section_set_compound_order_range(pfn, folio_nr_pages(folio), 0);
+		section_set_compound_order_range(pfn, nr_pages, 0);
 
 		list_add(&folio->lru, &folio_list);
 
@@ -3492,7 +3481,7 @@ static void __init gather_bootmem_preall
 		if (hugetlb_early_cma(h))
 			folio_set_hugetlb_cma(folio);
 		else
-			adjust_managed_page_count(page, pages_per_huge_page(h));
+			adjust_managed_page_count(page, nr_pages);
 		cond_resched();
 	}
 
--- a/mm/hugetlb_vmemmap.c~mm-hugetlb-drop-boot-time-hvo-handling-for-gigantic-folios
+++ a/mm/hugetlb_vmemmap.c
@@ -565,7 +565,6 @@ static int hugetlb_vmemmap_pteify_folio(
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list)
 {
 	struct folio *folio;
-	unsigned long nr_to_optimize = 0;
 	LIST_HEAD(vmemmap_pages);
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
@@ -574,18 +573,7 @@ void hugetlb_vmemmap_optimize_folios(str
 
 	down_write(&vmemmap_remap_rwsem);
 	list_for_each_entry(folio, folio_list, lru) {
-		int ret;
-
-		/*
-		 * Bootmem gigantic folios may already be marked optimized when
-		 * their vmemmap layout was prepared earlier, so skip them here.
-		 */
-		if (folio_test_hugetlb_vmemmap_optimized(folio))
-			continue;
-
-		nr_to_optimize++;
-
-		ret = hugetlb_vmemmap_pteify_folio(h, folio, flags);
+		int ret = hugetlb_vmemmap_pteify_folio(h, folio, flags);
 
 		/*
 		 * Splitting the PMD requires allocating a page, thus let's fail
@@ -597,11 +585,6 @@ void hugetlb_vmemmap_optimize_folios(str
 			break;
 	}
 
-	if (!nr_to_optimize) {
-		up_write(&vmemmap_remap_rwsem);
-		return;
-	}
-
 	flush_tlb_all();
 	downgrade_write(&vmemmap_remap_rwsem);
 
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

