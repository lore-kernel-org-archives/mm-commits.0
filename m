Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795048;
	b=jh9gKVQhJQ2oxRwmfGJs+cxwx63rPct6ByRSjlfGFtE7GV0Z2jo+O5pYQSLND7W0yPOo
	 xjbnNIh8Q5zacRVNhsDDtBIzviotoRc6nk2cNTPgTfE6nbRle5jfpEodc2pNvxPsR25ik
	 VU4art8F9sdwTidSibd2wfkqg7pfIzNeWzLDIMl4k6BDkUorzgTHtuyKrKyyneOHgtZK9
	 JcH8iOpZPrFG+QFumSL8gHzc87xC4YqtFst0UQ78LWppDT7YSEvhF3cEQDbXg7ukpq54F
	 7yvXf8iRE9xkTaEM7+loa1CrLTakBFXE30Jz5Y2itiH2VgLq/RgyyZQqO3DzVm+znYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795048;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=N6drMewcyOwkZ+ZhT/JKHQvQAbJJW12keoP7cHhMMGQ=;
	b=bG0EycdxSlARzfxFhceitoZtgG1on/W6cLJx3XxWPJ1PNIw9EQYk1bl2SBSodPuFB0qP
	 NFdNR5MsaZHVKc98DMmr5NTcD9QQ8568phu1XkNy58cHOW2M7I/a/frzJjnq8E5JIs7co
	 +BIsorU1A8ifLc0Dhqun8XlxVzlzmEniZfwq9S8hs8dkUrr/PK/ZLVd9/G7K0Jj0nxnbT
	 Zifbw+ZADgLTHBFeLBCDxptZhW7NsLKx744dwrwHnSM2Pd0Uh6FqmH//Ddbg4oZg167W+
	 H6o76I/8DrVJqEpL5+up/ovMebVCOSdukwHe+f5bev0i98f3VnKKlRtzCEzdz4o/Ncg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Fa51UPEc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E86606A339
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Fa51UPEc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F32091F0092B;
	Wed,  9 Dec 2026 05:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795048;
	bh=N6drMewcyOwkZ+ZhT/JKHQvQAbJJW12keoP7cHhMMGQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Fa51UPEc56VarS0LlEtY2izdyBng79TYF0YZGjnQepS7Bmy8I4CPXf+aMSLeM3c7E
	 UNcmlYuMyKl/SGF+ftULPTdzPvgpIDeLVKo2NNtBAY6lj4xMBFMwXbHx/F/vP3jolw
	 oYzvIOZLzPtVIwAdVY/7lA9sdZKht8yc8Vvfo4uw=
Date: Tue, 08 Dec 2026 21:44:07 -0800
To: mm-commits@vger.kernel.org,zhangyili01@baidu.com,rppt@kernel.org,
	qi.zheng@linux.dev,osalvador@suse.de,osalvador@kernel.org,
	lance.yang@linux.dev,kas@kernel.org,jthoughton@google.com,david@kernel.org,
	chenhuacai@kernel.org,akpm@linux-foundation.org,muchun.song@linux.dev
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107022756.77731-7-songmuchun@bytedance.com>
References: <20261107022756.77731-7-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-unify-writable-vmemmap-page-preparation.patch removed from -mm tree
Message-Id: <20261209054407.F32091F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: hugetlb_vmemmap: unify writable vmemmap page preparation
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-unify-writable-vmemmap-page-preparation.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: mm: hugetlb_vmemmap: unify writable vmemmap page preparation
Date: Sat, 07 Nov 2026 10:27:49 +0800

Installing a writable vmemmap page requires consuming a replacement page,
copying the current contents into it and making the copy visible before
publishing the new mapping.  HVO currently splits this sequence between
the page-table walker and its caller depending on the remap path.

Centralize the sequence in the walker so all writable replacements follow
the same copy-and-publish protocol.  This keeps page preparation with the
mapping update and removes path-specific handling from higher-level HVO
code.

No functional change intended.

Link: https://patch.msgid.link/20261107022756.77731-7-songmuchun@bytedance.com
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

 mm/hugetlb_vmemmap.c |   40 +++++++++++++++++-----------------------
 1 file changed, 17 insertions(+), 23 deletions(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-unify-writable-vmemmap-page-preparation
+++ a/mm/hugetlb_vmemmap.c
@@ -199,6 +199,20 @@ static void free_vmemmap_page_list(struc
 		free_vmemmap_page(page);
 }
 
+static struct page *vmemmap_dup_page_from_list(const struct page *src,
+		struct list_head *vmemmap_pages)
+{
+	struct page *dst = list_first_entry(vmemmap_pages, struct page, lru);
+
+	list_del(&dst->lru);
+	copy_page(page_address(dst), page_address(src));
+
+	/* Ensure updates to @dst page are visible before set_pte_at(). */
+	smp_wmb();
+
+	return dst;
+}
+
 static void vmemmap_remap_pte(pte_t *pte, unsigned long addr,
 			      struct vmemmap_remap_walk *walk)
 {
@@ -211,16 +225,7 @@ static void vmemmap_remap_pte(pte_t *pte
 
 		VM_WARN_ON_ONCE(!PageHead((const struct page *)addr));
 
-		head = list_first_entry(walk->vmemmap_pages, struct page, lru);
-		list_del(&head->lru);
-
-		/*
-		 * Makes sure that preceding stores to the page contents from
-		 * vmemmap_remap_free() become visible before the set_pte_at()
-		 * write.
-		 */
-		smp_wmb();
-
+		head = vmemmap_dup_page_from_list(page, walk->vmemmap_pages);
 		entry = mk_pte(head, PAGE_KERNEL);
 	} else {
 		VM_WARN_ON_ONCE(!PageTail((const struct page *)addr));
@@ -253,15 +258,7 @@ static void vmemmap_restore_pte(pte_t *p
 
 	VM_WARN_ON_ONCE(PageHead((const struct page *)addr));
 
-	dst = list_first_entry(walk->vmemmap_pages, struct page, lru);
-	list_del(&dst->lru);
-	copy_page(page_to_virt(dst), page_to_virt(src));
-
-	/*
-	 * Makes sure that preceding stores to the page contents become visible
-	 * before the set_pte_at() write.
-	 */
-	smp_wmb();
+	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
 	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
 }
 
@@ -501,7 +498,7 @@ static int __hugetlb_vmemmap_optimize_fo
 					    unsigned long flags)
 {
 	unsigned long vmemmap_start, vmemmap_end;
-	struct page *vmemmap_head, *vmemmap_tail;
+	struct page *vmemmap_tail;
 	gfp_t gfp_mask = GFP_KERNEL | __GFP_NOWARN;
 	int nid, ret = 0;
 
@@ -534,9 +531,6 @@ static int __hugetlb_vmemmap_optimize_fo
 	if (ret)
 		goto out;
 
-	vmemmap_head = list_first_entry(vmemmap_pages, struct page, lru);
-	copy_page(page_to_virt(vmemmap_head), folio);
-
 	vmemmap_start	= (unsigned long)&folio->page;
 	vmemmap_end	= vmemmap_start + hugetlb_vmemmap_size(h);
 
_

Patches currently in -mm which might be from muchun.song@linux.dev are


