Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065621;
	b=Ain7KpyLi5tBIzFgxjTBSIRLvXClr2mVeoq4XcR0p8j9DSy/ugQ+y6GGFfOx3oXqsZdC
	 J+gsAYQG3bOX8ocInb/5MbgDGL8BiDxcuUt+J5gHXA/f5vZH2NKJJv77pp3jHktsHixJc
	 htXC4MGCY1ZucPLt/UGKIB0RU9MyeX58umvoqGhYN+V+xVNWHIrJGmwcX9y1i8bVqnrQm
	 rv4dnnMdASTNODf99YUWInEO0AkPPWPy9mF3JYUFVe9dPf/Jgq5zQxMAG6MUKW73V4duA
	 qm8xf6aXZXNpo6xWT09/YhLA4JyvSUroZtYrTt1Xy8fioihkF2Z6K7sabdfAX7jwkYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065621;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=FOGt8BspO44ZqnDDUy/EZ6UuJiJLtwZoyihXEHpjDps=;
	b=FVPLPj+i7zXiVAh4RRq9vDyGTzh/ctvAgPWQLEGt7d4zSJnQzx6NFaBS84or6mvdfWqr
	 xXJvwMcD2eIHG4dIauDcXzt3Y4/msVM+jZsu1IzTtohiViYV/hRmd3UzPRLfZPF46Loyz
	 OSnfTQ+K2HJaBiSAoKDm1EBl5OWUPO/brxDpHsZ3QMPVyIrW49HF5Gty3b7kfxNlP5goO
	 3w/L8AWVluCERZz2dlAblU/ozmq+ASV7EifNWrom36Xh/DG2VsNr6q73FYFLpI76LPeAv
	 UgkT7u0T9DKpNxU+jHCShx20X+bUdyb54wsuFEBZ2PCE+WfHOEzJsg7rS6QF/6+GcaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RiKy3Gku;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBB360A2606;
	Sat, 12 Dec 2026 08:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RiKy3Gku
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E13E11F01562;
	Sat, 12 Dec 2026 08:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065621;
	bh=FOGt8BspO44ZqnDDUy/EZ6UuJiJLtwZoyihXEHpjDps=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=RiKy3GkuDvi2rdl+Dg1c61DbonR1pV+X01+Sma425hgwN07r017qXZ1PhAijdfkdY
	 Mj1Dt5GMD/lrURnlosPP5BMLxcbtOGvCC7MMMBW4OUZwIwGytemB3UCFXejV52q/vW
	 WmuKZqN46rkduWfZV5Wk7fET8tPS8EXFA6z1gEhw=
Date: Sat, 12 Dec 2026 00:53:40 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,rppt@kernel.org,
	osalvador@suse.de,nao.horiguchi@gmail.com,linmiaohe@huawei.com,
	joao.m.martins@oracle.com,david@kernel.org,azpijr@gmail.com,
	akpm@linux-foundation.org,songmuchun@bytedance.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205121205.83068-1-songmuchun@bytedance.com>
References: <20261205121205.83068-1-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-memory-failure-fix-races-when-handling-free-hugetlb-folios.patch removed from -mm tree
Message-Id: <20261212085340.E13E11F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/memory-failure: fix races when handling free HugeTLB folios
has been removed from the -mm tree.  Its filename was
     mm-memory-failure-fix-races-when-handling-free-hugetlb-folios.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/memory-failure: fix races when handling free HugeTLB folios
Date: Sat,  5 Dec 2026 20:12:05 +0800

try_memory_failure_hugetlb() does not hold a folio reference when
get_huge_page_for_hwpoison() returns MF_HUGETLB_FREED, but it still
locks the folio and may clear its HugeTLB HWPoison state after dropping
hugetlb_lock.

A concurrent pool shrink can dissolve and free the folio during this
window. Locking it can race with the page allocator's free checks and
cause a bad-page report and a leak, or modify a page that has already
been freed or reused.

CPU 0                           CPU 1
try_memory_failure_hugetlb()
  get_huge_page_for_hwpoison()
    spin_unlock_irq(&hugetlb_lock)
    return MF_HUGETLB_FREED
  folio = page_folio(p)
                                remove_hugetlb_folio()
                                __update_and_free_hugetlb_folio()
                                  folio_clear_hugetlb_hwpoison()
  folio_lock(folio)
                                  free_frozen_pages()
                                    __free_pages_prepare()
                                      free_page_is_bad()
                                        /* PG_locked is set. */
                                        bad_page()

Cleanup can also interpret reused tail-page metadata as raw_hwp_page
entries. Resolving page_folio() again does not ensure that it identifies
the folio originally marked HWPoison.

CPU 0                           CPU 1
try_memory_failure_hugetlb()
  get_huge_page_for_hwpoison()
    spin_unlock_irq(&hugetlb_lock)
    return MF_HUGETLB_FREED
  folio = page_folio(p)
                                remove_hugetlb_folio()
                                __update_and_free_hugetlb_folio()
                                  hugetlb_vmemmap_restore_folio()
                                  __folio_clear_hugetlb()
                                  folio_clear_hugetlb_hwpoison()
                                  free_frozen_pages()
                                /* Tail private is reused. */
  folio_lock(folio)
  if (hwpoison_filter(p))
    folio_clear_hugetlb_hwpoison()
      folio_free_raw_hwp(..., true)
        __folio_free_raw_hwp()
          /* Reads and clears reused private. */
          llist_del_all(raw_hwp_list_head(folio))

Batched vmemmap restoration exposes another race in the same window:
HPG_vmemmap_optimized is cleared before the final TLB flush. Cleanup can
then write HWPoison to a raw tail page through a stale shared mapping,
corrupting metadata shared by other HugeTLB folios.

CPU 0                           CPU 1
try_memory_failure_hugetlb()
  get_huge_page_for_hwpoison()
    hugetlb_update_hwpoison()
    spin_unlock_irq(&hugetlb_lock)
    return MF_HUGETLB_FREED
  folio = page_folio(p)
                                remove_hugetlb_folio()
                                hugetlb_vmemmap_restore_folios()
                                  __hugetlb_vmemmap_restore_folio()
                                    /* Restore without a TLB flush. */
                                    folio_clear_hugetlb_vmemmap_optimized()
  folio_lock(folio)
  if (hwpoison_filter(p))
    folio_clear_hugetlb_hwpoison()
      folio_test_hugetlb_vmemmap_optimized() -> false
      folio_free_raw_hwp(..., true)
        __folio_free_raw_hwp()
          /* May use a stale shared TLB mapping. */
          SetPageHWPoison(raw tail)
                                  flush_tlb_all()

Perform free-folio filtering and HWPoison cleanup in the same
hugetlb_lock critical section that identifies and marks the folio.
This prevents concurrent dissolution and vmemmap restoration during
cleanup.

Only lock in-use folios, whose lifetime is pinned by a reference.

Link: https://patch.msgid.link/20261205121205.83068-1-songmuchun@bytedance.com
Fixes: 8c6c2ecb4466 ("HWPOSION, hugetlb: recover from free hugepage error when !MF_COUNT_INCREASED")
Fixes: 161df60e9e89 ("mm, hwpoison, hugetlb: support saving mechanism of raw error pages")
Fixes: c24f188b2289 ("hugetlb: batch TLB flushes when restoring vmemmap")
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
  Link: https://lore.kernel.org/20261205173355.b23201f43437ce8a182a7d27@linux-foundation.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Acked-by: Miaohe Lin <linmiaohe@huawei.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Joao Martins <joao.m.martins@oracle.com>
Cc: <stable@vger.kernel.org>

 mm/memory-failure.c |   46 +++++++++++++++++++++++++-----------------
 1 file changed, 28 insertions(+), 18 deletions(-)

--- a/mm/memory-failure.c~mm-memory-failure-fix-races-when-handling-free-hugetlb-folios
+++ a/mm/memory-failure.c
@@ -1958,6 +1958,7 @@ static unsigned long __folio_free_raw_hw
 #define	MF_HUGETLB_FOLIO_PRE_POISONED	3	/* folio already poisoned */
 #define	MF_HUGETLB_PAGE_PRE_POISONED	4	/* exact page already poisoned */
 #define	MF_HUGETLB_RETRY		5	/* hugepage is busy, retry */
+#define	MF_HUGETLB_FILTERED		6	/* rejected by hwpoison filter */
 /*
  * Set hugetlb folio as hwpoisoned, update folio private raw hwpoison list
  * to keep track of the poisoned pages.
@@ -2070,6 +2071,17 @@ static int get_huge_page_for_hwpoison(un
 	}
 
 	/*
+	 * Free folios have no reference pinning them. Filter and clear their
+	 * HWPoison state under hugetlb_lock to prevent concurrent dissolution
+	 * and reuse.
+	 */
+	if (ret == MF_HUGETLB_FREED && hwpoison_filter(page)) {
+		folio_clear_hugetlb_hwpoison(folio);
+		ret = MF_HUGETLB_FILTERED;
+		goto out_unlock;
+	}
+
+	/*
 	 * Clearing hugetlb_migratable for hwpoisoned hugepages to prevent them
 	 * from being migrated by memory hotremove.
 	 */
@@ -2129,8 +2141,22 @@ retry:
 		else
 			action_result(pfn, MF_MSG_HUGE, MF_FAILED);
 		return rv;
+	case MF_HUGETLB_FILTERED:
+		return -EOPNOTSUPP;
+	case MF_HUGETLB_FREED:
+		/*
+		 * PageHWPoison prevents allocation or demotion from the HugeTLB
+		 * pool. The folio cannot be locked without a reference.
+		 */
+		if (__page_handle_poison(p) > 0) {
+			page_ref_inc(p);
+			res = MF_RECOVERED;
+		} else {
+			res = MF_FAILED;
+		}
+		return action_result(pfn, MF_MSG_FREE_HUGE, res);
 	default:
-		WARN_ON((res != MF_HUGETLB_FREED) && (res != MF_HUGETLB_IN_USED));
+		WARN_ON(res != MF_HUGETLB_IN_USED);
 		break;
 	}
 
@@ -2142,26 +2168,10 @@ retry:
 		if (migratable_cleared)
 			folio_set_hugetlb_migratable(folio);
 		folio_unlock(folio);
-		if (res == MF_HUGETLB_IN_USED)
-			folio_put(folio);
+		folio_put(folio);
 		return -EOPNOTSUPP;
 	}
 
-	/*
-	 * Handling free hugepage.  The possible race with hugepage allocation
-	 * or demotion can be prevented by PageHWPoison flag.
-	 */
-	if (res == MF_HUGETLB_FREED) {
-		folio_unlock(folio);
-		if (__page_handle_poison(p) > 0) {
-			page_ref_inc(p);
-			res = MF_RECOVERED;
-		} else {
-			res = MF_FAILED;
-		}
-		return action_result(pfn, MF_MSG_FREE_HUGE, res);
-	}
-
 	page_flags = folio->flags.f;
 
 	if (!hwpoison_user_mappings(folio, p, pfn, flags)) {
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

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

