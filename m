Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798414;
	b=JLIVI+xlcp2lQBtVzCY7wtP5VRax71UQL7axVpwFxAJZe63e05WRFL8LSs9EjY3SPmpr
	 g5sH5sNYsPaNI4UjXPLg5RpiFU3nKhF9EykKDSsdKSgGEVhPMa+Ssbcwce+OrDNL0jHdP
	 +zWoOu2pMnx0EUCFxQwtoiErV5z62aYsdtr3L1LwtHqeOxvB7/9aZ0qrX0Ht8HtjLi4iJ
	 x4SPciOF23W1ZrhD6C2NOEkfIfIquOTR2uelTWYVqzsbAeUR6ucXaaRLtYJJaIKywiP+3
	 V/VXD2THzdVnNr77DuQ2Bk17Eumllvbk3viSLV6JE/yHLGKNTrydF/JpHiSGPrnAIfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798414;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=7etb7PVQMFFwaSPXnqcDtQacEIFOD1r2fP0+RODJJVQ=;
	b=Cm/XNbYLU6H/jQYKFTPEzf60qHB15j/vx0evnbzUY0KMiXS8dU94X12v8WCFEGE3/ueu
	 10b2cLcpVQPrhRvahnSaSJcSBmwY02Sb3+cIH29Tol916z8h0+dNBk8GQGvO0oHRx+Yqf
	 z/kTK1S3W9LnqKKotjhij7Bc8D8qGC/5S3cY6MRE4XsyV1qDVgZGTYhH0siN4Ib+KU9fD
	 89iPzyaN069QlKLl9mdockaOyzXeXAUNgbpkX18a0wYSR6NXK+CPmtYU+nS956ADx4fWp
	 o9omAZjKJXgg1Qf6RwBLJ5eFGv46DU1cZqJDzdwRLxkWc8AgOx10uR6OJm8wZf1wFPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DRTb0LDH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6261F606A68C
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 06:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DRTb0LDH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D7541F0092B;
	Wed,  9 Dec 2026 06:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796798414;
	bh=7etb7PVQMFFwaSPXnqcDtQacEIFOD1r2fP0+RODJJVQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DRTb0LDH4KhuBZeE/PRyvuE/nXTWLbVGV2yAn0oVJ30z42cQ0D+xua1IHzAbSks+R
	 S9T5ueJ2+hNB9YV7BCVivH2f0P7SuoT0iOMGXVNa+3AEVmXq5boB/QeeFagkgQoyOo
	 Rn7LR+Hi0+byGxyAJU86ceyPSUNHpSrHZ28EMy2w=
Date: Tue, 08 Dec 2026 22:40:13 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,ritesh.list@gmail.com,
	qi.zheng@linux.dev,pavrampu@linux.ibm.com,mpe@ellerman.id.au,
	maddy@linux.ibm.com,lance.yang@linux.dev,david@kernel.org,
	chris@chrisdown.name,aneesh.kumar@linux.ibm.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205032627.4745-6-songmuchun@bytedance.com>
References: <20261205032627.4745-6-songmuchun@bytedance.com>
Subject: + powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides.patch added to mm-unstable branch
Message-Id: <20261209064014.1D7541F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: powerpc/mm: remove radix-specific vmemmap PMD overrides
has been added to the -mm mm-unstable branch.  Its filename is
     powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides.patch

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
Subject: powerpc/mm: remove radix-specific vmemmap PMD overrides
Date: Sat, 05 Dec 2026 11:26:25 +0800

PowerPC radix vmemmap population has private implementations of
vmemmap_set_pmd() and vmemmap_check_pmd() that duplicate the generic
helpers in mm/sparse-vmemmap.c.

Remove the radix-specific overrides so the common helpers are used
instead, along with the per-PTE ptesync in
radix__vmemmap_pte_populate(). Since commit 4edd70ee6a7d
("mm/sparse-vmemmap: flush_cache_vmap() after hotplugging vmemmap"),
the generic sparse vmemmap code calls flush_cache_vmap() after vmemmap
population. On PowerPC, that provides the necessary ptesync.

Link: https://patch.msgid.link/20261205032627.4745-6-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
Cc: Pavithra <pavrampu@linux.ibm.com>
Cc: Qi Zheng <qi.zheng@linux.dev>

 arch/powerpc/mm/book3s64/radix_pgtable.c |   26 ---------------------
 1 file changed, 26 deletions(-)

--- a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides
+++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -978,31 +978,6 @@ int __meminit radix__vmemmap_create_mapp
 	return 0;
 }
 
-int __meminit vmemmap_check_pmd(pmd_t *pmdp, int node,
-				unsigned long addr, unsigned long next)
-{
-	int large = pmd_leaf(*pmdp);
-
-	if (large)
-		vmemmap_verify(pmdp_ptep(pmdp), node, addr, next);
-
-	return large;
-}
-
-void __meminit vmemmap_set_pmd(pmd_t *pmdp, void *p, int node,
-			       unsigned long addr, unsigned long next)
-{
-	pte_t entry;
-	pte_t *ptep = pmdp_ptep(pmdp);
-
-	VM_BUG_ON(!IS_ALIGNED(addr, PMD_SIZE));
-	entry = pfn_pte(__pa(p) >> PAGE_SHIFT, PAGE_KERNEL);
-	set_pte_at(&init_mm, addr, ptep, entry);
-	asm volatile("ptesync": : :"memory");
-
-	vmemmap_verify(ptep, node, addr, next);
-}
-
 static pte_t * __meminit radix__vmemmap_pte_populate(pmd_t *pmdp, unsigned long addr,
 						     int node,
 						     struct vmem_altmap *altmap,
@@ -1053,7 +1028,6 @@ static pte_t * __meminit radix__vmemmap_
 		if (reuse)
 			entry = pte_wrprotect(entry);
 		set_pte_at(&init_mm, addr, pte, entry);
-		asm volatile("ptesync": : :"memory");
 	}
 	return pte;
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

