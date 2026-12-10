Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942428;
	b=hcXMIervwY28sjLuoqLk2OEGXvtIowjFlCM1nsVtxRnIVFfq2D67wMz4B6FkNT3q0wYe
	 g/za/Mq/6r6ShU6Wwm0sn2CDhHw+OnsBoBULPZhtgAhoztwCf8PCD4Gw90x/FKOms9hrd
	 qJrnf2bw2i+m3q6hF1nUVBWzSjup8/667B50imWuOkeQsol+mfjMmkZjO6FjfgLYywL+V
	 q6sftlZyABXfQRl4vrGdNDm4FZGRVdq+RIZ5jIJbgONva/OpgEXPWWw2OWBJrOSN1xj3I
	 edslc+f4srYEr47mOxdFufjOVS4s1YHUqczM5mLo0JAhoADiXH9Ko+F6h0HxZqJgz4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942428;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ux4YAM+MVC3mK1aho6WjOoQecW1XWHn2FxWX1LVIT9s=;
	b=PSYVieHKcbWWiEQ9e2NVrJImnNbTDtSlmLjaswHeREc1ge702UrosHwq6seyc9MJCCyh
	 F4dOcWmXMZPK6FjRsKQpfwCi7pZJR9Hk7ouw+AY4XmvEuik3QaAM9w3jEfc1IsCNzJwkw
	 ycJcye2V6iYi7cbdxHZCD7tjUa8sOJvdI66HuV2qGVtja/XHtQMkicj7Fxd0WsXA+TBSf
	 rfxdVrH5+VmUKczqW9S5jvjKOmca+KX+C305Ax2ZZJHrGyDnGxhciQNx2q2140IFL4rgK
	 q7Trbmtd3bBy3xxStAwE9S3lVEeISBgCkrLdqX56BIeqg8eDhhditpypgnR2xWA28Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=T7EkAJZe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D633C606A329
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=T7EkAJZe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A257F1F0092B;
	Thu, 10 Dec 2026 22:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942428;
	bh=ux4YAM+MVC3mK1aho6WjOoQecW1XWHn2FxWX1LVIT9s=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=T7EkAJZeXfeG3Uwqngjz+E0iKFbG3smLfBGfkRCeGBsLOhPprnkvG+M+z/aHWojSw
	 Ub2eiuWg+aKjKUovJfPFgWpYGmI4rpGNXmdQSIjUVP0poi8KwFdlEdy+RXfcLDiifC
	 beC40FfXtGu9zf1/EfGI+23KtGkQRxPVK26ZER7Q=
Date: Thu, 10 Dec 2026 14:40:28 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	rppt@kernel.org,qi.zheng@linux.dev,osalvador@suse.de,osalvador@kernel.org,
	mhocko@suse.com,ljs@kernel.org,lizhe.67@bytedance.com,liam@infradead.org,
	lance.yang@linux.dev,jthoughton@google.com,david@kernel.org,
	balbirs@nvidia.com,apopple@nvidia.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261120100856.16929-11-songmuchun@bytedance.com>
References: <20261120100856.16929-11-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-cma-localize-init_cma_pageblock-to-cmac.patch removed from -mm tree
Message-Id: <20261210224028.A257F1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/cma: localize init_cma_pageblock() to cma.c
has been removed from the -mm tree.  Its filename was
     mm-cma-localize-init_cma_pageblock-to-cmac.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/cma: localize init_cma_pageblock() to cma.c
Date: Fri, 20 Nov 2026 18:08:55 +0800

Move init_cma_pageblock() from mm_init.c into cma.c so it lives
alongside the CMA code that uses it.

No functional change intended.

Link: https://patch.msgid.link/20261120100856.16929-11-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Li Zhe <lizhe.67@bytedance.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: James Houghton <jthoughton@google.com>
Cc: Lance Yang <lance.yang@linux.dev>

 mm/cma.c     |    8 ++++++++
 mm/mm_init.c |    9 ---------
 mm/mm_init.h |    8 --------
 3 files changed, 8 insertions(+), 17 deletions(-)

--- a/mm/cma.c~mm-cma-localize-init_cma_pageblock-to-cmac
+++ a/mm/cma.c
@@ -31,6 +31,7 @@
 #include <linux/kmemleak.h>
 #include <linux/hugetlb.h>
 #include <trace/events/cma.h>
+#include <linux/page-isolation.h>
 
 #include "internal.h"
 #include "cma.h"
@@ -149,6 +150,13 @@ bool cma_validate_zones(struct cma *cma)
 	return true;
 }
 
+static void __init init_cma_pageblock(struct page *page)
+{
+	init_pageblock_migratetype(page, MIGRATE_CMA, false);
+	adjust_managed_page_count(page, pageblock_nr_pages);
+	page_zone(page)->cma_pages += pageblock_nr_pages;
+}
+
 static void __init cma_activate_area(struct cma *cma)
 {
 	unsigned long pfn, end_pfn, early_pfn[CMA_MAX_RANGES];
--- a/mm/mm_init.c~mm-cma-localize-init_cma_pageblock-to-cmac
+++ a/mm/mm_init.c
@@ -2202,15 +2202,6 @@ void __init init_cma_reserved_pageblock(
 	adjust_managed_page_count(page, pageblock_nr_pages);
 	page_zone(page)->cma_pages += pageblock_nr_pages;
 }
-/*
- * Similar to above, but only set the migrate type and stats.
- */
-void __init init_cma_pageblock(struct page *page)
-{
-	init_pageblock_migratetype(page, MIGRATE_CMA, false);
-	adjust_managed_page_count(page, pageblock_nr_pages);
-	page_zone(page)->cma_pages += pageblock_nr_pages;
-}
 #endif
 
 /*
--- a/mm/mm_init.h~mm-cma-localize-init_cma_pageblock-to-cmac
+++ a/mm/mm_init.h
@@ -40,14 +40,6 @@ struct zone *pfn_to_zone(unsigned long p
 void init_cma_reserved_pageblock(struct page *page);
 #endif
 
-#ifdef CONFIG_CMA
-void init_cma_pageblock(struct page *page);
-#else
-static inline void init_cma_pageblock(struct page *page)
-{
-}
-#endif
-
 /* Memory initialisation debug and verification */
 #ifdef CONFIG_DEFERRED_STRUCT_PAGE_INIT
 DECLARE_STATIC_KEY_TRUE(deferred_pages);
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

