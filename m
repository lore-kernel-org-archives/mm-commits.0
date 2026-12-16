Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381597;
	b=Uezq1YIpmLMDLcNiZbmYanwIPLnfPk3Y5zcqKc/3CJ/SPXWVN8Mno+8ONu5qpZ2oEjDN
	 xNaN2nFcFfg5tdh2CoRBHF0XXn93OWucGMONvV75gSMMWhzhbBKsOWD+Hu/+GBAmSYnMH
	 xwHz+COyA7Y5ZR3PxRxWgANODs2AyCJ5oiG8lk3FQTwWcwM8WPD9ISVU8dWjBSw3ZGQBn
	 LvOuRAVG2vI3qZZEZPuhJR8mer8ar7iBOet+zzUU/RFpMZhUYvZNStEYCtfyOSl99ORLl
	 sDZYJBdQAw9OsB3XbeWDWlA85+2x4IorqcIErBPsJs7XlvA429I8uQ9MWcwE31fbYJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381597;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=seRiIDpl19K8NT+qXhLoSw8ICfTmXTGxGpkKYXmK4Mg=;
	b=im++YybEqh6FSLXlb/KMz2g8My5kgKavYYltpXZMsFDi/7KPzi8QJcQ+7D4M0bhxB5pT
	 cmME/0auyl5v9bza6KhaZPWi1kv5zcT4DUC601NH9QaQhUvoEdj0L36Oth3UMr/sh3pnN
	 NhBSuSDDxzpe2GVG+wmqaGVQtUw5/+xHrcuzJH4dJCbjR9ctEtmvQwmEwJu3P+zOWsmae
	 bkk55JXmN9SQaEE5CRhq7Wsl7ZhIYnoTK+OUlTiMJf+KHw2m8JaviU7elkP8AfBM9Mfab
	 yZ3jgdKA/2Xj3Ek+9oE8vwvq1WkmW5yl8zI+mPxpNrn8qHbM5/07h4h/u8aCGZQJLgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hNRhM+Um;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BCC606A326
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hNRhM+Um
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10E891F00936;
	Wed, 16 Dec 2026 00:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381597;
	bh=seRiIDpl19K8NT+qXhLoSw8ICfTmXTGxGpkKYXmK4Mg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=hNRhM+Um7zSVlHMA3sc/wM4QcAJkhuGxbGqaICQuXnyrtI2YS5de4NKEu0Y+/W4DI
	 t7JnawP7N0wRw6z4B5HARZkD6JapE0Hv8gVs5pbxu9RqdXl4RQr+xYemk3ytTd5ynE
	 t9iOveQWQ2kTwJ/gFLrACx2jnMnbdI2AcL1FQs70=
Date: Tue, 15 Dec 2026 16:39:56 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211094320.1731184-3-songmuchun@bytedance.com>
References: <20261211094320.1731184-3-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-rename-vmemmap-page-list-helpers.patch removed from -mm tree
Message-Id: <20261216003957.10E891F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb_vmemmap: rename vmemmap page list helpers
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-rename-vmemmap-page-list-helpers.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/hugetlb_vmemmap: rename vmemmap page list helpers
Date: Fri, 11 Dec 2026 17:43:15 +0800

Most helpers in hugetlb_vmemmap.c use the vmemmap_*() prefix, but the
page-list helpers still use alloc_vmemmap_page_list() and
free_vmemmap_page_list().  Rename them to vmemmap_alloc_page_list() and
vmemmap_free_page_list() to align them with the existing helper naming
style.

No functional change.

Link: https://patch.msgid.link/20261211094320.1731184-3-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>

 mm/hugetlb_vmemmap.c |   14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-rename-vmemmap-page-list-helpers
+++ a/mm/hugetlb_vmemmap.c
@@ -171,7 +171,7 @@ static int vmemmap_remap_range(unsigned
 	return 0;
 }
 
-static void free_vmemmap_page_list(struct list_head *list)
+static void vmemmap_free_page_list(struct list_head *list)
 {
 	struct page *page, *next;
 
@@ -186,7 +186,7 @@ static void free_vmemmap_page_list(struc
 	}
 }
 
-static int alloc_vmemmap_page_list(struct list_head *head,
+static int vmemmap_alloc_page_list(struct list_head *head,
 		unsigned int nr_pages, int nid, gfp_t gfp_mask)
 {
 	struct page *page, *next;
@@ -364,7 +364,7 @@ static int vmemmap_optimize_folio(const
 	if (!vmemmap_optimizable_order(folio_order(folio)))
 		return -EOPNOTSUPP;
 
-	ret = alloc_vmemmap_page_list(vmemmap_pages, VMEMMAP_OPTIMIZATION_PAGES,
+	ret = vmemmap_alloc_page_list(vmemmap_pages, VMEMMAP_OPTIMIZATION_PAGES,
 				      nid, gfp_mask);
 	if (ret)
 		return ret;
@@ -402,7 +402,7 @@ static int vmemmap_restore_folio(const s
 		return 0;
 
 	start += VMEMMAP_OPTIMIZATION_SIZE;
-	ret = alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
+	ret = vmemmap_alloc_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
 				      nid, GFP_KERNEL);
 	if (ret)
 		return ret;
@@ -500,7 +500,7 @@ void hugetlb_vmemmap_optimize_folio(stru
 
 	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	__hugetlb_vmemmap_optimize_folio(folio, &vmemmap_pages, 0);
-	free_vmemmap_page_list(&vmemmap_pages);
+	vmemmap_free_page_list(&vmemmap_pages);
 }
 
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list)
@@ -550,7 +550,7 @@ void hugetlb_vmemmap_optimize_folios(str
 		 */
 		if (ret == -ENOMEM && !list_empty(&vmemmap_pages)) {
 			flush_tlb_all();
-			free_vmemmap_page_list(&vmemmap_pages);
+			vmemmap_free_page_list(&vmemmap_pages);
 			INIT_LIST_HEAD(&vmemmap_pages);
 			__hugetlb_vmemmap_optimize_folio(folio, &vmemmap_pages, flags);
 		}
@@ -558,7 +558,7 @@ void hugetlb_vmemmap_optimize_folios(str
 
 	flush_tlb_all();
 	up_read(&vmemmap_remap_rwsem);
-	free_vmemmap_page_list(&vmemmap_pages);
+	vmemmap_free_page_list(&vmemmap_pages);
 }
 
 void __init hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsigned int order)
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch
documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch
documentation-mm-generalize-vmemmap-optimization-documentation.patch

