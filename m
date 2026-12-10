Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942426;
	b=PEzX8mw/aPDw7amQqhKswrmSv3/keg8FkwMP8AThQM/9WXL5A1WAZouF+iumBBDHbnDo
	 M6u7xJqu15b8g4S2pLuue1KHv2X6rtiMM0ZTsJv0famacgnWcpdhQn3GgCumaAmjMfhs8
	 HzqMaHxiHzoBarkGAhTpIxfn9GwmnMRjmoeBEMx32al8JXhOwbdiMmtGtM03ZPOs9yipX
	 u+7Xrzg+ml9tq34t+W29lCw06X1xJkzxOMZz4HpZLSdc1ag9jNtXFjHF8XhySsApNqp43
	 faTU9go8VTcZ5+5x++33IL/2Rjky/lfy9TO3xy9UpUn89zUfv/Jmqg4G0QUtO5dO7OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942426;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=yszf8eAwkjQF5lCtaKsnjLEocI3HVQC3D/WDzEsGk5A=;
	b=Pp7YrfpdsRvD3Vd38utUhWEdG04fb4TAOkLaDvf1u/CxdaTQpGhDfz7RbaEOSzuEtKog
	 LlRt4KIgGgysz9L5nJVUbAJ+2snieNpyBZpwH5zbqAmyuBhOq4RAqcrQgrhdkl4befQNs
	 8JsfoMCTY8537Erg+99PFwfoMlo3bJqOfHcW0zM+JhNPQxjfKnNeuZ8knNh+FeMcxf425
	 E2A858VfK0xf21g8T5wwy4sJcwqc/vqdAd5MquKqBphPp0Ba6YmWc0Bn7B84B9eTztoIV
	 4aRoiqG8+fNUgmsU82NFH/UXgfxRqe5Oxo/I0jS1slpqTa8f2uw+YiWcfOgwx7q42/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CaiOchMJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D46F606A32E
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CaiOchMJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A8AD1F0092B;
	Thu, 10 Dec 2026 22:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942426;
	bh=yszf8eAwkjQF5lCtaKsnjLEocI3HVQC3D/WDzEsGk5A=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=CaiOchMJSwzE+Gr3ZhZMaToD1QN2/QaME+IuOGF0R2O9/KHKQi0/BjsaHTBHkE6sy
	 K8rgTSX0Wg5npVxTzGwhBlOQC+xhDaR+JPxe/J1wUg6UIuDpcHr+fz1Wmp4R4sutWc
	 ij1fKyhwQqT9Dpc4ZWn6JzGcQQMKRkjtsptJfT0I=
Date: Thu, 10 Dec 2026 14:40:25 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	rppt@kernel.org,qi.zheng@linux.dev,osalvador@suse.de,osalvador@kernel.org,
	mhocko@suse.com,ljs@kernel.org,lizhe.67@bytedance.com,liam@infradead.org,
	lance.yang@linux.dev,jthoughton@google.com,david@kernel.org,
	balbirs@nvidia.com,apopple@nvidia.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261120100856.16929-9-songmuchun@bytedance.com>
References: <20261120100856.16929-9-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-mm_init-make-__init_single_page-static.patch removed from -mm tree
Message-Id: <20261210224026.4A8AD1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mm_init: make __init_single_page() static
has been removed from the -mm tree.  Its filename was
     mm-mm_init-make-__init_single_page-static.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/mm_init: make __init_single_page() static
Date: Fri, 20 Nov 2026 18:08:53 +0800

__init_single_page() is only used within mm/mm_init.c, so make it
static.

Link: https://patch.msgid.link/20261120100856.16929-9-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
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

 mm/mm_init.c |    2 +-
 mm/mm_init.h |    2 --
 2 files changed, 1 insertion(+), 3 deletions(-)

--- a/mm/mm_init.c~mm-mm_init-make-__init_single_page-static
+++ a/mm/mm_init.c
@@ -617,7 +617,7 @@ void memmap_init_page(struct page *page,
 #endif
 }
 
-void __meminit __init_single_page(struct page *page, unsigned long pfn,
+static __meminit void __init_single_page(struct page *page, unsigned long pfn,
 		unsigned long zone, int nid)
 {
 	memmap_init_page(page, zone, nid);
--- a/mm/mm_init.h~mm-mm_init-make-__init_single_page-static
+++ a/mm/mm_init.h
@@ -110,8 +110,6 @@ bool memblock_has_mirror(void);
 void memblock_free_all(void);
 
 void memmap_init_page(struct page *page, enum zone_type zone, int nid);
-void __meminit __init_single_page(struct page *page, unsigned long pfn,
-				unsigned long zone, int nid);
 void __meminit memmap_init_compound_page(struct page *head, unsigned long pfn,
 		const struct zone *zone, unsigned int order);
 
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

