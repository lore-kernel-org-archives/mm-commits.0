Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942471;
	b=hjXzxgeCo/mvb3whaiJ5M6aejZw6V4CBMDX57XD5A+IjG2TlHo6LFKFGX8WYc1J/G056
	 yWNELKNV1xhubQr/DiZ8xHomMzsGyD6n67ujU/ERF+Xkl5Djy/tGFL4ioAQ03p8g9W47t
	 LaPBGtNvBWiEJsGqvwDS7q3UM53/5tF5U57MDkbFt8bgl1Pyrjsg+g8++n+1ATb8dV+xn
	 pHlCafKds/jJFhEaeewrzDJ12UeSVnxXQp2p4c/FO5evpHUi1MXn6ukLunENnJFBjR5wj
	 qf0fAJBDtF1A/5C0fcAXaoyTlscxsnYstJRN0oRPr7J6aSIP6d142Kw19nsRKNiVioQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942471;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Bz+m0xQlQrVpr2V/x6+QMcbcyPTA/GZdjLrhie7QoL8=;
	b=Kw4XC39ENhCIqL/gndkN8NWGfjTavfeYv3cKMTJ9cL4vqWW6b11BXd33rc3mUPOr5JvI
	 iR7gb5EMquLQdVjf7kTxYSRJQutodejl6KSXlHH1wLQpWURUSsPv+R17sOoXI1p4lVSEn
	 T/HfNpILTgpl+MLhfiNWfsOqrOqa+9xuNNgJYyJjm+oAmWJcY6MaLNBmY13TZAiAxFBXW
	 FCOdWvc83b1Q0RGzOLu3BzMX6jqXB+229XCtB4eoRfo055j3fAy5ZFT7A+1fJyNh6iWz6
	 fRcRixIlN1m9WgX/NX4LB162fF39BBqagy1oTsDRLfFQhYVyDzu8+0OCwLH0rLMk5Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2okM9m8W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DBB606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2okM9m8W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E94771F0092B;
	Thu, 10 Dec 2026 22:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942471;
	bh=Bz+m0xQlQrVpr2V/x6+QMcbcyPTA/GZdjLrhie7QoL8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=2okM9m8Wouf7nsajeJdFV6YRRZGF16hQ3Umm4PLJMU0SBA6RegJA/s47l/eQn7fSK
	 sULz6UWt4gGQUbH3IXgf++u2YfWPYOjNPsDE3tTVM1ZLI3qJ1yB18B3wLZZfaPxcZK
	 kHDVQE+S41yu54TeDMA5n4zD7Qa3+gmYXPKQSXig=
Date: Thu, 10 Dec 2026 14:41:10 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	surenb@google.com,smostafa@google.com,skhan@linuxfoundation.org,
	rppt@kernel.org,rdunlap@infradead.org,praan@google.com,mhocko@suse.com,
	liam@infradead.org,ketan.kishore@oss.qualcomm.com,joerg.roedel@amd.com,
	hannes@cmpxchg.org,glider@google.com,elver@google.com,ekffu200098@gmail.com,
	dvyukov@google.com,david@kernel.org,corbet@lwn.net,chris@chrisdown.name,
	brendan.jackman@linux.dev,baolu.lu@linux.intel.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261119065812.89959-4-songmuchun@bytedance.com>
References: <20261119065812.89959-4-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-page_ext-always-use-vmalloc-for-section-page-extensions.patch removed from -mm tree
Message-Id: <20261210224110.E94771F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/page_ext: always use vmalloc for section page extensions
has been removed from the -mm tree.  Its filename was
     mm-page_ext-always-use-vmalloc-for-section-page-extensions.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/page_ext: always use vmalloc for section page extensions
Date: Thu, 19 Nov 2026 14:58:08 +0800

SPARSEMEM currently tries to allocate each section's page extensions
from the buddy allocator before falling back to vmalloc.  Boot-time
section allocation happens after vmalloc is available, and memory
hotplug allocations do not require physically contiguous backing.

Use vzalloc_node() directly and remove the buddy-specific allocation,
free, and kmemleak bookkeeping.  This leaves one runtime backing type
and lets a later change add memblock as the distinct boot-time path
to simplify the code.

Link: https://patch.msgid.link/20261119065812.89959-4-songmuchun@bytedance.com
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

 mm/page_ext.c |   21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

--- a/mm/page_ext.c~mm-page_ext-always-use-vmalloc-for-section-page-extensions
+++ a/mm/page_ext.c
@@ -290,15 +290,9 @@ static struct page_ext *lookup_page_ext(
 
 static void *__meminit alloc_page_ext(size_t size, int nid)
 {
-	gfp_t flags = GFP_KERNEL | __GFP_ZERO | __GFP_NOWARN;
-	void *addr = NULL;
-
-	addr = alloc_pages_exact_nid(nid, size, flags);
-	if (addr)
-		kmemleak_alloc(addr, size, 1, flags);
-	else
-		addr = vzalloc_node(size, nid);
+	void *addr;
 
+	addr = vzalloc_node(size, nid);
 	if (addr)
 		memmap_pages_add(DIV_ROUND_UP(size, PAGE_SIZE));
 
@@ -344,19 +338,10 @@ static int __meminit init_section_page_e
 static void free_page_ext(void *addr)
 {
 	size_t table_size;
-	struct page *page;
 
 	table_size = page_ext_size * PAGES_PER_SECTION;
 	memmap_pages_add(-1L * (DIV_ROUND_UP(table_size, PAGE_SIZE)));
-
-	if (is_vmalloc_addr(addr)) {
-		vfree(addr);
-	} else {
-		page = virt_to_page(addr);
-		BUG_ON(PageReserved(page));
-		kmemleak_free(addr);
-		free_pages_exact(addr, table_size);
-	}
+	vfree(addr);
 }
 
 static void __free_page_ext(unsigned long pfn)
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

