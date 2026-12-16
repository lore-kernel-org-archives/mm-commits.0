Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381579;
	b=RUzTCkqEDK7K+cbjalDHb2C7ZF5Etq8yEIoPtpju0o5cRfzTWS62NL31loFVQmcVIPcm
	 fr+Sz2AIBwiBer79WH8GAsDthFYyV+QmixqaxUJG6v2MbR+wdzL1ZtSQeyfsHRbMv5tML
	 /P+sgjjYJLD+2XJZCN3aCcJDjSMEyqHa3lBsbzXr4+lSedgbKrwE3wGUiXjpAXwnGQfac
	 Ul1ttoyZAW76WVdmTeNUM8WBwsBGpaL9Ngw/23TunqOzZRJVKiqIWbCmuQ0Ly0M0ObxE2
	 3c8SY/2vXUylpqKs0ftXj3vqh3X53T18Ty+qtjhCyuxehAE+K+9HgfiGklvdkBeRtMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381579;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=jVlteZb98r67fN0kFM17ImC9joqvjXrezCnwicJZr9c=;
	b=NQOBhC5Md4UnHSL9/a2K1wjwkeavyLjRSoELsW78PHQkaC6dVmZDEjsGkAP0u+7dXaqI
	 2SASeZ2M4AB9ArTDncrk74cDwzaIhDOuyB8MGHdLO25Fwdpc0+q0S+w2rnZkdt7xgsMF9
	 hoKVe16tO8n7AHiRDw50gSxfdOW1Uqy06ggp6Cg8UCZ7e9E0KKXUqZbtLV+UlcT5ddapD
	 /zmwWVwz5Adi1tTKjVlehW6yKbGOncaEtSSIdhCxKETNNS8zudDk0N9LlhR82W0kcTltH
	 1hlkdnlUkb0Javy/gsYgs9qocl09ItykYP+KyKc8teEHR18b+e3QUAPbNngN4AZqSag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="DJJChvX/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADFA606A31F
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DJJChvX/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84A361F00936;
	Wed, 16 Dec 2026 00:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381579;
	bh=jVlteZb98r67fN0kFM17ImC9joqvjXrezCnwicJZr9c=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DJJChvX/4t2IwHYfcPqRyLJuaCsw6jhj275yNY65MWOtXrg3vkQlq0Y7qg7CN9l5+
	 2Ae1qOAKtQY1Qy1zX4CHnhciAuzt4CSgOt+Fy912Qrxwqmht0vfHXRioFR17l4MSg7
	 Be1i2jdDUbcxsgzYgbnb/XUQzcGHULutwuFoqfGw=
Date: Tue, 15 Dec 2026 16:39:39 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,ritesh.list@gmail.com,
	qi.zheng@linux.dev,pavrampu@linux.ibm.com,mpe@ellerman.id.au,
	maddy@linux.ibm.com,lance.yang@linux.dev,david@kernel.org,
	chris@chrisdown.name,aneesh.kumar@linux.ibm.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205032627.4745-3-songmuchun@bytedance.com>
References: <20261205032627.4745-3-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-sparse-vmemmap-align-page-table-helpers-with-core-mm.patch removed from -mm tree
Message-Id: <20261216003939.84A361F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/sparse-vmemmap: align page-table helpers with core MM
has been removed from the -mm tree.  Its filename was
     mm-sparse-vmemmap-align-page-table-helpers-with-core-mm.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/sparse-vmemmap: align page-table helpers with core MM
Date: Sat, 05 Dec 2026 11:26:22 +0800

Core MM page-table allocators take a parent entry and address and return
the next-level entry. The sparse-vmemmap helpers instead return the entry
they just populated, leaving the following helper to derive the next
level.

Make each intermediate helper take the entry it populates and return the
next-level entry, matching the core MM convention. No functional change
is intended.

Link: https://patch.msgid.link/20261205032627.4745-3-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
Cc: Pavithra <pavrampu@linux.ibm.com>

 mm/sparse-vmemmap.c |   80 +++++++++++++++++++-----------------------
 1 file changed, 37 insertions(+), 43 deletions(-)

--- a/mm/sparse-vmemmap.c~mm-sparse-vmemmap-align-page-table-helpers-with-core-mm
+++ a/mm/sparse-vmemmap.c
@@ -288,10 +288,9 @@ static __meminit void *vmemmap_alloc_pte
 	return page_address(page);
 }
 
-static pte_t * __meminit vmemmap_pte_populate(pmd_t *pmd, unsigned long addr, int node,
-		struct vmem_altmap *altmap)
+static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
+		int node, struct vmem_altmap *altmap)
 {
-	pte_t *pte = pte_offset_kernel(pmd, addr);
 	unsigned long pfn = page_to_pfn((struct page *)addr);
 	const unsigned int order = pfn_to_section_compound_order(pfn);
 
@@ -300,7 +299,7 @@ static pte_t * __meminit vmemmap_pte_pop
 		void *p = vmemmap_alloc_pte(pfn, node, altmap);
 
 		if (!p)
-			return NULL;
+			return -ENOMEM;
 
 		entry = pfn_pte(PHYS_PFN(__pa(p)), PAGE_KERNEL);
 		/* Map the shared tail page as read-only to catch illegal writes. */
@@ -308,8 +307,8 @@ static pte_t * __meminit vmemmap_pte_pop
 			entry = pte_wrprotect(entry);
 		set_pte_at(&init_mm, addr, pte, entry);
 	} else if (WARN_ON_ONCE(vmemmap_optimizable_pfn(pfn, order)))
-		return NULL;
-	return pte;
+		return -ENOMEM;
+	return 0;
 }
 
 static __ref void *vmemmap_pgtable_alloc(int node)
@@ -324,26 +323,23 @@ static __ref void *vmemmap_pgtable_alloc
 	return pgtable;
 }
 
-static pmd_t * __meminit vmemmap_pmd_populate(pud_t *pud, unsigned long addr, int node)
+static __meminit pte_t *vmemmap_pmd_populate(pmd_t *pmd, unsigned long addr, int node)
 {
-	pmd_t *pmd = pmd_offset(pud, addr);
+	if (slab_is_available())
+		return pte_alloc_kernel(pmd, addr);
+
 	if (pmd_none(*pmd)) {
-		if (slab_is_available()) {
-			if (!pte_alloc_kernel(pmd, addr))
-				return NULL;
-		} else {
-			pte_t *pte = vmemmap_pgtable_alloc(node);
+		pte_t *pte = vmemmap_pgtable_alloc(node);
 
-			kernel_pte_init(pte);
-			pmd_populate_kernel(&init_mm, pmd, pte);
-		}
+		kernel_pte_init(pte);
+		pmd_populate_kernel(&init_mm, pmd, pte);
 	}
-	return pmd;
+
+	return pte_offset_kernel(pmd, addr);
 }
 
-static pud_t * __meminit vmemmap_pud_populate(p4d_t *p4d, unsigned long addr, int node)
+static __meminit pmd_t *vmemmap_pud_populate(pud_t *pud, unsigned long addr, int node)
 {
-	pud_t *pud = pud_offset(p4d, addr);
 	if (pud_none(*pud)) {
 		pmd_t *pmd;
 
@@ -359,12 +355,12 @@ static pud_t * __meminit vmemmap_pud_pop
 		smp_wmb(); /* See comment in pmd_install(). */
 		pud_populate(&init_mm, pud, pmd);
 	}
-	return pud;
+
+	return pmd_offset(pud, addr);
 }
 
-static p4d_t * __meminit vmemmap_p4d_populate(pgd_t *pgd, unsigned long addr, int node)
+static __meminit pud_t *vmemmap_p4d_populate(p4d_t *p4d, unsigned long addr, int node)
 {
-	p4d_t *p4d = p4d_offset(pgd, addr);
 	if (p4d_none(*p4d)) {
 		pud_t *pud;
 
@@ -380,12 +376,12 @@ static p4d_t * __meminit vmemmap_p4d_pop
 		smp_wmb(); /* See comment in pmd_install(). */
 		p4d_populate_kernel(addr, p4d, pud);
 	}
-	return p4d;
+
+	return pud_offset(p4d, addr);
 }
 
-static pgd_t * __meminit vmemmap_pgd_populate(unsigned long addr, int node)
+static __meminit p4d_t *vmemmap_pgd_populate(pgd_t *pgd, unsigned long addr, int node)
 {
-	pgd_t *pgd = pgd_offset_k(addr);
 	if (pgd_none(*pgd)) {
 		p4d_t *p4d;
 
@@ -400,7 +396,8 @@ static pgd_t * __meminit vmemmap_pgd_pop
 		smp_wmb(); /* See comment in pmd_install(). */
 		pgd_populate_kernel(addr, pgd, p4d);
 	}
-	return pgd;
+
+	return p4d_offset(pgd, addr);
 }
 
 int __meminit vmemmap_populate_basepages(unsigned long start, unsigned long end,
@@ -413,21 +410,21 @@ int __meminit vmemmap_populate_basepages
 	pte_t *pte;
 
 	for (unsigned long addr = start; addr < end; addr += PAGE_SIZE) {
-		pgd = vmemmap_pgd_populate(addr, node);
-		if (!pgd)
-			return -ENOMEM;
-		p4d = vmemmap_p4d_populate(pgd, addr, node);
+		pgd = pgd_offset_k(addr);
+		p4d = vmemmap_pgd_populate(pgd, addr, node);
 		if (!p4d)
 			return -ENOMEM;
-		pud = vmemmap_pud_populate(p4d, addr, node);
+		pud = vmemmap_p4d_populate(p4d, addr, node);
 		if (!pud)
 			return -ENOMEM;
-		pmd = vmemmap_pmd_populate(pud, addr, node);
+		pmd = vmemmap_pud_populate(pud, addr, node);
 		if (!pmd)
 			return -ENOMEM;
-		pte = vmemmap_pte_populate(pmd, addr, node, altmap);
+		pte = vmemmap_pmd_populate(pmd, addr, node);
 		if (!pte)
 			return -ENOMEM;
+		if (vmemmap_pte_populate(pte, addr, node, altmap))
+			return -ENOMEM;
 		vmemmap_verify(pte, node, addr, addr + PAGE_SIZE);
 	}
 
@@ -464,21 +461,18 @@ int __meminit vmemmap_populate_hugepages
 		unsigned long pfn = page_to_pfn((struct page *)addr);
 		const struct mem_section *ms = __pfn_to_section(pfn);
 
-		next = pmd_addr_end(addr, end);
-
-		pgd = vmemmap_pgd_populate(addr, node);
-		if (!pgd)
-			return -ENOMEM;
-
-		p4d = vmemmap_p4d_populate(pgd, addr, node);
+		pgd = pgd_offset_k(addr);
+		p4d = vmemmap_pgd_populate(pgd, addr, node);
 		if (!p4d)
 			return -ENOMEM;
-
-		pud = vmemmap_pud_populate(p4d, addr, node);
+		pud = vmemmap_p4d_populate(p4d, addr, node);
 		if (!pud)
 			return -ENOMEM;
+		pmd = vmemmap_pud_populate(pud, addr, node);
+		if (!pmd)
+			return -ENOMEM;
 
-		pmd = pmd_offset(pud, addr);
+		next = pmd_addr_end(addr, end);
 		if (pmd_none(pmdp_get(pmd)) && !section_vmemmap_optimizable(ms)) {
 			void *p;
 
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch
documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch
documentation-mm-generalize-vmemmap-optimization-documentation.patch

