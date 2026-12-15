Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300850;
	b=UzBLAV1aYhPe7hDYnrdwGhQAEZeviSmLgrqe6bDttvOklLFLeIilupUGdoDJe6QgdRNM
	 /jKEAgLXkVX3/qa5ryAAufuFD+SrexFS3PYpPoylaeHFQ0A0OjErokP+WjHAxev+fN4Qc
	 ObHEsuSc32aLmAkOKfIAc7a7/QSarRB3hXFbvKRYu2qZLiTHJ64MvsccMyNa/xBdOpLKf
	 tuSX1EY/B+svemJi99OQ8JsdDdr2Mcy2zKurhtLSyPNIIMGRsdDB0QiMMXwasH33nPPvU
	 4yoiP1hPlu7HkeJiFqL5vCVRmHa73jd+AMJfG6NefvMEN1af8W3yK+hRwdazle1yhoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300850;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=7GZJNztNEQxROdn7REuwzanVx+UjBC7145zX0KgXWV4=;
	b=cnQdWxkHuLx7GYe7bHlw4JHsXWp7N5pIPRaIoza9hUTWy8v9XI+7hhQ0dnN3j4ZGzyJn
	 gt1E+jrweIbkzneXom+uI7Bi1XqNKPKoz64//LF6PeyCuc5sjbNFtWYFLfhf99/CgQr5i
	 a68qbbO9ru0vHI0VHVSWIQ3OXSslcZnQbQUZOPUgOTF1NhBAZX5cDHSoPGRgUuaM57Sz1
	 qDBMGtql+L2Y4DsB9vrN747Lh+ngIz9cHuXDgCfjKcQwor7YNx/m2E0xCBDKSrpPuvLkF
	 JmWfo0EDG3K/Ogmdi4jE7X7SVLxpOj29fN2YkcSSjVb6jxFF18yZGnZLv076GRdZInA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uIlUlzGs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB787606A31D
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 02:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uIlUlzGs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45F271F01564;
	Tue, 15 Dec 2026 02:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797300850;
	bh=7GZJNztNEQxROdn7REuwzanVx+UjBC7145zX0KgXWV4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uIlUlzGsODCSGgU/xu/xEaTeE/GewtqZ/+kPwdCQeiu36JZAOcGX5StoJ23z+fB9I
	 lAimHkndpWBJyAMaC3DXfaU8d+1DgWKEY6ldSGveyPWm6FlY8u6svEw0Irc1PXchON
	 YFdSV5TETNzaUS0i7jNiAGJBWbDfWo3x03zi4hDU=
Date: Mon, 14 Dec 2026 18:14:09 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	lance.yang@linux.dev,david@kernel.org,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261214095354.4174174-1-songmuchun@bytedance.com>
References: <20261214095354.4174174-1-songmuchun@bytedance.com>
Subject: + mm-vmemmap-optimization-remove-the-single-replacement-page-assumption.patch added to mm-unstable branch
Message-Id: <20261215021410.45F271F01564@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/vmemmap-optimization: remove the single replacement page assumption
has been added to the -mm mm-unstable branch.  Its filename is
     mm-vmemmap-optimization-remove-the-single-replacement-page-assumption.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-vmemmap-optimization-remove-the-single-replacement-page-assumption.patch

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
Subject: mm/vmemmap-optimization: remove the single replacement page assumption
Date: Mon, 14 Dec 2026 17:53:54 +0800

vmemmap_optimize_folio() uses the caller-provided list for both
replacement pages and displaced vmemmap backing pages.  This works only
while VMEMMAP_OPTIMIZATION_PAGES is one: with multiple replacements, a
displaced page can be consumed before the remaining replacements.

Keep each folio's optimization state on a private list and queue displaced
pages after unused replacements.  Rollback can then restore every walked
entry in address order.  This ordering also keeps each backing page
populated with metadata for the address that stale TLB entries may still
reach until the rollback flush completes.

Removing this implicit dependency makes the list handling more robust.

Link: https://patch.msgid.link/20261214095354.4174174-1-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>

 mm/vmemmap-optimization.c |   36 ++++++++++++++++++++++--------------
 1 file changed, 22 insertions(+), 14 deletions(-)

--- a/mm/vmemmap-optimization.c~mm-vmemmap-optimization-remove-the-single-replacement-page-assumption
+++ a/mm/vmemmap-optimization.c
@@ -411,7 +411,12 @@ static int vmemmap_optimize_pte(pte_t *p
 		dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
 	}
 
-	list_add(&src->lru, walk->vmemmap_pages);
+	/*
+	 * Keep unused replacement pages at the front for later non-optimizable
+	 * PTEs, and displaced backing pages in address order for rollback.
+	 */
+	list_add_tail(&src->lru, walk->vmemmap_pages);
+
 	/*
 	 * Map the shared tail page writable intentionally. A lockless get that
 	 * read a non-zero refcount before the remap can still do its cmpxchg
@@ -430,10 +435,10 @@ static int vmemmap_restore_pte(pte_t *pt
 	const struct folio *folio = page_folio(page);
 	struct page *src = pte_page(ptep_get(pte)), *dst;
 
-	if (unlikely(!vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio))))
-		return 0;
-
-	VM_WARN_ON_ONCE(folio_vmemmap_shared_tail_page(folio) != src);
+	if (likely(vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio))))
+		VM_WARN_ON_ONCE(folio_vmemmap_shared_tail_page(folio) != src);
+	else
+		list_add_tail(&src->lru, walk->vmemmap_pages);
 	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
 	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
 
@@ -482,8 +487,8 @@ int vmemmap_pteify_folio(const struct fo
 /**
  * vmemmap_optimize_folio - optimize the vmemmap backing of a folio
  * @folio:	folio whose vmemmap pages should be optimized.
- * @vmemmap_pages: list holding replacement pages for the remap and displaced
- *		backing pages for the caller to free.
+ * @vmemmap_pages: list accumulating unused replacement pages and displaced
+ *                 backing pages for the caller to free.
  * @flags:	vmemmap remap control flags passed to vmemmap_remap_walk.
  *
  * Remap @folio's vmemmap so optimizable entries point at the shared tail page
@@ -500,13 +505,15 @@ int vmemmap_pteify_folio(const struct fo
 int vmemmap_optimize_folio(const struct folio *folio,
 		struct list_head *vmemmap_pages, unsigned long flags)
 {
+	/* Stage this folio's vmemmap pages separately for rollback. */
+	LIST_HEAD(folio_vmemmap_pages);
 	unsigned long start = (unsigned long)folio_page(folio, 0);
 	unsigned long end = start + folio_vmemmap_size(folio);
 	gfp_t gfp_mask = GFP_KERNEL | __GFP_NOWARN;
 	int ret, nid = folio_nid(folio);
 	struct vmemmap_remap_walk walk = {
 		.remap_pte	= vmemmap_optimize_pte,
-		.vmemmap_pages	= vmemmap_pages,
+		.vmemmap_pages	= &folio_vmemmap_pages,
 		.flags		= flags,
 	};
 
@@ -522,17 +529,18 @@ int vmemmap_optimize_folio(const struct
 	if (!vmemmap_optimizable_order(folio_order(folio)))
 		return -EOPNOTSUPP;
 
-	ret = vmemmap_alloc_page_list(vmemmap_pages, VMEMMAP_OPTIMIZATION_PAGES,
+	ret = vmemmap_alloc_page_list(&folio_vmemmap_pages, VMEMMAP_OPTIMIZATION_PAGES,
 				      nid, gfp_mask);
 	if (ret)
 		return ret;
 
 	ret = vmemmap_remap_range(start, end, &walk);
-	if (!ret || !walk.nr_walked)
-		return ret;
-
-	end = start + walk.nr_walked * PAGE_SIZE;
-	vmemmap_restore_range(start, end, vmemmap_pages, 0);
+	if (ret && walk.nr_walked) {
+		end = start + walk.nr_walked * PAGE_SIZE;
+		vmemmap_restore_range(start, end, &folio_vmemmap_pages, 0);
+	}
+	/* Return pages left on @folio_vmemmap_pages for the caller to free. */
+	list_splice(&folio_vmemmap_pages, vmemmap_pages);
 
 	return ret;
 }
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-sparse-vmemmap-use-page-table-constructors-for-runtime-tables.patch
mm-sparse-vmemmap-align-page-table-helpers-with-core-mm.patch
mm-sparse-vmemmap-introduce-vmemmap_optimizable_pte_populate.patch
mm-sparse-vmemmap-support-pmd-mappings-spanning-sections.patch
powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides.patch
powerpc-mm-fix-uninitialized-zone_device-struct-pages-with-pmds.patch
powerpc-mm-reuse-generic-hvo-vmemmap-population.patch
mm-hugetlb_vmemmap-generalize-the-self-hosted-vmemmap-comment.patch
mm-hugetlb_vmemmap-rename-vmemmap-page-list-helpers.patch
mm-hugetlb_vmemmap-rename-vmemmap-remap-lock-helpers.patch
mm-vmemmap-optimization-move-folio-vmemmap-remapping-helpers.patch
mm-vmemmap-optimization-move-common-helpers-out-of-sparse-vmemmap.patch
mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static.patch
maintainers-add-vmemmap-optimization-reviewers.patch
mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch
documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch
documentation-mm-generalize-vmemmap-optimization-documentation.patch
mm-hugetlb_vmemmap-disable-hvo-with-kmsan.patch
mm-vmemmap-optimization-remove-the-single-replacement-page-assumption.patch

