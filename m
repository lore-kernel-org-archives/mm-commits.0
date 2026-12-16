Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381578;
	b=4um+267jwAQYMVg4MoOkTXnW/BcQjbRK6GRUbj2+LrFd9t6EUiorcbyqiv4o4V931UsL
	 mmKhgSNQmbVGgHuHEyGp3Z4ig8GXi8l9VvNjRUik7sn/kUk01zvnBacUDrSCbPiJnW3AF
	 SdBAn3gI1vZTpZ66EhP5lz9Fe2Piq/qGS3e4fr+qZcKG481xXZL59ZwwAnokWZTGcnX4c
	 CYdwddu85uJ69cDASC50WrarfiEYGVQDKrTwC8W2BDrnE5SdrSRqhmJrLJUdJeyivcDXt
	 rSo7QQFnqqKK/TTxGFLU2XF06lLZCrO6JDoqJk3aBNJzuJdAx5E/9qBjdg8x/fvcbSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381578;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=7HFPBifVoyYZmnHcxn/OFGNZK22hrJRFJZGCWC+JhtQ=;
	b=fKf9Q2CFA5uCAnql+4SiriJEdSQcamYeDEnbQNpmvgGkgQmbmKFLeC/blbZ3vOE84JnO
	 AqKxIlSsIxvh82Z6lq+A0dcJqN94Fz5sY9ERrlNvh/iM6iwcrGYiL+gVdeLmABoS53gsK
	 3IOJDa7gdIBGL4tloRRbTWUGtYDECsOmwE3Fna847PXDQrS7AHFh48WTBjsFZv6eDwtIJ
	 ckRDMbCWEgKDk0FjmOlMdUTepsADBs/xzMWLLdmkuLAYi6qwL3iq/t9MKfh99IGvY0zCv
	 nTpWjzvs+rvCnX+Hqp2eCw7dk6ZhmmxjNOX/FTTdcAxwLX3mfkpQyae24b95hZucEdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WdwkLuX7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9384C606A31F
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WdwkLuX7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E1FD1F00936;
	Wed, 16 Dec 2026 00:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381578;
	bh=7HFPBifVoyYZmnHcxn/OFGNZK22hrJRFJZGCWC+JhtQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=WdwkLuX7GyF33QPbi64VGko/B3Oj5WGL/fPmx8W8EEPJYOzWBWXC6QTjFeYiK4QMz
	 RGxV4/HEKankd1LFoa2lQ91VPQvXWrhFIvpzgbQGLVP4WvvX0PWg6QOBBVtsXNFOB1
	 cfgOJQQDI1N7KVdydbnbvMUv58wEwffksAYGMTf4=
Date: Tue, 15 Dec 2026 16:39:37 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,ritesh.list@gmail.com,
	qi.zheng@linux.dev,pavrampu@linux.ibm.com,mpe@ellerman.id.au,
	maddy@linux.ibm.com,lance.yang@linux.dev,david@kernel.org,
	chris@chrisdown.name,aneesh.kumar@linux.ibm.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205032627.4745-2-songmuchun@bytedance.com>
References: <20261205032627.4745-2-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-sparse-vmemmap-use-page-table-constructors-for-runtime-tables.patch removed from -mm tree
Message-Id: <20261216003938.5E1FD1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/sparse-vmemmap: use page-table constructors for runtime tables
has been removed from the -mm tree.  Its filename was
     mm-sparse-vmemmap-use-page-table-constructors-for-runtime-tables.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/sparse-vmemmap: use page-table constructors for runtime tables
Date: Sat, 05 Dec 2026 11:26:21 +0800

Patch series "mm: Generalize HVO vmemmap population", v2.

PowerPC radix currently uses a private HVO vmemmap population path because
the generic path lacks several properties it requires. This duplicates the
generic sparse-vmemmap page-table walk even though the HVO layout itself
does not require architecture-specific handling.

First, PowerPC uses the regular page-table allocators for runtime vmemmap
tables, while the generic path uses vmemmap_alloc_block() for intermediate
tables, bypassing the normal page-table constructor and destructor
lifecycle.

Second, with 64 KiB base pages, multiple sparsemem sections can share one
vmemmap PTE. The generic HVO path rejects an existing PTE even when it maps
the expected shared tail page.

Third, a PMD-sized vmemmap mapping can also span multiple sections. An
HVO-capable section can therefore encounter an ordinary mapping created
for a neighboring section. The generic path rejects it instead of reusing
it and disabling HVO for the current section.

Fourth, the HVO path maps the vmemmap with PTEs, and PowerPC needs a
ptesync once they are set. Its radix__vmemmap_pte_populate() issued one
for every PTE, while the generic vmemmap_pte_populate() did not. The
generic path now calls flush_cache_vmap() after population, which is a
ptesync on PowerPC, so the per-PTE ptesync can be removed.

This series removes these restrictions. Patches 1 and 2 address the first
issue, patch 3 the second, patch 4 the third, and patch 5 the fourth.

Patch 6 is a standalone fix posted earlier but not yet merged:

  https://lore.kernel.org/all/20261030115326.1005755-1-songmuchun@bytedance.com/

Since the final conversion removes the affected PowerPC code, carrying the
fix here preserves it as a distinct commit that can be backported to
kernels using the old implementation.

Patch 7 then removes the PowerPC HVO page-table walk and switches radix
to the generic path.


This patch (of 7):

Runtime page-table pages are expected to pass through matching
constructors and destructors. The generic sparse-vmemmap path instead
allocates intermediate tables with vmemmap_alloc_block(), leaving even
runtime tables constructor-free.

This mixed lifecycle has already required NR_PAGETABLE teardown fixes on
x86-64, arm64, and RISC-V. Use the standard page-table allocators once
slab is available, while retaining memblock allocation for early tables.

Link: https://lore.kernel.org/20261205032627.4745-1-songmuchun@bytedance.com
Link: https://patch.msgid.link/20261205032627.4745-2-songmuchun@bytedance.com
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

 mm/sparse-vmemmap.c |   89 +++++++++++++++++++++++++++---------------
 1 file changed, 59 insertions(+), 30 deletions(-)

--- a/mm/sparse-vmemmap.c~mm-sparse-vmemmap-use-page-table-constructors-for-runtime-tables
+++ a/mm/sparse-vmemmap.c
@@ -150,17 +150,6 @@ int __meminit section_nr_vmemmap_pages(u
 	return 0;
 }
 
-static void * __meminit vmemmap_alloc_block_zero(unsigned long size, int node)
-{
-	void *p = vmemmap_alloc_block(size, node);
-
-	if (!p)
-		return NULL;
-	memset(p, 0, size);
-
-	return p;
-}
-
 #ifdef CONFIG_VMEMMAP_OPTIMIZATION
 #define VMEMMAP_OPTIMIZATION_NR_ORDERS	(MAX_FOLIO_ORDER - VMEMMAP_OPTIMIZATION_MIN_ORDER + 1)
 
@@ -323,15 +312,31 @@ static pte_t * __meminit vmemmap_pte_pop
 	return pte;
 }
 
+static __ref void *vmemmap_pgtable_alloc(int node)
+{
+	void *pgtable = memblock_alloc_try_nid(PAGE_SIZE, PAGE_SIZE,
+					       __pa(MAX_DMA_ADDRESS),
+					       MEMBLOCK_ALLOC_NOLEAKTRACE,
+					       node);
+	if (!pgtable)
+		panic("Failed to allocate page table for vmemmap\n");
+
+	return pgtable;
+}
+
 static pmd_t * __meminit vmemmap_pmd_populate(pud_t *pud, unsigned long addr, int node)
 {
 	pmd_t *pmd = pmd_offset(pud, addr);
 	if (pmd_none(*pmd)) {
-		void *p = vmemmap_alloc_block_zero(PAGE_SIZE, node);
-		if (!p)
-			return NULL;
-		kernel_pte_init(p);
-		pmd_populate_kernel(&init_mm, pmd, p);
+		if (slab_is_available()) {
+			if (!pte_alloc_kernel(pmd, addr))
+				return NULL;
+		} else {
+			pte_t *pte = vmemmap_pgtable_alloc(node);
+
+			kernel_pte_init(pte);
+			pmd_populate_kernel(&init_mm, pmd, pte);
+		}
 	}
 	return pmd;
 }
@@ -340,11 +345,19 @@ static pud_t * __meminit vmemmap_pud_pop
 {
 	pud_t *pud = pud_offset(p4d, addr);
 	if (pud_none(*pud)) {
-		void *p = vmemmap_alloc_block_zero(PAGE_SIZE, node);
-		if (!p)
-			return NULL;
-		pmd_init(p);
-		pud_populate(&init_mm, pud, p);
+		pmd_t *pmd;
+
+		if (slab_is_available()) {
+			pmd = pmd_alloc_one(&init_mm, addr);
+			if (!pmd)
+				return NULL;
+		} else {
+			pmd = vmemmap_pgtable_alloc(node);
+			pmd_init(pmd);
+		}
+
+		smp_wmb(); /* See comment in pmd_install(). */
+		pud_populate(&init_mm, pud, pmd);
 	}
 	return pud;
 }
@@ -353,11 +366,19 @@ static p4d_t * __meminit vmemmap_p4d_pop
 {
 	p4d_t *p4d = p4d_offset(pgd, addr);
 	if (p4d_none(*p4d)) {
-		void *p = vmemmap_alloc_block_zero(PAGE_SIZE, node);
-		if (!p)
-			return NULL;
-		pud_init(p);
-		p4d_populate_kernel(addr, p4d, p);
+		pud_t *pud;
+
+		if (slab_is_available()) {
+			pud = pud_alloc_one(&init_mm, addr);
+			if (!pud)
+				return NULL;
+		} else {
+			pud = vmemmap_pgtable_alloc(node);
+			pud_init(pud);
+		}
+
+		smp_wmb(); /* See comment in pmd_install(). */
+		p4d_populate_kernel(addr, p4d, pud);
 	}
 	return p4d;
 }
@@ -366,10 +387,18 @@ static pgd_t * __meminit vmemmap_pgd_pop
 {
 	pgd_t *pgd = pgd_offset_k(addr);
 	if (pgd_none(*pgd)) {
-		void *p = vmemmap_alloc_block_zero(PAGE_SIZE, node);
-		if (!p)
-			return NULL;
-		pgd_populate_kernel(addr, pgd, p);
+		p4d_t *p4d;
+
+		if (slab_is_available()) {
+			p4d = p4d_alloc_one(&init_mm, addr);
+			if (!p4d)
+				return NULL;
+		} else {
+			p4d = vmemmap_pgtable_alloc(node);
+		}
+
+		smp_wmb(); /* See comment in pmd_install(). */
+		pgd_populate_kernel(addr, pgd, p4d);
 	}
 	return pgd;
 }
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch
documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch
documentation-mm-generalize-vmemmap-optimization-documentation.patch

