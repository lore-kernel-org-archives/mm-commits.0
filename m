Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795057;
	b=i50DaS0wW+vmOo7Su23mnNxLztXntr5nm47bkmOhzttrY2YxUpCJ7Y1MpaUMFg9+LY+T
	 Q0j4AHegJ2rJJMh9v+DmZ6xH8esE0aNkX88OwshzD2KkkM9SXTZCoetzS8u95mfrgJWGW
	 QeTAj77Oa+xY0rI/illNvqE9qlDs8G33yE/RSB9PIc8sW4N26zGPIy1x+TI1p0qgVGtfj
	 zC46VxJTvfnvhOitsmjC0yXXx1dZuJNOkh4ft9f/ILvSY3rbrz5rx/gBLiK3hqVk75awT
	 FGlyIyaqZkjBOeJpm1uLMI0/dIC3WWDGs0S6HiMDurRM4GQ5FZsk7SCvObjIYxnh+Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795057;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=5QDuyN5lIu7cOXSGHBEzUWvPWX+soymknCiNm8Sgiu8=;
	b=x5tpnDVDvwLxQzlxTSyHGYtagHat54kWAgQsT/80MAcrDERsqmm494AfbsjjDolaSo9e
	 9veEtA0wRUVuHnbrCbdTWjV0EPIufzkHgDsrShRkVEYCEInrhFmVG0siKPtCn1gXLAWUP
	 1moO+WnkL3GgwhizTQdfxVGnUqboh18m3QXtbY3JmO8agD/6evlmKwzjevV/qVGXlnZgb
	 ytSNEsQf8zSYXyCLXqtMYcg2hmYVc05QQOOglLWp9pVT7jxBb60P6cxdk9sqJJyr3aYjk
	 IsDmebJicZBvPaZfBbLtFoOYzIaryUa0o/GKxb0/tu0EAY6Avum8BTizVf2iZMzyw/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=b7HGI7b4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD40606A33C
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=b7HGI7b4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99B061F00A15;
	Wed,  9 Dec 2026 05:44:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795057;
	bh=5QDuyN5lIu7cOXSGHBEzUWvPWX+soymknCiNm8Sgiu8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=b7HGI7b4MC2dRnXR82ImZSli9JqdBTB6urdwHvgKXO3iS6dpVonhyiLusNDmsVTG8
	 dC8oSoPd0ucqDRxNwb68Ezl+/zYqGVEiITPFH9mNwpO0uvm3hlk9bb+1EX8z7SjMcT
	 eXq1+FLD9B3HPrzSYRzC1zhRDNn2W/mG2EOsX7ps=
Date: Tue, 08 Dec 2026 21:44:17 -0800
To: mm-commits@vger.kernel.org,zhangyili01@baidu.com,rppt@kernel.org,
	qi.zheng@linux.dev,osalvador@suse.de,osalvador@kernel.org,
	lance.yang@linux.dev,kas@kernel.org,jthoughton@google.com,david@kernel.org,
	chenhuacai@kernel.org,akpm@linux-foundation.org,muchun.song@linux.dev
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107022756.77731-13-songmuchun@bytedance.com>
References: <20261107022756.77731-13-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-unify-vmemmap-range-restoration.patch removed from -mm tree
Message-Id: <20261209054417.99B061F00A15@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: hugetlb_vmemmap: unify vmemmap range restoration
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-unify-vmemmap-range-restoration.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: mm: hugetlb_vmemmap: unify vmemmap range restoration
Date: Sat, 07 Nov 2026 10:27:55 +0800

Restoring an optimized folio and rolling back a partial optimization
both restore a vmemmap range, but the operation is currently implemented
separately in each path.

Use a single range-restoration path for both cases, making rollback an
explicit bounded form of normal restoration.

No functional change intended.

Link: https://patch.msgid.link/20261107022756.77731-13-songmuchun@bytedance.com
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

 mm/hugetlb_vmemmap.c |   33 ++++++++++++++-------------------
 1 file changed, 14 insertions(+), 19 deletions(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-unify-vmemmap-range-restoration
+++ a/mm/hugetlb_vmemmap.c
@@ -287,6 +287,18 @@ static int vmemmap_restore_pte(pte_t *pt
 	return 0;
 }
 
+static inline int vmemmap_restore_range(unsigned long start, unsigned long end,
+		struct list_head *vmemmap_pages, unsigned long flags)
+{
+	struct vmemmap_remap_walk walk = {
+		.remap_pte	= vmemmap_restore_pte,
+		.vmemmap_pages	= vmemmap_pages,
+		.flags		= flags,
+	};
+
+	return vmemmap_remap_range(start, end, &walk);
+}
+
 /**
  * vmemmap_remap_split - split the vmemmap virtual address range [@start, @end)
  *                      backing PMDs of the directmap into PTEs
@@ -348,19 +360,7 @@ static int vmemmap_optimize_folio(const
 		return ret;
 
 	end = start + walk.nr_walked * PAGE_SIZE;
-
-	/*
-	 * vmemmap_pages contains pages from the previous vmemmap_remap_range()
-	 * call which failed.  These are pages which were removed from
-	 * the vmemmap. They will be restored in the following call.
-	 */
-	walk = (struct vmemmap_remap_walk) {
-		.remap_pte	= vmemmap_restore_pte,
-		.vmemmap_pages	= vmemmap_pages,
-		.flags		= 0,
-	};
-
-	vmemmap_remap_range(start, end, &walk);
+	vmemmap_restore_range(start, end, vmemmap_pages, 0);
 
 	return ret;
 }
@@ -382,11 +382,6 @@ static int vmemmap_restore_folio(const s
 	unsigned long end = start + folio_vmemmap_size(folio);
 	int ret, nid = folio_nid(folio);
 	LIST_HEAD(vmemmap_pages);
-	struct vmemmap_remap_walk walk = {
-		.remap_pte	= vmemmap_restore_pte,
-		.vmemmap_pages	= &vmemmap_pages,
-		.flags		= flags,
-	};
 
 	start += VMEMMAP_OPTIMIZATION_SIZE;
 	ret = alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
@@ -394,7 +389,7 @@ static int vmemmap_restore_folio(const s
 	if (ret)
 		return ret;
 
-	return vmemmap_remap_range(start, end, &walk);
+	return vmemmap_restore_range(start, end, &vmemmap_pages, flags);
 }
 
 static bool vmemmap_optimize_enabled = IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON);
_

Patches currently in -mm which might be from muchun.song@linux.dev are


