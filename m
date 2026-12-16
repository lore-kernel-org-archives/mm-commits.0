Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381585;
	b=QX54DGWrdfTY8n0fjhOFaxcJF4DlXnDjSKFKvqB6WdPYqaf/7/wASp3xT3OYoRGL25n7
	 +dwa4XxTM2SJAJPsC34kfvl19l4bcWgM2yLVT7dHmae9FoDP86AejVj4lsmwoCIHcDN7I
	 qzfsajiQEIj8rTvoapoo1U2IH9jIYCFpu2ovCG/WYi1pb4kRUmRhES1txUNOnnZxB61SD
	 k3uPAtduH89lCne0Wb6BJ1VE3j8cblzg3Knej5rk62MjuKBitCQZU8RlcJCSRDNbYM4f6
	 4N5e+HeWR34Mh6OQpvm2IyVFyYmW0R4dtfMbv5tV6UzGt4za0cKBG2yMSMSgplx6J7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381585;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=72ZBM/HI92NkGNhNOMAyt4C9RiMyL9os5Jz4j1yVUGY=;
	b=4sArmZxbXBOaYlYweYGwvMXywQVi21Jz3FyNRh1lURdM2zdm4BZ0qjBH4A/bXsMWCfoX
	 zp6w16wwoNMpZ2elly4ZxAGnYUQey0nBIqETHoNNeCibjoGflVNJdZ107t2qfB4ZEb+xS
	 GJal5VX6h1YVuKLgTdPTlqoq1awsuplmkWu1SpyaKHwKw3WiL77vp8d2u9FOauH9DZHrs
	 FZaoUtdRVsNF/DaEClv9IPMWEonJJtYMZh+0PT/AYhtNf2j3v7MFYGw7zZDpCfVzxg8wx
	 rFxALZaodY6nA3G3PEN9C1ZegvDrnZsr9IDRq5hfNlsJeIliYhtocoH9AFkomWS7CvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dHct2qMR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E54606A321;
	Wed, 16 Dec 2026 00:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dHct2qMR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 328701F01562;
	Wed, 16 Dec 2026 00:39:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381584;
	bh=72ZBM/HI92NkGNhNOMAyt4C9RiMyL9os5Jz4j1yVUGY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=dHct2qMRcRMUVw0RHQkWtYT4JGhX/Ju0eiaHWN6LqHuPiT+Wfdr6hRrBwIjk9Gh10
	 9dpjGvV7brnZ/XrkRFXrRuBEpEJtJzFnvpKdQWZs4oecVpEUq/sHplvR2yIqnueLrH
	 5ZWMmjdPmuqbLss4dJkjemjha+gNTETzHFjbX8kc=
Date: Tue, 15 Dec 2026 16:39:43 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,rppt@kernel.org,
	ritesh.list@gmail.com,qi.zheng@linux.dev,pavrampu@linux.ibm.com,
	mpe@ellerman.id.au,maddy@linux.ibm.com,lance.yang@linux.dev,david@kernel.org,
	chris@chrisdown.name,aneesh.kumar@linux.ibm.com,songmuchun@bytedance.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205032627.4745-7-songmuchun@bytedance.com>
References: <20261205032627.4745-7-songmuchun@bytedance.com>
Subject: [merged mm-stable] powerpc-mm-fix-uninitialized-zone_device-struct-pages-with-pmds.patch removed from -mm tree
Message-Id: <20261216003944.328701F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
has been removed from the -mm tree.  Its filename was
     powerpc-mm-fix-uninitialized-zone_device-struct-pages-with-pmds.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: powerpc/mm: fix uninitialized ZONE_DEVICE struct pages with PMDs
Date: Sat, 05 Dec 2026 11:26:26 +0800

PowerPC radix vmemmap population can reuse an existing PMD mapping for
a device DAX range marked HVO-enabled. The reused mapping is ordinary:
its tail struct pages are not remapped to the shared tail page.

Leaving the section marked HVO-enabled makes memmap_init_zone_device()
treat the range as optimized and skip initializing real tail struct pages
that remain in use. This first triggers a zone mismatch warning, then
faults while initializing the pageblock flags:

  WARNING: mm/mm_init.c:600 at __init_single_page+0xd0/0xf4
  Call Trace:
    memmap_init_zone_device+0x164/0x430
    memremap_pages+0x43c/0x93c
    devm_memremap_pages+0x3c/0xa4
    dev_dax_probe+0x264/0x3d0
    dax_bus_probe+0x140/0x1c8

  BUG: Kernel NULL pointer dereference on read at 0x00001400
    __set_pfnblock_flags_mask.constprop.0+0x34/0x160
    memmap_init_zone_device+0x358/0x430

Without these diagnostics, the uninitialized metadata remains latent until
userspace accesses the device DAX range and triggers a later panic.

Mark the section non-HVO when reusing a PMD mapping so its state matches
the actual vmemmap layout and core ZONE_DEVICE code initializes all real
struct pages.

The Fixes target predates the section-based vmemmap optimization
infrastructure, so this patch cannot be applied directly to some older
kernels. Older kernels instead need to pass the vmemmap bounds to a
range-aware vmemmap_can_optimize() and reject optimization on PowerPC if
a PMD leaf overlaps the range. This reuses the existing mapping normally
and makes core ZONE_DEVICE code initialize all real tail entries.

Link: https://patch.msgid.link/20261205032627.4745-7-songmuchun@bytedance.com
Fixes: f2b79c0d7968 ("powerpc/book3s64/radix: add support for vmemmap optimization for radix")
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Pavithra <pavrampu@linux.ibm.com>
Closes: https://lore.kernel.org/r/97f85592bb78a273be8519e6897e7f9b9bd31469.1793070429.git.ritesh.list@gmail.com
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Tested-by: Pavithra Prakash <pavrampu@linux.ibm.com>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Aneesh Kumar K.V <aneesh.kumar@linux.ibm.com>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: <stable@vger.kernel.org> # see patch description, needs a different fix for <= 7.3

 arch/powerpc/mm/book3s64/radix_pgtable.c |   11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

--- a/arch/powerpc/mm/book3s64/radix_pgtable.c~powerpc-mm-fix-uninitialized-zone_device-struct-pages-with-pmds
+++ a/arch/powerpc/mm/book3s64/radix_pgtable.c
@@ -1229,7 +1229,16 @@ static int __meminit vmemmap_populate_co
 			return -ENOMEM;
 
 		if (pmd_leaf(READ_ONCE(*pmd))) {
-			/* existing huge mapping. Skip the range */
+			unsigned long addr_pfn = page_to_pfn((struct page *)addr);
+			struct mem_section *ms = __pfn_to_section(addr_pfn);
+
+			/*
+			 * Existing PMD mappings can cover the edges of a valid
+			 * HVO populate range. They are ordinary vmemmap mappings,
+			 * so the current section must not be treated as HVO-backed
+			 * when its struct pages are initialized later.
+			 */
+			section_set_compound_order(ms, 0);
 			next = pmd_addr_end(addr, end);
 			continue;
 		}
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch
documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch
documentation-mm-generalize-vmemmap-optimization-documentation.patch

