Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381604;
	b=bimCCJfhHEe2zVEkR+nJxAdnVtGZ9ihsi0ae10QLj+HofXbmEAEj/gtymIWzuDUOLZKA
	 NovcjGHcukIXqyjwk8wpSCGSJeVob2+yvInmMO/ZLexz8Vyiekd9g84swNprIGPkB6cOz
	 whTMbUuXWhDrrSS4h+D9O7ABSKlD9QIuuRtz2/OIUP5Aw/OW6GRVacY/PwModxGClZaWH
	 4tbU79pzRzcdlZSj29vHW51wKVfbThGqpHVbL/gd4KVqUXXJuxsG86dU4UDC4mJri68vf
	 CVAOWtlkGCR+6FfzGdJPn47LyJjLiK4keFMxEhsFNAohtAruZzwg94HXB0r46rlDCNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381604;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=tBDUMOMEAjJUpfbJ2wTLbQCyfZzhdEYPqmYo8IJ+KII=;
	b=nf/YQjuG/xbcpYZ72CiNzIh6Wbmq9JUaAnIoATDqwJkHi10hsD93Mx58Cc6W4UUedDeA
	 FpX3M87iA/FhB7BhfoEWA75ggdGL9iAfEC8SgHaJIkhwcfHCQHStOPM7s1QbZ2knCafZf
	 FFfcchcWVH6NcFwfw4WantbUdesYdLlO4yw7r22/QZuOw9LjA12rcaBrbj7WIxsL1f6S+
	 zdgGq8n2PUI/8MngBvJtDkut664A/VpoYX4yS8st6JoNysWhU3/PjOprlXlhvRtnlwn5q
	 PIOvuucukheulkhzuoLn6EE+mkRYg3oxsBTkTWo4Df0OEQcasZOHHW7w+j6BBmMrhiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=I2TzLhRk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21C8606A324
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=I2TzLhRk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF321F00936;
	Wed, 16 Dec 2026 00:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381603;
	bh=tBDUMOMEAjJUpfbJ2wTLbQCyfZzhdEYPqmYo8IJ+KII=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=I2TzLhRktqspLuu1hW9xX5ytsOCh676ZbJE4ew9Ojpq4oPXmmn1Z6OWwJcnrIUWUV
	 EzPM3kQWI7fpf3G/0J8P6btAIcotGOf2Go73p03m+IgpKbUz2ZeBE1s45Va+iRntoe
	 nizxfAQHihNaVH7dQ0UzLogvjo5H10LnAIkJne7A=
Date: Tue, 15 Dec 2026 16:40:03 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211094320.1731184-7-songmuchun@bytedance.com>
References: <20261211094320.1731184-7-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static.patch removed from -mm tree
Message-Id: <20261216004003.ACF321F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vmemmap-optimization: make vmemmap_shared_tail_page() static
has been removed from the -mm tree.  Its filename was
     mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/vmemmap-optimization: make vmemmap_shared_tail_page() static
Date: Fri, 11 Dec 2026 17:43:19 +0800

vmemmap_shared_tail_page() is only used within vmemmap-optimization.c. 
Make the helper local and remove the unused header declaration.

Link: https://patch.msgid.link/20261211094320.1731184-7-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Lance Yang <lance.yang@linux.dev>

 include/linux/vmemmap-optimization.h |    6 ------
 mm/vmemmap-optimization.c            |    2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

--- a/include/linux/vmemmap-optimization.h~mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static
+++ a/include/linux/vmemmap-optimization.h
@@ -83,7 +83,6 @@ int vmemmap_optimize_folio(const struct
 			   struct list_head *vmemmap_pages, unsigned long flags);
 int vmemmap_restore_folio(const struct folio *folio, unsigned long flags);
 void vmemmap_free_page_list(struct list_head *list);
-struct page *vmemmap_shared_tail_page(unsigned int order, struct zone *zone);
 int vmemmap_optimizable_pte_populate(pte_t *pte, unsigned long addr, int node);
 void section_vmemmap_optimization_disable(unsigned long start, unsigned long end);
 #else
@@ -126,11 +125,6 @@ static inline void vmemmap_remap_write_u
 {
 }
 
-static inline struct page *vmemmap_shared_tail_page(unsigned int order,
-						    struct zone *zone)
-{
-	return NULL;
-}
 #endif /* CONFIG_VMEMMAP_OPTIMIZATION */
 
 DEFINE_LOCK_GUARD_0(vmemmap_remap,
--- a/mm/vmemmap-optimization.c~mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static
+++ a/mm/vmemmap-optimization.c
@@ -74,7 +74,7 @@ static inline void SetPageVmemmapOptimiz
 	set_bit(PG_vmemmap_optimized, &page->flags.f);
 }
 
-struct page __ref *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
+static __ref struct page *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
 {
 	const unsigned int idx = order - VMEMMAP_OPTIMIZATION_MIN_ORDER;
 	struct page *page, **pages;
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch
documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch
documentation-mm-generalize-vmemmap-optimization-documentation.patch

