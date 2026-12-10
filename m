Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942373;
	b=NUc9dXzeXXRYkLlitz4YdBzKcxgvM3pEF6uCYs4kvAkQprYSHGXUphMxjWMGMY3tZf/Y
	 rc8Oqw23FI4PUNb8ZpCstZpPp2Cr8sUX6z7fnYkZQvycGQOLLozD8NmElmc+3Z6woRzRF
	 YjrPP/8nubPElZY9jV609vm5JKfws/+IwiYNr3oTPEA5/50cInp9CN3hrc/odpGeXbqRW
	 i24yf5F8krOwfqhzHczSPQYadWyjjZKNenmOY2Qb5vmXJVK86P6BNoi7pa5wiw008aaE2
	 W9/7hE5qiWlvx1UHH+wi0IuN+Es3LLmI63XQa+fLmun5mJXTSrcBY0pgE0kFUwCv6jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942373;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=+P0LyN28FKWN5z+vkuuKBygGHTCJu+xx2od3eqyZokU=;
	b=mu6pZzyWOQTyjFVfLhaFO+jaZOYjB/l2wOb5b8ZGf0SGUsLPRTPdSJF3oLlz9W/QjYth
	 xr7TXvxtLFHRnUDQtc8KDevOviuatcYJrEzjJI/ZeQJ0BLI/lYh4qabVtGiqZZGSPoroM
	 cjjoiKFYJouCqL4Al12LZ8WNpgpDAx9s0lOOos2KLKzpfvZyFIMc4riQZ0qt4Eha+pnj+
	 8C3anTyUMAhfJxvSXZK1sN+B7+FMnb0rdS1oiNipbG+DcQeQrWi0mzFNOpGNQ/sdJXjDA
	 VUZniA+76qUHeS+lEXdwnYUM8xhxMrgq0x8uKF7FAQVQ60R7vAvtQDUTUa0QlwgMHbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XM89fIyG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB207606A338;
	Thu, 10 Dec 2026 22:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XM89fIyG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFA1B1F0092B;
	Thu, 10 Dec 2026 22:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942373;
	bh=+P0LyN28FKWN5z+vkuuKBygGHTCJu+xx2od3eqyZokU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=XM89fIyGarY95WE2qnEmn5PuxftDuLdUFRvJnix9KwNjuwa032NEKxngZy4YEHN0Q
	 DY8TxdG+F4WtMFug2t4SJ2y86U7NGb2IcVq0A11SuWX5BX0Mymz571EHFQsn77qaFM
	 uRRi46g27p2iOK2uHcJg+orS3GMT1IaQSmdm5Fhs=
Date: Thu, 10 Dec 2026 14:39:33 -0800
To: mm-commits@vger.kernel.org,wangkefeng.wang@huawei.com,
	stable@vger.kernel.org,osalvador@suse.de,osalvador@kernel.org,
	muchun.song@linux.dev,lance.yang@linux.dev,fvdl@google.com,david@kernel.org,
	azpijr@gmail.com,akpm@linux-foundation.org,zhengqi.arch@bytedance.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <295af6601ce79f2c2b3dc4352a3279f0e6ac513e.1794907279.git.zhengqi.arch@bytedance.com>
References: <295af6601ce79f2c2b3dc4352a3279f0e6ac513e.1794907279.git.zhengqi.arch@bytedance.com>
Subject: [merged mm-stable] mm-gup-allow-long-term-pins-of-cma-allocated-hugetlb-folios.patch removed from -mm tree
Message-Id: <20261210223933.AFA1B1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: gup: allow long-term pins of CMA-allocated HugeTLB folios
has been removed from the -mm tree.  Its filename was
     mm-gup-allow-long-term-pins-of-cma-allocated-hugetlb-folios.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Qi Zheng <zhengqi.arch@bytedance.com>
Subject: mm: gup: allow long-term pins of CMA-allocated HugeTLB folios
Date: Tue, 17 Nov 2026 17:33:58 +0800

Long-term pinning rejects HugeTLB folios explicitly allocated from CMA,
causing unnecessary migration or pinning failures.  These folios already
own their CMA memory and do not need to be migrated out for future CMA
allocations.

Add cma_folio_is_longterm_pinnable() to recognize these allocations
through HPG_cma.  Allow them to be pinned even in ZONE_MOVABLE, since
memory blocks overlapping boot-time CMA areas cannot be offlined. 
Ordinary movable allocations that borrow CMA memory remain unpinnable.

One use case is VMs backed by hugetlb_cma whose users want VFIO device
passthrough. VFIO needs long-term pins of guest memory; currently those
pins can fail or unnecessarily migrate the HugeTLB folios out of CMA.

Link: https://patch.msgid.link/295af6601ce79f2c2b3dc4352a3279f0e6ac513e.1794907279.git.zhengqi.arch@bytedance.com
Fixes: cf11e85fc08c ("mm: hugetlb: optionally allocate gigantic hugepages using cma")
Signed-off-by: Qi Zheng <zhengqi.arch@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Muchun Song <muchun.song@linux.dev>
Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Muchun Song <muchun.song@linux.dev>
Reviewed-by: Oscar Salvador <osalvador@suse.de>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Frank van der Linden <fvdl@google.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
  Link: https://lore.kernel.org/20261119004339.98c7e39ba863695691c7b921@linux-foundation.org
Cc: Lance Yang <lance.yang@linux.dev>
Cc: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>
Cc: <stable@vger.kernel.org>

 include/linux/cma.h |    3 +++
 include/linux/mm.h  |    9 ++++++---
 mm/cma.c            |   11 +++++++++++
 3 files changed, 20 insertions(+), 3 deletions(-)

--- a/include/linux/cma.h~mm-gup-allow-long-term-pins-of-cma-allocated-hugetlb-folios
+++ a/include/linux/cma.h
@@ -21,6 +21,9 @@
 #define CMA_MIN_ALIGNMENT_BYTES (PAGE_SIZE * CMA_MIN_ALIGNMENT_PAGES)
 
 struct cma;
+struct folio;
+
+bool cma_folio_is_longterm_pinnable(struct folio *folio);
 
 extern unsigned long totalcma_pages;
 extern phys_addr_t cma_get_base(const struct cma *cma);
--- a/include/linux/mm.h~mm-gup-allow-long-term-pins-of-cma-allocated-hugetlb-folios
+++ a/include/linux/mm.h
@@ -38,6 +38,7 @@
 #include <linux/bitops.h>
 #include <linux/iommu-debug-pagealloc.h>
 #include <linux/kcsan-checks.h>
+#include <linux/cma.h>
 
 struct mempolicy;
 struct anon_vma;
@@ -3045,15 +3046,18 @@ static inline bool is_zero_folio(const s
 	return is_zero_page(&folio->page);
 }
 
-/* MIGRATE_CMA and ZONE_MOVABLE do not allow pin folios */
 #ifdef CONFIG_MIGRATION
+/*
+ * MIGRATE_CMA and ZONE_MOVABLE folios cannot normally be long-term pinned.
+ * CMA may allow pinning folios explicitly allocated from its areas.
+ */
 static inline bool folio_is_longterm_pinnable(struct folio *folio)
 {
 #ifdef CONFIG_CMA
 	int mt = folio_migratetype(folio);
 
 	if (mt == MIGRATE_CMA || mt == MIGRATE_ISOLATE)
-		return false;
+		return cma_folio_is_longterm_pinnable(folio);
 #endif
 	/* The zero page can be "pinned" but gets special handling. */
 	if (is_zero_folio(folio))
@@ -3072,7 +3076,6 @@ static inline bool folio_is_longterm_pin
 
 	/* Otherwise, non-movable zone folios can be pinned. */
 	return !folio_is_zone_movable(folio);
-
 }
 #else
 static inline bool folio_is_longterm_pinnable(struct folio *folio)
--- a/mm/cma.c~mm-gup-allow-long-term-pins-of-cma-allocated-hugetlb-folios
+++ a/mm/cma.c
@@ -29,6 +29,7 @@
 #include <linux/highmem.h>
 #include <linux/io.h>
 #include <linux/kmemleak.h>
+#include <linux/hugetlb.h>
 #include <trace/events/cma.h>
 
 #include "internal.h"
@@ -38,6 +39,16 @@
 struct cma cma_areas[MAX_CMA_AREAS];
 unsigned int cma_area_count;
 
+bool cma_folio_is_longterm_pinnable(struct folio *folio)
+{
+	/*
+	 * Explicitly allocated CMA folios own their CMA memory and can be
+	 * pinned even in ZONE_MOVABLE, as CMA memory cannot be offlined.
+	 * For now, only HugeTLB tracks these allocations with a folio flag.
+	 */
+	return folio_test_hugetlb(folio) && folio_test_hugetlb_cma(folio);
+}
+
 phys_addr_t cma_get_base(const struct cma *cma)
 {
 	WARN_ON_ONCE(cma->nranges != 1);
_

Patches currently in -mm which might be from zhengqi.arch@bytedance.com are


