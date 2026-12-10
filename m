Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942472;
	b=vHYxxhRnoyCH4KyJfk4JJwISo1LXMZy5Cw7w8oAlWLiO+ct1ZZyeJ1/scHUsMVfmmkwD
	 KUXP0hyVAgSCw0aBZJnG6QBV0tbLQatzN5Rf9wIIIUr4TgGY2zmvCNulwH4eut8OoBXuF
	 D7a5lqBJstAUCmUuyeH9DgQWMm+EnpuNGnZ/g9axEzs7YMYxg1zeeaWijEJtj8t6iTNZu
	 jIQaJbG5qoLCIT5kwTpWgZbf/ZrmuXESWF6NSCMUw2V5Nb9vkVUgaX5YeagWK0WBtq53K
	 vGtHrIocoPxpNdVNWh88BFGv+AXasIOMoaRplJ3JtJkJsEdHf30eAaOMaE5+aP7iEyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942472;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=dXMUFmvwC26vEfWS1TM4DieY4x1wDqYJiWRCy0ljxjM=;
	b=0JUS+iFoz3VeUxciimM+ki170sPtDmSFdjEMHAOlCMWHclG9kI5Alt8JJZQqm3uzrDVG
	 S9aZ1e5fgTUayBvVts1Sf45BEqbQbd2Qys+p8Il+GvsyCSA5hMQ2SmP3MCdIIJlHHD6Kq
	 yxsvwuFBKaihEZhO62JoNQX4PK+U+sfS6muKU7KW6ujYrs46YqK7jMgH5MKizWDI9i2yo
	 YchFajdZVlE/1AQ3QC2TrHc5BLHKqnRWuKPNd4E0Osda0+CBLhhAgBvcHgUF9nc5wkfyJ
	 XceQ7VpbFMlMnjEJIBmChD5wgS2efvt5y4xgUJ0tuemr+J5+UH23YJd+0uSI/zTig4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KRJinZn6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B12606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KRJinZn6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 207FC1F0092B;
	Thu, 10 Dec 2026 22:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942472;
	bh=dXMUFmvwC26vEfWS1TM4DieY4x1wDqYJiWRCy0ljxjM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=KRJinZn6LgM+vLUeJKqEqmxjbyfWRorPvLhFII+mffLlvmRFUb4YCSmFFe0kcQn1T
	 RHSIc0Ap88Wt2XUex7CxZJJBz32qjuY9nYOf+n7Uu9jrTtgBFV1Z/y1LEAA1xzFIfx
	 c8phvK6iSE7h6lietfo9UMwBvda/g8KiB38BTlwE=
Date: Thu, 10 Dec 2026 14:41:11 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	surenb@google.com,smostafa@google.com,skhan@linuxfoundation.org,
	rppt@kernel.org,rdunlap@infradead.org,praan@google.com,mhocko@suse.com,
	liam@infradead.org,ketan.kishore@oss.qualcomm.com,joerg.roedel@amd.com,
	hannes@cmpxchg.org,glider@google.com,elver@google.com,ekffu200098@gmail.com,
	dvyukov@google.com,david@kernel.org,corbet@lwn.net,chris@chrisdown.name,
	brendan.jackman@linux.dev,baolu.lu@linux.intel.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261119065812.89959-5-songmuchun@bytedance.com>
References: <20261119065812.89959-5-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-page_ext-use-common-allocation-and-initialization-entry-points.patch removed from -mm tree
Message-Id: <20261210224112.207FC1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/page_ext: use common allocation and initialization entry points
has been removed from the -mm tree.  Its filename was
     mm-page_ext-use-common-allocation-and-initialization-entry-points.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/page_ext: use common allocation and initialization entry points
Date: Thu, 19 Nov 2026 14:58:09 +0800

FLATMEM uses separate page_ext_init_flatmem() and
page_ext_init_flatmem_late() entry points, while SPARSEMEM performs its
work through page_ext_init().  This exposes the memory model in the
generic boot sequence and obscures the allocation and client
initialization phases.

Rename the early entry point to page_ext_alloc() and use
page_ext_init() for client callbacks in both memory models.  SPARSEMEM
keeps its existing late allocation behavior for now; its
page_ext_alloc() remains an empty configuration stub.

This also moves FLATMEM client callbacks from immediately after
kmem_cache_init() to after vmalloc_init().  The callbacks still run
after the buddy and slab allocators are available, as required by
page_owner.

Link: https://patch.msgid.link/20261119065812.89959-5-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Cc: Alexander Potapenko <glider@google.com>
Cc: Marco Elver <elver@google.com>
Cc: Dmitry Vyukov <dvyukov@google.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Brendan Jackman <brendan.jackman@linux.dev>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Joerg Roedel <joerg.roedel@amd.com>
Cc: Lu Baolu <baolu.lu@linux.intel.com>
Cc: Pranjal Shrivastava <praan@google.com>
Cc: Ketan <ketan.kishore@oss.qualcomm.com>
Cc: Mostafa Saleh <smostafa@google.com>
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>

 include/linux/page_ext.h |   20 +++++---------------
 mm/mm_init.c             |    7 +------
 mm/page_ext.c            |    5 ++---
 3 files changed, 8 insertions(+), 24 deletions(-)

--- a/include/linux/page_ext.h~mm-page_ext-use-common-allocation-and-initialization-entry-points
+++ a/include/linux/page_ext.h
@@ -62,13 +62,10 @@ static inline bool early_page_ext_enable
 }
 
 #ifdef CONFIG_SPARSEMEM
-static inline void page_ext_init_flatmem(void)
-{
-}
-extern void page_ext_init(void);
-static inline void page_ext_init_flatmem_late(void)
+static inline void page_ext_alloc(void)
 {
 }
+void page_ext_init(void);
 
 static inline bool page_ext_iter_next_fast_possible(unsigned long next_pfn)
 {
@@ -79,11 +76,8 @@ static inline bool page_ext_iter_next_fa
 	return next_pfn % PAGES_PER_SECTION;
 }
 #else
-extern void page_ext_init_flatmem(void);
-extern void page_ext_init_flatmem_late(void);
-static inline void page_ext_init(void)
-{
-}
+void page_ext_alloc(void);
+void page_ext_init(void);
 
 static inline bool page_ext_iter_next_fast_possible(unsigned long next_pfn)
 {
@@ -205,11 +199,7 @@ static inline void page_ext_init(void)
 {
 }
 
-static inline void page_ext_init_flatmem_late(void)
-{
-}
-
-static inline void page_ext_init_flatmem(void)
+static inline void page_ext_alloc(void)
 {
 }
 
--- a/mm/mm_init.c~mm-page_ext-use-common-allocation-and-initialization-entry-points
+++ a/mm/mm_init.c
@@ -2648,7 +2648,7 @@ void __init mm_core_init(void)
 	 * page_ext requires contiguous pages,
 	 * bigger than MAX_PAGE_ORDER unless SPARSEMEM.
 	 */
-	page_ext_init_flatmem();
+	page_ext_alloc();
 	mem_debugging_and_hardening_init();
 	kfence_alloc_pool_and_metadata();
 	report_meminit();
@@ -2664,11 +2664,6 @@ void __init mm_core_init(void)
 	memblock_free_all();
 	mem_init();
 	kmem_cache_init();
-	/*
-	 * page_owner must be initialized after buddy is ready, and also after
-	 * slab is ready so that stack_depot_init() works properly
-	 */
-	page_ext_init_flatmem_late();
 	kmemleak_init();
 	ptlock_cache_init();
 	pgtable_cache_init();
--- a/mm/page_ext.c~mm-page_ext-use-common-allocation-and-initialization-entry-points
+++ a/mm/page_ext.c
@@ -185,7 +185,7 @@ static inline struct page_ext *get_entry
 }
 
 #ifndef CONFIG_SPARSEMEM
-void __init page_ext_init_flatmem_late(void)
+void __init page_ext_init(void)
 {
 	invoke_init_callbacks();
 }
@@ -243,9 +243,8 @@ static int __init alloc_node_page_ext(in
 	return 0;
 }
 
-void __init page_ext_init_flatmem(void)
+void __init page_ext_alloc(void)
 {
-
 	int nid, fail;
 
 	if (!invoke_need_callbacks())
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

