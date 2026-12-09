Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795053;
	b=IGPttbj/1hnE739GDdF3408VsW2ACfZToNLH3KeODfkhaSpvopbBeioZGGVChvLiZgdc
	 gmp73fxzha0Ljrx4BoFVui+dl7IM/QUAgIHkiBhGGktyEUVu32kFkiVWqe39iZ4MG/DYk
	 IOhzER56MFJEM/GDjwj0PIsSGj8rmpu+QWrWCfAJ1/1cfc+IFHC2EotikyJnj43yXk3ym
	 8gmXnZXp7seWrd2RuiHPi7FjygUCmzxECmLQozzz3h8+rSWuooL3parLVesvlR16x6QV6
	 lAi7xO+kz7GUN0SNjCbHUv1mk0wgibLPFsabxtg5aMAwLSqYFgFIROYgYFUg1iqzVww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795053;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=9We9UPRcWEMI7cMTmvaiuVXR8bZh6uFMZBp4jCobTck=;
	b=wMYoMPBbnvRCXTYyP0STmYpc/n0xPaGqzR2zsgwyd9phX5hMlgIEYd81aPAqv4zX1GPc
	 +pdpfLnfVLR2rUjhDF8DE5fw00Xwa1fuuwucT/oUuQIO1afkUR3CxupAS4Gh2FZdSYoSl
	 Y8Li+Ypep94eG525elCPHCLnQ+7Xlp3AqhGOVRiaScc4u6iYNmIj8/nlqclTmMgK6I1Wr
	 Bbnb2nntjcLOQBXSB3tCyP5qHnGy7GnFsvfOHwm4gjF50dOMlFHHy7gQ1bthtdtV4W7n0
	 Mme8XASRkVh7Jpmzw4W71Ok40v/5VX+ouiMo2AQhmKl5sYc3D9s+V3c11h6xPcyiFew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gzUUWRzk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CC9606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gzUUWRzk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D83351F00936;
	Wed,  9 Dec 2026 05:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795053;
	bh=9We9UPRcWEMI7cMTmvaiuVXR8bZh6uFMZBp4jCobTck=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=gzUUWRzk6HoVGdSijIaF2iZktiQznQuWejNBc07X0eoWJkB7hsErD593KdXxooeeG
	 I6JzZ9njeUV7wT85K0Q7bwv+GA4bZ5ZLycNgcci5yFM+PxPZ37nzgXy5NvYHJ98dJX
	 iEvLOnEQ+qSdgNgk7eHKBHY05PhmP+lgJ/truqiM=
Date: Tue, 08 Dec 2026 21:44:12 -0800
To: mm-commits@vger.kernel.org,zhangyili01@baidu.com,rppt@kernel.org,
	qi.zheng@linux.dev,osalvador@suse.de,osalvador@kernel.org,
	lance.yang@linux.dev,kas@kernel.org,jthoughton@google.com,david@kernel.org,
	chenhuacai@kernel.org,akpm@linux-foundation.org,muchun.song@linux.dev
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107022756.77731-10-songmuchun@bytedance.com>
References: <20261107022756.77731-10-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-move-alloc_vmemmap_page_list-next-to-its-free-helper.patch removed from -mm tree
Message-Id: <20261209054412.D83351F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: hugetlb_vmemmap: move alloc_vmemmap_page_list() next to its free helper
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-move-alloc_vmemmap_page_list-next-to-its-free-helper.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: mm: hugetlb_vmemmap: move alloc_vmemmap_page_list() next to its free helper
Date: Sat, 07 Nov 2026 10:27:52 +0800

Keep alloc_vmemmap_page_list() together with free_vmemmap_page_list(). 
This also allows the folio-oriented optimization helper introduced in a
subsequent change to reuse the allocator without a forward declaration.

No functional change intended.

Link: https://patch.msgid.link/20261107022756.77731-10-songmuchun@bytedance.com
Signed-off-by: Muchun Song <muchun.song@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: Oscar Salvador <osalvador@suse.de>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: James Houghton <jthoughton@google.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Yili Zhang <zhangyili01@baidu.com>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
Cc: Huacai Chen <chenhuacai@kernel.org>

 mm/hugetlb_vmemmap.c |   44 ++++++++++++++++++++---------------------
 1 file changed, 22 insertions(+), 22 deletions(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-move-alloc_vmemmap_page_list-next-to-its-free-helper
+++ a/mm/hugetlb_vmemmap.c
@@ -197,6 +197,28 @@ static void free_vmemmap_page_list(struc
 		free_vmemmap_page(page);
 }
 
+static int alloc_vmemmap_page_list(struct list_head *head,
+		unsigned int nr_pages, int nid, gfp_t gfp_mask)
+{
+	struct page *page, *next;
+	LIST_HEAD(new_pages);
+
+	for (unsigned int i = 0; i < nr_pages; i++) {
+		page = alloc_pages_node(nid, gfp_mask | __GFP_RETRY_MAYFAIL, 0);
+		if (!page)
+			goto free_pages;
+		list_add(&page->lru, &new_pages);
+	}
+	list_splice(&new_pages, head);
+	memmap_pages_add(nr_pages);
+
+	return 0;
+free_pages:
+	list_for_each_entry_safe(page, next, &new_pages, lru)
+		__free_page(page);
+	return -ENOMEM;
+}
+
 static struct page *vmemmap_dup_page_from_list(const struct page *src,
 		struct list_head *vmemmap_pages)
 {
@@ -324,28 +346,6 @@ static int vmemmap_remap_free(unsigned l
 	return ret;
 }
 
-static int alloc_vmemmap_page_list(struct list_head *head,
-		unsigned int nr_pages, int nid, gfp_t gfp_mask)
-{
-	struct page *page, *next;
-	LIST_HEAD(new_pages);
-
-	for (unsigned int i = 0; i < nr_pages; i++) {
-		page = alloc_pages_node(nid, gfp_mask | __GFP_RETRY_MAYFAIL, 0);
-		if (!page)
-			goto free_pages;
-		list_add(&page->lru, &new_pages);
-	}
-	list_splice(&new_pages, head);
-	memmap_pages_add(nr_pages);
-
-	return 0;
-free_pages:
-	list_for_each_entry_safe(page, next, &new_pages, lru)
-		__free_page(page);
-	return -ENOMEM;
-}
-
 /**
  * vmemmap_remap_alloc - remap the vmemmap virtual address range [@start, end)
  *			 to the page which is from the @vmemmap_pages
_

Patches currently in -mm which might be from muchun.song@linux.dev are


