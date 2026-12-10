Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942410;
	b=rEW/o8PUkmp+FHi6Eo1vPcP1lnnypoZOffjhtmuLKIuFHM4QTpX7YKnCrlECzn11D/B+
	 2+FGIPNb50tmoknGO1kKWPkmupHtmta6mz08oMexHuxvbeyH62Y5g1RpT/s3pMyl0eBhN
	 ffgTCPH8Rq/CC/PmolX8Y8LqN2+m2Z+e4XlDM5TtweR5XpOSSEIFD0/jbKP0h2bIU2qK6
	 sO0YGGxCUQsTlAyT3e01QADNPsN0j+U8YWoO/H+9ddjPHUAgvsFVR2wLR9CZkfGzLi0rE
	 ztJk/Ze6t4hbfTXgJslb9revyLw78J3Y8K26Qs/fcE+toRUGF7bURObSgehTYykmZgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942410;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Ub9qBT/D0cp0FDwL+fEFuysM7abtNlAeOCCzuNPgw8s=;
	b=K9eZ0BuPalSE5kEU4WB1K1P11uiNsgKqJvyqdJSPBn93GOvmrm7ssFukhvRTmagYsOV2
	 GtgpHmPVZfEMRC708X4x1Zn23nz8TKHVzyrpHcgP2/1jV8NOhSM/Yax8DwbvL7yASiJK9
	 inj+ruJEaSkkpSRUkZUxfnScf2BgrmJt9cuXm8P7vBFOxlkrCBlCMFCNY23RlxLJt4977
	 p4A1h+PCirQ9P9kivPxJSrFllE/2xUIAqJkQi6rV6GMz4WsRqeeeNwoiUdy58HH28XyXy
	 0Z8vODYwYa2Q/K62i0p9c7vacQxDka4k60xRWkv3kinRvmsFzHwCQmgGbeFuFtYSOnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DuSZHkwb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3477E606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DuSZHkwb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0BD31F00A07;
	Thu, 10 Dec 2026 22:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942410;
	bh=Ub9qBT/D0cp0FDwL+fEFuysM7abtNlAeOCCzuNPgw8s=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DuSZHkwbLpz+AhqLezH3P7/O5MW6c1XVrB7H6ENPtDUKZxeAZ3zE3xKiK17587PeH
	 bms0nlfiYTf281VkpaHRFV62m/9x51zSAEtMmkLKDWVjbXrjnibk9fcB+ZQDnJiJrS
	 TOBHgFaBOUuJOxjxMW6ZrAByj/kgii6z2auNPVVo=
Date: Thu, 10 Dec 2026 14:40:09 -0800
To: mm-commits@vger.kernel.org,urezki@gmail.com,azpijr@gmail.com,
	liuye@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261029-vmalloc_remap-v2-1-c4705cbf26c2@linux.dev>
References: <20261029-vmalloc_remap-v2-1-c4705cbf26c2@linux.dev>
Subject: [merged mm-stable] mm-vmalloc-drop-vm_dma_coherent-from-remap_vmalloc_range_partial.patch removed from -mm tree
Message-Id: <20261210224009.F0BD31F00A07@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vmalloc: drop VM_DMA_COHERENT from remap_vmalloc_range_partial
has been removed from the -mm tree.  Its filename was
     mm-vmalloc-drop-vm_dma_coherent-from-remap_vmalloc_range_partial.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Ye Liu <liuye@kylinos.cn>
Subject: mm/vmalloc: drop VM_DMA_COHERENT from remap_vmalloc_range_partial
Date: Thu, 29 Oct 2026 17:19:07 +0800

Patch series "mm/vmalloc: harden remap_vmalloc_range_partial against NULL
pages", v2.

remap_vmalloc_range_partial() passes vmalloc_to_page()'s result to
vm_insert_page() unchecked, oopsing via page_folio() if the page is
NULL. The NULL case never happens today because VM_USERMAP areas keep
every page mapped, but that assumption is nowhere checked.

Patch 1 drops VM_DMA_COHERENT from the allow-list -- a dead entry (no
caller maps a DMA-coherent area through this path).

Patch 2 fails the mapping with -EINVAL instead of oopsing if
vmalloc_to_page() ever returns NULL, with a WARN to mark the broken
invariant.

Patch 1 is a behavior change (no in-tree caller affected)
Patch 2 only changes a failure path that cannot be reached today.
The two are independent.


This patch (of 2):

No caller maps a VM_DMA_COHERENT area through this path: such areas
come from dma_alloc_coherent() internals and are freed via vunmap(),
never through remap_vmalloc_range[_partial](); all 13 callers pass
vmalloc_user()/vmalloc()-backed addresses.

The flag was added in commit fe9041c245196 ("vmalloc: lift the arm
flag for coherent mappings to common code") as a mechanical
translation of ARM's VM_ARM_DMA_CONSISTENT.

Drop it so DMA-coherent areas can never enter the path.

The key point is that "previously accepted by the check" is not the same
as "previously supported behavior".  No in-tree caller passes a
VM_DMA_COHERENT area to remap_vmalloc_range[_partial](); all 13 callers
use vmalloc_user()/vmalloc() areas with VM_USERMAP.

VM_DMA_COHERENT areas come from dma_alloc_coherent() internals and are
freed via vunmap()/dma_free_coherent(), so they should not enter this
remapping path at all.  The flag was introduced by fe9041c245196 as a
mechanical translation of ARM's VM_ARM_DMA_CONSISTENT, not as an API
requirement.

So this change removes an unused/accidental allowance rather than a
supported behavior

Link: https://lore.kernel.org/20261029-vmalloc_remap-v2-0-c4705cbf26c2@linux.dev
Link: https://patch.msgid.link/20261029-vmalloc_remap-v2-1-c4705cbf26c2@linux.dev
Signed-off-by: Ye Liu <liuye@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Uladzislau Rezki (Sony) <urezki@gmail.com>

 mm/vmalloc.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/vmalloc.c~mm-vmalloc-drop-vm_dma_coherent-from-remap_vmalloc_range_partial
+++ a/mm/vmalloc.c
@@ -5041,7 +5041,7 @@ int remap_vmalloc_range_partial(struct v
 	if (!area)
 		return -EINVAL;
 
-	if (!(area->flags & (VM_USERMAP | VM_DMA_COHERENT)))
+	if (!(area->flags & VM_USERMAP))
 		return -EINVAL;
 
 	if (check_add_overflow(size, off, &end_index) ||
_

Patches currently in -mm which might be from liuye@kylinos.cn are


