Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942375;
	b=fTm2MxGxi0oADqZQf/8nlUSYoZh4QiTOtAfa9O4Sv5qUmulR0iTaKbiDY3ln+YaIE6t7
	 MLTEbLFaCGKYRhNnossMeDVUiAGSGzaFAA25wSTam0u+EDjRm4ZOb85yF55hyzbiPp9o9
	 m3EnF6hsVVtmcO09Nd4/poSkpwbIftXR2T4NFVw+pMGdEE+LE1FgrYWCQQnFRGGnGeUR+
	 DGgobEQW9OgArNmA2YyCAAJFJe2fBSwH3YblfaLHCb8czyo9sFRU/Wrlv+0axALLWf7hM
	 KCtWRz4KhXSHp6Q46KvGCpIuqn58wC6fjyM3372K/atypWZBzIGbAsHJK9euFDLrrFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942375;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=U9v6foyZJ0TxmPgq0eSRgRSGzaBZ8swETJKqIXnpQU0=;
	b=JNEzUhaVJCdWcuyadvLNyYiOVpXgvbdLakQL0SMRLzqhmvX38tkbCEXkjiO1Lw0knz9v
	 rFwvyOYJGyjd1l2GdaBBaugwbUq3dh1msEXNkX5wdUhw0cDBxE+1kTkZ18w8JHVu8hpYE
	 kBAMOnOuETNecVnAQhMVTz1Y8HdfmZsJOfuzrkcayWDdoi4tocJArsb0VhUO+97GVqauW
	 HTMK0DoIPl4+/0Zw0VOTBJ57LW8J1G8U2ujn0A16Xd3t7JqI41roiMWR22MZXbL7DgibL
	 wck/zlCdr5fXpbIGxGayFBcgUMl5CHlIy4k2T0tsTYTiJXgNGepemTeJa30iFs1Ycyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Pc1cmMxD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DEC606A329;
	Thu, 10 Dec 2026 22:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Pc1cmMxD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D65711F00A13;
	Thu, 10 Dec 2026 22:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942375;
	bh=U9v6foyZJ0TxmPgq0eSRgRSGzaBZ8swETJKqIXnpQU0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Pc1cmMxDGLIRMhMd4HOgUatsR2tr2Qqp/w4aTAybILsB3ZrGBq5Q+zn/zcWRhhdWZ
	 SyXHx2fZfI0NOhWzcOHfSIiz74s49KCvlWkB07HoI8wyBcqDBbNIwGMQBsKLf+854i
	 wvIxDpm+wF/g1G+Z/912by65SAgoMM2XrQklO06Y=
Date: Thu, 10 Dec 2026 14:39:34 -0800
To: mm-commits@vger.kernel.org,wangkefeng.wang@huawei.com,
	stable@vger.kernel.org,osalvador@suse.de,osalvador@kernel.org,
	muchun.song@linux.dev,lance.yang@linux.dev,fvdl@google.com,david@kernel.org,
	azpijr@gmail.com,akpm@linux-foundation.org,zhengqi.arch@bytedance.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <990efc61c4c3b2a4186cd578a56c6a74348fcdb1.1794907279.git.zhengqi.arch@bytedance.com>
References: <990efc61c4c3b2a4186cd578a56c6a74348fcdb1.1794907279.git.zhengqi.arch@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb-fix-gfp-mask-propagation-to-cma.patch removed from -mm tree
Message-Id: <20261210223934.D65711F00A13@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: hugetlb: fix GFP mask propagation to CMA
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-fix-gfp-mask-propagation-to-cma.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Qi Zheng <zhengqi.arch@bytedance.com>
Subject: mm: hugetlb: fix GFP mask propagation to CMA
Date: Tue, 17 Nov 2026 17:33:59 +0800

cma_alloc_frozen_compound() uses GFP_KERNEL, allowing direct reclaim
during the first MPOL_PREFERRED_MANY allocation attempt even though
the caller clears __GFP_DIRECT_RECLAIM.

Pass the caller's GFP mask through the helper so CMA respects its
reclaim constraints when trying the preferred nodes.

Link: https://patch.msgid.link/990efc61c4c3b2a4186cd578a56c6a74348fcdb1.1794907279.git.zhengqi.arch@bytedance.com
Fixes: 9bda131c6093 ("mm: cma: add cma_alloc_frozen{_compound}()")
Signed-off-by: Qi Zheng <zhengqi.arch@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
  Link: https://lore.kernel.org/20261119004339.98c7e39ba863695691c7b921@linux-foundation.org
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Frank van der Linden <fvdl@google.com>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>
Cc: <stable@vger.kernel.org>

 include/linux/cma.h |    2 +-
 mm/cma.c            |   10 ++++++++--
 mm/hugetlb_cma.c    |    4 ++--
 3 files changed, 11 insertions(+), 5 deletions(-)

--- a/include/linux/cma.h~mm-hugetlb-fix-gfp-mask-propagation-to-cma
+++ a/include/linux/cma.h
@@ -56,7 +56,7 @@ extern bool cma_release(struct cma *cma,
 
 struct page *cma_alloc_frozen(struct cma *cma, unsigned long count,
 		unsigned int align, bool no_warn);
-struct page *cma_alloc_frozen_compound(struct cma *cma, unsigned int order);
+struct page *cma_alloc_frozen_compound(struct cma *cma, unsigned int order, gfp_t gfp);
 bool cma_release_frozen(struct cma *cma, const struct page *pages,
 		unsigned long count);
 
--- a/mm/cma.c~mm-hugetlb-fix-gfp-mask-propagation-to-cma
+++ a/mm/cma.c
@@ -837,9 +837,15 @@ struct page *cma_alloc_frozen(struct cma
 	return __cma_alloc_frozen(cma, count, align, gfp);
 }
 
-struct page *cma_alloc_frozen_compound(struct cma *cma, unsigned int order)
+struct page *cma_alloc_frozen_compound(struct cma *cma, unsigned int order, gfp_t gfp)
 {
-	gfp_t gfp = GFP_KERNEL | __GFP_COMP | __GFP_NOWARN;
+	/*
+	 * The only caller of cma_alloc_frozen_compound() is hugetlb, and
+	 * hugetlb constructs its gfp mask via htlb_alloc_mask(), which already
+	 * sets __GFP_COMP. Check here for usecases bypassing htlb_alloc_mask().
+	 */
+	if (WARN_ON_ONCE(!(gfp & __GFP_COMP)))
+		return NULL;
 
 	return __cma_alloc_frozen(cma, 1 << order, order, gfp);
 }
--- a/mm/hugetlb_cma.c~mm-hugetlb-fix-gfp-mask-propagation-to-cma
+++ a/mm/hugetlb_cma.c
@@ -69,14 +69,14 @@ retry_cpuset:
 	}
 
 	if (hugetlb_cma[nid] && node_isset(nid, *nmask))
-		page = cma_alloc_frozen_compound(hugetlb_cma[nid], order);
+		page = cma_alloc_frozen_compound(hugetlb_cma[nid], order, gfp_mask);
 
 	if (!page && !(gfp_mask & __GFP_THISNODE)) {
 		for_each_node_mask(node, *nmask) {
 			if (node == nid || !hugetlb_cma[node])
 				continue;
 
-			page = cma_alloc_frozen_compound(hugetlb_cma[node], order);
+			page = cma_alloc_frozen_compound(hugetlb_cma[node], order, gfp_mask);
 			if (page)
 				break;
 		}
_

Patches currently in -mm which might be from zhengqi.arch@bytedance.com are


