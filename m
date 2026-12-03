Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337377;
	b=ZO/rFW2K5ix8scTpNFtMwsFqanlAOVaplKbLI0Z2Hz8GqJzpXkOJS3uj4iHqAAXPaOdM
	 62f2wQpMWYktqxgZlwQeG+B38X6ExErF31s0v+s6WtMxeBuvavyoE26bMs4IoOlFs8j/g
	 pPtiQl6gDen49MM9sewVoWSO0VzJ0Om/AEpb+kIjz6ZHm3G1N1506h7ycXsDUXYQTHTzg
	 d1pDHe3T+sCKGMcRZvzSBTJ+VAZj6eSdGy+bAY5iWjjVlgSXITQeLu+bW7UKw1tKRhyE/
	 XwBux25oomDVgoOCcUuqIxXXz0BedN9YyU1TdW+mi5QFy4u/pX1jOrrzwzS9NYX+yGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337377;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=nna0Ye2KvHSfgoXL1b3OeVeBPeCq7HmVytKvLeBQu6I=;
	b=RAWd32jXMr4bVbXI2QXSlc2Cs1bSn2wmhX4rQxodLlFzaoPYLghwqmVlusKEzv9klUZ3
	 OAQz2TdGfZn59wjh6HDszF7AGEc1BzyNLneEMSEBbPX1A5Va3FPXBQSrBHHmJMw5Ed7sT
	 9EhwE7N6lGKVaqMvmNKO61tkU61ZNo0s+k75aIiz53VKZ1g9Lqp20ia1jvoFmgHA85OSK
	 8mJc/DFkanzF97BQf+GzLeieG8ufsCm/fAx40puaaakid4ZTNWZCrVeX+TZeK4ttPGxK/
	 WZqYkQCHbxmwjch9WdReD83ZGj6+6kz6b4v3W7bseSbhS3qHV15RyABID9atEwO7dvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=QqGFgckk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E54606A322
	for <mm-commits@vger.kernel.org>; Thu,  3 Dec 2026 22:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=QqGFgckk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB0901F000C2;
	Thu,  3 Dec 2026 22:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796337376;
	bh=nna0Ye2KvHSfgoXL1b3OeVeBPeCq7HmVytKvLeBQu6I=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=QqGFgckk5dm0122+oGmh3JvVXeDzeM1mdilCz4dsCaCcV+1lJHep9B+AMjnrdrlt7
	 CDuG7wGFmXdDyVYr0oBYHDvijLCnm29/qpOYWBbQOWkUPSwyTH4B+Y6mnklQE7SrHN
	 oV+v14hyTPFS2Su0LTcuC7VS5h3NXzg+oMJ0pKfU=
Date: Thu, 03 Dec 2026 14:36:16 -0800
To: mm-commits@vger.kernel.org,viro@zeniv.linux.org.uk,rppt@kernel.org,
	richard.henderson@linaro.org,qi.zheng@linux.dev,linmag7@gmail.com,
	julian.braha@gmail.com,joao@joaoff.com,geert@linux-m68k.org,
	catalin.marinas@arm.com,julianbraha@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203165851.2505535-1-julianbraha@gmail.com>
References: <20261203165851.2505535-1-julianbraha@gmail.com>
Subject: [obsolete] alpha-cleanup-dead-alpha_large_vmalloc.patch removed from -mm tree
Message-Id: <20261203223616.BB0901F000C2@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: alpha: cleanup dead ALPHA_LARGE_VMALLOC
has been removed from the -mm tree.  Its filename was
     alpha-cleanup-dead-alpha_large_vmalloc.patch

This patch was dropped because it is obsolete

------------------------------------------------------
From: Julian Braha <julianbraha@gmail.com>
Subject: alpha: cleanup dead ALPHA_LARGE_VMALLOC
Date: Thu,  3 Dec 2026 16:58:51 +0000

Currently, the ALPHA_LARGE_VMALLOC config option can never be enabled,
meaning that all references to it are dead code.

As Al explained [1], the code for a larger vmalloc area set up only the
first PGD slot at boot.  It added PGD entries on demand and relied on the
page fault handler to copy a missing entry into the faulting address
space.  That synchronization was racy.

The 8 GiB vmalloc area fits in one PGD slot.  callback_init() sets up that
entry at boot, and pgd_alloc() copies it into each new address space. 
Later vmalloc updates use the lower-level page tables that all address
spaces share.

Let's remove this dead option and its associated code.

This dead code was found by kconfirm, a static analysis tool for Kconfig.

Link: https://patch.msgid.link/20261203165851.2505535-1-julianbraha@gmail.com
Link: https://lore.kernel.org/all/20251130030146.GN3538@ZenIV/ [1]
Signed-off-by: Julian Braha <julianbraha@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Julian Braha <julian.braha@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>
Cc: Magnus Lindholm <linmag7@gmail.com>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: <joao@joaoff.com>

 arch/alpha/Kconfig               |   15 ---------------
 arch/alpha/include/asm/pgtable.h |    4 ----
 arch/alpha/mm/fault.c            |   24 ------------------------
 arch/alpha/mm/init.c             |   10 ++--------
 4 files changed, 2 insertions(+), 51 deletions(-)

--- a/arch/alpha/include/asm/pgtable.h~alpha-cleanup-dead-alpha_large_vmalloc
+++ a/arch/alpha/include/asm/pgtable.h
@@ -50,11 +50,7 @@ struct vm_area_struct;
 /* Number of pointers that fit on a page:  this will go away. */
 #define PTRS_PER_PAGE	(1UL << (PAGE_SHIFT-3))
 
-#ifdef CONFIG_ALPHA_LARGE_VMALLOC
-#define VMALLOC_START		0xfffffe0000000000
-#else
 #define VMALLOC_START		(-2*PGDIR_SIZE)
-#endif
 #define VMALLOC_END		(-PGDIR_SIZE)
 
 /*
--- a/arch/alpha/Kconfig~alpha-cleanup-dead-alpha_large_vmalloc
+++ a/arch/alpha/Kconfig
@@ -521,21 +521,6 @@ config ALPHA_WTINT
 
 	  If unsure, say N.
 
-# LARGE_VMALLOC is racy, if you *really* need it then fix it first
-config ALPHA_LARGE_VMALLOC
-	bool
-	help
-	  Process creation and other aspects of virtual memory management can
-	  be streamlined if we restrict the kernel to one PGD for all vmalloc
-	  allocations.  This equates to about 8GB.
-
-	  Under normal circumstances, this is so far and above what is needed
-	  as to be laughable.  However, there are certain applications (such
-	  as benchmark-grade in-kernel web serving) that can make use of as
-	  much vmalloc space as is available.
-
-	  Say N unless you know you need gobs and gobs of vmalloc space.
-
 config VERBOSE_MCHECK
 	bool "Verbose Machine Checks"
 
--- a/arch/alpha/mm/fault.c~alpha-cleanup-dead-alpha_large_vmalloc
+++ a/arch/alpha/mm/fault.c
@@ -152,10 +152,6 @@ do_page_fault(unsigned long address, uns
 	if (!mm || faulthandler_disabled())
 		goto no_context;
 
-#ifdef CONFIG_ALPHA_LARGE_VMALLOC
-	if (address >= TASK_SIZE)
-		goto vmalloc_fault;
-#endif
 	if (user_mode(regs))
 		flags |= FAULT_FLAG_USER;
 	perf_sw_event(PERF_COUNT_SW_PAGE_FAULTS, 1, regs, address);
@@ -288,24 +284,4 @@ retry:
 					       : "access violation");
 	force_sig_fault(SIGSEGV, si_code, (void __user *) address);
 	return;
-
-#ifdef CONFIG_ALPHA_LARGE_VMALLOC
- vmalloc_fault:
-	if (user_mode(regs))
-		goto do_sigsegv;
-	else {
-		/* Synchronize this task's top level page-table
-		   with the "reference" page table from init.  */
-		long index = pgd_index(address);
-		pgd_t *pgd, *pgd_k;
-
-		pgd = current->active_mm->pgd + index;
-		pgd_k = swapper_pg_dir + index;
-		if (!pgd_present(*pgd) && pgd_present(*pgd_k)) {
-			pgd_val(*pgd) = pgd_val(*pgd_k);
-			return;
-		}
-		goto no_context;
-	}
-#endif
 }
--- a/arch/alpha/mm/init.c~alpha-cleanup-dead-alpha_large_vmalloc
+++ a/arch/alpha/mm/init.c
@@ -45,12 +45,7 @@ pgd_alloc(struct mm_struct *mm)
 	ret = __pgd_alloc(mm, 0);
 	init = pgd_offset(&init_mm, 0UL);
 	if (ret) {
-#ifdef CONFIG_ALPHA_LARGE_VMALLOC
-		memcpy (ret + USER_PTRS_PER_PGD, init + USER_PTRS_PER_PGD,
-			(PTRS_PER_PGD - USER_PTRS_PER_PGD - 1)*sizeof(pgd_t));
-#else
 		pgd_val(ret[PTRS_PER_PGD-2]) = pgd_val(init[PTRS_PER_PGD-2]);
-#endif
 
 		/* The last PGD entry is the VPTB self-map.  */
 		pgd_val(ret[PTRS_PER_PGD-1])
@@ -147,9 +142,8 @@ callback_init(void * kernel_end)
 	   On systems with larger consoles, additional pages will be
 	   allocated as needed during the mapping process.
 
-	   In the case of not SRM, but not CONFIG_ALPHA_LARGE_VMALLOC,
-	   we need to allocate the PGD we use for vmalloc before we start
-	   forking other tasks.  */
+	   With or without SRM, the vmalloc PGD entry must be set up early
+	   so pgd_alloc() can copy it into each new address space.  */
 
 	two_pages = (void *)
 	  (((unsigned long)kernel_end + ~PAGE_MASK) & PAGE_MASK);
_

Patches currently in -mm which might be from julianbraha@gmail.com are


