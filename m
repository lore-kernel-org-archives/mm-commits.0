Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794971;
	b=UaCELA69t5FE71axPtR/uu15mpLphLZmf2CbQZUMeg3IS68fq6fO8TIvVegxO+7UHISO
	 erpT/kILlClE3Kmy0AR/CIYAQiLRcyltDqFDccjpYKzg4MryPLohD0Vy+nA3gur60E+gl
	 kuW1ibNaNSmZwGyH5d0Lj5VEhalRxnnuF6b4lZ+fIG7x4/u3tFNL9yOtCm1iN+TQBt8tu
	 OL0KwpkpCPiZJNd7RZn4NpS1MIC0w8FL6c3v0tspqt/0wxVnY3todu2NyEUGJdb6h6D55
	 K29d5W0foaH+dlLdf7SlPkJPpQKUFtRC0xZ+h+UET3fqwB6ltql8/FUl9NsJdCTJe5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794971;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=kxf/Z3j4K/4HCtdyMXGU9I3EuSUoqJqAlPZaCQJ3utY=;
	b=uBHDYqtEFjXodbW4Mgx3/JC6NVOfbrz/3Q1Nq59SjIFCMi9wmV0QSqQ6d0rhf21M+plc
	 +EetcX8G94n+01u9g9W3kase4az75coarGqq67HnNUPFT/51SnSZgmlmq9mY64vV1Ns29
	 vW1dhe1sGCPUYr7faQZU3Bto0o1hZQMl35aIcUjCxzesB1JTSUoo3bADSq9v4/w6LFEA+
	 Ei/Ogst5mJWN1DqGPLbVOpZuU3VAxuUwY8dKwqpkj0zyigpFZsH0kSsgK9M5VyvuNAUBQ
	 mvupLZZJvrI03RrYkfq2yTqT2QSNS6Ni8WAGSqb40ooAFYcudygj9xt/2kZp09zFEwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0N0te8qs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B88606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0N0te8qs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB3A51F00936;
	Wed,  9 Dec 2026 05:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794970;
	bh=kxf/Z3j4K/4HCtdyMXGU9I3EuSUoqJqAlPZaCQJ3utY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0N0te8qsDFvADKa+fM5n28uCJJRwCShmVs22ZIQrcpP3Jttm3Zmfi1BQRgqif+M09
	 Mz6KC/i91xGng0YGnmMlnYlb1IHbcsyABWZPMwgpfyA/qBAVsPQzQMxIoNCl8LfTXA
	 3UluC+hPS/ZdC4BSI8oDJEILMo8FrGeE7nRKnoe8=
Date: Tue, 08 Dec 2026 21:42:50 -0800
To: mm-commits@vger.kernel.org,ysato@users.sourceforge.jp,will@kernel.org,
	vishal.moola@gmail.com,osalvador@suse.de,maddy@linux.ibm.com,
	glaubitz@physik.fu-berlin.de,gerald.schaefer@linux.ibm.com,
	geert@linux-m68k.org,david@kernel.org,davem@davemloft.net,
	dave.hansen@linux.intel.com,dalias@libc.org,arnd@arndb.de,apopple@nvidia.com,
	aneesh.kumar@kernel.org,andreas@gaisler.com,agordeev@linux.ibm.com,
	muchun.song@linux.dev,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261030083800.599152-3-songmuchun@bytedance.com>
References: <20261030083800.599152-3-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-remove-redundant-pagetable_dtor-calls.patch removed from -mm tree
Message-Id: <20261209054250.CB3A51F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: remove redundant pagetable_dtor() calls
has been removed from the -mm tree.  Its filename was
     mm-remove-redundant-pagetable_dtor-calls.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: mm: remove redundant pagetable_dtor() calls
Date: Fri, 30 Oct 2026 16:38:00 +0800

pagetable_free() now runs pagetable_dtor() for constructed page tables. 
Calling the destructor immediately before freeing the page table therefore
duplicates the lifecycle handling at each caller.

Remove the redundant calls and let pagetable_free() handle the destructor.
No functional change is intended.

Link: https://patch.msgid.link/20261030083800.599152-3-songmuchun@bytedance.com
Signed-off-by: Muchun Song <muchun.song@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Geert Uytterhoeven <geert@linux-m68k.org> # m68k
Acked-by: Vishal Moola (Fractile) <vishal.moola@gmail.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Will Deacon <will@kernel.org>
Cc: Aneesh Kumar K . V <aneesh.kumar@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Yoshinori Sato <ysato@users.sourceforge.jp>
Cc: Rich Felker <dalias@libc.org>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: David S. Miller <davem@davemloft.net>
Cc: Andreas Larsson <andreas@gaisler.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>

 arch/m68k/include/asm/mcf_pgalloc.h    |    1 -
 arch/powerpc/mm/book3s64/mmu_context.c |    1 -
 arch/powerpc/mm/book3s64/pgtable.c     |    1 -
 arch/powerpc/mm/pgtable-frag.c         |    2 --
 arch/s390/include/asm/pgalloc.h        |    4 ----
 arch/sparc/mm/init_64.c                |    1 -
 arch/x86/mm/pgtable.c                  |    1 -
 7 files changed, 11 deletions(-)

--- a/arch/m68k/include/asm/mcf_pgalloc.h~mm-remove-redundant-pagetable_dtor-calls
+++ a/arch/m68k/include/asm/mcf_pgalloc.h
@@ -62,7 +62,6 @@ static inline void pte_free(struct mm_st
 {
 	struct ptdesc *ptdesc = virt_to_ptdesc(pgtable);
 
-	pagetable_dtor(ptdesc);
 	pagetable_free(ptdesc);
 }
 
--- a/arch/powerpc/mm/book3s64/mmu_context.c~mm-remove-redundant-pagetable_dtor-calls
+++ a/arch/powerpc/mm/book3s64/mmu_context.c
@@ -249,7 +249,6 @@ static void pmd_frag_destroy(void *pmd_f
 	count = ((unsigned long)pmd_frag & ~PAGE_MASK) >> PMD_FRAG_SIZE_SHIFT;
 	/* We allow PTE_FRAG_NR fragments from a PTE page */
 	if (atomic_sub_and_test(PMD_FRAG_NR - count, &ptdesc->pt_frag_refcount)) {
-		pagetable_dtor(ptdesc);
 		pagetable_free(ptdesc);
 	}
 }
--- a/arch/powerpc/mm/book3s64/pgtable.c~mm-remove-redundant-pagetable_dtor-calls
+++ a/arch/powerpc/mm/book3s64/pgtable.c
@@ -450,7 +450,6 @@ void pmd_fragment_free(unsigned long *pm
 
 	BUG_ON(atomic_read(&ptdesc->pt_frag_refcount) <= 0);
 	if (atomic_dec_and_test(&ptdesc->pt_frag_refcount)) {
-		pagetable_dtor(ptdesc);
 		pagetable_free(ptdesc);
 	}
 }
--- a/arch/powerpc/mm/pgtable-frag.c~mm-remove-redundant-pagetable_dtor-calls
+++ a/arch/powerpc/mm/pgtable-frag.c
@@ -26,7 +26,6 @@ void pte_frag_destroy(void *pte_frag)
 	/* We allow PTE_FRAG_NR fragments from a PTE page */
 	if (atomic_sub_and_test(PTE_FRAG_NR - count, &ptdesc->pt_frag_refcount)) {
 		folio_clear_active(ptdesc_folio(ptdesc));
-		pagetable_dtor(ptdesc);
 		pagetable_free(ptdesc);
 	}
 }
@@ -110,7 +109,6 @@ static void pte_free_now(struct rcu_head
 	struct ptdesc *ptdesc;
 
 	ptdesc = container_of(head, struct ptdesc, pt_rcu_head);
-	pagetable_dtor(ptdesc);
 	pagetable_free(ptdesc);
 }
 
--- a/arch/s390/include/asm/pgalloc.h~mm-remove-redundant-pagetable_dtor-calls
+++ a/arch/s390/include/asm/pgalloc.h
@@ -66,7 +66,6 @@ static inline void p4d_free(struct mm_st
 	if (mm_p4d_folded(mm))
 		return;
 
-	pagetable_dtor(virt_to_ptdesc(p4d));
 	crst_table_free(mm, (unsigned long *) p4d);
 }
 
@@ -88,7 +87,6 @@ static inline void pud_free(struct mm_st
 	if (mm_pud_folded(mm))
 		return;
 
-	pagetable_dtor(virt_to_ptdesc(pud));
 	crst_table_free(mm, (unsigned long *) pud);
 }
 
@@ -111,7 +109,6 @@ static inline void pmd_free(struct mm_st
 {
 	if (mm_pmd_folded(mm))
 		return;
-	pagetable_dtor(virt_to_ptdesc(pmd));
 	crst_table_free(mm, (unsigned long *) pmd);
 }
 
@@ -144,7 +141,6 @@ static inline pgd_t *pgd_alloc_noprof(st
 
 static inline void pgd_free(struct mm_struct *mm, pgd_t *pgd)
 {
-	pagetable_dtor(virt_to_ptdesc(pgd));
 	crst_table_free(mm, (unsigned long *) pgd);
 }
 
--- a/arch/sparc/mm/init_64.c~mm-remove-redundant-pagetable_dtor-calls
+++ a/arch/sparc/mm/init_64.c
@@ -2840,7 +2840,6 @@ static void __pte_free(pgtable_t pte)
 {
 	struct ptdesc *ptdesc = virt_to_ptdesc(pte);
 
-	pagetable_dtor(ptdesc);
 	pagetable_free(ptdesc);
 }
 
--- a/arch/x86/mm/pgtable.c~mm-remove-redundant-pagetable_dtor-calls
+++ a/arch/x86/mm/pgtable.c
@@ -156,7 +156,6 @@ static void free_pmds(struct mm_struct *
 		if (pmds[i]) {
 			ptdesc = virt_to_ptdesc(pmds[i]);
 
-			pagetable_dtor(ptdesc);
 			pagetable_free(ptdesc);
 			mm_dec_nr_pmds(mm);
 		}
_

Patches currently in -mm which might be from muchun.song@linux.dev are


