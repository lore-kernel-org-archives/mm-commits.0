Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065631;
	b=u9FCNxDQsjsFCUwQyauZZcMFdvm0WdPhLLc/IomsbrlU/5AHjYeLDPwLduXcO+5jKv0Y
	 7rAil9gCD8B7VPZxtlM+21PkcUKdZtso7p6sttc3/43+3eFOMoxebrEqb/qUCKXdmaa/K
	 nqtf0xDBKPV1n14Ch9BNljitIP2dKdiyc13GOSr04RgUbCSoDAPbdUZS4wNDDbei/hBYn
	 iVIFM3/ELA9uFs8BmRwamM8kOKXOE9fhnJp7TaZwiyWXsK4oFU9O2oaGjoafz9TubLSf3
	 zpJdsE/1RrGys927UzUWfMBTxxA4zwXBlnkcSxnTYCDLSGOQcKyHhyi1YSn3Xilmu0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065631;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=TTQWfG7CIA5kn7BPOLNz5i3V7p7LmVf/lY7T8gLZP9Q=;
	b=1eT99KWo9HqIsgruDpi8u8OpP6J5BQAP07j/NRk+QfZHBuwtDvy9AHutV7YcWEAEwHcE
	 T1Ek8BNk5Mx7Iy8bW2rfcuek/7ytVHf0Fj1zRjMvXtmCCofLQkIK3MyO4GCAGHnSwnvdM
	 JpL0XkgD7n/vcoTACRdwTwJJ6r+4ZxYcgRL6wIIw5qzmSlYEb1OmG8RXw55BlCIbp8aPx
	 r9QiZydFQ/0Kc3HEF7SBcHhvtcwwuOPGrhRahNY85wWajeY28foU1hvTODbmto6bCxYd5
	 PEkwQ8K+waS1UOzdivRp3wlofWdyje17A9UsCakbrSy8Il6CrPl+ojITyBFoGqD5Tjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DMIRVNhR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FA6606A336
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DMIRVNhR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9D4B1F00936;
	Sat, 12 Dec 2026 08:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065631;
	bh=TTQWfG7CIA5kn7BPOLNz5i3V7p7LmVf/lY7T8gLZP9Q=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DMIRVNhRcKZ1RbHuoznC7m2H8M9hYkF2OCDPKZmm0geBrkBh/FTN4cbe/T4e9G2Pb
	 50MBsVPdndKf5wtXJRxCMR9qN6N5fyxPVF0rqTY7FLSRACLfALcAoruTOU67qx7BbG
	 HdrhZSo2yyjHQM7LzDUINlUzptW8Kz+1ItPsXHHk=
Date: Sat, 12 Dec 2026 00:53:50 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,sstabellini@kernel.org,
	rppt@kernel.org,qi.zheng@linux.dev,osalvador@suse.de,
	oleksandr_tyshchenko@epam.com,mhocko@suse.com,liam@infradead.org,
	lance.yang@linux.dev,jgross@suse.com,david@kernel.org,azpijr@gmail.com,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208034431.2106799-4-songmuchun@bytedance.com>
References: <20261208034431.2106799-4-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages.patch removed from -mm tree
Message-Id: <20261212085350.D9D4B1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vmemmap-optimization: track optimization state in shared vmemmap pages
has been removed from the -mm tree.  Its filename was
     mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/vmemmap-optimization: track optimization state in shared vmemmap pages
Date: Tue, 08 Dec 2026 11:44:30 +0800

Updating HPG_vmemmap_optimized in __hugetlb_vmemmap_optimize_folio()
is subtle and counterintuitive.  The flag cannot simply be set after
optimization succeeds.  When TLB flushing is deferred, accesses can
continue using the old head page after remapping.  The flag must
therefore be set before remapping so that it is copied to the
replacement head page, then cleared if optimization fails.  This
couples the flag update to vmemmap remapping and TLB behavior.

A separate state transfer is required in gather_bootmem_prealloc_node(),
which derives the optimization state from section metadata and copies it
into HPG_vmemmap_optimized before the section state is cleared.  This
extra action is needed only to keep the two representations synchronized.

Reuse PG_owner_priv_1 in the first struct page slot of each shared
backing page to record the optimization state, and provide
folio_test_vmemmap_optimized() as the common query.  This lets consumers
determine the state from the folio's vmemmap instead of maintaining and
transferring a separate copy.

Link: https://patch.msgid.link/20261208034431.2106799-4-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Juergen Gross <jgross@suse.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>

 include/linux/page-flags.h           |    3 +++
 include/linux/vmemmap-optimization.h |   12 +++++++++++-
 mm/hugetlb_vmemmap.c                 |   12 ++++++++++--
 mm/sparse-vmemmap.c                  |    6 ++++++
 4 files changed, 30 insertions(+), 3 deletions(-)

--- a/include/linux/page-flags.h~mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages
+++ a/include/linux/page-flags.h
@@ -132,6 +132,9 @@ enum pageflags {
 	/* Some filesystems */
 	PG_checked = PG_owner_priv_1,
 
+	/* Set on the first struct page in a shared vmemmap backing page. */
+	PG_vmemmap_optimized = PG_owner_priv_1,
+
 	/*
 	 * Depending on the way an anonymous folio can be mapped into a page
 	 * table (e.g., single PMD/PUD/CONT of the head page vs. PTE-mapped
--- a/include/linux/vmemmap-optimization.h~mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages
+++ a/include/linux/vmemmap-optimization.h
@@ -11,8 +11,8 @@
 
 #include <linux/align.h>
 #include <linux/log2.h>
+#include <linux/mm.h>
 #include <linux/mmdebug.h>
-#include <linux/mmzone.h>
 
 /* The number of retained vmemmap pages with HVO enabled. */
 #define VMEMMAP_OPTIMIZATION_PAGES		1
@@ -106,4 +106,14 @@ static inline bool vmemmap_optimizable_p
 
 	return (pfn & (nr_pages - 1)) >= VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES;
 }
+
+static inline bool folio_test_vmemmap_optimized(const struct folio *folio)
+{
+	const struct page *page = folio_page(folio, VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES);
+
+	if (!vmemmap_optimizable_order(folio_order(folio)))
+		return false;
+
+	return test_bit(PG_vmemmap_optimized, &page->flags.f);
+}
 #endif /* _LINUX_VMEMMAP_OPTIMIZATION_H */
--- a/mm/hugetlb_vmemmap.c~mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages
+++ a/mm/hugetlb_vmemmap.c
@@ -209,6 +209,11 @@ free_pages:
 	return -ENOMEM;
 }
 
+static inline void ClearPageVmemmapOptimized(struct page *page)
+{
+	clear_bit(PG_vmemmap_optimized, &page->flags.f);
+}
+
 static struct page *vmemmap_dup_page_from_list(const struct page *src,
 		struct list_head *vmemmap_pages)
 {
@@ -216,6 +221,7 @@ static struct page *vmemmap_dup_page_fro
 
 	list_del(&dst->lru);
 	copy_page(page_address(dst), page_address(src));
+	ClearPageVmemmapOptimized(page_address(dst));
 
 	/* Ensure updates to @dst page are visible before set_pte_at(). */
 	smp_wmb();
@@ -331,7 +337,8 @@ static int vmemmap_pteify_folio(const st
  * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is deferred,
  * the lock must remain held until the final TLB flush.
  *
- * Return: %0 on success, negative error code otherwise.
+ * Return: %0 on success, with folio_test_vmemmap_optimized(@folio) returning
+ * true once the TLB flush has completed, or a negative error code otherwise.
  */
 static int vmemmap_optimize_folio(const struct folio *folio,
 		struct list_head *vmemmap_pages, unsigned long flags)
@@ -382,7 +389,8 @@ static int vmemmap_optimize_folio(const
  * tail page back to distinct backing pages allocated for @folio, while
  * non-optimizable entries remain unchanged.
  *
- * Return: %0 on success, negative error code otherwise.
+ * Return: %0 on success, with folio_test_vmemmap_optimized(@folio) returning
+ * false once the TLB flush has completed, or a negative error code otherwise.
  */
 static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 {
--- a/mm/sparse-vmemmap.c~mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages
+++ a/mm/sparse-vmemmap.c
@@ -189,6 +189,11 @@ static __ref struct page **vmemmap_tails
 	return pages;
 }
 
+static inline void SetPageVmemmapOptimized(struct page *page)
+{
+	set_bit(PG_vmemmap_optimized, &page->flags.f);
+}
+
 struct page __ref *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
 {
 	const unsigned int idx = order - VMEMMAP_OPTIMIZATION_MIN_ORDER;
@@ -215,6 +220,7 @@ struct page __ref *vmemmap_shared_tail_p
 		memmap_init_page(page, zone_idx(zone), zone_to_nid(zone));
 		prep_compound_tail(page, NULL, order);
 	}
+	SetPageVmemmapOptimized((struct page *)addr);
 
 	page = virt_to_page(addr);
 	if (cmpxchg(&pages[idx], NULL, page) != NULL) {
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

