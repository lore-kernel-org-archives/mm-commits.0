Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296434;
	b=5szzWY9z+QJKoZvYm0KDKW1/2GMfyf+lA183iXRP2/uUaSZ+taXh5dPdlc9i7QUG/4K+
	 ZwvJlyoEH6LaAnh7jWaC48kXLq9Vh2nusKLlRntIVUQZnuNNZlf5GUcMvuemx6qcZXY5t
	 SURfYXcWElfhKO49+OXmDRXl2ir44ly1MDqopvvXTn1mWgqMtOpeC5bDoLjE4nIx0GLxC
	 3y+G/cEvSgfyYF+xDu/eMh8LggqDH6NeuboIFcu9yoih+SF7xmOpQA9CSn/x0p3eqGivD
	 dq0WB8BlE+t8NkNEpo3mFK79REJEcQeR9yK0nX5fQB+jrb7gOikq8Ppi6Tr2bloycvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296434;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Kgm17W/cpcr+dj08oDcUx+yJvLiQzNX4fofP9/NWiVM=;
	b=zmGrQcx10llkUAm7dTsClYuGOlMXsyhsx2Y8FnYIR9uvvyGxBbzdxNIsOkHB1AKBO2vc
	 pyLaKPKdYTM95e3+xIsiSi3go/7cUOn06+01avhmHOLEApSZt75x46ohynJj512wGk6OG
	 utQ+Z5TSE7dmNrBDwk2EHOCcsla724IlqLIGfJaOUlYX4K1uvAtkim94CgwU5x/63s0hg
	 le3N7MRMHlCV9vTeQAvaA7zl5HW9uizkjmigktKtSypriNv0XNkjplWxIg29bqZUs51oE
	 Fw5GKAljTX3o4Q9EnSm2AOOQHVpI2HGznxTagj74xhBTvT6QuHA9nGsve1WRoc3iazw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=r6gY3a7G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16B1606A31D
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 01:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=r6gY3a7G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A16E1F01564;
	Tue, 15 Dec 2026 01:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797296433;
	bh=Kgm17W/cpcr+dj08oDcUx+yJvLiQzNX4fofP9/NWiVM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=r6gY3a7GN9S/TJdiysMMuc4mRJ7IfNJKIOdTlHyiqC9TBDaHQ2DvLYdJWJMHt66yH
	 hBbsVHgBJ2yJfi+XEFPKagACD+zKnIBgLpatwLxTsJQMImHg00B3/xlBSsy3iHfVup
	 tn9Xt6BPCyYCm4iGf3w10Qe7HPPjU7tqy4uKfQFY=
Date: Mon, 14 Dec 2026 17:00:32 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,osalvador@kernel.org,lance.yang@linux.dev,
	glider@google.com,elver@google.com,dvyukov@google.com,david@kernel.org,
	chris@chrisdown.name,songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261213104508.883929-1-songmuchun@bytedance.com>
References: <20261213104508.883929-1-songmuchun@bytedance.com>
Subject: + mm-hugetlb_vmemmap-disable-hvo-with-kmsan.patch added to mm-unstable branch
Message-Id: <20261215010033.4A16E1F01564@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb_vmemmap: disable HVO with KMSAN
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb_vmemmap-disable-hvo-with-kmsan.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb_vmemmap-disable-hvo-with-kmsan.patch

This patch will later appear in the mm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/hugetlb_vmemmap: disable HVO with KMSAN
Date: Sun, 13 Dec 2026 18:45:07 +0800

KMSAN assumes that every allocation returned by alloc_pages() has
contiguous shadow and origin metadata: kmsan_alloc_page() looks up the
metadata of the first page only and then initializes PAGE_SIZE << order
bytes from it.

HVO frees vmemmap pages backing the tail struct pages of optimized
HugeTLB folios back to the buddy allocator.  The metadata of vmemmap
pages allocated from memblock comes from
kmsan_init_alloc_meta_for_range() and is not contiguous with the
metadata of neighboring free pages.  If such pages merge with adjacent
free pages into a higher-order block, a later high-order allocation can
overwrite memory beyond the shadow and origin of the allocated block.

Keep HVO disabled when KMSAN is enabled.

Link: https://patch.msgid.link/20261213104508.883929-1-songmuchun@bytedance.com
Fixes: 4fae1d21a54a ("kmsan: fix metadata loss during HugeTLB struct page reinitialization")
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Acked-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Alexander Potapenko <glider@google.com>
Cc: Marco Elver <elver@google.com>
Cc: Dmitry Vyukov <dvyukov@google.com>
Cc: Chris Down <chris@chrisdown.name>

 fs/Kconfig |    1 +
 1 file changed, 1 insertion(+)

--- a/fs/Kconfig~mm-hugetlb_vmemmap-disable-hvo-with-kmsan
+++ a/fs/Kconfig
@@ -279,6 +279,7 @@ config HUGETLB_PAGE_OPTIMIZE_VMEMMAP
 	def_bool HUGETLB_PAGE
 	depends on ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
 	depends on SPARSEMEM_VMEMMAP
+	depends on !KMSAN
 	select VMEMMAP_OPTIMIZATION
 
 config HUGETLB_PMD_PAGE_TABLE_SHARING
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-sparse-vmemmap-use-page-table-constructors-for-runtime-tables.patch
mm-sparse-vmemmap-align-page-table-helpers-with-core-mm.patch
mm-sparse-vmemmap-introduce-vmemmap_optimizable_pte_populate.patch
mm-sparse-vmemmap-support-pmd-mappings-spanning-sections.patch
powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides.patch
powerpc-mm-fix-uninitialized-zone_device-struct-pages-with-pmds.patch
powerpc-mm-reuse-generic-hvo-vmemmap-population.patch
mm-hugetlb_vmemmap-generalize-the-self-hosted-vmemmap-comment.patch
mm-hugetlb_vmemmap-rename-vmemmap-page-list-helpers.patch
mm-hugetlb_vmemmap-rename-vmemmap-remap-lock-helpers.patch
mm-vmemmap-optimization-move-folio-vmemmap-remapping-helpers.patch
mm-vmemmap-optimization-move-common-helpers-out-of-sparse-vmemmap.patch
mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static.patch
maintainers-add-vmemmap-optimization-reviewers.patch
mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch
documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch
documentation-mm-generalize-vmemmap-optimization-documentation.patch
mm-hugetlb_vmemmap-disable-hvo-with-kmsan.patch

