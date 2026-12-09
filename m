Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794954;
	b=Af8LjvSLzJ14WuxDj4AiBTruS7gwl0cX5X3QhArglamPsKCmaDG7Y3keaSaFr2urPuEp
	 rYKrFG9Dm98aBX3Msi5OL2r8bXWJGXkxfADlV42r9H4ddtWBQrqcanEO0TY9/dC0w4m9f
	 uNB0BrgzC+t48T326DnenIlcn43U2TVbeF7En4sezgcGY+PE3q6JNFc/hn3EEC+p7IfoL
	 m4wUjbnooZyv8dzBNoloogyhOdgB4qkiYp6LXONDpn8dH7qKqzvvVg+pXnMRyqm4lhCy/
	 jHsuYDA3ASbMDZ/PYWgPDJn5zJreuX92p/3XREZFeTPb0RARXRgWKMSOpKMZcI1jnFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794954;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=NoNh4jsSxcIechzcDp4ohxJkL8qSbQpYNiZncFCPN9s=;
	b=lBbw+E0kMFsbqXIpz3QpJ2NSx6UwGp48DCnnUrbX77Vd+WBdm1QrhZnCBo+NYHrvfLpC
	 kaNnJ59ydhu4JKMIDi/q6LCEJ8ZpkHEi2oDKikT9KObu/LiNYeBhB3saSZaVLP/4fqft2
	 jm7UXuOtfq4JEoG0z9Rw26wV8oxYbF8E/6cZwvI3LcFTlzYACmHMjtP2LAchnNsJkdAKy
	 p8LHtugcIo1Dj6a7UXnlu20+LBlz7FAC0JkJz2oo7BIa8JsYW1PV/QRHi1pAKEkQgyR4t
	 Z9MMaE2XttvZpKEsz4A06SWPNIzslCSQGgnTJ8bEUXkAAZbjAgk+s0rpPe1vwBBJOOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kaj4Oi6M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2D4606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kaj4Oi6M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C86B91F0092B;
	Wed,  9 Dec 2026 05:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794953;
	bh=NoNh4jsSxcIechzcDp4ohxJkL8qSbQpYNiZncFCPN9s=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=kaj4Oi6M7Z/alLYh7+wkQAIjGyCspjpgPuTD4R9ELu7cT3vZKZCrM6R1RN19/fCo4
	 1vIlrKYYo8gbPkB5g4EGTVBuGvgJg/c6AWGvIMjxRmSiufcp8NKcIe8PO8eybtizaf
	 YHywRJKeQYSU/HoOCRy2ebwOZyzor+0pOenZiXLw=
Date: Tue, 08 Dec 2026 21:42:33 -0800
To: mm-commits@vger.kernel.org,tsbogend@alpha.franken.de,rppt@kernel.org,
	kernel@xen0n.name,james.bottomley@hansenpartnership.com,deller@gmx.de,
	david@kernel.org,chenhuacai@kernel.org,arnd@arndb.de,muchun.song@linux.dev,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261014035910.687847-4-songmuchun@bytedance.com>
References: <20261014035910.687847-4-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-generalize-pud-page-table-allocation.patch removed from -mm tree
Message-Id: <20261209054233.C86B91F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: generalize PUD page table allocation
has been removed from the -mm tree.  Its filename was
     mm-generalize-pud-page-table-allocation.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: mm: generalize PUD page table allocation
Date: Wed, 14 Oct 2026 11:59:10 +0800

The generic PUD allocator assumes order-0 page tables and zero-valued empty
entries. MIPS and LoongArch need pud_init() to install their invalid
entries. MIPS also uses PUD_TABLE_ORDER to describe the allocation size.

Default PUD_TABLE_ORDER to zero, honor architecture overrides, and invoke
pud_init() from the generic allocator. MIPS and LoongArch can then drop
their duplicate helpers and use the generic constructor handling and kernel
ptdesc marking.

This also switches their user PUD allocations from GFP_KERNEL to
GFP_PGTABLE_USER, so they are accounted to the active memory cgroup
context. Allocations for init_mm continue to use GFP_PGTABLE_KERNEL.

Link: https://patch.msgid.link/20261014035910.687847-4-songmuchun@bytedance.com
Signed-off-by: Muchun Song <muchun.song@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: James Bottomley <james.bottomley@hansenpartnership.com>
Cc: Helge Deller <deller@gmx.de>

 arch/loongarch/include/asm/pgalloc.h |   16 ----------------
 arch/mips/include/asm/pgalloc.h      |   15 ---------------
 include/asm-generic/pgalloc.h        |   11 +++++++++--
 3 files changed, 9 insertions(+), 33 deletions(-)

--- a/arch/loongarch/include/asm/pgalloc.h~mm-generalize-pud-page-table-allocation
+++ a/arch/loongarch/include/asm/pgalloc.h
@@ -8,7 +8,6 @@
 #include <linux/mm.h>
 #include <linux/sched.h>
 
-#define __HAVE_ARCH_PUD_ALLOC_ONE
 #include <asm-generic/pgalloc.h>
 
 static inline void pmd_populate_kernel(struct mm_struct *mm,
@@ -51,21 +50,6 @@ extern pgd_t *pgd_alloc(struct mm_struct
 #endif
 
 #ifndef __PAGETABLE_PUD_FOLDED
-
-static inline pud_t *pud_alloc_one(struct mm_struct *mm, unsigned long address)
-{
-	pud_t *pud;
-	struct ptdesc *ptdesc = pagetable_alloc(GFP_KERNEL, 0);
-
-	if (!ptdesc)
-		return NULL;
-	pagetable_pud_ctor(ptdesc);
-	pud = ptdesc_address(ptdesc);
-
-	pud_init(pud);
-	return pud;
-}
-
 #define __pud_free_tlb(tlb, x, addr)	tlb_remove_ptdesc((tlb), virt_to_ptdesc(x))
 
 #endif /* __PAGETABLE_PUD_FOLDED */
--- a/arch/mips/include/asm/pgalloc.h~mm-generalize-pud-page-table-allocation
+++ a/arch/mips/include/asm/pgalloc.h
@@ -13,7 +13,6 @@
 #include <linux/mm.h>
 #include <linux/sched.h>
 
-#define __HAVE_ARCH_PUD_ALLOC_ONE
 #include <asm-generic/pgalloc.h>
 
 static inline void pmd_populate_kernel(struct mm_struct *mm, pmd_t *pmd,
@@ -52,20 +51,6 @@ extern pgd_t *pgd_alloc(struct mm_struct
 
 #ifndef __PAGETABLE_PUD_FOLDED
 
-static inline pud_t *pud_alloc_one(struct mm_struct *mm, unsigned long address)
-{
-	pud_t *pud;
-	struct ptdesc *ptdesc = pagetable_alloc(GFP_KERNEL, PUD_TABLE_ORDER);
-
-	if (!ptdesc)
-		return NULL;
-	pagetable_pud_ctor(ptdesc);
-	pud = ptdesc_address(ptdesc);
-
-	pud_init(pud);
-	return pud;
-}
-
 static inline void p4d_populate(struct mm_struct *mm, p4d_t *p4d, pud_t *pud)
 {
 	set_p4d(p4d, __p4d((unsigned long)pud));
--- a/include/asm-generic/pgalloc.h~mm-generalize-pud-page-table-allocation
+++ a/include/asm-generic/pgalloc.h
@@ -182,24 +182,31 @@ static inline void pmd_free(struct mm_st
 
 #if CONFIG_PGTABLE_LEVELS > 3
 
+#ifndef PUD_TABLE_ORDER
+#define PUD_TABLE_ORDER	0
+#endif
+
 static inline pud_t *__pud_alloc_one_noprof(struct mm_struct *mm, unsigned long addr)
 {
 	gfp_t gfp = GFP_PGTABLE_USER;
 	struct ptdesc *ptdesc;
+	pud_t *pud;
 
 	if (mm == &init_mm)
 		gfp = GFP_PGTABLE_KERNEL;
 
-	ptdesc = pagetable_alloc_noprof(gfp, 0);
+	ptdesc = pagetable_alloc_noprof(gfp, PUD_TABLE_ORDER);
 	if (!ptdesc)
 		return NULL;
 
 	pagetable_pud_ctor(ptdesc);
+	pud = ptdesc_address(ptdesc);
+	pud_init(pud);
 
 	if (mm == &init_mm)
 		ptdesc_set_kernel(ptdesc);
 
-	return ptdesc_address(ptdesc);
+	return pud;
 }
 #define __pud_alloc_one(...)	alloc_hooks(__pud_alloc_one_noprof(__VA_ARGS__))
 
_

Patches currently in -mm which might be from muchun.song@linux.dev are


