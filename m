Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795059;
	b=jkeTkD+6e2GmycX5aEDmtwIVXUqVODSktfQNVMISwRzL6zUeb4IchyAMTSRf1ln+1bCe
	 +8jxhoJ0FS6wdQs27USE5ien7Hfm2F7oDvdQ1Eki2C+NK/1Dh3pzH4n5JI6Aq8J47byK6
	 NZWK8cTDLRUTvnE8PMH+B1b/Dlgl8EcYrPOswtOC+AlmnI2saVwX/iSJQp0gTbdU4mJld
	 ah4kQS6js4Z3mw7WF6142oCnT+YNvahOS4wWRzrG/V3Z9z4Bp7J4Myy9LyUvzW91J70kF
	 zMpxVxuPOqfOgwkt2Gpt5Dr891QN5ta0X89WdQK+oJfZsAVMElIYtSzdXPLx+VkAC4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795059;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=V33Liv54RgSaXNe353Pp5xEQbv1buNzZkpEZe98rpEM=;
	b=D2qK3wmDX96DwCiVJj3SQq84VICshAqm5W/Lx8TSy7OkVL18WN2dRdL/0c2Cavn3Eysq
	 1Jj3SH2m4ED5izD6iPfA4Yyz7ihapWJ7K5bL/3XUS3DEYTMNikJDbyn4ysZs0G0wEZorR
	 8ZRvMU6q3cpX2SWXjv8I7L0ZK5IKcmJGP3Eqh2eP1o4bn8UUxU75jQoI4U3BHibL9RKxH
	 LbrhzM24WNmNS/5F/f+sQZTYQsQY+EvQM490oxKBUrk7ofAZNmSVj/4+A6qxv5GewZo6w
	 AhugrhtY11Po0D1wwxhkQWjiGee++F20beXP2MU3X6NpFK8H8fVVX1cefqkTZTMxO9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XWG3jw1w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79871606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XWG3jw1w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F3D91F00936;
	Wed,  9 Dec 2026 05:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795059;
	bh=V33Liv54RgSaXNe353Pp5xEQbv1buNzZkpEZe98rpEM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=XWG3jw1wCV9S4gRzS7AveIeTXRpBPnIiOPx066nb90NZcjAwEM+fwEmwxUKjxnI8T
	 tDmK3he90N7vWCbCmJ3wjAKTsdGpa90w/BJMCVdnKYy4oFOZVwD6W+qITDcpWAOosR
	 9eRG0iNotCrBhuH0hPok6zNfLkTeJ4A1k0BJD7Uw=
Date: Tue, 08 Dec 2026 21:44:18 -0800
To: mm-commits@vger.kernel.org,zhangyili01@baidu.com,rppt@kernel.org,
	qi.zheng@linux.dev,osalvador@suse.de,osalvador@kernel.org,
	lance.yang@linux.dev,kas@kernel.org,jthoughton@google.com,david@kernel.org,
	chenhuacai@kernel.org,akpm@linux-foundation.org,muchun.song@linux.dev
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107022756.77731-14-songmuchun@bytedance.com>
References: <20261107022756.77731-14-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-make-vmemmap-pte-conversion-folio-oriented.patch removed from -mm tree
Message-Id: <20261209054419.3F3D91F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: hugetlb_vmemmap: make vmemmap PTE conversion folio-oriented
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-make-vmemmap-pte-conversion-folio-oriented.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: mm: hugetlb_vmemmap: make vmemmap PTE conversion folio-oriented
Date: Sat, 07 Nov 2026 10:27:56 +0800

Converting a folio's vmemmap mappings from PMDs to PTEs is a per-folio
operation, but the current interface exposes a raw address range and
hardcodes deferred TLB flushing.  This splits the common mechanism
across layers and couples it to the HugeTLB batching policy.

Make the folio the unit of PTE conversion and let callers select the TLB
flush policy through the folio-oriented interface.  This keeps
HugeTLB-specific eligibility and batching outside the common operation.

No functional change intended.

Link: https://patch.msgid.link/20261107022756.77731-14-songmuchun@bytedance.com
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

 mm/hugetlb_vmemmap.c |   37 ++++++++++++++++---------------------
 1 file changed, 16 insertions(+), 21 deletions(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-make-vmemmap-pte-conversion-folio-oriented
+++ a/mm/hugetlb_vmemmap.c
@@ -300,19 +300,22 @@ static inline int vmemmap_restore_range(
 }
 
 /**
- * vmemmap_remap_split - split the vmemmap virtual address range [@start, @end)
- *                      backing PMDs of the directmap into PTEs
- * @start:     start address of the vmemmap virtual address range that we want
- *             to remap.
- * @end:       end address of the vmemmap virtual address range that we want to
- *             remap.
+ * vmemmap_pteify_folio - convert the vmemmap backing of a folio to PTE mappings
+ * @folio:	folio whose vmemmap range should be converted to PTE mappings.
+ * @flags:	vmemmap remap control flags passed to vmemmap_remap_walk.
+ *
+ * Convert mappings covering @folio's vmemmap into PTE mappings. If TLB flushing
+ * is skipped, the caller must flush TLBs after all pteify operations are complete
+ * before remapping the folio's vmemmap pages.
+ *
  * Return: %0 on success, negative error code otherwise.
  */
-static int vmemmap_remap_split(unsigned long start, unsigned long end)
+static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
 {
+	unsigned long start = (unsigned long)folio_page(folio, 0);
+	unsigned long end = start + folio_vmemmap_size(folio);
 	struct vmemmap_remap_walk walk = {
-		.remap_pte	= NULL,
-		.flags		= VMEMMAP_DEFER_TLB_FLUSH,
+		.flags		= flags,
 	};
 
 	return vmemmap_remap_range(start, end, &walk);
@@ -537,21 +540,13 @@ void hugetlb_vmemmap_optimize_folio(cons
 	free_vmemmap_page_list(&vmemmap_pages);
 }
 
-static int hugetlb_vmemmap_split_folio(const struct hstate *h, struct folio *folio)
+static int hugetlb_vmemmap_pteify_folio(const struct hstate *h, struct folio *folio,
+		unsigned long flags)
 {
-	unsigned long vmemmap_start, vmemmap_end;
-
 	if (!vmemmap_should_optimize_folio(h, folio))
 		return 0;
 
-	vmemmap_start	= (unsigned long)&folio->page;
-	vmemmap_end	= vmemmap_start + hugetlb_vmemmap_size(h);
-
-	/*
-	 * Split PMDs on the vmemmap virtual address range [@vmemmap_start,
-	 * @vmemmap_end]
-	 */
-	return vmemmap_remap_split(vmemmap_start, vmemmap_end);
+	return vmemmap_pteify_folio(folio, flags);
 }
 
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list)
@@ -576,7 +571,7 @@ void hugetlb_vmemmap_optimize_folios(str
 
 		nr_to_optimize++;
 
-		ret = hugetlb_vmemmap_split_folio(h, folio);
+		ret = hugetlb_vmemmap_pteify_folio(h, folio, flags);
 
 		/*
 		 * Splitting the PMD requires allocating a page, thus let's fail
_

Patches currently in -mm which might be from muchun.song@linux.dev are


