Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795045;
	b=kh3igE+kpvJuuMcvwGQViJ/9GONebr4WlUpRYtJaE3yFZXBDIC5K4HrG12HDvF29/Zrb
	 FigDv52UwPiig7aggFbs3uC8fCDjl9/ei6GIdYkZjflW8/55zkVKVleTZtmH+EQV5Aw5Q
	 qTzKMTpVMWGZY8NbN4wUabgNBirgzrMqZgcInL+Q2QL3NgMTEGRo+sM2Zvr+Q6CJGu74/
	 +k77SC4uLXZastqWP7sR8ZXo8mlaYH6q2tPJVp9xn/CQGlUKbnIWmxYDwRKPDZkvGxP33
	 d8L2hf4NLw3F8G3gqusfFGjSQle0SR4i0p+rYr6doyknEEWCEdCP3IyP4xqQvbiJF4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795045;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=VppvnWPu1ivCotrl3LkHKnso9hQkh32q6RLZtlA/u5w=;
	b=OYC2me/ZP0Fvg760BVFnS1MTu0NGVs4WutxuS/L2hil79cY3OxABW+66XkhXTuum190J
	 WNRNFm5oED2HooJMFTrXWGctvnw+GMfJzXzGaJ3NC4f8NPtud7fkyPnLsRiaQr/fRdQAM
	 C3XvEM0T4yi8ibqPa+1vZYzZMWLzBpQw9UpmezCwXWk7LDTG2boD9DbveV8n2LV6pv53A
	 qMf62gVCHLmeWD9i5YhRm6/xEoQfq+iMEAYDSVWoHQDr+xQmDFyTpVIlo1ZT9fYBbnGp9
	 bX8Kk8J8O2U4YvDYgN2OLjVEs6u87l+6RC2WSK5uN30tULDvu/wUxXD5kNjiku8rlgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=naFcTNQt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AA8606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=naFcTNQt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBFF51F00936;
	Wed,  9 Dec 2026 05:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795044;
	bh=VppvnWPu1ivCotrl3LkHKnso9hQkh32q6RLZtlA/u5w=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=naFcTNQtU05wqUMPOCFCMI8AxP+icAKmt9ookaiJcqTXm/3KnRNBfrAKLbxxITxZ1
	 LxwqAuugu94vCCjM1ni3mDEbEZK1OcVbHn4M6xxkErzQrrwMhqmqk1S1MdrbVy/QF4
	 XLPUi2XVW8H81hSAPDwgJbaPXjbKZdH3GUBOpVtc=
Date: Tue, 08 Dec 2026 21:44:04 -0800
To: mm-commits@vger.kernel.org,zhangyili01@baidu.com,rppt@kernel.org,
	qi.zheng@linux.dev,osalvador@suse.de,osalvador@kernel.org,
	lance.yang@linux.dev,kas@kernel.org,jthoughton@google.com,david@kernel.org,
	chenhuacai@kernel.org,akpm@linux-foundation.org,muchun.song@linux.dev
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107022756.77731-5-songmuchun@bytedance.com>
References: <20261107022756.77731-5-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-simplify-vmemmap-head-page-handling.patch removed from -mm tree
Message-Id: <20261209054404.BBFF51F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: hugetlb_vmemmap: simplify vmemmap head page handling
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-simplify-vmemmap-head-page-handling.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: mm: hugetlb_vmemmap: simplify vmemmap head page handling
Date: Sat, 07 Nov 2026 10:27:47 +0800

The new head page is already tracked on the vmemmap page list before
remapping starts.  Passing it separately gives the remap walker two
ways to refer to the same page and unnecessarily complicates its
interface.

Use the page list as the single handoff mechanism for the head page,
removing the redundant state from the walker.

No functional change intended.

Link: https://patch.msgid.link/20261107022756.77731-5-songmuchun@bytedance.com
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

 mm/hugetlb_vmemmap.c |   30 +++++++++++++-----------------
 1 file changed, 13 insertions(+), 17 deletions(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-simplify-vmemmap-head-page-handling
+++ a/mm/hugetlb_vmemmap.c
@@ -25,10 +25,9 @@
  *
  * @remap_pte:		called for each lowest-level entry (PTE).
  * @nr_walked:		the number of walked pte.
- * @vmemmap_head:	the page to be installed as first in the vmemmap range
  * @vmemmap_tail:	the page to be installed as non-first in the vmemmap range
- * @vmemmap_pages:	the list head of the vmemmap pages that can be freed
- *			or is mapped from.
+ * @vmemmap_pages:	list supplying replacement pages for the remap and
+ *			receiving displaced backing pages for the caller to free.
  * @flags:		used to modify behavior in vmemmap page table walking
  *			operations.
  */
@@ -37,7 +36,6 @@ struct vmemmap_remap_walk {
 					     struct vmemmap_remap_walk *walk);
 
 	unsigned long		nr_walked;
-	struct page		*vmemmap_head;
 	struct page		*vmemmap_tail;
 	struct list_head	*vmemmap_pages;
 
@@ -208,10 +206,13 @@ static void vmemmap_remap_pte(pte_t *pte
 	pte_t entry;
 
 	/* Remapping the head page requires r/w */
-	if (unlikely(walk->nr_walked == 0 && walk->vmemmap_head)) {
+	if (unlikely(walk->nr_walked == 0)) {
+		struct page *head;
+
 		VM_WARN_ON_ONCE(!PageHead((const struct page *)addr));
 
-		list_del(&walk->vmemmap_head->lru);
+		head = list_first_entry(walk->vmemmap_pages, struct page, lru);
+		list_del(&head->lru);
 
 		/*
 		 * Makes sure that preceding stores to the page contents from
@@ -220,7 +221,7 @@ static void vmemmap_remap_pte(pte_t *pte
 		 */
 		smp_wmb();
 
-		entry = mk_pte(walk->vmemmap_head, PAGE_KERNEL);
+		entry = mk_pte(head, PAGE_KERNEL);
 	} else {
 		VM_WARN_ON_ONCE(!PageTail((const struct page *)addr));
 
@@ -284,23 +285,20 @@ static int vmemmap_remap_split(unsigned
 }
 
 /**
- * vmemmap_remap_free - remap the vmemmap virtual address range [@start, @end)
- *			to use @vmemmap_head/tail, then free vmemmap which
- *			the range are mapped to.
+ * vmemmap_remap_free - remap a vmemmap range and collect old backing pages
  * @start:	start address of the vmemmap virtual address range that we want
  *		to remap.
  * @end:	end address of the vmemmap virtual address range that we want to
  *		remap.
- * @vmemmap_head: the page to be installed as first in the vmemmap range
  * @vmemmap_tail: the page to be installed as non-first in the vmemmap range
- * @vmemmap_pages: list to deposit vmemmap pages to be freed.  It is callers
- *		responsibility to free pages.
+ * @vmemmap_pages: input/output list whose first entry supplies the new backing
+ *		page for @start; replaced backing pages are added to the list for
+ *		the caller to free.
  * @flags:	modifications to vmemmap_remap_walk flags
  *
  * Return: %0 on success, negative error code otherwise.
  */
 static int vmemmap_remap_free(unsigned long start, unsigned long end,
-			      struct page *vmemmap_head,
 			      struct page *vmemmap_tail,
 			      struct list_head *vmemmap_pages,
 			      unsigned long flags)
@@ -308,7 +306,6 @@ static int vmemmap_remap_free(unsigned l
 	int ret;
 	struct vmemmap_remap_walk walk = {
 		.remap_pte	= vmemmap_remap_pte,
-		.vmemmap_head	= vmemmap_head,
 		.vmemmap_tail	= vmemmap_tail,
 		.vmemmap_pages	= vmemmap_pages,
 		.flags		= flags,
@@ -550,8 +547,7 @@ static int __hugetlb_vmemmap_optimize_fo
 	 * they can be freed by the caller.
 	 */
 	ret = vmemmap_remap_free(vmemmap_start, vmemmap_end,
-				 vmemmap_head, vmemmap_tail,
-				 vmemmap_pages, flags);
+				 vmemmap_tail, vmemmap_pages, flags);
 out:
 	if (ret)
 		folio_clear_hugetlb_vmemmap_optimized(folio);
_

Patches currently in -mm which might be from muchun.song@linux.dev are


