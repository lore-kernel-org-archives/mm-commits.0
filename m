Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381596;
	b=O/Kabj8YwqUgfy5EmNxSXZ4n1Sm4PBEXTkss5G36JnU/zUz/FwpHWKBejqLyDNpD9Gr+
	 O2ItA9z6d0joe/w1VjPvpsRoZd+OSIYwsHdRSL2GvinwlR3BvcfiXgWXtAjixl8hd5tld
	 j66bTEAaF1/dW4oAaIY/qmKeiVvGkTPBUIyHH+/nQQuoGrdCC3au+MUIdbP4huLr/tLk9
	 OGoTSK/REV/uAZANpxjJXSa5YD1ZdtLu7kBbQpe7k/x/dhj6eM6ww7bS3kyjPweS8HbeE
	 qLaevofONlWcspd/MTuJsbolNA7q8bhyqzyoizD+3YsMCri0rbauqxIlGN07QGRoxGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381596;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=SJzyBgpO27qEGsytfY0m8uDrqHvs0GBVxV7HyNxP3yM=;
	b=GwWdqsnvDCC0E5r1nHIxrGKtgq5Me5oIzmtfl2I9ON7zJhJzcwhbaBkZ3wODcUnNg6Xa
	 DTpCgIvcWQspZNOsbw332C8Ciw4L2zvjOWN5nwiIPLFhVgcrrrpL1T1kXPKuygdV/12mO
	 HPPWstri9I2SQvFGR9q2rjZY054Flb/DNagM+XlWf+EnNFFjypJmJNefY//Kr1NawngEy
	 Cjl5BD3tFrIECSG7UswzHC8+qhuJCNNeLMBkGIlt0+BSOZNoLxevCE93N7s80DK2v5RIm
	 LmA01HiekrtTzV+dS382Ny9rH7d+Fd4Rc5vdAd47kyrJsKMgnnNR0sl9UksgZP4QQ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MZzI+LFj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144B4606A326
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MZzI+LFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1B591F00936;
	Wed, 16 Dec 2026 00:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381595;
	bh=SJzyBgpO27qEGsytfY0m8uDrqHvs0GBVxV7HyNxP3yM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=MZzI+LFjXUJar87QNLZHHZfLOGh0G2CHXCcRtA8l+lx4OMSXNzb4UtmOKEJ6FNMtX
	 gSRnkzIBAUFMY2Oz04fSAfhW/X2TOqtC/L82Aa85rXgnOGq7hBy1TbI4GawLXH+R0u
	 rg+tm7NzNNw+GoNb9UGjDoV6LbtaRqzgbRqX9QLk=
Date: Tue, 15 Dec 2026 16:39:55 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211094320.1731184-2-songmuchun@bytedance.com>
References: <20261211094320.1731184-2-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-generalize-the-self-hosted-vmemmap-comment.patch removed from -mm tree
Message-Id: <20261216003955.D1B591F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb_vmemmap: generalize the self-hosted vmemmap comment
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-generalize-the-self-hosted-vmemmap-comment.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/hugetlb_vmemmap: generalize the self-hosted vmemmap comment
Date: Fri, 11 Dec 2026 17:43:14 +0800

Patch series "mm: Centralize vmemmap optimization code", v2.

Vmemmap optimization code is currently split between hugetlb_vmemmap.c and
sparse-vmemmap.c.  The remapping, shared-tail allocation and optimized PTE
population mechanisms belong to the common vmemmap optimization layer
rather than to HugeTLB policy or sparse vmemmap population.

Centralize these mechanics in a new mm/vmemmap-optimization.c.  The first
three patches prepare the move by making comments and helper names
generic.  The next three move the common HugeTLB and sparse-vmemmap
implementations, then localize the shared-tail helper.  The final patch
records the reviewers who have agreed to help maintain the vmemmap
optimization code.

No functional change is intended.


This patch (of 7):

The self-hosted vmemmap check is based on the natural alignment of a
large folio and the placement of vmemmap pages at the start of a
memmap-on-memory region. Neither property is specific to HugeTLB.

Update the comment to describe the alignment requirement in terms of
large folios.

No functional change.

Link: https://lore.kernel.org/20261211094320.1731184-1-songmuchun@bytedance.com
Link: https://patch.msgid.link/20261211094320.1731184-2-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>

 mm/hugetlb_vmemmap.c |    9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

--- a/mm/hugetlb_vmemmap.c~mm-hugetlb_vmemmap-generalize-the-self-hosted-vmemmap-comment
+++ a/mm/hugetlb_vmemmap.c
@@ -109,11 +109,10 @@ static int vmemmap_pmd_entry(pmd_t *pmd,
 	spin_lock(&init_mm.page_table_lock);
 	head = pmd_leaf(*pmd) ? pmd_page(*pmd) : NULL;
 	/*
-	 * Due to HugeTLB alignment requirements and the vmemmap
-	 * pages being at the start of the hotplugged memory
-	 * region in memory_hotplug.memmap_on_memory case. Checking
-	 * the vmemmap page associated with the first vmemmap page
-	 * if it is self-hosted is sufficient.
+	 * When using memmap_on_memory, vmemmap backing pages are at the start
+	 * of the hotplugged memory region. Due to the natural alignment of
+	 * large folios, it is sufficient to check whether the first vmemmap
+	 * backing page of the folio is self-hosted.
 	 *
 	 * [                  hotplugged memory                  ]
 	 * [        section        ][...][        section        ]
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch
documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch
documentation-mm-generalize-vmemmap-optimization-documentation.patch

