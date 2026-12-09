Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795108;
	b=ufbeDdkactCBudjl1klIP+dOwBSjiOlfdimHRVsmrnRrWDZyQn1o8ZVD5c8nIYH2xJh2
	 SgQ7BQTDBlbUKmmtKCTeXlRg2NUhr8fOxsNg/BgCsbOibPK37o+ejsiTiOHW/2D+4pv5y
	 sdmwAewB/oWus9wdWBGV8WyI81heTiCTiwgo1ipleKdprSoeC/C8iGAk/IR5V9aIonEiV
	 AQg5+7Oh5e1y/SoM5gs02rGdvpuwuKpkuAzFmG3uwbJSTFBLt2qfaHgbikKfwqcsYtuRe
	 fIlTOsTcvEo9Jn3WtCLBXUZluPgHj7byEiGvZOlMPLmFTSiHoD0+BSCnPvIFfyuzZBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795108;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=7gxoOOKT+ch2z7AUtTsR7Mx6oXQrjY9Sk6RS00cTpJk=;
	b=4LwC+x5i9BOzTwEE1RPVAxpnCaSpw42rnDNeeVh74NInYC+7wFS8gqDwle1giXkVsRKE
	 z3iomWmT2S2XX9Gn/amschV8iyGQbdFvs5LIWm4F9fbzAZoxNH40xz6Yj7J7bimptxE/m
	 sEkP5e1L9JBzP06+pvC00IbuFAM1KgyccAzPTYcXhv4wGfzh3QFVAVtq+HyJItQLLpRPe
	 Ur5RYd+5cW0L1TgJqLVT3VsAkK8RNMkr+6qi2rYYddCCRcbbOWwdhMTT7K30A6DPX3Sqh
	 NVB5Ok2XRA7PVyC4xHv9QPLL/Wao7caAHKcHtvU6CqhzuDQxLExjU0yzdx+0t8p9DGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dNXkoxfx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F531606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dNXkoxfx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 006751F0092B;
	Wed,  9 Dec 2026 05:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795108;
	bh=7gxoOOKT+ch2z7AUtTsR7Mx6oXQrjY9Sk6RS00cTpJk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=dNXkoxfxgjogN2bGi2nze2trLic3aKJwNDY6ucLJusRMeZzL0NmBPhrsTeiEciJY6
	 1iptAemMwRATc/P7g+1vnbDoqmEOs6hnwHC0Cet32B2bVMY01rM47/9W8qkCDMcsiX
	 A2MATNIV35m2yLf71vHzX5XsSAP8RJ4u9/MUkH18=
Date: Tue, 08 Dec 2026 21:45:07 -0800
To: mm-commits@vger.kernel.org,xueyuan.chen21@gmail.com,will@kernel.org,
	urezki@gmail.com,ryan.roberts@arm.com,rppt@kernel.org,npiggin@gmail.com,
	mpe@ellerman.id.au,maddy@linux.ibm.com,leo.yan@arm.com,
	jiangwenxiaomi@gmail.com,dev.jain@arm.com,david@kernel.org,
	chleroy@kernel.org,catalin.marinas@arm.com,baohua@kernel.org,
	anshuman.khandual@arm.com,andrew+kernel@donnellan.id.au,jiangwen6@xiaomi.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107134953.748622-3-jiangwenxiaomi@gmail.com>
References: <20261107134953.748622-3-jiangwenxiaomi@gmail.com>
Subject: [merged mm-stable] powerpc-8xx-add-vmap_pte_set_huge.patch removed from -mm tree
Message-Id: <20261209054508.006751F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: powerpc/8xx: add vmap_pte_set_huge()
has been removed from the -mm tree.  Its filename was
     powerpc-8xx-add-vmap_pte_set_huge.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Wen Jiang <jiangwen6@xiaomi.com>
Subject: powerpc/8xx: add vmap_pte_set_huge()
Date: Sat, 07 Nov 2026 21:49:45 +0800

vmap installs PTE-level block mappings (SZ_16K/SZ_512K on powerpc/8xx)
by reusing set_huge_pte_at(), a HugeTLB helper gated by
CONFIG_HUGETLB_PAGE. This makes the feature silently unavailable on
CONFIG_HUGETLB_PAGE=n kernels and couples mm/vmalloc.c to HugeTLB
internals it does not otherwise need.

Add vmap_pte_set_huge() to powerpc/8xx, next to the existing
pmd_clear_huge()/pud_clear_huge() in mm/nohash/8xx.c. It builds the huge
PTE and writes it into the backing cells directly, without going through
set_huge_pte_at(), so it does not depend on CONFIG_HUGETLB_PAGE.

No vmap_pte_clear_huge() is needed: 8xx does not implement
arch_vmap_pte_range_unmap_size(), so the vmap unmap path never takes the
PTE-clearing branch.

In practice PPC_8xx selects HUGETLBFS unconditionally, so
CONFIG_HUGETLB_PAGE=n does not occur there today; this is a decoupling
cleanup rather than a new configuration.

There is no caller yet: mm/vmalloc.c is converted later in this series,
once the generic fallbacks are in place.

Link: https://patch.msgid.link/20261107134953.748622-3-jiangwenxiaomi@gmail.com
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
Tested-by: Leo Yan <leo.yan@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: Uladzislau Rezki (Sony) <urezki@gmail.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Anshuman Khandual <anshuman.khandual@arm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Xueyuan Chen <xueyuan.chen21@gmail.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Andrew Donnellan <andrew+kernel@donnellan.id.au>
Cc: Wen Jiang <jiangwenxiaomi@gmail.com>

 arch/powerpc/include/asm/nohash/32/pte-8xx.h |    4 ++
 arch/powerpc/mm/nohash/8xx.c                 |   29 +++++++++++++++++
 2 files changed, 33 insertions(+)

--- a/arch/powerpc/include/asm/nohash/32/pte-8xx.h~powerpc-8xx-add-vmap_pte_set_huge
+++ a/arch/powerpc/include/asm/nohash/32/pte-8xx.h
@@ -235,6 +235,10 @@ static inline pte_t ptep_get(pte_t *ptep
 }
 #endif /* CONFIG_PPC_16K_PAGES */
 
+#define __HAVE_ARCH_VMAP_PTE_SET_HUGE
+void vmap_pte_set_huge(pte_t *ptep, unsigned long addr, phys_addr_t phys,
+		       pgprot_t prot, unsigned long size);
+
 #endif
 
 #endif /* __KERNEL__ */
--- a/arch/powerpc/mm/nohash/8xx.c~powerpc-8xx-add-vmap_pte_set_huge
+++ a/arch/powerpc/mm/nohash/8xx.c
@@ -220,3 +220,32 @@ int pmd_clear_huge(pmd_t *pmd)
 {
 	 return 0;
 }
+
+/*
+ * vmap PTE-level block mapping. Sets a present kernel mapping directly,
+ * so unlike set_huge_pte_at() it needs neither CONFIG_HUGETLB_PAGE nor
+ * set_pte_filter() (a no-op for non-exec kernel mappings).
+ */
+void vmap_pte_set_huge(pte_t *ptep, unsigned long addr, phys_addr_t phys,
+		       pgprot_t prot, unsigned long size)
+{
+	pmd_t *pmdp = pmd_off(&init_mm, addr);
+	pte_t pte = pfn_pte(PHYS_PFN(phys), prot);
+	pte_basic_t val;
+	pte_basic_t *entry = (pte_basic_t *)ptep;
+	int num, i;
+
+	pte = arch_make_huge_pte(pte, ilog2(size), 0);
+	val = pte_val(pte);
+
+	/*
+	 * Make sure hardware valid bit is not set. We don't do
+	 * tlb flush for this update.
+	 */
+	VM_WARN_ON(pte_hw_valid(*ptep) && !pte_protnone(*ptep));
+
+	num = number_of_cells_per_pte(pmdp, val, 1);
+
+	for (i = 0; i < num; i++, entry++, val += SZ_4K)
+		*entry = val;
+}
_

Patches currently in -mm which might be from jiangwen6@xiaomi.com are


