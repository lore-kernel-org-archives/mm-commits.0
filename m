Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760725;
	b=Yr5uwPz6+akeDyXW90H3XpHjojul0EHkzSRwRQD5vwAfKXZ2iDOUOtHXHpSHl850vA9F
	 7AUeyGB9T8HkrZM0ug3DbDyIqeYIGgfZ2Uqrpq6TVvRfOyYyPeo15eazm3Eg3lRIODVp6
	 LkoFSSNfjAbsRPqXBDN0R6YshB9njZmk+cY6fA/HcfAF8Un4MM0znHpXlignQwcfRq0DR
	 9ke2C7k+zlK82Ci/MivEzsOLoabSgsGC5U/l8Ajisp+/gSZbPxHXRX4htZPgV3no7BpuL
	 6Xz8u0ZbVRP/lHsAU/C9ckl0gkMb1XLF4GEkyKIBOwz2G31LLii3RUjW5vBCeUaOzBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760725;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mbd6pho8ryWraM8exz4A32aSTmk2/U+L5mpx1zMl0fA=;
	b=dwPUwul14v8ffoHvcK54OduF8uTsH1Lfzk8XCdkPc20SAeuyNXzPUEOwHldEV1829MzJ
	 iMv8rWU2+bGQ5XggcRiYki8RsEu+VTdgE7/8ltyINUOjHNIkZesKTPheZgqNPDd3oKV7r
	 p6IJCwt0bnq1AeTmkA7f3IRnheNWdvxPvW6mv3RYGnA6kvrH0S5kBvkX5wDolM0t4XwiS
	 WqeDcNpY2Z/F/oONHVmnHyM8vpYUjvZXBApQamO4h5J6qLtV1wbNCAaLxdir1yZQZi4Me
	 PPDVgV+/Ex5aiNvrIYMB/0uyeFFqzDo3SvkqwnAnD9GBgwsb+Uq2eMatz9eg3MBaOgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mJErPJfX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B45606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 20:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mJErPJfX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E87091F0092B;
	Tue,  8 Dec 2026 20:12:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796760725;
	bh=mbd6pho8ryWraM8exz4A32aSTmk2/U+L5mpx1zMl0fA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mJErPJfXJPfpOCrt6AwBm9VgADMbiu6efbt5vwAKPEthUtmZL9xaJzcNpQT+d2MvV
	 Nmu0AAOz6yPmvjGDej3lEYK7TzkB3Nvsoo/BJrvbrDluNSBqN1xgwiCbBCUzIVIEv0
	 8pxpwbKSt7QdnDaAtBkCJ+N0qqENsKo4PC8yvEps=
Date: Tue, 08 Dec 2026 12:12:04 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,sstabellini@kernel.org,
	rppt@kernel.org,qi.zheng@linux.dev,osalvador@suse.de,
	oleksandr_tyshchenko@epam.com,mhocko@suse.com,liam@infradead.org,
	lance.yang@linux.dev,jgross@suse.com,david@kernel.org,azpijr@gmail.com,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208034431.2106799-2-songmuchun@bytedance.com>
References: <20261208034431.2106799-2-songmuchun@bytedance.com>
Subject: + mm-move-max_folio_vmemmap_align-to-mmzoneh.patch added to mm-new branch
Message-Id: <20261208201204.E87091F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
has been added to the -mm mm-new branch.  Its filename is
     mm-move-max_folio_vmemmap_align-to-mmzoneh.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-move-max_folio_vmemmap_align-to-mmzoneh.patch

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
Subject: mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
Date: Tue, 08 Dec 2026 11:44:28 +0800

Patch series "mm: Track vmemmap optimization state in shared backing
pages", v4.

Folio-based vmemmap optimization currently requires HugeTLB to maintain
HPG_vmemmap_optimized separately from the vmemmap mapping.  The runtime
update is counterintuitive: when TLB flushing is deferred, the flag must
be set before remapping so that it is copied to the replacement head
page, then cleared if optimization fails.  Boot-time HugeTLB setup also
needs an explicit transfer from section metadata into the flag.

The same representation is useful to future shared-vmemmap users [1].
The FS-DAX prototype currently determines whether a metadata page still
uses shared backing by looking up its vmemmap PTE and comparing the mapped
backing page with the shared template.  A future revision can instead
test the common flag directly through the vmemmap address, avoiding
page-table identity as the state representation for shared metadata.

Reuse PG_owner_priv_1 in the first struct page slot of each shared
backing page to record the optimization state, and provide
folio_test_vmemmap_optimized() as the common query.  This lets consumers
determine the state from the folio's vmemmap instead of maintaining and
transferring a separate copy.

Patch 1 moves MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h, which lets
vmemmap-optimization.h include linux/mm.h.  Patch 2 makes
xen_page_foreign() reject compound pages, a prerequisite for reusing
PG_owner_priv_1.  Patch 3 introduces the generic state representation and
query.  Patch 4 switches HugeTLB to it and removes the private flag and
its explicit state updates.


This patch (of 4):

Mask-encoded compound_info requires every folio's struct page array to be
naturally aligned to the folio size.  Move MAX_FOLIO_VMEMMAP_ALIGN next to
MAX_FOLIO_NR_PAGES in mmzone.h and gate it on compound_info_has_mask() to
express this requirement directly.

LoongArch and RISC-V include vmemmap-optimization.h only for this macro.
Drop those now-unneeded includes.  This allows vmemmap-optimization.h to
include linux/mm.h in the next patch without creating a circular include on
LoongArch.

Link: https://lore.kernel.org/20261208034431.2106799-1-songmuchun@bytedance.com
Link: https://patch.msgid.link/20261208034431.2106799-2-songmuchun@bytedance.com
Link: https://lore.kernel.org/20260903122128.12264-4-songmuchun@bytedance.com/ [1]
Link: https://lore.kernel.org/20261205121205.83068-1-songmuchun@bytedance.com/ [2]
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Juergen Gross <jgross@suse.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>

 arch/loongarch/include/asm/pgtable.h |    1 -
 arch/riscv/mm/init.c                 |    1 -
 include/linux/mmzone.h               |    2 ++
 include/linux/vmemmap-optimization.h |    9 ---------
 4 files changed, 2 insertions(+), 11 deletions(-)

--- a/arch/loongarch/include/asm/pgtable.h~mm-move-max_folio_vmemmap_align-to-mmzoneh
+++ a/arch/loongarch/include/asm/pgtable.h
@@ -72,7 +72,6 @@
 
 #include <linux/mm_types.h>
 #include <linux/mmzone.h>
-#include <linux/vmemmap-optimization.h>
 #include <asm/fixmap.h>
 #include <asm/sparsemem.h>
 
--- a/arch/riscv/mm/init.c~mm-move-max_folio_vmemmap_align-to-mmzoneh
+++ a/arch/riscv/mm/init.c
@@ -27,7 +27,6 @@
 #include <linux/hugetlb.h>
 #include <linux/kfence.h>
 #include <linux/execmem.h>
-#include <linux/vmemmap-optimization.h>
 
 #include <asm/alternative.h>
 #include <asm/fixmap.h>
--- a/include/linux/mmzone.h~mm-move-max_folio_vmemmap_align-to-mmzoneh
+++ a/include/linux/mmzone.h
@@ -95,6 +95,8 @@
 #endif
 
 #define MAX_FOLIO_NR_PAGES	(1UL << MAX_FOLIO_ORDER)
+#define MAX_FOLIO_VMEMMAP_ALIGN	\
+	(compound_info_has_mask() ? MAX_FOLIO_NR_PAGES * sizeof(struct page) : 0)
 
 enum migratetype {
 	MIGRATE_UNMOVABLE,
--- a/include/linux/vmemmap-optimization.h~mm-move-max_folio_vmemmap_align-to-mmzoneh
+++ a/include/linux/vmemmap-optimization.h
@@ -14,15 +14,6 @@
 #include <linux/mmdebug.h>
 #include <linux/mmzone.h>
 
-/*
- * HugeTLB Vmemmap Optimization (HVO) requires struct pages of the head page to
- * be naturally aligned with regard to the folio size.
- *
- * HVO which is only active if the size of struct page is a power of 2.
- */
-#define MAX_FOLIO_VMEMMAP_ALIGN					\
-	(vmemmap_optimization_supported() ? MAX_FOLIO_NR_PAGES * sizeof(struct page) : 0)
-
 /* The number of retained vmemmap pages with HVO enabled. */
 #define VMEMMAP_OPTIMIZATION_PAGES		1
 #define VMEMMAP_OPTIMIZATION_SIZE		(VMEMMAP_OPTIMIZATION_PAGES * PAGE_SIZE)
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

