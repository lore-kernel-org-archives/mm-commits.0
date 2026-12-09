Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795046;
	b=BWRLE7zh8boso5Ee7BUGqt5FE/GAqVIkOfg2NsAV1KssOUh80GYle+rITp6OyF5OwqER
	 JN6y0NU8C1yXA1yeXN7t9EePX39dL9KQxv1shuKaUTHsIM17kR5DW/O5NrO/GM8cXrHbD
	 VYhyAZFoba+fsSGLiELLGW2zJNpmSmCrY7KSV27uggV2ZOjNm7PE+/1Fl24scTG6H3xYE
	 C9y5eXTM6YcSECHixINbrRArK4nG9W2ymbtOjNHvfrXeP1MXSF8m0Fc8qdxPl2iduK8fZ
	 ILn0ySK0jL8vR9GXCQUOGJByFNCXi3EJy+kINwcuzwVvUQbMiUK4cLpcZB/pWSiCXHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795046;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ozMn4A0V6f9WRdIklOAuisWw78ExGb+s4j2inrFUUQE=;
	b=VHYobobsSzwJSyDtggCcTlueH0feiaXf5Wo66tPBedke7X1IqbBMBJu3+/bDqQKlmELy
	 S78PfoTl96vGckCBxpYCJqBq4UbTnezg/rbHW/Fp5QLuvaWxvlOuvm3PI9xLrUO5s0vIs
	 +0RVw6zHcSLlrycNu4O/DpG3UL1Jq1/hHSXlWvj/A88yQ6VMtY3/d8nHuVipCfjYk8AL9
	 vOaduQeSOk0xFv8fDvma1VeE0h2B9mjyOmPboIlZxS+4HolKziQ3aIFgIeODHuWFlVzaf
	 oEBzZ59jlc1Kqy7ukWmlTHYtmX9UJ9/r2qNwBzBiiu5ocueWVd/M4PVPk9xmvMIeeMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="vqX1/Ijn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9693F606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vqX1/Ijn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EA1D1F0092B;
	Wed,  9 Dec 2026 05:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795046;
	bh=ozMn4A0V6f9WRdIklOAuisWw78ExGb+s4j2inrFUUQE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=vqX1/IjnbC2Hj9sXs6FaAoe9oSiQ5lo6Q12wW0ObmXwz6qDkUrUPBCdjf8k6NotCw
	 UK1xhL6sW7aUjUXqNDDBZguM1c6JJVS6ESs0r2DmhTcgXHXBkl3fNS0G8m7hsroVqt
	 quhj5S0cQWKxHmJclcO/JGCfpwFpGaEp/naqxHss=
Date: Tue, 08 Dec 2026 21:44:05 -0800
To: mm-commits@vger.kernel.org,zhangyili01@baidu.com,rppt@kernel.org,
	qi.zheng@linux.dev,osalvador@suse.de,osalvador@kernel.org,
	lance.yang@linux.dev,kas@kernel.org,jthoughton@google.com,david@kernel.org,
	chenhuacai@kernel.org,akpm@linux-foundation.org,muchun.song@linux.dev
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107022756.77731-6-songmuchun@bytedance.com>
References: <20261107022756.77731-6-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-generalize-vmemmap-page-allocation.patch removed from -mm tree
Message-Id: <20261209054406.5EA1D1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: hugetlb_vmemmap: generalize vmemmap page allocation
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-generalize-vmemmap-page-allocation.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: mm: hugetlb_vmemmap: generalize vmemmap page allocation
Date: Sat, 07 Nov 2026 10:27:48 +0800

Vmemmap page allocation is currently tied to restoring a virtual range
and assumes an empty destination list.  These constraints prevent it from
being reused when pages are requested independently of a vmemmap range or
appended to an existing list.

Generalize the allocator and give it an all-or-nothing list contract so
the restore and optimization paths can share the same helper.

Link: https://patch.msgid.link/20261107022756.77731-6-songmuchun@bytedance.com
Signed-off-by: Muchun Song <muchun.song@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Reviewed-by: Oscar Salvador <osalvador@suse.de>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: James Houghton <jthoughton@google.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Yili Zhang <zhangyili01@baidu.com>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
Cc: Huacai Chen <chenhuacai@kernel.org>

 mm/hugetlb_vmemmap.c |   41 ++++++++++++++++++++---------------------
 1 file changed, 20 insertions(+), 21 deletions(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-generalize-vmemmap-page-allocation
+++ a/mm/hugetlb_vmemmap.c
@@ -334,26 +334,24 @@ static int vmemmap_remap_free(unsigned l
 	return ret;
 }
 
-static int alloc_vmemmap_page_list(unsigned long start, unsigned long end,
-				   struct list_head *list)
+static int alloc_vmemmap_page_list(struct list_head *head,
+		unsigned int nr_pages, int nid, gfp_t gfp_mask)
 {
-	gfp_t gfp_mask = GFP_KERNEL | __GFP_RETRY_MAYFAIL;
-	unsigned long nr_pages = (end - start) >> PAGE_SHIFT;
-	int nid = page_to_nid((struct page *)start);
 	struct page *page, *next;
-	int i;
+	LIST_HEAD(new_pages);
 
-	for (i = 0; i < nr_pages; i++) {
-		page = alloc_pages_node(nid, gfp_mask, 0);
+	for (unsigned int i = 0; i < nr_pages; i++) {
+		page = alloc_pages_node(nid, gfp_mask | __GFP_RETRY_MAYFAIL, 0);
 		if (!page)
-			goto out;
-		list_add(&page->lru, list);
+			goto free_pages;
+		list_add(&page->lru, &new_pages);
 	}
+	list_splice(&new_pages, head);
 	memmap_pages_add(nr_pages);
 
 	return 0;
-out:
-	list_for_each_entry_safe(page, next, list, lru)
+free_pages:
+	list_for_each_entry_safe(page, next, &new_pages, lru)
 		__free_page(page);
 	return -ENOMEM;
 }
@@ -373,6 +371,7 @@ out:
 static int vmemmap_remap_alloc(unsigned long start, unsigned long end,
 			       unsigned long flags)
 {
+	int ret, nid = page_to_nid((struct page *)start);
 	LIST_HEAD(vmemmap_pages);
 	struct vmemmap_remap_walk walk = {
 		.remap_pte	= vmemmap_restore_pte,
@@ -380,8 +379,10 @@ static int vmemmap_remap_alloc(unsigned
 		.flags		= flags,
 	};
 
-	if (alloc_vmemmap_page_list(start, end, &vmemmap_pages))
-		return -ENOMEM;
+	ret = alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
+				      nid, GFP_KERNEL);
+	if (ret)
+		return ret;
 
 	return vmemmap_remap_range(start, end, &walk);
 }
@@ -501,7 +502,7 @@ static int __hugetlb_vmemmap_optimize_fo
 {
 	unsigned long vmemmap_start, vmemmap_end;
 	struct page *vmemmap_head, *vmemmap_tail;
-	gfp_t gfp_mask = GFP_KERNEL | __GFP_NOWARN | __GFP_RETRY_MAYFAIL;
+	gfp_t gfp_mask = GFP_KERNEL | __GFP_NOWARN;
 	int nid, ret = 0;
 
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
@@ -528,15 +529,13 @@ static int __hugetlb_vmemmap_optimize_fo
 	 */
 	folio_set_hugetlb_vmemmap_optimized(folio);
 
-	vmemmap_head = alloc_pages_node(nid, gfp_mask, 0);
-	if (!vmemmap_head) {
-		ret = -ENOMEM;
+	ret = alloc_vmemmap_page_list(vmemmap_pages, VMEMMAP_OPTIMIZATION_PAGES,
+				      nid, gfp_mask);
+	if (ret)
 		goto out;
-	}
 
+	vmemmap_head = list_first_entry(vmemmap_pages, struct page, lru);
 	copy_page(page_to_virt(vmemmap_head), folio);
-	list_add(&vmemmap_head->lru, vmemmap_pages);
-	memmap_pages_add(1);
 
 	vmemmap_start	= (unsigned long)&folio->page;
 	vmemmap_end	= vmemmap_start + hugetlb_vmemmap_size(h);
_

Patches currently in -mm which might be from muchun.song@linux.dev are


