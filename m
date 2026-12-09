Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798416;
	b=YWQF1Poxhty+aunUIgJOr1kOUld/5XIlEHIvuwAYEOOZ7fuKSovHW4YqkEA5Faf7MU0P
	 N/4pf+3SAUWuLtF0BrpP8lk6+MR0U5MaY1Z9xu+m9I7+P65bFjZNz9tgm7UTM7IhYpega
	 iYaw2uhAizY94AoVO67YLjuWrrwji1NM8kqa36cnMU2DD2yEHdDKwEEpELc45ugM1Z+qL
	 Gew1CaGgqBLUJq1n32uYbpkO2P1x9SJRVOmfL1XSQuqygl9xRvedhHY1AAUxvSt3nX5D5
	 fMX7iazp3PwhXcht8+QveZFFUN+29MayvawbAJ3U+nGGcueCHKZmxninFYPSrl0StIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798416;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=cNzpnBCPiQ3wCneISdOINhlCZPL0xOyFgqgYrR6Tf1E=;
	b=RR0ubu2IgIMcjmcTqEAn0/IRsjjESK0US/9QJOHZeLX/uwK1j4g/Oq0ylzTUp/T3Ofu6
	 s73BmNyjGu+3BOU+snE+089eXhErvhSaN+xlDvCNcmvScUQ/L3ok0NHNdwiaH347zfwld
	 upjQlZq+8H/MbHP7bVrnRYX9VfK8F/iVrm0VGb3N64TCtb9usZeeO57GMsOIOubJHDGs5
	 Z+QaK3pXcM16EQXWp9WmrSaPvQ8Z4Utml28ceYSbmsDzi3Q6h95ou7ROcEsup2vnKkUg4
	 jAEqjZHqH/lXkeEWFGXqKysVq0SiOajo8QyTsr9BbocOmKEZgBzz8csi8Ki6JQMqJGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=rN0cKJPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F25606A338
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 06:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=rN0cKJPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BAB91F0092B;
	Wed,  9 Dec 2026 06:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796798416;
	bh=cNzpnBCPiQ3wCneISdOINhlCZPL0xOyFgqgYrR6Tf1E=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=rN0cKJPhePv4HX1wFoOFOLmoRhX4o/q2fcyam2A2tC6JRfcNL++VYjRVlegAaY/IL
	 uV38GBjjxO0I04B6dkjMNEv+cnZxv0Kz6i+5lLZ4xaK00Xc8qdFV/p1ZVHYO11COI3
	 RG5qdws/g467tEb78MwqjBtk9yiiJo655jDG/uvM=
Date: Tue, 08 Dec 2026 22:40:15 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,ritesh.list@gmail.com,
	qi.zheng@linux.dev,pavrampu@linux.ibm.com,mpe@ellerman.id.au,
	maddy@linux.ibm.com,lance.yang@linux.dev,david@kernel.org,
	chris@chrisdown.name,aneesh.kumar@linux.ibm.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205050238.35554-1-songmuchun@bytedance.com>
References: <20261205050238.35554-1-songmuchun@bytedance.com>
Subject: + powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix.patch added to mm-unstable branch
Message-Id: <20261209064016.5BAB91F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix
has been added to the -mm mm-unstable branch.  Its filename is
     powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix.patch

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
Subject: powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix
Date: Sat,  5 Dec 2026 13:02:38 +0800

Removing the PowerPC radix override makes vmemmap_set_pmd() use
virt_to_phys().  With CONFIG_DEBUG_VIRTUAL, that checks pfn_valid() before
sparsemem has necessarily published the backing section's memmap and can
emit repeated warnings during early population.

Use __pa(), matching vmemmap_pte_populate() and the removed override.

Link: https://patch.msgid.link/20261205050238.35554-1-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
Cc: Pavithra <pavrampu@linux.ibm.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Chris Down <chris@chrisdown.name>

 mm/sparse-vmemmap.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/sparse-vmemmap.c~powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix
+++ a/mm/sparse-vmemmap.c
@@ -440,7 +440,7 @@ int __meminit vmemmap_populate_basepages
 void __weak __meminit vmemmap_set_pmd(pmd_t *pmd, void *p, int node,
 				      unsigned long addr, unsigned long next)
 {
-	WARN_ON_ONCE(!pmd_set_huge(pmd, virt_to_phys(p), PAGE_KERNEL));
+	WARN_ON_ONCE(!pmd_set_huge(pmd, __pa(p), PAGE_KERNEL));
 }
 
 int __weak __meminit vmemmap_check_pmd(pmd_t *pmd, int node,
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

