Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065570;
	b=Q4mpp1g+nZnOJ7EyrPGmGEqUY707uQKnSyDAlkeGB3OhRTek4KvgMM1XxeweWvFGcpGC
	 nlUfYGGZc9Td5lzboUlUZa5e+3wnMqWRNKIjB/3GmPquGsG5pMMJed8KWE89ByTQ9Ptt7
	 U8h3Tsje5shxFuTzwi8haghETsJkEP0KSPkC1j1ohZBw3kQhtqwgaE7DxlEo5Bz9CkpD5
	 tFchvNJzjDBdVkRJtyKDDcMvnZ7n28QdL+oAN0JwkIw7L+VhN51mPk+2DtXSeu59ElLQW
	 IOEM1w6iqfHqJyrYk8oeEiE/cwYMFgwZCpc/qgGSPO9mWKqjfqqHNeAMq5Vq9xxx1sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065570;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=nGL/l0bNXTKFpv1Ucqy7/1gGLvSN1myRsJOxg6wfb9U=;
	b=HeGsVvlTIW+2GVW4xvg2ENHR+BhAYp6pT8agOpGtvdgxYmeEjPC7kzvDRQSlyXxdmr0i
	 JQ0J5aSuH6dwLg1d0jEbxIVgelf0lYnzEU3ImdPs8c3iN58Thy9fNm1u05dPHg8v7U66Z
	 TdOloeC2BzeZU7wd2Cf+JlYsPoilRBlEpDORmnNcAdD1kbsFx8UsbaDHfGrp4jeILOIkG
	 xJ7ZxnVOUNnXjvPCLxNQTYqenYxg0RtR2J3by9YsMJfDFpXjEIByVrOb9KmpX1tk9OHLF
	 iTAvKY3Y4NAR8A2ckL2XLWywFjEhYUn9q6P5v62ga7ZHy5vk8/XQhgV1pi42fyyFKXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2Wz0k+21;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BEA606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2Wz0k+21
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E40161F00936;
	Sat, 12 Dec 2026 08:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065570;
	bh=nGL/l0bNXTKFpv1Ucqy7/1gGLvSN1myRsJOxg6wfb9U=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=2Wz0k+21HzXLS4KBkp84DSdBe48KVNxvaQ3JvFikhuPbK26QqX/XF/VvdzZP9ZudL
	 KT7+iRfjQq+FAZ26REUHeXH0uQWNAvn2gxg+Yj6AyivqDA0+8qQgTCc9C3ohrzNdyx
	 Zfnn3CvygfGabI01X13e1BZNVqE9vzyyJpN44Bhw=
Date: Sat, 12 Dec 2026 00:52:49 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,nobody@kernel.org,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201095840.3034368-3-songmuchun@bytedance.com>
References: <20261201095840.3034368-3-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-fold-vmemmap_should_optimize-into-its-callers.patch removed from -mm tree
Message-Id: <20261212085249.E40161F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb_vmemmap: fold vmemmap_should_optimize() into its callers
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-fold-vmemmap_should_optimize-into-its-callers.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/hugetlb_vmemmap: fold vmemmap_should_optimize() into its callers
Date: Tue, 01 Dec 2026 17:58:36 +0800

vmemmap_should_optimize_folio() combines the global HVO policy,
per-hstate eligibility, and the already-optimized state. The latter two
do not need to gate the normal flow: generic folio and section helpers
check order eligibility, while optimization entry points only receive
freshly initialized folios. Thus, only the global enable policy must be
checked at every entry point.

Fold the global enable check into each caller. Retain the per-hstate
check in hugetlb_vmemmap_optimize_folios() only as an optimization, so
an ineligible hstate is rejected before iterating the entire folio
list. The batch path now reads the enable policy only once at entry
instead of once per folio in both passes.

Link: https://patch.msgid.link/20261201095840.3034368-3-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: nobody <nobody@kernel.org>

 mm/hugetlb_vmemmap.c |   38 ++++++++++----------------------------
 1 file changed, 10 insertions(+), 28 deletions(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-fold-vmemmap_should_optimize-into-its-callers
+++ a/mm/hugetlb_vmemmap.c
@@ -488,21 +488,6 @@ long hugetlb_vmemmap_restore_folios(cons
 	return ret;
 }
 
-/* Return true iff a HugeTLB whose vmemmap should and can be optimized. */
-static bool vmemmap_should_optimize_folio(const struct hstate *h, struct folio *folio)
-{
-	if (folio_test_hugetlb_vmemmap_optimized(folio))
-		return false;
-
-	if (!READ_ONCE(vmemmap_optimize_enabled))
-		return false;
-
-	if (!hugetlb_vmemmap_optimizable(h))
-		return false;
-
-	return true;
-}
-
 static int __hugetlb_vmemmap_optimize_folio(const struct hstate *h,
 					    struct folio *folio,
 					    struct list_head *vmemmap_pages,
@@ -512,9 +497,6 @@ static int __hugetlb_vmemmap_optimize_fo
 
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
 
-	if (!vmemmap_should_optimize_folio(h, folio))
-		return 0;
-
 	/*
 	 * Very Subtle
 	 * If VMEMMAP_DEFER_TLB_FLUSH is set, TLB flushing is not performed
@@ -548,32 +530,32 @@ void hugetlb_vmemmap_optimize_folio(cons
 {
 	LIST_HEAD(vmemmap_pages);
 
+	if (!READ_ONCE(vmemmap_optimize_enabled))
+		return;
+
 	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	__hugetlb_vmemmap_optimize_folio(h, folio, &vmemmap_pages, 0);
 	free_vmemmap_page_list(&vmemmap_pages);
 }
 
-static int hugetlb_vmemmap_pteify_folio(const struct hstate *h, struct folio *folio,
-		unsigned long flags)
-{
-	if (!vmemmap_should_optimize_folio(h, folio))
-		return 0;
-
-	return vmemmap_pteify_folio(folio, flags);
-}
-
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list)
 {
 	struct folio *folio;
 	LIST_HEAD(vmemmap_pages);
 	unsigned long flags = VMEMMAP_DEFER_TLB_FLUSH;
 
+	if (!READ_ONCE(vmemmap_optimize_enabled))
+		return;
+
+	if (!hugetlb_vmemmap_optimizable(h))
+		return;
+
 	if (list_empty(folio_list))
 		return;
 
 	down_write(&vmemmap_remap_rwsem);
 	list_for_each_entry(folio, folio_list, lru) {
-		int ret = hugetlb_vmemmap_pteify_folio(h, folio, flags);
+		int ret = vmemmap_pteify_folio(folio, flags);
 
 		/*
 		 * Splitting the PMD requires allocating a page, thus let's fail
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

