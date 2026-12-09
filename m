Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795116;
	b=Dd+Zofq0ik7CCwTMhrt6McP+OTAKzzohR01/SLDHdS20+KSZYIsoRmdCOEyCkVMx05XI
	 jJIEWJgw2l6m0s8BUAvhOJU8kwQowt/DPNiluKNm/2/xk55jzCIesJfwnvMtxbxWhLIBR
	 3MnXpijxn146JU0RRN7Uje5a0jKv56FnhiquGUHu5LBJCUsGRtu0BAsJ9+sdAEnaQwUeE
	 SNK8xv9Bl1vatKp5wFEZkq/XDOzlZIWUqfzDtimOgqTYuWVJtIw8pL6boaWytO3nxU85P
	 yCZhXMS4OMhgbQeN+fnNhPNmaq91cdH1lMP1dkjXtpi67Cwys7HSa/w6W87rOx2HSVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795116;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=CKAQFItNNkbIdOEfsL0j6t9Ev7RXkmRV3MfNwDrAH44=;
	b=C7zxLPWhYC5NlRtxImLZXpLSZRcrPggTVwfhz+kz86SSNQMVLNnqEjhF8feyGuTH9Aks
	 Ip2qwGNcjy5osxs4u0FtlHsVArcK0pB2tit4WiTpk+gWxGd7yogshEGk1AlcMsXwPbWCj
	 N1xL4anZtYsAqJF6hGEocYvasG0WFNLzSlljl1P4a9Eucb/DomvJ+LWyEO0FCkK7aMGGn
	 RoE2+jg3xDlj2/OUeTNOzWjxzc5gTNEqeHUXjV7y6uXnawJajJ4/sTOyyF3iGo8iEE/I/
	 AHmDdwJGgyOdAOaCcmvDFNvGgdW+YZmPnwK5i31rbW+cx646k9QQPhOC0hFNThjMmsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LiLSnGTi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910B0606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LiLSnGTi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604BB1F0092B;
	Wed,  9 Dec 2026 05:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795116;
	bh=CKAQFItNNkbIdOEfsL0j6t9Ev7RXkmRV3MfNwDrAH44=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=LiLSnGTip/fp3eyFu2Z+OcxJCXPlbM028rETAKmkgt+bk/9nAzLi/KjB5TlMI33t0
	 H8fZxHq8fQoNLR6zz6bLFsSiiqcDJWJFWB6Py11uQenoyYqFtG+HDYjovPUnOcQkQ8
	 AsHpsYrdJE9iX3w515wJWJfGFmPQL+uh+wO0Fk8c=
Date: Tue, 08 Dec 2026 21:45:15 -0800
To: mm-commits@vger.kernel.org,xueyuan.chen21@gmail.com,will@kernel.org,
	urezki@gmail.com,ryan.roberts@arm.com,rppt@kernel.org,npiggin@gmail.com,
	mpe@ellerman.id.au,maddy@linux.ibm.com,leo.yan@arm.com,
	jiangwenxiaomi@gmail.com,dev.jain@arm.com,david@kernel.org,
	chleroy@kernel.org,catalin.marinas@arm.com,baohua@kernel.org,
	anshuman.khandual@arm.com,andrew+kernel@donnellan.id.au,jiangwen6@xiaomi.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107134953.748622-9-jiangwenxiaomi@gmail.com>
References: <20261107134953.748622-9-jiangwenxiaomi@gmail.com>
Subject: [merged mm-stable] mm-vmalloc-extract-vm_shift-to-consolidate-mapping-shift-selection.patch removed from -mm tree
Message-Id: <20261209054516.604BB1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vmalloc: extract vm_shift() to consolidate mapping shift selection
has been removed from the -mm tree.  Its filename was
     mm-vmalloc-extract-vm_shift-to-consolidate-mapping-shift-selection.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Wen Jiang <jiangwen6@xiaomi.com>
Subject: mm/vmalloc: extract vm_shift() to consolidate mapping shift selection
Date: Sat, 07 Nov 2026 21:49:51 +0800

Extract the vmalloc mapping shift selection from
__vmalloc_node_range_noprof() into vm_shift(), preparing for reuse by the
vmap batching path.

No functional change.

Link: https://patch.msgid.link/20261107134953.748622-9-jiangwenxiaomi@gmail.com
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Dev Jain <dev.jain@arm.com>
Tested-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
  Link: https://lore.kernel.org/20261107134953.748622-9-jiangwenxiaomi@gmail.com
Tested-by: Leo Yan <leo.yan@arm.com>
  Link: https://lore.kernel.org/20261107134953.748622-9-jiangwenxiaomi@gmail.com
Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Reviewed-by: Dev Jain <dev.jain@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: Barry Song <baohua@kernel.org>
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

 mm/vmalloc.c |   14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

--- a/mm/vmalloc.c~mm-vmalloc-extract-vm_shift-to-consolidate-mapping-shift-selection
+++ a/mm/vmalloc.c
@@ -3617,6 +3617,14 @@ void vunmap(const void *addr)
 }
 EXPORT_SYMBOL(vunmap);
 
+static inline unsigned int vm_shift(pgprot_t prot, unsigned long size)
+{
+	if (arch_vmap_pmd_supported(prot) && size >= PMD_SIZE)
+		return PMD_SHIFT;
+
+	return arch_vmap_pte_supported_shift(size);
+}
+
 /**
  * vmap - map an array of pages into virtually contiguous space
  * @pages: array of page pointers
@@ -4136,11 +4144,7 @@ void *__vmalloc_node_range_noprof(unsign
 		 * supporting them.
 		 */
 
-		if (arch_vmap_pmd_supported(prot) && size >= PMD_SIZE)
-			shift = PMD_SHIFT;
-		else
-			shift = arch_vmap_pte_supported_shift(size);
-
+		shift = vm_shift(prot, size);
 		align = max(original_align, 1UL << shift);
 	}
 
_

Patches currently in -mm which might be from jiangwen6@xiaomi.com are


