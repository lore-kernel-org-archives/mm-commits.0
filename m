Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381668;
	b=t4rIsxg7D4StadmxkswXCzlevDtKzZWFIKqlBisNtTde8WQG2tNhmjKo0X9lficdhy80
	 kyWfx87E9tsF2JJMuk4HC1E9K1PCWcVA7BvblCrT/5kXOwwCe/i12ll1PnatHAJnY755L
	 NbbpKB6yvrlUXzi/bN4MCxzfQYVU4gNeDaEftLG3jjXT8Iombd5kbNxIBq+0iNnHHNEEU
	 +X+6AnMp3FfqLh2+KXgnfzZHXYfkBKEHAQ7KCysMYmTB5Wf/us5Fx4spJIB9sH1qRvish
	 kkzQsLxf7oSe95zkKM80I7p60AgHXn6BoPAxWUbXiWtn5+gerOUQdbNUbFVXbH5EJUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381668;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=A9YWTjI4aAv85duM6ijanwcU6Xh+cNkHMDTmi7Pm51Q=;
	b=tBJF25VjHJct5MBwWWjTlfowV2mj3uow+VAOSmdGTLcrpjmO+HeRezR52jT3OlCL6xBu
	 x/ZWZnPPirmozXLEt19RzwY6XNwEpJOovUQcTQ4E1wcKf5jwEtgmKDaSVPEH+FTiTXLZp
	 UtwKinJn+C1xiIom1DaV7vYser3vj3hi+yi3KVTZMCz71Qwqj1soVUDrSzXky7yd8HhKL
	 XNqJDAhRJ/wxJgRwaI37Wa2VQx9F/p6OAN6UjlVh6hfbKOq6r0EyxPNLvaDLiJci7GU6v
	 RjskxCMVBgV7nMub40tXnn0bIFtrq2TAWNHUnQF/N665F0Z1NfMdKC2gaWEFGra+x7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="DEThV4N/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3B9606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DEThV4N/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B41F91F01562;
	Wed, 16 Dec 2026 00:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381667;
	bh=A9YWTjI4aAv85duM6ijanwcU6Xh+cNkHMDTmi7Pm51Q=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DEThV4N/mmDXJo5hh9SW8emSCtcLPWVuA+fpJrD1tYPbMdnQh6yiN1afTiw6264ib
	 DS7bQ22NdDr6mjlW0cvL99ke3Qar9zaTYFMeuHwYPAu0ZJOTLQ3dunh4HR+c9sv60S
	 nzyS+CegKghEmR8AozIBmlQOLgBhe6p3Tm40QaTw=
Date: Tue, 15 Dec 2026 16:41:07 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	lance.yang@linux.dev,david@kernel.org,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261214095354.4174174-1-songmuchun@bytedance.com>
References: <20261214095354.4174174-1-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-vmemmap-optimization-remove-the-single-replacement-page-assumption.patch removed from -mm tree
Message-Id: <20261216004107.B41F91F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vmemmap-optimization: remove the single replacement page assumption
has been removed from the -mm tree.  Its filename was
     mm-vmemmap-optimization-remove-the-single-replacement-page-assumption.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
@@ -393,7 +393,12 @@ static int vmemmap_optimize_pte(pte_t *p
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
@@ -412,10 +417,10 @@ static int vmemmap_restore_pte(pte_t *pt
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
 
@@ -464,8 +469,8 @@ int vmemmap_pteify_folio(const struct fo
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
@@ -482,13 +487,15 @@ int vmemmap_pteify_folio(const struct fo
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
 
@@ -504,17 +511,18 @@ int vmemmap_optimize_folio(const struct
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

mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch
documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch
documentation-mm-generalize-vmemmap-optimization-documentation.patch

