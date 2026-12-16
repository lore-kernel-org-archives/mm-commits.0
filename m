Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381581;
	b=MEcQIRj+IH+yth/P3MV8TmmcjnF8ddBu9+gYLXY5W7SPBZ4xsBMirx4NVSqXDHDdHp/2
	 2zq3dYi0nbbT5BP0RccQUGV5wxINUQ91xeo736VpgAf85JNsMjUuC5QiwNan0vf4CiOhB
	 j3TXSarSxTn72IT0S0crUo2Z44UWeuq7u0xYRTVreRlTY1ZhmkwcUhd8r25Sm7x7V1g8Z
	 QxY07pfwMARPHuAM+yZzyklLlunXWC83dhqpKkeCNnIxZQc1Lw3bVYtyUfMni+ShrLIGF
	 m0Kd6oIB4Tt1Fjl5qgzUhcvG7NbV+EhO7lXTW8WbB9PJu3WTWE477pydLgLN3p8zrmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381581;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=uaocmeydGQY6onTLaITrs3DquPTMYGnmPjocqh6vp8c=;
	b=XuceZEVpp0T0bZggConSEuL5jme7UfM+ziZ1MFy6LQWy8XwdHHn1wTuA44A7Mcji7jsA
	 ZgXch/zJsi01O9RMNPxLgFYdof1KmDCbIlktmq6g2JZ5zQofNsPyFqY1WsKVlY2fMaHca
	 6dXExB6k9YCPBGSaokQncrLqFrj2yGhOa5TYPxZa6WmIr6BGTWdYWQnJkoX6d2P3b4YVi
	 10fKtCnorIrzbyQFrH2V73fW4wOtt9m98NV7PQjdcPTICY2+qiJnlNtk5cmUdxnNJhQvN
	 bbw9S5fltHxMj+PcLPFMQOQYVo63fI/tEbZj4z0eHzSTQVPYsVVQf6G/0kLLG/xcESQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iHO1Q8ND;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0EF6606A31F
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iHO1Q8ND
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB10A1F00936;
	Wed, 16 Dec 2026 00:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381580;
	bh=uaocmeydGQY6onTLaITrs3DquPTMYGnmPjocqh6vp8c=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=iHO1Q8NDHCX5GunHcDtdlfWb0VfrIs/DkrOfre28IJgylh4gTk4z9h5qmWpbdK44+
	 qBBN80rniA1LSrXWDRS1N/ay2mb85p5ASP7WqRjG1/eG8tb3lM+TCMMEtEUFqItkQF
	 RCO30CnvhKMJxu3j1uWmJqSZE9zGXXU7xjRfZKcs=
Date: Tue, 15 Dec 2026 16:39:40 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,ritesh.list@gmail.com,
	qi.zheng@linux.dev,pavrampu@linux.ibm.com,mpe@ellerman.id.au,
	maddy@linux.ibm.com,lance.yang@linux.dev,david@kernel.org,
	chris@chrisdown.name,aneesh.kumar@linux.ibm.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205032627.4745-4-songmuchun@bytedance.com>
References: <20261205032627.4745-4-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-sparse-vmemmap-introduce-vmemmap_optimizable_pte_populate.patch removed from -mm tree
Message-Id: <20261216003940.AB10A1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
has been removed from the -mm tree.  Its filename was
     mm-sparse-vmemmap-introduce-vmemmap_optimizable_pte_populate.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/sparse-vmemmap: introduce vmemmap_optimizable_pte_populate
Date: Sat, 05 Dec 2026 11:26:23 +0800

Generic vmemmap population rejects existing PTEs in optimized tail
ranges, even when they already map the expected shared tail page.
On PowerPC with 64 KiB pages, multiple sparsemem sections can share
one vmemmap PTE, so successive section population may encounter an
existing shared tail mapping.

Allow an existing optimized PTE to be reused only when it maps the
expected shared tail page, without acquiring another reference.
This is needed before PowerPC radix can switch to the generic HVO
vmemmap population path.

Factor this handling into a separate helper to ease a later move of
the generic vmemmap optimization code into a dedicated source file.

Link: https://patch.msgid.link/20261205032627.4745-4-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Tested-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
Cc: Pavithra <pavrampu@linux.ibm.com>

 mm/sparse-vmemmap.c |   52 +++++++++++++++++++++++-------------------
 1 file changed, 29 insertions(+), 23 deletions(-)

--- a/mm/sparse-vmemmap.c~mm-sparse-vmemmap-introduce-vmemmap_optimizable_pte_populate
+++ a/mm/sparse-vmemmap.c
@@ -241,15 +241,14 @@ void __meminit section_vmemmap_optimizat
 }
 #endif
 
-static __meminit void *vmemmap_alloc_pte(unsigned long pfn, int node,
-		struct vmem_altmap *altmap)
+static int __meminit vmemmap_optimizable_pte_populate(pte_t *pte,
+		unsigned long addr, int node)
 {
+	const unsigned long pfn = page_to_pfn((struct page *)addr);
+	const unsigned int order = pfn_to_section_compound_order(pfn);
+	pte_t entry = ptep_get(pte);
 	struct zone *zone;
 	struct page *page;
-	const unsigned int order = pfn_to_section_compound_order(pfn);
-
-	if (!vmemmap_optimizable_pfn(pfn, order))
-		return vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
 
 	/*
 	 * Before slab is available, vmemmap optimization is used for early
@@ -263,7 +262,10 @@ static __meminit void *vmemmap_alloc_pte
 	zone = slab_is_available() ? device_zone(node) : pfn_to_zone(pfn, node);
 	page = vmemmap_shared_tail_page(order, zone);
 	if (!page)
-		return NULL;
+		return -ENOMEM;
+
+	if (!pte_none(entry))
+		return WARN_ON_ONCE(pte_page(entry) != page) ? -EOPNOTSUPP : 0;
 
 	/*
 	 * During early vmemmap population, the shared tail vmemmap backing
@@ -283,31 +285,35 @@ static __meminit void *vmemmap_alloc_pte
 	 * vmemmap if another reference cannot be acquired.
 	 */
 	if (slab_is_available() && !try_get_page(page))
-		return NULL;
+		return -EOVERFLOW;
 
-	return page_address(page);
+	/* Map the shared tail page as read-only to catch illegal writes. */
+	entry = pfn_pte(page_to_pfn(page), PAGE_KERNEL_RO);
+	set_pte_at(&init_mm, addr, pte, entry);
+
+	return 0;
 }
 
 static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
 		int node, struct vmem_altmap *altmap)
 {
-	unsigned long pfn = page_to_pfn((struct page *)addr);
+	const unsigned long pfn = page_to_pfn((struct page *)addr);
 	const unsigned int order = pfn_to_section_compound_order(pfn);
+	pte_t entry;
+	void *vaddr;
+
+	if (vmemmap_optimizable_pfn(pfn, order))
+		return vmemmap_optimizable_pte_populate(pte, addr, node);
 
-	if (pte_none(ptep_get(pte))) {
-		pte_t entry;
-		void *p = vmemmap_alloc_pte(pfn, node, altmap);
-
-		if (!p)
-			return -ENOMEM;
-
-		entry = pfn_pte(PHYS_PFN(__pa(p)), PAGE_KERNEL);
-		/* Map the shared tail page as read-only to catch illegal writes. */
-		if (vmemmap_optimizable_pfn(pfn, order))
-			entry = pte_wrprotect(entry);
-		set_pte_at(&init_mm, addr, pte, entry);
-	} else if (WARN_ON_ONCE(vmemmap_optimizable_pfn(pfn, order)))
+	if (!pte_none(ptep_get(pte)))
+		return 0;
+
+	vaddr = vmemmap_alloc_block_buf(PAGE_SIZE, node, altmap);
+	if (!vaddr)
 		return -ENOMEM;
+	entry = pfn_pte(PHYS_PFN(__pa(vaddr)), PAGE_KERNEL);
+	set_pte_at(&init_mm, addr, pte, entry);
+
 	return 0;
 }
 
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch
documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch
documentation-mm-generalize-vmemmap-optimization-documentation.patch

