Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795050;
	b=V0+UniMki6Q7f2T1kr68ls3cHA+zSXHY4/uMjIALkXPrf53qDFtc4kh59AY9G2m4OPsG
	 u2pJHiufBuqpbARoBijaatRv3Ii1Fu51lhM10nSPnlegF6lDIdgntyWE4FaLnmBNdefHf
	 9iyg6//wHUoXiIlzI8mhrmw6Jj+kBVdKW7SlF4H2pLy0E3h9o2KfSaUBRHtvO2CXfSKCs
	 vBX2sqOyDvME96s1uARL0Pjs/iT+Im+IvpGzP4CQfWaXCLqDsJQsuemIe/Vof5OxAVNSL
	 JwgcMRUfN356VbA8mWOcZa9c0xufELU+p3TFwzSTagpvVTNo+jX/oakfq2Fh3113ktw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795050;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ykGT46lIrPkm6ffD6hDNk21aJgkMyEcmoYoegiUPI4o=;
	b=OlNuBid/+AJzsQkixD6FbaCgqOzaJACz+Z0TlKahLqdVo5qc/2ePDk+rN6zV9XDFgsiF
	 LvaR7DvMo2Y0CaXnV7jUtFApErbUIxJQWWY1MUpwRsXiRdmD9JYtsJGtibLfWz2ZrBx5n
	 kXsSBqHRuXhfBnb2MBFdDBWujYLh5k2uyyN2r3ErQ7dPx5b0pgvPIVu32yj/AKvsyVkXn
	 zyRUynVnjI29/JJlscOJJpx3Sa2esBNa1Nnjlw7amd6sUYqMhRSdXmEgiOfYbaKMTbckq
	 s1uq3GcHE6AoHB6zRHDOh9VRGUcK6QhldXJRSbnWrwwCm5jDblCJqcgxFoEzkjjU3WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="dmD+r/i9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041A7606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dmD+r/i9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D8671F0092B;
	Wed,  9 Dec 2026 05:44:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795049;
	bh=ykGT46lIrPkm6ffD6hDNk21aJgkMyEcmoYoegiUPI4o=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=dmD+r/i9fJA2m4n/zxL2JqHLOB1e+GOgXB3P1YhbFkThia+timU2ScluAH4MFpZ1D
	 jNYDIJ+sHcl/UhMDpiOl+IuhkBEnqp0tHluFHJFv5vdxe8A9oPn8AZbKekD6q59qCP
	 Zfcv6up8kaJK72130t+KVMEUPiFBwk9PzxNqWPpQ=
Date: Tue, 08 Dec 2026 21:44:09 -0800
To: mm-commits@vger.kernel.org,zhangyili01@baidu.com,rppt@kernel.org,
	qi.zheng@linux.dev,osalvador@suse.de,osalvador@kernel.org,
	lance.yang@linux.dev,kas@kernel.org,jthoughton@google.com,david@kernel.org,
	chenhuacai@kernel.org,akpm@linux-foundation.org,muchun.song@linux.dev
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107022756.77731-8-songmuchun@bytedance.com>
References: <20261107022756.77731-8-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-rename-vmemmap_remap_pte-to-vmemmap_optimize_pte.patch removed from -mm tree
Message-Id: <20261209054409.9D8671F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: hugetlb_vmemmap: rename vmemmap_remap_pte() to vmemmap_optimize_pte()
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-rename-vmemmap_remap_pte-to-vmemmap_optimize_pte.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: mm: hugetlb_vmemmap: rename vmemmap_remap_pte() to vmemmap_optimize_pte()
Date: Sat, 07 Nov 2026 10:27:50 +0800

Both optimization and restoration update vmemmap PTEs by remapping them,
so "remap" does not identify the callback's role.  Use "optimize" for the
optimization callback to match "restore" and make the two directions
explicit and consistent.

No functional change intended.

Link: https://patch.msgid.link/20261107022756.77731-8-songmuchun@bytedance.com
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

 mm/hugetlb_vmemmap.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-rename-vmemmap_remap_pte-to-vmemmap_optimize_pte
+++ a/mm/hugetlb_vmemmap.c
@@ -213,8 +213,8 @@ static struct page *vmemmap_dup_page_fro
 	return dst;
 }
 
-static void vmemmap_remap_pte(pte_t *pte, unsigned long addr,
-			      struct vmemmap_remap_walk *walk)
+static void vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
+		struct vmemmap_remap_walk *walk)
 {
 	struct page *page = pte_page(ptep_get(pte));
 	pte_t entry;
@@ -302,7 +302,7 @@ static int vmemmap_remap_free(unsigned l
 {
 	int ret;
 	struct vmemmap_remap_walk walk = {
-		.remap_pte	= vmemmap_remap_pte,
+		.remap_pte	= vmemmap_optimize_pte,
 		.vmemmap_tail	= vmemmap_tail,
 		.vmemmap_pages	= vmemmap_pages,
 		.flags		= flags,
_

Patches currently in -mm which might be from muchun.song@linux.dev are


