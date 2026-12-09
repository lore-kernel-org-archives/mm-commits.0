Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795055;
	b=vDgH0DRnmpICU7DZ4hx3QjUlZZf9piBujPavobCnRAWAnn9cCtLiSxcCxTU2Wb7lFmxY
	 ZEknqX0d5iKWyu5PrSfAaFwC/7cG2a/ZPTd2UzgsMAboC6l+ZigVfommZK1Fvb80BVF9G
	 7kA1LlXl46UH4ifHJa24sQZXNkjMsdcRRVVLErLFoPqb01JTT9gofYCgxNUoZUaWjLnUn
	 TIELvJcp6hgi92swqu/nl1RmhcXEpDkQugoMTetbIgrfJF/iIwWANHvYBXkb+YzGcisT1
	 daqdH14E+gla0rN8bajFIX6eVfZr9AxNRWwdzODEVqxuU5pkIw7BnowX1UWQkcFHMvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795055;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=z8jwWvOf+HM/y1VfRsGJz9l1+yHePGQ2ZKy/K7yTNPE=;
	b=XEkdwdpYdjQSQJiHGBO6XzCgew/usyn5BaP+/dltpZtUuFaLX6o89awSpLAo+aeZOAQo
	 UKTi/e/d1bAdJkGLtnpW8dd+FFygQV4cJjm3tyI8GFeEkyzBb/fBRC6i9AhLSj4lBzkdQ
	 KNTfp1RHZ+u0uTD6QHISyro1IfI4EVOo82YAFXaN3T3SK22ioTQEDqIDtWWDKh0dLg/zs
	 XE4jsYHcdmSPucFSBFW1zVjNwQsZa6l5aV/zYydisd5N7aezCp9H65OoNxGH+m3xH7Znv
	 1FSN9Z2XvqY10rwiJHt54xHDaoQl0mNv5pNKkj3C+qdAfWmEmNbKH3niZZ/PEIXdyxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vwa4hfc+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1251606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vwa4hfc+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76EDE1F00936;
	Wed,  9 Dec 2026 05:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795054;
	bh=z8jwWvOf+HM/y1VfRsGJz9l1+yHePGQ2ZKy/K7yTNPE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=vwa4hfc+rwf/leCNFA8ncrYS5eyrCdCZ1fSGatZK3JSeR4xVbrGVxFb3Izi1KLUld
	 DXZnsSdeHQJBidnyNUZaNW1Z60DX4gnGLuaR+CdSi8Gjnu+BsWwZn649u4vqH9I8R+
	 BFfOXC+6gAnDeu+4ojEtSCcP15VmL1dKbgIEIxGw=
Date: Tue, 08 Dec 2026 21:44:14 -0800
To: mm-commits@vger.kernel.org,zhangyili01@baidu.com,rppt@kernel.org,
	qi.zheng@linux.dev,osalvador@suse.de,osalvador@kernel.org,
	lance.yang@linux.dev,kas@kernel.org,jthoughton@google.com,david@kernel.org,
	chenhuacai@kernel.org,akpm@linux-foundation.org,muchun.song@linux.dev
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107022756.77731-11-songmuchun@bytedance.com>
References: <20261107022756.77731-11-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-make-vmemmap-optimization-folio-oriented.patch removed from -mm tree
Message-Id: <20261209054414.76EDE1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: hugetlb_vmemmap: make vmemmap optimization folio-oriented
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-make-vmemmap-optimization-folio-oriented.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: mm: hugetlb_vmemmap: make vmemmap optimization folio-oriented
Date: Sat, 07 Nov 2026 10:27:53 +0800

Vmemmap optimization operates on one folio at a time, but the current
interface exposes a raw address range and requires the HugeTLB caller to
prepare part of the operation.  This splits the common mechanism across
layers and obscures its natural unit of work.

Make the folio the unit of vmemmap optimization and move the common
mechanics behind a folio-oriented interface.  This keeps HugeTLB-specific
eligibility and state in the caller while making the remapping code
applicable to any eligible folio.

No functional change intended.

Link: https://patch.msgid.link/20261107022756.77731-11-songmuchun@bytedance.com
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

 mm/hugetlb_vmemmap.c |   68 +++++++++++++++++++----------------------
 1 file changed, 33 insertions(+), 35 deletions(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-make-vmemmap-optimization-folio-oriented
+++ a/mm/hugetlb_vmemmap.c
@@ -233,6 +233,11 @@ static struct page *vmemmap_dup_page_fro
 	return dst;
 }
 
+static inline unsigned long folio_vmemmap_size(const struct folio *folio)
+{
+	return folio_nr_pages(folio) * sizeof(struct page);
+}
+
 static inline struct page *folio_vmemmap_shared_tail_page(const struct folio *folio)
 {
 	return vmemmap_shared_tail_page(folio_order(folio), folio_zone(folio));
@@ -302,28 +307,42 @@ static int vmemmap_remap_split(unsigned
 }
 
 /**
- * vmemmap_remap_free - remap a vmemmap range and collect old backing pages
- * @start:	start address of the vmemmap virtual address range that we want
- *		to remap.
- * @end:	end address of the vmemmap virtual address range that we want to
- *		remap.
- * @vmemmap_pages: input/output list whose first entry supplies the new backing
- *		page for @start; replaced backing pages are added to the list for
- *		the caller to free.
- * @flags:	modifications to vmemmap_remap_walk flags
+ * vmemmap_optimize_folio - optimize the vmemmap backing of a folio
+ * @folio:	folio whose vmemmap pages should be optimized.
+ * @vmemmap_pages: list holding replacement pages for the remap and displaced
+ *		backing pages for the caller to free.
+ * @flags:	vmemmap remap control flags passed to vmemmap_remap_walk.
+ *
+ * Remap @folio's vmemmap so optimizable entries point at the shared tail page
+ * while non-optimizable entries are copied into replacement pages. Caller is
+ * responsible for freeing the pages left on the @vmemmap_pages list, even on
+ * failure.
  *
  * Return: %0 on success, negative error code otherwise.
  */
-static int vmemmap_remap_free(unsigned long start, unsigned long end,
+static int vmemmap_optimize_folio(const struct folio *folio,
 		struct list_head *vmemmap_pages, unsigned long flags)
 {
-	int ret;
+	unsigned long start = (unsigned long)folio_page(folio, 0);
+	unsigned long end = start + folio_vmemmap_size(folio);
+	gfp_t gfp_mask = GFP_KERNEL | __GFP_NOWARN;
+	int ret, nid = folio_nid(folio);
 	struct vmemmap_remap_walk walk = {
 		.remap_pte	= vmemmap_optimize_pte,
 		.vmemmap_pages	= vmemmap_pages,
 		.flags		= flags,
 	};
 
+	VM_WARN_ON_ONCE_FOLIO(folio_ref_count(folio), folio);
+
+	if (!vmemmap_optimizable_order(folio_order(folio)))
+		return -EOPNOTSUPP;
+
+	ret = alloc_vmemmap_page_list(vmemmap_pages, VMEMMAP_OPTIMIZATION_PAGES,
+				      nid, gfp_mask);
+	if (ret)
+		return ret;
+
 	ret = vmemmap_remap_range(start, end, &walk);
 	if (!ret || !walk.nr_walked)
 		return ret;
@@ -490,17 +509,12 @@ static int __hugetlb_vmemmap_optimize_fo
 					    struct list_head *vmemmap_pages,
 					    unsigned long flags)
 {
-	unsigned long vmemmap_start, vmemmap_end;
-	gfp_t gfp_mask = GFP_KERNEL | __GFP_NOWARN;
-	int nid, ret = 0;
+	int ret;
 
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_hugetlb(folio), folio);
-	VM_WARN_ON_ONCE_FOLIO(folio_ref_count(folio), folio);
 
 	if (!vmemmap_should_optimize_folio(h, folio))
-		return ret;
-
-	nid = folio_nid(folio);
+		return 0;
 
 	/*
 	 * Very Subtle
@@ -514,23 +528,7 @@ static int __hugetlb_vmemmap_optimize_fo
 	 * the TLB and clear the flag below.
 	 */
 	folio_set_hugetlb_vmemmap_optimized(folio);
-
-	ret = alloc_vmemmap_page_list(vmemmap_pages, VMEMMAP_OPTIMIZATION_PAGES,
-				      nid, gfp_mask);
-	if (ret)
-		goto out;
-
-	vmemmap_start	= (unsigned long)&folio->page;
-	vmemmap_end	= vmemmap_start + hugetlb_vmemmap_size(h);
-
-	/*
-	 * Remap the vmemmap virtual address range [@vmemmap_start, @vmemmap_end).
-	 * Add pages previously mapping the range to vmemmap_pages list so that
-	 * they can be freed by the caller.
-	 */
-	ret = vmemmap_remap_free(vmemmap_start, vmemmap_end,
-				 vmemmap_pages, flags);
-out:
+	ret = vmemmap_optimize_folio(folio, vmemmap_pages, flags);
 	if (ret)
 		folio_clear_hugetlb_vmemmap_optimized(folio);
 
_

Patches currently in -mm which might be from muchun.song@linux.dev are


