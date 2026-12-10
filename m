Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942372;
	b=tQ+13HRygO1kszPLbnSaNK2ICz97Ip/lUan/0wHDntu1A3uEVp1PXM7GOD0jQsfRa0S1
	 dOy0YMvM3gNZyujmQkUtkZTToRoMinwUH1GCU0cBP0EHXl7nSQASjECKEP7oURHKsNPp5
	 NsSwxrdYN+czmYGbZDQum0f2LmvNjH6MLQumoJoxxoBmF8Xss1gss2Hg5qeHObnwGJmF1
	 EmQu1LBnF186td2WCIaVCUPHjRFFA9QRn66y14uHR5kdLXx7qsRAghJC7g+J8x4aY4EZ2
	 Frq1CS3Dtgd+W2rcTr+DdOsWW0ND2kyQ2cMcNa98new7CtUwrHncHtBX/lDPqadxYKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942372;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=8Xi41q67wImwfSxNFhTxbNzt3/L1GWnbZE8/nVbr5qY=;
	b=gwFj2Aa9rRyFD7MzN1xLVkXEIy3w/8KSPWphEl5ylb7NEK/FuKBvUtV3pAtDSjmvbnpM
	 b+cviNS2xzYBe9waEdLU6PQ+yrXgywab2hlHjM2phVhWi/AB6SeeSJZnHsG4RFL0byNpC
	 l3dYA36cCFU3cOFre4SrVa1qWOL/CCJY96loI1sMtv/UC2yl2Dl0/SyA7VQrHkWHujB6G
	 uhtBfASEuX2wf37g2ztMN9Wm80v24jwHaMml+OWXfJNXid1/vuL/279aEwGrim3VC2Nie
	 zjpHEl709B/VWbyJQfjqOzSKDMzj9yLw3ZlRp5KyHcw+QI5sfIIngVrVvbJuTeo5cJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Y+wLfZCD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D80F606A32F;
	Thu, 10 Dec 2026 22:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Y+wLfZCD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46BE01F00936;
	Thu, 10 Dec 2026 22:39:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942372;
	bh=8Xi41q67wImwfSxNFhTxbNzt3/L1GWnbZE8/nVbr5qY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Y+wLfZCDPIz4RaaO2Dj+yZymFAWHCTznzinmhe8w65xf83uy/W+NAQCdf4c6ncNW7
	 FGGstmjJF4Oc/wXsHrMu7G4RUq7LJ5PS5LIFBXYHkCczMTe8Wj1iiybjfjjDeYmR3Y
	 o9TkSXFUDPgP572NNVooE10d0wDorLOWa38NisN4=
Date: Thu, 10 Dec 2026 14:39:31 -0800
To: mm-commits@vger.kernel.org,wangkefeng.wang@huawei.com,
	stable@vger.kernel.org,osalvador@suse.de,osalvador@kernel.org,
	muchun.song@linux.dev,lance.yang@linux.dev,fvdl@google.com,david@kernel.org,
	azpijr@gmail.com,akpm@linux-foundation.org,zhengqi.arch@bytedance.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <6866920502a4eaafd99a9e272df572e3a7d3da4e.1794907279.git.zhengqi.arch@bytedance.com>
References: <6866920502a4eaafd99a9e272df572e3a7d3da4e.1794907279.git.zhengqi.arch@bytedance.com>
Subject: [merged mm-stable] x86-hugetlb-disable-default-cma-reservations-on-32-bit-kernel.patch removed from -mm tree
Message-Id: <20261210223932.46BE01F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: x86: hugetlb: disable default CMA reservations on 32-bit kernel
has been removed from the -mm tree.  Its filename was
     x86-hugetlb-disable-default-cma-reservations-on-32-bit-kernel.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Qi Zheng <zhengqi.arch@bytedance.com>
Subject: x86: hugetlb: disable default CMA reservations on 32-bit kernel
Date: Tue, 17 Nov 2026 17:33:57 +0800

Patch series "mm: hugetlb: fix CMA-related issues", v5.

This series fixes three CMA-related issues in HugeTLB reservation,
long-term pinning and allocation:

 - Avoid ineffective CMA reservations on 32-bit x86 kernels running on
   CPUs that advertise 1 GiB page support.
 - Allow long-term pins of explicitly CMA-allocated HugeTLB folios,
   which already own the CMA memory.
 - Preserve the caller's GFP mask when allocating from CMA.


This patch (of 3):

A 32-bit x86 kernel can run on a 64-bit-capable CPU advertising GBPAGES.
arch_hugetlb_cma_order() checks only this feature and returns a nonzero
order, although gigantic HugeTLB support on x86 requires CONFIG_X86_64.
Specifying hugetlb_cma= can therefore reserve a CMA area that cannot
serve the intended gigantic HugeTLB allocations.

On non-PAE kernels, the folded PUD_SHIFT yields a 4 MiB order, which is
equal to MAX_PAGE_ORDER. With CONFIG_DEBUG_VM enabled, this triggers the
VM_WARN_ON(order <= MAX_PAGE_ORDER) check in hugetlb_cma_reserve(),
warning that hugetlb_cma is attempting to reserve a non-gigantic order.

Require CONFIG_X86_64 as well as GBPAGES when selecting the default CMA
order to avoid these ineffective reservations.

Link: https://lore.kernel.org/cover.1794907279.git.zhengqi.arch@bytedance.com
Link: https://patch.msgid.link/6866920502a4eaafd99a9e272df572e3a7d3da4e.1794907279.git.zhengqi.arch@bytedance.com
Fixes: cf11e85fc08c ("mm: hugetlb: optionally allocate gigantic hugepages using cma")
Signed-off-by: Qi Zheng <zhengqi.arch@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Acked-by: Oscar Salvador <osalvador@suse.de>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
  Link: https://lore.kernel.org/20261119004339.98c7e39ba863695691c7b921@linux-foundation.org
Cc: David Hildenbrand <david@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Frank van der Linden <fvdl@google.com>
Cc: "Oscar Salvador (SUSE)" <osalvador@kernel.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>
Cc: <stable@vger.kernel.org>

 arch/x86/mm/hugetlbpage.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/x86/mm/hugetlbpage.c~x86-hugetlb-disable-default-cma-reservations-on-32-bit-kernel
+++ a/arch/x86/mm/hugetlbpage.c
@@ -45,7 +45,7 @@ arch_initcall(gigantic_pages_init);
 
 unsigned int __init arch_hugetlb_cma_order(void)
 {
-	if (boot_cpu_has(X86_FEATURE_GBPAGES))
+	if (IS_ENABLED(CONFIG_X86_64) && boot_cpu_has(X86_FEATURE_GBPAGES))
 		return PUD_SHIFT - PAGE_SHIFT;
 
 	return 0;
_

Patches currently in -mm which might be from zhengqi.arch@bytedance.com are


