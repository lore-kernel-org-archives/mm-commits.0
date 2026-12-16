Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381622;
	b=R3k2BZb8CJuK2fnFd2q04McEDxsbmDeuz5ml0DcvfpCsq85fopbGzSJc22d5SpWZ21Q/
	 RX+N1a5AKGSDUuo5h/3jSgDAfm6ckkYv6EKMhjdxIw31ghCVdAzmR7WqrHjIB6PB1p2EL
	 A7Cttmyi6UqmHAjSjARXlQHovimdkeZwPaipDoIvAvt95XwnqTjPwciUds7jaKcSk8wrc
	 y4QJLy4LrYEuSeJZCZe8qpfIlfNC3xulA94uo6vd+TN0z+0WNxgkWFPVdetFjkdpF35Zk
	 linKx9ob+WBo7Cj7m6fWQyM8z8R6FuRzVTNjos2HjggPEQeZCuJxLJDJ5Iuy/wkTVAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381622;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=U4xx82Xa0bg4l/u8ajQ1r2x9FVswpROP2gM+QcwGBVQ=;
	b=OlQfWK2OmrwZCB+2iBWBkrxTjFm7aMUiF2QaXo6pNeW8mXByaiTy/ztMXRJpfbGtaoFI
	 XOghrKss/oYTN7SxpLklQh/mjFUSXngPPmAVmnhs2/TiKpc80CiIr+5JCtnM6fOC/41jP
	 c3DY1+ZqbtahFNGVdj5aBCjiam9HLIIL+JXvQtqVcBCDPNUzlLlrM6z1pjqxWt2T2rwNu
	 uuDb1VLWkM7uYdLYQCwosI9batdPRUWyWDmZG/gSSszkHSH3iLm6nQh088L/Mn7CebwbU
	 hpoBJMb6S8wL6WB9wdXNPJefTLykufg1o2bwj41CINvHShxXkm7ymKc2oQV+sFIjpdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="Mxuo/ekV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7D2606A31F
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Mxuo/ekV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 269DC1F01562;
	Wed, 16 Dec 2026 00:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381622;
	bh=U4xx82Xa0bg4l/u8ajQ1r2x9FVswpROP2gM+QcwGBVQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Mxuo/ekVjieY0Qd6GBzfA8eNz4zSE52V8DeANTcZ6nIoJ1DHVmoNUyUxOwAVp7l55
	 a2yo9mA8Hja6re41cycMmn0JcJzjcHNgH/zSW/x6MUmLp+Jqhvh6rMXdVmdEUZQzLu
	 jw/1pSbtIS5vcEkJOGmm3Tuep68V3YTVS1jLBZ/A=
Date: Tue, 15 Dec 2026 16:40:21 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,osalvador@kernel.org,lance.yang@linux.dev,
	glider@google.com,elver@google.com,dvyukov@google.com,david@kernel.org,
	chris@chrisdown.name,songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261213104508.883929-1-songmuchun@bytedance.com>
References: <20261213104508.883929-1-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-hugetlb_vmemmap-disable-hvo-with-kmsan.patch removed from -mm tree
Message-Id: <20261216004022.269DC1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb_vmemmap: disable HVO with KMSAN
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_vmemmap-disable-hvo-with-kmsan.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
Reviewed-by: Alexander Potapenko <glider@google.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Marco Elver <elver@google.com>
Cc: Dmitry Vyukov <dvyukov@google.com>
Cc: Chris Down <chris@chrisdown.name>

 fs/Kconfig |    1 +
 1 file changed, 1 insertion(+)

--- a/fs/Kconfig~mm-hugetlb_vmemmap-disable-hvo-with-kmsan
+++ a/fs/Kconfig
@@ -278,6 +278,7 @@ config HUGETLB_PAGE_OPTIMIZE_VMEMMAP
 	def_bool HUGETLB_PAGE
 	depends on ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP
 	depends on SPARSEMEM_VMEMMAP
+	depends on !KMSAN
 	select VMEMMAP_OPTIMIZATION
 
 config HUGETLB_PMD_PAGE_TABLE_SHARING
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch
documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch
documentation-mm-generalize-vmemmap-optimization-documentation.patch

