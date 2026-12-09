Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795123;
	b=c+T9jMSu5MmeIiEv97/fyPllYa9phFrkGqA3REPX9Jb0TvsNvqajzAM7p+9u1knfwcTl
	 kPPJlg8hyLWKmVKQnzTwIfC1eMgM251tOs8TlfH81dRjjDdTkFovC+aLYrkQvQvhMR/CM
	 OudHZ+kQtqFszBFL7/Ai7H5UBqVH8YugjthXx4IVlFi+7+YiKIAYvjgDDQKqEsAJStNzs
	 g8FMLSb7k6bUVDeQe/HXKvKq/Nx2qvFGMmRdeyaViX/AznMCvBRIaZCBoP/KhP/BMYuJq
	 oBJBl+DCd6Tlro9tiZ1FOMKalnNF8jA7cPWcAo/WBKKFNeawetXpo3i2E/kUFIZXXdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795123;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=CEQMj4i8dSiqYPHQMWhgLgCk/2bSjZFKENph+cb6yNQ=;
	b=O/gA5/dlcVcrGUuyCBQyPoLvSupgw07vLKFAIrcyn6Wf4u1OXvpgTXH0+bRRlWqoDO+z
	 vdbJQ5DmJzH3LKdKvuvNtO3yTWF2BTb2rgzVqhOlHJyw6uBEyx6WLWp7+sORQuLKVPFuY
	 349qeP0Bfs/21KMe1Z7wUaid9K/wgWjbPyO5ljAYrEwO/gUo2oJ/Z4GmVsuKyGS3nwrrO
	 SWkYvepfYRglirpWXfYll5AB6M2FDV3EkICy47Mje+KsuSU+6KrRkcWYhu/u3Bq4catNC
	 0tKME6ni6ByIXVvuiKvc5ewT2hO5e0Pms1aJlaxMEvUXE8tzntAZQLPWY/acCCs/MfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Pz6Xxy9i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64631606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Pz6Xxy9i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 341F81F00936;
	Wed,  9 Dec 2026 05:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795123;
	bh=CEQMj4i8dSiqYPHQMWhgLgCk/2bSjZFKENph+cb6yNQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Pz6Xxy9i7RXPyEIFyCupky/OnsqACB1vRMv0OeaLAJXYnAg8E6ZzdKT2Nb6Lf2HWg
	 SFEtfdefUgeFsYIgbY/ComSn4Ta1Z2Mrfi57yEqFOC7vjEWRdFiQKCqs/K+e5oQNkD
	 1WsRFPppzSV44Z+ch8WBS1z+aFz6X0imVcI0avIc=
Date: Tue, 08 Dec 2026 21:45:22 -0800
To: mm-commits@vger.kernel.org,xueyuan.chen21@gmail.com,will@kernel.org,
	urezki@gmail.com,ryan.roberts@arm.com,rppt@kernel.org,npiggin@gmail.com,
	mpe@ellerman.id.au,maddy@linux.ibm.com,leo.yan@arm.com,
	jiangwenxiaomi@gmail.com,jiangwen6@xiaomi.com,dev.jain@arm.com,
	david@kernel.org,chleroy@kernel.org,catalin.marinas@arm.com,
	anshuman.khandual@arm.com,andrew+kernel@donnellan.id.au,baohua@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107134953.748622-11-jiangwenxiaomi@gmail.com>
References: <20261107134953.748622-11-jiangwenxiaomi@gmail.com>
Subject: [merged mm-stable] mm-vmalloc-align-vm_area-so-vmap-can-batch-mappings.patch removed from -mm tree
Message-Id: <20261209054523.341F81F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vmalloc: align vm_area so vmap() can batch mappings
has been removed from the -mm tree.  Its filename was
     mm-vmalloc-align-vm_area-so-vmap-can-batch-mappings.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: mm/vmalloc: align vm_area so vmap() can batch mappings
Date: Sat, 07 Nov 2026 21:49:53 +0800

Try to align the vmap virtual address to PMD_SHIFT or a larger PTE mapping
size hinted by the architecture, so contiguous pages can be batch-mapped
when setting PMD or PTE entries.  We do not expect any significant
overhead for this.

Add __get_vm_area_node_aligned_caller() as a wrapper over
__get_vm_area_node() to simplify repeated calls with fixed arguments.

Link: https://patch.msgid.link/20261107134953.748622-11-jiangwenxiaomi@gmail.com
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
  Link: https://lore.kernel.org/20261107134953.748622-11-jiangwenxiaomi@gmail.com
Tested-by: Leo Yan <leo.yan@arm.com>
  Link: https://lore.kernel.org/20261107134953.748622-11-jiangwenxiaomi@gmail.com
Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Reviewed-by: Dev Jain <dev.jain@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Anshuman Khandual <anshuman.khandual@arm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Andrew Donnellan <andrew+kernel@donnellan.id.au>
Cc: Wen Jiang <jiangwenxiaomi@gmail.com>

 mm/vmalloc.c |   36 ++++++++++++++++++++++++++++++++++--
 1 file changed, 34 insertions(+), 2 deletions(-)

--- a/mm/vmalloc.c~mm-vmalloc-align-vm_area-so-vmap-can-batch-mappings
+++ a/mm/vmalloc.c
@@ -3373,6 +3373,14 @@ struct vm_struct *get_vm_area_caller(uns
 				  NUMA_NO_NODE, GFP_KERNEL, caller);
 }
 
+static struct vm_struct *__get_vm_area_node_aligned_caller(unsigned long size,
+		unsigned long align, unsigned long flags, const void *caller)
+{
+	return __get_vm_area_node(size, align, PAGE_SHIFT, flags,
+				  VMALLOC_START, VMALLOC_END,
+				  NUMA_NO_NODE, GFP_KERNEL, caller);
+}
+
 /**
  * find_vm_area - find a continuous kernel virtual area
  * @addr:	  base address
@@ -3704,6 +3712,30 @@ out:
 	return err;
 }
 
+static struct vm_struct *vmap_get_aligned_vm_area(unsigned long size,
+		unsigned long flags, pgprot_t prot, const void *caller)
+{
+	struct vm_struct *vm_area;
+	unsigned int shift;
+
+	if (arch_vmap_pmd_supported(prot) && size >= PMD_SIZE) {
+		vm_area = __get_vm_area_node_aligned_caller(size, PMD_SIZE,
+				flags, caller);
+		if (vm_area)
+			return vm_area;
+	}
+
+	shift = arch_vmap_pte_supported_shift(size);
+	if (shift > PAGE_SHIFT) {
+		vm_area = __get_vm_area_node_aligned_caller(size, 1UL << shift,
+				flags, caller);
+		if (vm_area)
+			return vm_area;
+	}
+
+	return __get_vm_area_node_aligned_caller(size, PAGE_SIZE, flags, caller);
+}
+
 /**
  * vmap - map an array of pages into virtually contiguous space
  * @pages: array of page pointers
@@ -3742,8 +3774,8 @@ void *vmap(struct page **pages, unsigned
 		return NULL;
 
 	size = (unsigned long)count << PAGE_SHIFT;
-	area = get_vm_area_caller(size, flags | VM_UNINITIALIZED,
-				  __builtin_return_address(0));
+	area = vmap_get_aligned_vm_area(size, flags | VM_UNINITIALIZED, prot,
+					__builtin_return_address(0));
 	if (!area)
 		return NULL;
 
_

Patches currently in -mm which might be from baohua@kernel.org are

mm-mglru-avoid-placing-rejected-folios-below-populated-gen.patch
mm-mglru-run-aging-when-one-type-is-drained.patch
mm-mglru-run-aging-when-one-type-is-drained-fix.patch
mm-mglru-restrict-eviction-accounting-to-eligible-zones.patch
mm-mglru-reduce-lru-lock-contention-by-shrinking-folio-batches-in-inc_min_seq.patch
mm-mglru-make-swappiness=1-file-reclaim-more-aggressive.patch
mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command-fix.patch

