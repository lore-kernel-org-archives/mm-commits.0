Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794951;
	b=OZSjRP5PlFXqE5R6MKwuOPcQXUbDk/hVrqvr5vNXj2KEp9QvRNpHPbHfqPBc5bYfO3vr
	 RHuGw1IwijuTB32W+scevfZZczBxIPxbfbuQ1eaDLSZaPJ+Ls1WCJThE07549KyojhBzy
	 8d36nIHP6mhHvAoLixXvOspPD5ShUxyxzlKjSHmEHwOWVab0b1bQ8Vv388SCcyh8LJNUn
	 2ed/d2QFnQ/yF4xNSQliz87Igt8T2MyO4ibh1oycrCHiDm1b80+cmc9JTOIQQ8Ye5J1Bf
	 8iLE3SA32oq6wY1SeEMzi7IinUQd8la9vcQhGnjLffYDAb6ZfaMuhr8Fv8Fv7Iolk4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794951;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4sXfUU2cQv5viY6A7yvrx5LSeu/uem7IHmmRKjrjTek=;
	b=v6JqDOqFVZLVbhuLr0yY2SYV4GxyZlMX+AJaBYwJZOifRlDE5+ySYwJ1muFcGlnV4WwL
	 UeIdWoY3PbXbzBLXbZXdh2l0eMqgucKCcOvIbLaPZQVk7iclOuvvpUyHFKOv8s2z8R/Vm
	 KWRnuK0QDhmXQlfy35vPWmK6HE9IoTTmjaAxdptVRFpeMueuIGkXSRHuqTAe6gGExSrU/
	 9v4xCx3fN/zJT/wGRbNJBp+ydVigvuuj1DT9dvupHkepawd65eC5WaXFzzbRN+unr6Onk
	 etxlPQ/uS58GsuTP6gS1NKnlJeFvIMnr2NG8p6mEwKGlGrilfW521iv0JH02Y/oYDjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=QBDTWrbS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69ED9606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=QBDTWrbS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 311CF1F00936;
	Wed,  9 Dec 2026 05:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794951;
	bh=4sXfUU2cQv5viY6A7yvrx5LSeu/uem7IHmmRKjrjTek=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=QBDTWrbSq/Z/OkHtpefvFKXJG7CMCD9ZnjlRQnDNBCHtWV6cU7/NvyqoUdhtCNeB5
	 JuUROXtXdCcC38ahFTFSfu/LAbcnSj31DecKsR5SfHnr/Orwi0QHhxE0RkTji9ZMU7
	 ISn37P1xNi9TuJt7v8pXdatIrm4t5sxismX659yI=
Date: Tue, 08 Dec 2026 21:42:30 -0800
To: mm-commits@vger.kernel.org,tsbogend@alpha.franken.de,rppt@kernel.org,
	kernel@xen0n.name,james.bottomley@hansenpartnership.com,deller@gmx.de,
	david@kernel.org,chenhuacai@kernel.org,arnd@arndb.de,muchun.song@linux.dev,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261014035910.687847-2-songmuchun@bytedance.com>
References: <20261014035910.687847-2-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-generalize-kernel-pte-table-allocation.patch removed from -mm tree
Message-Id: <20261209054231.311CF1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: generalize kernel PTE table allocation
has been removed from the -mm tree.  Its filename was
     mm-generalize-kernel-pte-table-allocation.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <muchun.song@linux.dev>
Subject: mm: generalize kernel PTE table allocation
Date: Wed, 14 Oct 2026 11:59:08 +0800

Patch series "mm: Generalize page table allocation helpers".

A subsequent series will switch runtime vmemmap population to the generic
page-table allocators.  Since vmemmap tables belong to init_mm, the
allocators must select GFP_PGTABLE_KERNEL and mark the ptdesc as a kernel
page table.

Some architecture-specific allocators do not preserve both semantics. 
LoongArch and MIPS choose PMD/PUD GFP flags without checking the mm, which
can charge kernel PMD tables to a memcg and leave user PUD tables
unaccounted.  The private PMD/PUD allocators also omit kernel ptdesc
marking.

Rather than duplicate this handling in each architecture, extend the
generic PTE, PMD and PUD allocators to support architecture initialization
hooks and non-zero table orders.  LoongArch, MIPS and parisc can then drop
their private allocators and inherit the generic GFP selection and ptdesc
handling.

This series only prepares the allocation interfaces; the runtime
vmemmap conversion will be submitted separately.


This patch (of 3):

Architectures whose empty kernel PTE representation is not all zero must
initialize new kernel PTE tables.  LoongArch therefore wraps
__pte_alloc_one_kernel() solely to call kernel_pte_init().

Call the architecture initialization hook from the generic allocator so
LoongArch can use it directly. The default hook is empty, so this does not
change other architectures.

Link: https://lore.kernel.org/20261014035910.687847-1-songmuchun@bytedance.com
Link: https://patch.msgid.link/20261014035910.687847-2-songmuchun@bytedance.com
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

 arch/loongarch/include/asm/pgalloc.h |   11 -----------
 include/asm-generic/pgalloc.h        |    6 +++++-
 2 files changed, 5 insertions(+), 12 deletions(-)

--- a/arch/loongarch/include/asm/pgalloc.h~mm-generalize-kernel-pte-table-allocation
+++ a/arch/loongarch/include/asm/pgalloc.h
@@ -10,7 +10,6 @@
 
 #define __HAVE_ARCH_PMD_ALLOC_ONE
 #define __HAVE_ARCH_PUD_ALLOC_ONE
-#define __HAVE_ARCH_PTE_ALLOC_ONE_KERNEL
 #include <asm-generic/pgalloc.h>
 
 static inline void pmd_populate_kernel(struct mm_struct *mm,
@@ -45,16 +44,6 @@ extern void pagetable_init(void);
 
 extern pgd_t *pgd_alloc(struct mm_struct *mm);
 
-static inline pte_t *pte_alloc_one_kernel(struct mm_struct *mm)
-{
-	pte_t *pte = __pte_alloc_one_kernel(mm);
-
-	if (pte)
-		kernel_pte_init(pte);
-
-	return pte;
-}
-
 #define __pte_free_tlb(tlb, pte, address)	tlb_remove_ptdesc((tlb), page_ptdesc(pte))
 
 #ifndef __PAGETABLE_PMD_FOLDED
--- a/include/asm-generic/pgalloc.h~mm-generalize-kernel-pte-table-allocation
+++ a/include/asm-generic/pgalloc.h
@@ -19,6 +19,7 @@
 static inline pte_t *__pte_alloc_one_kernel_noprof(struct mm_struct *mm)
 {
 	struct ptdesc *ptdesc = pagetable_alloc_noprof(GFP_PGTABLE_KERNEL, 0);
+	pte_t *pte;
 
 	if (!ptdesc)
 		return NULL;
@@ -29,7 +30,10 @@ static inline pte_t *__pte_alloc_one_ker
 
 	ptdesc_set_kernel(ptdesc);
 
-	return ptdesc_address(ptdesc);
+	pte = ptdesc_address(ptdesc);
+	kernel_pte_init(pte);
+
+	return pte;
 }
 #define __pte_alloc_one_kernel(...)	alloc_hooks(__pte_alloc_one_kernel_noprof(__VA_ARGS__))
 
_

Patches currently in -mm which might be from muchun.song@linux.dev are


