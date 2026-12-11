Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028902;
	b=YsEBvnGWX6HBv+F6DsjKi763yrPs4ilsItUKVYyC40letITnurO3RYncD7g4/ysRNEgv
	 VMbkaCVLJbDCPw13Ds4pN+DteSnwuu713r5fWI+U5Cf6P5sK5DRFJFfiQALeEW+S4jgoe
	 d0PCZrL25tb162Zkr6A1pzRJ018aBGWHGTqWFrvMVToZeDjOQjbUt7wRPV8SoKrABXfLF
	 /0yAa+uIh0f5K2K9Msm6wuJBUDRnfDeRkARNxMh2BzYJmhPzlj/6oyAn/2R+2sOJNw6G7
	 HwkHoV6ngXEW73V9PZLeri/DeYWIcJB1rHIlk8zWcKVjn2iNViRFhuFtgYjzkyVBE+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028902;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Q97RoZp7pNUHrgzxERi1fkASR4PL1CH+ecJnMdvftvc=;
	b=LWCKzNustZKDYFVVKqwcH+oWVqYKn+3NbMnbwqd5GY6LWI0wekyc5sb4jbUTGrZ7CSAu
	 o/2fmhUtdGCgX+tyIYOZ3zolJHwJl07weKl1xTKfIbHQhc2mjZQXvLCYBWTfVwqy+p8Dc
	 pRL6flYoXx5eoxe9+1MGUL2RfsLdh0OGLJACbiyNWUrEqxyHKGbTmWuWQEBXoxW18ZBCy
	 GzLxBOIDJU6IGIt4aaD5H9yncOCK5Sv9oAXDdebLqj0kFcQUGxcUar32wPbx8mBOMh+oh
	 h7DgDhF35bu031d5A59XoUwa3lVikEVJ/fyfPWnxwci40t5D7UZsx4dnX71YxP4L2lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WCNE7wcH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A43606A31A
	for <mm-commits@vger.kernel.org>; Fri, 11 Dec 2026 22:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WCNE7wcH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A9FB1F01562;
	Fri, 11 Dec 2026 22:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797028902;
	bh=Q97RoZp7pNUHrgzxERi1fkASR4PL1CH+ecJnMdvftvc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=WCNE7wcHyOV1PNzqtYDxUYipx8ILtvyjBidCnX3gKBay7W3w71wi/94ssUfnhlrku
	 PdBTFweD7RBuG/UN4gt0R89VfvM8yel68zeyCyRPCeSvt1f9gIwR3HDiIJVdhUuHS0
	 2CMpRi1YpkYgzafBxaB3uxF9QeLr2Sg89FDXe+W0=
Date: Fri, 11 Dec 2026 14:41:41 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211094320.1731184-3-songmuchun@bytedance.com>
References: <20261211094320.1731184-3-songmuchun@bytedance.com>
Subject: + mm-hugetlb_vmemmap-rename-vmemmap-page-list-helpers.patch added to mm-unstable branch
Message-Id: <20261211224142.4A9FB1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb_vmemmap: rename vmemmap page list helpers
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb_vmemmap-rename-vmemmap-page-list-helpers.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb_vmemmap-rename-vmemmap-page-list-helpers.patch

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

mm-hugetlb_vmemmap-remove-the-vmemmap-savings-boot-message.patch
mm-hugetlb_vmemmap-fold-vmemmap_should_optimize-into-its-callers.patch
mm-hugetlb_vmemmap-drop-the-redundant-hstate-argument.patch
mm-hugetlb_vmemmap-open-code-free_vmemmap_page.patch
mm-hugetlb_vmemmap-drop-obsolete-restore-refcount-warning.patch
mm-vmemmap-optimization-centralize-the-vmemmap-optimization-support-check.patch
mm-memory-failure-fix-races-when-handling-free-hugetlb-folios.patch
mm-move-max_folio_vmemmap_align-to-mmzoneh.patch
xen-grant-table-reject-compound-pages-in-xen_page_foreign.patch
mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages.patch
mm-hugetlb_vmemmap-remove-hpg_vmemmap_optimized.patch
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

