Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942349;
	b=wViCmyBLq7ClCohu4d3gxdilk1KLCqolqw8vkaKfBEf0v4TpOUOtk2sJd+9U1qtvgS2n
	 YzKk+pkFzxloV2JJYkmviuOCnudARkbnVuzNoGq6U9oD+0W4J/S6+K3AL+QY/jXO7V5st
	 msFjnzwgkD/WYh2IoYF1s1x/ZCSC8Giai93a9Fl965gaIUaOi5ilhlGDTtLUDHPtYJz06
	 pZR9dlZTT26N2s7CtJ/3PHD6yZMYzOXeHEcJqy82LFdTS68dqXKYSemZ3K1DE4mibvNas
	 3XThRZ8XgsDVlxk1aUpJgOrhHDjtFX7GYfLoUfOsCX2d9THkWeBME3kwiKJhWXA5zlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942349;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=kvs8VN4h6GhXqgGg1bSNJeV788Lw/42TP3zH3RA2Wlc=;
	b=pOfwsBh0xyw9dM1QHbRkl5TYNHWozlkvDIgWauu6Ib0nIA6fYMiAFxXaNv+CYOgtOHFl
	 LcKKhU3rPLRONY4Bb+9J4j7mI/A4Xmf6UEd90qAfF9x47MP9DdA0Gh8vunMJUdRQtz2lg
	 4aaT+7ZCs6gQurrSV1EgVfh9nKssK/qdrwES/90ble55auuEWxJQSvHvA7ICwP2jkG8aM
	 jpERETOlmIBAXM6OJJTuB6FNvRl6WSVoZM7Nrdw//7sWBIzusqAu6e0AcNztvmumNqasz
	 gI418a4hDoXNKEOpDvIXhe7Qp7jTNiupCgd9+Z2KZq2LA6twWsXPH5Gr2JeLybbPWRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kagcJy9i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0526E606A329;
	Thu, 10 Dec 2026 22:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kagcJy9i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C41C41F0092B;
	Thu, 10 Dec 2026 22:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942348;
	bh=kvs8VN4h6GhXqgGg1bSNJeV788Lw/42TP3zH3RA2Wlc=;
	h=Date:To:From:Subject;
	b=kagcJy9iOThu9q3pTJeTTeE1RWNpFGZpDVulhlsaubIhrJx5pn6sKYOUItIsqmopF
	 go34FRpjaUFgjdfn1mpqej0MlXUHEYM0fT18bnyH5td6u9VGoq6F1xsxwwy17+gv5K
	 F9dhcRKEAAFsPgOyP0CHeQmxpBuY33tWd6Vg0E4g=
Date: Thu, 10 Dec 2026 14:39:08 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,rppt@kernel.org,
	ljs@kernel.org,leon@kernel.org,kas@kernel.org,jgg@ziepe.ca,jgg@nvidia.com,
	david@kernel.org,dave.hansen@linux.intel.com,bp@alien8.de,apopple@nvidia.com,
	gourry@gourry.net,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] mm-hmm-reject-shadow-stack-mappings.patch removed from -mm tree
Message-Id: <20261210223908.C41C41F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hmm: reject shadow-stack mappings
has been removed from the -mm tree.  Its filename was
     mm-hmm-reject-shadow-stack-mappings.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Gregory Price (Meta)" <gourry@gourry.net>
Subject: mm/hmm: reject shadow-stack mappings
Date: Fri, 13 Nov 2026 14:55:36 -0500

On x86, a shadow-stack PTE has its ordinary write bit clear.  The CPU
rejects ordinary stores, but pte_write() reports it writable because
shadow-stack instructions can write it.  HMM consequently sets
HMM_PFN_WRITE.  Nouveau uses that flag for GPU write permission, and
RDMA on-demand paging can use it to grant device write permission to a
registered memory region.  A device, or an RDMA peer with write access
to that region, can then overwrite the process's shadow stack,
potentially corrupting return addresses or bypassing that protection.

Reject shadow-stack VMAs in hmm_vma_walk_test(), including read access.
A requested fault returns -EFAULT; a snapshot records HMM_PFN_ERROR.

Link: https://lore.kernel.org/20261113195536.2660763-1-gourry@gourry.net
Link: https://lore.kernel.org/linux-mm/20261111-mason-migrate-et-al-fixes-v1-10-3d2454362e8d@kernel.org/
Fixes: 54007f818206 ("mm: Introduce VM_SHADOW_STACK for shadow stack memory")
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Alistair Popple <apopple@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/hmm.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/hmm.c~mm-hmm-reject-shadow-stack-mappings
+++ a/mm/hmm.c
@@ -597,6 +597,7 @@ static int hmm_vma_walk_test(unsigned lo
 	struct vm_area_struct *vma = walk->vma;
 
 	if (!(vma->vm_flags & (VM_IO | VM_PFNMAP)) &&
+	    !vma_test_single_mask(vma, VMA_SHADOW_STACK) &&
 	    vma->vm_flags & VM_READ)
 		return 0;
 
@@ -608,6 +609,8 @@ static int hmm_vma_walk_test(unsigned lo
 	 * allow write access either. HMM does not support architectures that
 	 * allow write without read.
 	 *
+	 * Devices must not gain ordinary write access to shadow stacks.
+	 *
 	 * If a fault is requested for an unsupported range then it is a hard
 	 * failure.
 	 */
_

Patches currently in -mm which might be from gourry@gourry.net are


