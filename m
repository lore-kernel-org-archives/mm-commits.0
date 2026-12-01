Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160421;
	b=fpX85KvJD130Rd55LVu4JXySZ4ydT8zrS6r5JxOGNLyTnun2fxQTZQKSMk8OGSgnzgsj
	 kPUAPo1XWQVe35QBaXfg4aISiCdSnvjHuB/ESp0XUXokFUrm/QxdjdVvdWVv7XHDvx0pB
	 ij9yQfpZqD5leme8sZzIqeXRbxPz7TqfBL7bC4Sjc89yaLXD+OZz5vgtmic/V3enRuL9E
	 8Jk7kCuLCfKdOGx+9vFPivTw2baVA7hKI7eYBnomlQnrOzyFjgaU7BNetMBZ63NcB6/UN
	 bFzSkKauTXnU1pXivzJN6oDPb6FxJLd+PU4xu6tnCJhLlO8FP/mjtU09oGufJ4svJ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160421;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=owBRKmu9CsZv/dmm6FV42oSBhtXgb+SsRNzfQSICqAs=;
	b=aU59ynI5Bw83C2690OG1YNckhtvjCJAzh3PqvfF8qQmZHxH3hUmXR7Al/GJvCBacUPIP
	 y67y3f91sgdis2l8X8tULqCJ8kITZWoK5A3gyHz+0phhLuz9h8FwRGTqJCZGF10TVAa8+
	 AVNu4Go7lN58ns0G3sYn/GpRH7jSD2hECQiL+wzJmJ5+EfTw0UJMo0Au0X0UbV7KDkskS
	 0l1p0B3ACFHVyKaGUdP+/1KQDfDvSZa685mWsBvAxdNrE/buYFUZYGfwvzSYEJeH45hqG
	 iElCQKUO2lPXefS40CtuQ1wnzn9lxqjp6ZMzcDcI7mHo9aScbRmLoXgmbXHU4RTJxxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=U1Wkt7Wl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A64C606A31A
	for <mm-commits@vger.kernel.org>; Tue,  1 Dec 2026 21:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=U1Wkt7Wl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C20161F0089A;
	Tue,  1 Dec 2026 21:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796160420;
	bh=owBRKmu9CsZv/dmm6FV42oSBhtXgb+SsRNzfQSICqAs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=U1Wkt7Wlo6nDOGq3VrNzzqy+bRfnk6PD/CUUdzHjIFBr4dbDOXy5ijzsOFrauDiK/
	 unjd2Ww031HCoeLieAdS7Bs0ys+o+xwOyNown+u0nq4Tqs3seffG0JVDPFuPEy/MnT
	 yAfgpdTlcUiYOLai5Ddvkamqd/455TLqviRj7vUU=
Date: Tue, 01 Dec 2026 13:27:00 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,nobody@kernel.org,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201095840.3034368-5-songmuchun@bytedance.com>
References: <20261201095840.3034368-5-songmuchun@bytedance.com>
Subject: + mm-hugetlb_vmemmap-open-code-free_vmemmap_page.patch added to mm-new branch
Message-Id: <20261201212700.C20161F0089A@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb_vmemmap: open-code free_vmemmap_page()
has been added to the -mm mm-new branch.  Its filename is
     mm-hugetlb_vmemmap-open-code-free_vmemmap_page.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb_vmemmap-open-code-free_vmemmap_page.patch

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
Subject: mm/hugetlb_vmemmap: open-code free_vmemmap_page()
Date: Tue, 01 Dec 2026 17:58:38 +0800

free_vmemmap_page() has a single caller. Open-code it in
free_vmemmap_page_list() and remove the helper.

No functional change.

Link: https://patch.msgid.link/20261201095840.3034368-5-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: nobody <nobody@kernel.org>

 mm/hugetlb_vmemmap.c |   29 +++++++++--------------------
 1 file changed, 9 insertions(+), 20 deletions(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-open-code-free_vmemmap_page
+++ a/mm/hugetlb_vmemmap.c
@@ -172,30 +172,19 @@ static int vmemmap_remap_range(unsigned
 	return 0;
 }
 
-/*
- * Free a vmemmap page. A vmemmap page can be allocated from the memblock
- * allocator or buddy allocator. If the PG_reserved flag is set, it means
- * that it allocated from the memblock allocator, just free it via the
- * free_reserved_page(). Otherwise, use __free_page().
- */
-static inline void free_vmemmap_page(struct page *page)
-{
-	if (PageReserved(page)) {
-		memmap_boot_pages_add(-1);
-		free_reserved_page(page);
-	} else {
-		memmap_pages_add(-1);
-		__free_page(page);
-	}
-}
-
-/* Free a list of the vmemmap pages */
 static void free_vmemmap_page_list(struct list_head *list)
 {
 	struct page *page, *next;
 
-	list_for_each_entry_safe(page, next, list, lru)
-		free_vmemmap_page(page);
+	list_for_each_entry_safe(page, next, list, lru) {
+		if (PageReserved(page)) {
+			memmap_boot_pages_add(-1);
+			free_reserved_page(page);
+		} else {
+			memmap_pages_add(-1);
+			__free_page(page);
+		}
+	}
 }
 
 static int alloc_vmemmap_page_list(struct list_head *head,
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

