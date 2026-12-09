Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795110;
	b=o8e00oPLpbHHK1ntP/9vW44kVksfzmp/8uziO4qyHLAtTarSGAZEV1rKts4s4Ia7N4zx
	 Uno84WQRk9YG69cF6o32AT1Hv7hbIFahlV8nH9YNpfKKvgmChHLEVCj7RMzP2ovHc9Qpg
	 0ykDWO7cCpvj8NyR6So5bCJ3zVZmM90cHMSMoot97n0qVY9QpsGFy186p7RBM8+EKb6hC
	 iFWCw6/kEbCPKpBWxCEL2nQ8iD2yjEVq4Bnc0Q65/HoGjaohHrhVegMFzabASuZVnNRyy
	 tjgUutYvS/GNI8vFRoqZWSzpKDo2FRoVOcwgdu5CrYt3+mPWV+kx0Kij6IFCfOOBzBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795110;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=yEtCoAzgnjeRR4MudM3871ctxL6HHzQfDG58iim4U1U=;
	b=elpwm8BcD/r0IhWk8yl0WHGofNpvaR3/Zw8+e6ivjzNSzjhD5pZPsIDjQuyeV1PtOepM
	 pqpMwcniejnIz7q0QS2bdcMLO6tseynz/tTlWT/U+J64pdBIHENbyz56V0Mx57NG9Abm3
	 2MX/H5q4FmFrwsVhEtemJ/Qe0hAsS0BR1FPcHiOVn7YoCYKvzA8XY0jlAkTZSibz/z+Vq
	 hKhSLRRHATJ08y5qNAFUPmwOd6D35j4ep8DWlUhvd8N8jyrfdbCR9a+ulaDaddZupQXX+
	 EDNw4kVRFIZu7NJ4RwQzH4IdtLTzbvNGu3IgFRpkFxahUihRTfFcRg+mur9qBMN+LYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TYEIiVst;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7AC606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TYEIiVst
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DE9E1F0092B;
	Wed,  9 Dec 2026 05:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795110;
	bh=yEtCoAzgnjeRR4MudM3871ctxL6HHzQfDG58iim4U1U=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=TYEIiVstG6AZwEsPtk1XV4gMz5Aq83OuCXd3tpZt0Iy7HR5bGvuietbXNEMEChyD8
	 /sd2X/5NPtniBdAiX1T9mSRMCqCvpO2sNEKRkPv5a1cxrhiw0IJgzXJ/A7D8+jiRWr
	 X9g9gMLscblDddJyWqd6GrqQwP/TAN06Q9OIvytA=
Date: Tue, 08 Dec 2026 21:45:09 -0800
To: mm-commits@vger.kernel.org,xueyuan.chen21@gmail.com,will@kernel.org,
	urezki@gmail.com,ryan.roberts@arm.com,rppt@kernel.org,npiggin@gmail.com,
	mpe@ellerman.id.au,maddy@linux.ibm.com,leo.yan@arm.com,
	jiangwenxiaomi@gmail.com,dev.jain@arm.com,david@kernel.org,
	chleroy@kernel.org,catalin.marinas@arm.com,baohua@kernel.org,
	anshuman.khandual@arm.com,andrew+kernel@donnellan.id.au,jiangwen6@xiaomi.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107134953.748622-5-jiangwenxiaomi@gmail.com>
References: <20261107134953.748622-5-jiangwenxiaomi@gmail.com>
Subject: [merged mm-stable] arm64-hugetlb-drop-the-init_mm-special-case-in-clear_flush.patch removed from -mm tree
Message-Id: <20261209054510.5DE9E1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: arm64/hugetlb: drop the init_mm special case in clear_flush()
has been removed from the -mm tree.  Its filename was
     arm64-hugetlb-drop-the-init_mm-special-case-in-clear_flush.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Wen Jiang <jiangwen6@xiaomi.com>
Subject: arm64/hugetlb: drop the init_mm special case in clear_flush()
Date: Sat, 07 Nov 2026 21:49:47 +0800

clear_flush() calls flush_tlb_kernel_range() when mm is &init_mm. This
was added by commit 06fc959fcff7 ("arm64/mm: Support huge pte-mapped
pages in vmap") because vmap called set_huge_pte_at(&init_mm, ...).

Now that vmap uses vmap_pte_set_huge()/vmap_pte_clear_huge(),
mm/vmalloc.c is no longer a caller of set_huge_pte_at() on arm64. The
only remaining callers passing &init_mm are in arch/powerpc, which uses
its own implementation. Remove the dead branch.

No functional change.

Link: https://patch.msgid.link/20261107134953.748622-5-jiangwenxiaomi@gmail.com
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Reviewed-by: Dev Jain <dev.jain@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Anshuman Khandual <anshuman.khandual@arm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Xueyuan Chen <xueyuan.chen21@gmail.com>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Andrew Donnellan <andrew+kernel@donnellan.id.au>
Cc: Wen Jiang <jiangwenxiaomi@gmail.com>

 arch/arm64/mm/hugetlbpage.c |    5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

--- a/arch/arm64/mm/hugetlbpage.c~arm64-hugetlb-drop-the-init_mm-special-case-in-clear_flush
+++ a/arch/arm64/mm/hugetlbpage.c
@@ -206,10 +206,7 @@ static void clear_flush(struct mm_struct
 	for (i = 0; i < ncontig; i++, addr += pgsize, ptep++)
 		__ptep_get_and_clear_anysz(mm, addr, ptep, pgsize);
 
-	if (mm == &init_mm)
-		flush_tlb_kernel_range(saddr, addr);
-	else
-		__flush_hugetlb_tlb_range(&vma, saddr, addr, pgsize, TLBF_NOWALKCACHE);
+	__flush_hugetlb_tlb_range(&vma, saddr, addr, pgsize, TLBF_NOWALKCACHE);
 }
 
 void set_huge_pte_at(struct mm_struct *mm, unsigned long addr,
_

Patches currently in -mm which might be from jiangwen6@xiaomi.com are


