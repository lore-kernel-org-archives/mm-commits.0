Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795111;
	b=j8GTqkX18z9Gc/C8g+8VUA/GiRulGXRWVyzUysigqbg9b6rhdYXqS7U3d2EJcW8EvmzN
	 MnxqgmN/GCgQyu0q504TQ1Mo3jt9oO6g+ekWmV+AZQFVayORAWgq3HdHLFwjMlyfSxKhQ
	 TadowcfMT1tuHtYW7qtYa/Tx49nqJyj5hwImTlowhRb0SwhsPKwLyIxd4xrvx7VnfT3Ic
	 6OGGDLekp8sKn6fHXobm5lse9gtj7y8u6JpOf4YGoeufcyvYcbZLDAQukv8cq5vHIC+mE
	 0TAyClj7NA58D1E2wp+Lhj2ikrqTv++RWxP0xq4mBrnBjxz8NLSI1MDQ6ZEhMPWsWlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795111;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=AFKeWlOnqBmFO9FRsRlmd9Cj1hA8uIkYTaTJf9KJCZ4=;
	b=s18Xbw8nov+a36w1X5+PI10X0r9ARDgAO5vsUiLf7uZHT9WyLwV8J2LOl1+4NrPrrEfE
	 E+EIsWLrcmJM8U8zUl4RGqLdT3XCDZ/+aG6RWlkA3n4r7Mo2VaUa/vfprOC21UEZTueIc
	 /NYV9ItInurUh7cfbq2gpLwTzlybL2IZGdEH4Ps7OtI5X5/n5j7j35qBROinA7Jk4jNQt
	 lrjpDmvcm9z7Mk0YGaj9G+qVEpmo3DVMfjuKF8ospQuOVonQ4e1E2y10WCs6WZATtIhU4
	 p+uVcWmL3Jab+4Bm/s9lBjRkDcI8u3n5RnnVTwzXIQMUaNJZRD4F/5jatBzFUi+WxYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SS71Qqvk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCB5606A333
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SS71Qqvk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ACF41F0092B;
	Wed,  9 Dec 2026 05:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795111;
	bh=AFKeWlOnqBmFO9FRsRlmd9Cj1hA8uIkYTaTJf9KJCZ4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=SS71QqvkiOLNerNZ2GDbve1hY8YZeJtHqGd1SHkXX57lkpDcaQduubG58Bcav0eoU
	 BUaBQ03saw9j0OGpt7YH3cABS6MxbDOXH6y3OHsZUpwvclgw3Y4y2HQddHosox3LWe
	 NciBdTKbOAA9DxDovC21eWjV5lBFnEu9ZIZ/pl0U=
Date: Tue, 08 Dec 2026 21:45:11 -0800
To: mm-commits@vger.kernel.org,xueyuan.chen21@gmail.com,will@kernel.org,
	urezki@gmail.com,ryan.roberts@arm.com,rppt@kernel.org,npiggin@gmail.com,
	mpe@ellerman.id.au,maddy@linux.ibm.com,leo.yan@arm.com,
	jiangwenxiaomi@gmail.com,jiangwen6@xiaomi.com,dev.jain@arm.com,
	david@kernel.org,chleroy@kernel.org,catalin.marinas@arm.com,
	anshuman.khandual@arm.com,andrew+kernel@donnellan.id.au,baohua@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107134953.748622-6-jiangwenxiaomi@gmail.com>
References: <20261107134953.748622-6-jiangwenxiaomi@gmail.com>
Subject: [merged mm-stable] arm64-vmalloc-allow-arch_vmap_pte_range_map_size-to-batch-multiple-cont_pte.patch removed from -mm tree
Message-Id: <20261209054511.8ACF41F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: arm64/vmalloc: allow arch_vmap_pte_range_map_size() to batch multiple CONT_PTE
has been removed from the -mm tree.  Its filename was
     arm64-vmalloc-allow-arch_vmap_pte_range_map_size-to-batch-multiple-cont_pte.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: arm64/vmalloc: allow arch_vmap_pte_range_map_size() to batch multiple CONT_PTE
Date: Sat, 07 Nov 2026 21:49:48 +0800

Allow arch_vmap_pte_range_map_size to batch across multiple CONT_PTE
blocks, reducing both PTE setup and TLB flush iterations.

Previously the function returned a single CONT_PTE_SIZE for an aligned
range, so the caller mapped one CONT_PTE block per iteration. Now, for a
CONT_PTE_SIZE-aligned range, it returns the largest CONT_PTE-aligned size
that fits within both the remaining range and the caller's max_page_shift,
so a single vmap_pte_set_huge() call installs several CONT_PTE blocks at
once.

Link: https://patch.msgid.link/20261107134953.748622-6-jiangwenxiaomi@gmail.com
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
  Link: https://lore.kernel.org/20261107134953.748622-6-jiangwenxiaomi@gmail.com
Tested-by: Leo Yan <leo.yan@arm.com>
  Link: https://lore.kernel.org/20261107134953.748622-6-jiangwenxiaomi@gmail.com
Reviewed-by: Dev Jain <dev.jain@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: Uladzislau Rezki (Sony) <urezki@gmail.com>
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

 arch/arm64/include/asm/vmalloc.h |   12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

--- a/arch/arm64/include/asm/vmalloc.h~arm64-vmalloc-allow-arch_vmap_pte_range_map_size-to-batch-multiple-cont_pte
+++ a/arch/arm64/include/asm/vmalloc.h
@@ -23,10 +23,12 @@ static inline unsigned long arch_vmap_pt
 						unsigned long end, u64 pfn,
 						unsigned int max_page_shift)
 {
+	unsigned long size;
+
 	/*
-	 * If the block is at least CONT_PTE_SIZE in size, and is naturally
-	 * aligned in both virtual and physical space, then we can pte-map the
-	 * block using the PTE_CONT bit for more efficient use of the TLB.
+	 * If the range is at least CONT_PTE_SIZE and naturally aligned in both
+	 * virtual and physical space, return the largest CONT_PTE-aligned size
+	 * that fits, for more efficient use of the TLB.
 	 */
 	if (max_page_shift < CONT_PTE_SHIFT)
 		return PAGE_SIZE;
@@ -40,7 +42,9 @@ static inline unsigned long arch_vmap_pt
 	if (!IS_ALIGNED(PFN_PHYS(pfn), CONT_PTE_SIZE))
 		return PAGE_SIZE;
 
-	return CONT_PTE_SIZE;
+	size = min(end - addr, 1UL << max_page_shift);
+	size = round_down(size, CONT_PTE_SIZE);
+	return size;
 }
 
 #define arch_vmap_pte_range_unmap_size arch_vmap_pte_range_unmap_size
_

Patches currently in -mm which might be from baohua@kernel.org are

mm-mglru-avoid-placing-rejected-folios-below-populated-gen.patch
mm-mglru-run-aging-when-one-type-is-drained.patch
mm-mglru-run-aging-when-one-type-is-drained-fix.patch
mm-mglru-restrict-eviction-accounting-to-eligible-zones.patch
mm-mglru-reduce-lru-lock-contention-by-shrinking-folio-batches-in-inc_min_seq.patch
mm-mglru-make-swappiness=1-file-reclaim-more-aggressive.patch
mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command-fix.patch

