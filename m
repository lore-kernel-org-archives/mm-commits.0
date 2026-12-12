Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065568;
	b=yRLf4J+27UqGrtzfSYfPh3hiNIdKJctnG7ymDw7ZGNT4iLeSr3+zDHQeLpe3cEKpdhFw
	 gPstgG2D39yqv//9UQ1CYf49TEVLeDyCkfAlqWShltK9kIKjWdgSVpXtptPon4Uhr7O7u
	 fgFFOlOSqcXA0kWTS2pY5aicRkd94Kqrs9u3cpC17Wa7K1LPzehLqk2DqEhEIaocD3wHE
	 Y02mgmQU7iPChKL3lgO9JrC2p6M4z9K0TU346DVaqLn+cGNdPTQeyHsoL+crRh2bL8RXC
	 cGSscSfjv4JnE4fzmJWiUhsFvHzURjjPkPgevN0MrevigdFGEeENXUvZFFXmZDdvxLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065568;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=xhdlFSPnmipojdPgM1bSNdLupoI2n7VO0dZosXn6gVM=;
	b=wxSGA8j+KU+XwB/bW9N4WmeGwlk+uTEId6S2G30+oqGwCACgC/fGpldhqy2NJ2VDsUZS
	 qINKVbWj+Gcl8QGMT1UyQuBsq+QWX9UVkkJWJiD9uCgEAvlGcGDTKI4c+IYV4L7KcqHTp
	 G28raddEaSjrSSnt7loRdnbDT8YFbtZGxkHjBJGQggHsML0sQmh+ekdRPpwsBTxRK0jn2
	 sOJXw74oEIbqECto6PVn/L3n/YuHlWRGe9vB5Vm0UYlYu+RCzhn1NofEUIx3H+o1fp8ld
	 iVUletvFTrR3VUhYXK8UqO+v+vl0nFQoBicDnlULPbhwutzIV8nMWpS5vDZiJc6j0Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Q5az5xVS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D461C606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Q5az5xVS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B3441F00936;
	Sat, 12 Dec 2026 08:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065568;
	bh=xhdlFSPnmipojdPgM1bSNdLupoI2n7VO0dZosXn6gVM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Q5az5xVSrpc4yRX5lxxN+h08gfAdhhb0P6IYVyyufJ4eTjgudso4WOQSnXxtxViUq
	 sZl7b91sXoQ3qmtzRBLVsDg5daHw/V8b8p/kRDaq2k+oOwqqZ9eN7jpQZwr4wOceK+
	 bCBC3I4TrIYM4AGsBDx6YyOD65iJvAXZ7aKGN3iA=
Date: Sat, 12 Dec 2026 00:52:48 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,nobody@kernel.org,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201095840.3034368-2-songmuchun@bytedance.com>
References: <20261201095840.3034368-2-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-remove-the-vmemmap-savings-boot-message.patch removed from -mm tree
Message-Id: <20261212085248.9B3441F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb_vmemmap: remove the vmemmap savings boot message
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-remove-the-vmemmap-savings-boot-message.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/hugetlb_vmemmap: remove the vmemmap savings boot message
Date: Tue, 01 Dec 2026 17:58:35 +0800

Patch series "mm: Simplify HugeTLB vmemmap optimization code", v2.

HugeTLB vmemmap optimization has evolved over time, leaving obsolete and
duplicated logic spread across the implementation.  This makes the code
harder to follow and obscures the contract shared by HugeTLB and the
generic vmemmap optimization helpers.

Simplify the code around that common contract and align the HVO
implementation with its current behavior.

The first five patches simplify the HugeTLB-specific implementation.  The
final patch centralizes the support condition shared by HVO and the
generic compound-page helpers.


This patch (of 6):

The boot message reports the potential vmemmap savings for each HugeTLB
page size. It is a static estimate and does not indicate whether HVO is
enabled or how much vmemmap memory is actually in use.

Users can query vm.hugetlb_optimize_vmemmap for the HVO enable policy
and inspect nr_memmap_pages and nr_memmap_boot_pages in /proc/vmstat
for the actual vmemmap usage.

Remove the boot message and hugetlb_vmemmap_optimizable_size(), which is
only used to calculate the reported estimate.

Link: https://lore.kernel.org/20261201095840.3034368-1-songmuchun@bytedance.com
Link: https://patch.msgid.link/20261201095840.3034368-2-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: nobody <nobody@kernel.org>

 include/linux/hugetlb.h |    4 ++--
 mm/hugetlb.c            |    2 --
 mm/hugetlb_vmemmap.h    |   27 ++++-----------------------
 3 files changed, 6 insertions(+), 27 deletions(-)

--- a/include/linux/hugetlb.h~mm-hugetlb_vmemmap-remove-the-vmemmap-savings-boot-message
+++ a/include/linux/hugetlb.h
@@ -812,7 +812,7 @@ static inline unsigned long huge_page_ma
 	return h->mask;
 }
 
-static inline unsigned int huge_page_order(struct hstate *h)
+static inline unsigned int huge_page_order(const struct hstate *h)
 {
 	return h->order;
 }
@@ -1231,7 +1231,7 @@ static inline unsigned long huge_page_ma
 	return PAGE_MASK;
 }
 
-static inline unsigned int huge_page_order(struct hstate *h)
+static inline unsigned int huge_page_order(const struct hstate *h)
 {
 	return 0;
 }
--- a/mm/hugetlb.c~mm-hugetlb_vmemmap-remove-the-vmemmap-savings-boot-message
+++ a/mm/hugetlb.c
@@ -3740,8 +3740,6 @@ static void __init report_hugepages(void
 		string_get_size(huge_page_size(h), 1, STRING_UNITS_2, buf, sizeof(buf));
 		pr_info("registered %s page size, pre-allocated %ld pages\n",
 			buf, h->nr_huge_pages);
-		pr_info("%d KiB vmemmap can be freed for a %s page\n",
-			hugetlb_vmemmap_optimizable_size(h) / SZ_1K, buf);
 	}
 }
 
--- a/mm/hugetlb_vmemmap.h~mm-hugetlb_vmemmap-remove-the-vmemmap-savings-boot-message
+++ a/mm/hugetlb_vmemmap.h
@@ -33,23 +33,6 @@ static inline void hugetlb_vmemmap_write
 	up_write(&vmemmap_remap_rwsem);
 }
 
-static inline unsigned int hugetlb_vmemmap_size(const struct hstate *h)
-{
-	return pages_per_huge_page(h) * sizeof(struct page);
-}
-
-/*
- * Return how many vmemmap size associated with a HugeTLB page that can be
- * optimized and can be freed to the buddy allocator.
- */
-static inline unsigned int hugetlb_vmemmap_optimizable_size(const struct hstate *h)
-{
-	int size = hugetlb_vmemmap_size(h) - VMEMMAP_OPTIMIZATION_SIZE;
-
-	if (!is_power_of_2(sizeof(struct page)))
-		return 0;
-	return size > 0 ? size : 0;
-}
 #else
 static inline int hugetlb_vmemmap_restore_folio(const struct hstate *h, struct folio *folio)
 {
@@ -80,11 +63,6 @@ static inline void hugetlb_vmemmap_write
 {
 }
 
-static inline unsigned int hugetlb_vmemmap_optimizable_size(const struct hstate *h)
-{
-	return 0;
-}
-
 static inline void hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsigned int order)
 {
 }
@@ -95,6 +73,9 @@ DEFINE_LOCK_GUARD_0(vmemmap_remap,
 
 static inline bool hugetlb_vmemmap_optimizable(const struct hstate *h)
 {
-	return hugetlb_vmemmap_optimizable_size(h) != 0;
+	if (!IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP))
+		return false;
+
+	return vmemmap_optimizable_order(huge_page_order(h));
 }
 #endif /* _LINUX_HUGETLB_VMEMMAP_H */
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

