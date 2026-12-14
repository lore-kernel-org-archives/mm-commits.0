Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274824;
	b=H5Z5MJf+5hzAkdsb+PQ75mn2Em4QrzNd4cmOgFtKQ7nrkaK1mLpBgUfMk6sup38jHNgl
	 a55ki4p1sfV28iN5cD4Jg5AzxEhn3/OtYRA7IZc1NkSiuP/8PPpLGvzxl7JAUZG8gSAq1
	 C0WHDfNjhHN4yt9BlDa+OAXrfVgbSai0Qb1bTUrSztHjZuCmW04NvqRpfF1//ATA74uMJ
	 2Sc7hLKfAieIZC6qEpI32n+fvWAmCfUYbAWIDgUg+gOX7E8IDtHf9o2WpO5cKnea3zqtg
	 C5GgQVKo4lfEKFgSj9ZLquKpQMcxipd/fSzcUsPRxZrCSj3nukstIZPFa+hpwSeYA+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274824;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=obqQjQRaGmtxcIPcb6VLbPckgH9WEBVwaqpf7iQXXk4=;
	b=Zmru2XM/EnYcJWJd7w4nqBO18hAluMJVO0eBz60STi04CtGG0ndZY065QuD7+duHMgpt
	 +YJW8p1eRlNbvW1Dmcmh3t/p7cYpkUlc57wrWzOZAEwfAzT+7WoLYHwQnf8po+eNQmvP0
	 RDwP7UVwpP6i/lxrV/dfT9ajSZWrqaojqfsOI5+b2lL1jsgzxqRcurmglFm4SFEg7zPaw
	 oIieCkYU2/5M9pRTsDOx5T5jxUcEXWRqw4Y4PVa1RD8Qs5MEQqWwZqitVu04Ls2IOHC1+
	 r8rqJiJoj+Pf9zbzr9GWDUwNT+2DWZsQBG2dJ1XaIEpdC4iYfD1vts+7rQHPJBw2QIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NmkhNEHA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F316606A32F
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 19:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NmkhNEHA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EF361F01564;
	Mon, 14 Dec 2026 19:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797274823;
	bh=obqQjQRaGmtxcIPcb6VLbPckgH9WEBVwaqpf7iQXXk4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=NmkhNEHAP664LhP8Bs11/zF/y9ifLV2vLU1khxFQZyFHH9CAm8QzFE/FSW7jC3tW4
	 nvAXyBOmKBjY1Key9UxlYi2ZhsJpx75NsNslvQDX0IzERS+/kDVv3o3FioZ2OV8BBt
	 XGlGN/WRVV71st8CjniwvfCg8MGB51uqVlpJX07A=
Date: Mon, 14 Dec 2026 11:00:23 -0800
To: mm-commits@vger.kernel.org,urezki@gmail.com,rppt@kernel.org,
	ljs@kernel.org,gor@linux.ibm.com,gerald.schaefer@linux.ibm.com,
	david@kernel.org,agordeev@linux.ibm.com,hca@linux.ibm.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261214183458.976462-1-hca@linux.ibm.com>
References: <20261214183458.976462-1-hca@linux.ibm.com>
Subject: + mm-vmalloc-acquire-init_mm-read-lock-in-vread_iter.patch added to mm-unstable branch
Message-Id: <20261214190023.7EF361F01564@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/vmalloc: acquire init_mm read lock in vread_iter()
has been added to the -mm mm-unstable branch.  Its filename is
     mm-vmalloc-acquire-init_mm-read-lock-in-vread_iter.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-vmalloc-acquire-init_mm-read-lock-in-vread_iter.patch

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
From: Heiko Carstens <hca@linux.ibm.com>
Subject: mm/vmalloc: acquire init_mm read lock in vread_iter()
Date: Mon, 14 Dec 2026 19:34:58 +0100

Reading /proc/kcore calls vread_iter(), which walks kernel page tables via
vmalloc_to_page() -> __vmalloc_to_page() without holding any lock.

Concurrent page table modifications, e.g. via set_memory(), can lead to
use-after-free races when page tables are collapsed / freed.

This was reported by Sashiko [1] on a patch series which enables large
vmalloc mappings for s390:

"
__set_memory() holds only init_mm.mmap_lock, while /proc/kcore reads
live vmalloc and module areas through read_kcore_iter() -> vread_iter()
-> aligned_vread_iter() -> vmalloc_to_page() without taking
init_mm.mmap_lock.  Live initialized areas such as BPF program packs
(alloc_new_pack()) call set_memory_rox() while visible to vread_iter().

CPU0 (set_memory_rox)              CPU1 (/proc/kcore)
__set_memory()                     read_kcore_iter() -> vread_iter()
  mmap_write_lock(&init_mm)          aligned_vread_iter()
  ...                                  __vmalloc_to_page()
  collapse_pmd_page()                    pmd = pmd_offset(pud, addr)
                                         ptep = pte_offset_kernel(pmd, addr)
    pmdp_replace_kernel(pmdp, ...)
    vmem_pte_free(pmd_deref(old))
                                         pte = ptep_get(ptep)
                                           <-- use-after-free
"

Address this by acquiring the mmap read lock of init_mm in vread_iter(). 
This pairs with the write lock held in the page table collapse paths (e.g.
cpa_collapse_large_pages()), similar to what x86 __text_poke() does via
poke_vmalloc_pages() when walking vmalloc pages.

Link: https://patch.msgid.link/20261214183458.976462-1-hca@linux.ibm.com
Link: https://lore.kernel.org/all/sashiko-outbox-252751@kernel.org/ [1]
Fixes: 41d88484c71c ("x86/mm/pat: restore large ROX pages after fragmentation")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Uladzislau Rezki (Sony) <urezki@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>
Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>

 mm/vmalloc.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/mm/vmalloc.c~mm-vmalloc-acquire-init_mm-read-lock-in-vread_iter
+++ a/mm/vmalloc.c
@@ -4820,6 +4820,11 @@ static size_t vmap_ram_vread_iter(struct
 	if (!(flags & VMAP_BLOCK))
 		return aligned_vread_iter(iter, addr, count);
 
+	/*
+	 * Avoid use-after-free by concurrent kernel page table
+	 * modifications, e.g. page table collapsing.
+	 */
+	guard(mmap_read_lock)(&init_mm);
 	remains = count;
 
 	/*
_

Patches currently in -mm which might be from hca@linux.ibm.com are

mm-vmalloc-acquire-init_mm-write-lock-in-vread_iter.patch
mm-vmalloc-acquire-init_mm-read-lock-in-vread_iter.patch

