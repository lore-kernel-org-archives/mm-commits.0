Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942430;
	b=nZYUtzlqoTWTW3VCoTcYzVDQctEbC+pTPfD+ozRce21gY7CjTYaM25+LWfWj3E4Yhv0Q
	 D92qmyuw9MeTypvntzGhmNZFcB24i9KflGgpMRt5uJ6hmTZN+kgMTAVg5P9X7etIgHz6e
	 E53OnTPGlG5FjnHm0EQ5fPtA/T+PMMwZYq0OUo2WPTmHXLpQOLC4MABJbi/Cn1LHmzFYX
	 ljIZQH72dcyiBGc6DT0NmGxagYi7Ql/0db01c9g4aJw1ckVkRH7eh+tY0F/yq46jg4zed
	 +QYz/VxTknJhPPygHT/iFl/nND/v3ATXJJ6oW7tFY0wAXFDWbpASOdtYkPHI8hvXw+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942430;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=SCdhEB6IYEqnpTQJBWmGndsM1ZmIziJTuFca01kk0QA=;
	b=e1BibbN4VBfSd+rGL6IGlJDdBeKkuu4WSwt5+WoXpVPa0mTqjmEFHqjfSLSkWtp9L6It
	 IZXCqaGsDbG9P9yyywB3GqJD/oOnkGUhkO+v04RP5yCr2uuwrU4aSEA+GyvMUhIdgRuBU
	 HwDeFAfQb7ZddZjGaQovS8Pl82o9YJkwapOaVTKUviq58AD4mOhZJosu9bHoHdAyN2AvD
	 /LElSns/CAr3dxQJByAy8D4oApMfSqWk6NpSESNaOGwnjLbQ+nkKEFkPoS4y94C/Aavut
	 usJRTgChPwHBqLUQPMR2cgsTH5EgiXPYA+jOOsxv2pxYRC4ahWCivY1S2fKToh6YyZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZGo5zAhn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D28606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZGo5zAhn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEFAB1F0092B;
	Thu, 10 Dec 2026 22:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942429;
	bh=SCdhEB6IYEqnpTQJBWmGndsM1ZmIziJTuFca01kk0QA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ZGo5zAhn8U/DQ7SXBMb9WqH0VrAAvc46rQAznZScS9xIaEKuAZrG1H0xYMuTAP96J
	 eJ88oqvFh/unNkUwaaCOFtpzdegaG4eNpsECyEeeVYjRMLHGWZfv5ilU/JhRg8PSmP
	 kiF/o/j9nudCDHgJeQMTaubO3jESyenHp0kajVtw=
Date: Thu, 10 Dec 2026 14:40:29 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	rppt@kernel.org,qi.zheng@linux.dev,osalvador@suse.de,osalvador@kernel.org,
	mhocko@suse.com,ljs@kernel.org,lizhe.67@bytedance.com,liam@infradead.org,
	lance.yang@linux.dev,jthoughton@google.com,david@kernel.org,
	balbirs@nvidia.com,apopple@nvidia.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261120100856.16929-12-songmuchun@bytedance.com>
References: <20261120100856.16929-12-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-mm_init-move-pageblock-migratetype-init-to-memmap-helpers.patch removed from -mm tree
Message-Id: <20261210224029.CEFAB1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mm_init: move pageblock migratetype init to memmap helpers
has been removed from the -mm tree.  Its filename was
     mm-mm_init-move-pageblock-migratetype-init-to-memmap-helpers.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/mm_init: move pageblock migratetype init to memmap helpers
Date: Fri, 20 Nov 2026 18:08:56 +0800

ZONE_DEVICE memmap initialization already initializes pageblock
migratetype after all struct pages have been initialized, while hugetlb
bootmem folios have their own duplicate bootmem-specific initialization.

Move the MIGRATE_MOVABLE pageblock initialization into the frozen memmap
initialization helpers instead, so the ZONE_DEVICE and hugetlb bootmem
paths can share the same initialization.

The old hugetlb_bootmem_init_migratetype() skipped CMA folios via
folio_test_hugetlb_cma(), but the shared helper always initializes
pageblocks as MIGRATE_MOVABLE. This is safe because cma_activate_area()
later overrides the migratetype for CMA pageblocks.

Link: https://patch.msgid.link/20261120100856.16929-12-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Acked-by: Qi Zheng <qi.zheng@linux.dev>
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

 mm/hugetlb.c |   25 -------------------------
 mm/mm_init.c |   11 ++++++-----
 2 files changed, 6 insertions(+), 30 deletions(-)

--- a/mm/hugetlb.c~mm-mm_init-move-pageblock-migratetype-init-to-memmap-helpers
+++ a/mm/hugetlb.c
@@ -3337,30 +3337,6 @@ static bool __init alloc_bootmem_huge_pa
 	return true;
 }
 
-/*
- * memblock-allocated pageblocks might not have the migrate type set
- * if marked with the 'noinit' flag. Set it to the default (MIGRATE_MOVABLE)
- * here, or MIGRATE_CMA if this was a page allocated through an early CMA
- * reservation.
- *
- * In case of vmemmap optimized folios, the tail vmemmap pages are mapped
- * read-only, but that's ok - for sparse vmemmap this does not write to
- * the page structure.
- */
-static void __init hugetlb_bootmem_init_migratetype(struct folio *folio,
-							  struct hstate *h)
-{
-	unsigned long nr_pages = pages_per_huge_page(h), i;
-
-	WARN_ON_ONCE(!pageblock_aligned(folio_pfn(folio)));
-
-	for (i = 0; i < nr_pages; i += pageblock_nr_pages) {
-		if (!folio_test_hugetlb_cma(folio))
-			init_pageblock_migratetype(folio_page(folio, i),
-					  MIGRATE_MOVABLE, false);
-	}
-}
-
 static void __init prep_and_add_bootmem_folios(struct hstate *h,
 					struct list_head *folio_list)
 {
@@ -3368,7 +3344,6 @@ static void __init prep_and_add_bootmem_
 	struct folio *folio, *tmp_f;
 
 	list_for_each_entry_safe(folio, tmp_f, folio_list, lru) {
-		hugetlb_bootmem_init_migratetype(folio, h);
 		/* Subdivide locks to achieve better parallel performance */
 		spin_lock_irqsave(&hugetlb_lock, flags);
 		account_new_hugetlb_folio(h, folio);
--- a/mm/mm_init.c~mm-mm_init-move-pageblock-migratetype-init-to-memmap-helpers
+++ a/mm/mm_init.c
@@ -757,6 +757,9 @@ void __meminit memmap_init_compound_page
 	for (unsigned long i = 1; i < nr_pages; i++)
 		memmap_init_page_from_template(head + i, pfn + i, zone, &template);
 	prep_compound_head(head, order);
+
+	pageblock_migratetype_init_range(pfn, 1UL << order, MIGRATE_MOVABLE,
+					 /* isolate */ false, /* atomic */ false);
 }
 
 struct zone __meminit *pfn_to_zone(unsigned long pfn, int nid)
@@ -1110,6 +1113,9 @@ static void memmap_init_zone_device_page
 		if (IS_ALIGNED(pfn, PAGES_PER_SECTION))
 			cond_resched();
 	}
+
+	pageblock_migratetype_init_range(start, end - start, MIGRATE_MOVABLE,
+					 /* isolate */ false, /* atomic */ false);
 }
 
 void __ref memmap_init_zone_device(struct zone *zone,
@@ -1147,13 +1153,8 @@ void __ref memmap_init_zone_device(struc
 
 		memmap_init_compound_page(head, pfn, zone, pgmap->vmemmap_shift);
 		memmap_init_zone_device_folio(page_folio(head), pgmap);
-		if (IS_ALIGNED(pfn, PAGES_PER_SECTION))
-			cond_resched();
 	}
 out:
-	pageblock_migratetype_init_range(start_pfn, nr_pages, MIGRATE_MOVABLE,
-					 /* isolate */ false, /* atomic */ false);
-
 	pr_debug("%s initialised %lu pages in %ums\n", __func__,
 		nr_pages, jiffies_to_msecs(jiffies - start));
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

