Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064332;
	b=W0Rmbq+mpNorWyRdYVq+NDNU7s8z4BQykJKYNy+B7XHKrd/2SCtc3v9kE939ugY0SYGo
	 r82Al9kmtyn0n6XleTqpJYlxb9hPXsvbK3/1wz7GUlO+2dAcOVH4vmgm+jqgRQ4IpnY3d
	 a8RtXvym6oVbkOxHRUgbur8K9eUORvB8IMsH9nTNIV8sUrbeo2jXU50IMJjTdtOyU19Tp
	 FfE4+dNUbr7dgrNZLC1rQBFBfwglyh0QND3S7kozmPTGtKibqm1sprDbpnErTrQMhG5eD
	 qINAq0R0UJg/OkEgkcPNbTvTOfvlQ2HlDWb6WUpWQZN5S+6RWP4NbKL/MdH37SDWAGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064332;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=IbKZ7xrsqeB1Rw0ek5dvhfQPzJvjuW6C8PzVW2bOwo0=;
	b=jjX76OGMFgjJu/GCM9uBw/x6l6dGo8A0cXcHtT0hT37EqV5V2hgp0TENlYRF8O/eKMoP
	 AZAD4QBWUm+6AYl5l/VnRzzsBMrOj5Ox6JDVmCIQ+q9LFbK20WS2eihl0ROT9scdcR3PN
	 PzPJEvf5VRz69MI1wZcuxYEFRaSAsu5tM5mt23EgmSDHL9vT9lbUQQQv2OcFNjEbHAzIL
	 vTkweq3JiFhpVHZQVEaYF8VV2Lzf0NxhkQ2P1s54ZJ/jRM4iP4AiXlM90ocMcsc2R1931
	 JLhQER6oOJw4ciAoFpqfU5A/hCuZDS58KR0VxDAObFdBbEe5WSBOEkNsUpcfB3r19/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HyxTYDbc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B99D606A31A;
	Sat, 12 Dec 2026 08:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HyxTYDbc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03F1F1F00936;
	Sat, 12 Dec 2026 08:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797064332;
	bh=IbKZ7xrsqeB1Rw0ek5dvhfQPzJvjuW6C8PzVW2bOwo0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=HyxTYDbcZCkVF8bwTvf6q8P+eRdFhbV3Sg4yxVStt9zJyZHWC4/lwp+WMn7e/6Z/l
	 j2VGQzNfkiwF+gvW4quyZXLyigs/bAnC+8gdEv6+ABdW9zkJVHEP047/cUlPC9kvkJ
	 VJuVVIM4g228XXlL6SWtHiQJww+k+Ic0FMST2i0w=
Date: Sat, 12 Dec 2026 00:32:11 -0800
To: mm-commits@vger.kernel.org,vishal.l.verma@intel.com,
	stable@vger.kernel.org,ritesh.list@gmail.com,pavrampu@linux.ibm.com,
	joao.m.martins@oracle.com,dave.jiang@intel.com,alison.schofield@intel.com,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107030126.90894-1-songmuchun@bytedance.com>
References: <20261107030126.90894-1-songmuchun@bytedance.com>
Subject: [merged libnvdimm-for-next] dax-pmem-fix-unaligned-compound-devmap-initialization.patch removed from -mm tree
Message-Id: <20261212083212.03F1F1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: dax/pmem: fix unaligned compound devmap initialization
has been removed from the -mm tree.  Its filename was
     dax-pmem-fix-unaligned-compound-devmap-initialization.patch

This patch was dropped because it was merged into libnvdimm-for-next

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: dax/pmem: fix unaligned compound devmap initialization
Date: Sat,  7 Nov 2026 11:01:26 +0800

Static pmem Device DAX namespaces reserve space for namespace metadata
before the user-visible data range, and may also include padding needed
to satisfy the Device DAX alignment. __dax_pmem_probe() adjusts the
dax_region range to start at the data range, but the dev_pagemap range
still starts at the beginning of the namespace.

That is not valid for compound devmap mappings whose memmap is stored in
system RAM. Compound page initialization requires the start PFN to be
naturally aligned to the compound page size, because the head and tail
struct pages are initialized according to that geometry. If the pgmap
starts before the aligned data range, memmap_init_zone_device() can build
compound page metadata from an unaligned PFN.

The resulting struct page layout is inconsistent with the Device DAX
mapping. A later mmap fault can then resolve the user-visible PFN through
invalid compound page metadata and hit a kernel panic while inserting the
DAX folio.

Fix this by rounding the pgmap start up to the Device DAX alignment for
non-altmap mappings. This gives compound mappings the required naturally
aligned start while retaining full-section vmemmap savings when the
original start is already aligned. The altmap path remains unchanged
because memmap_init_zone_device() skips the altmap reservation itself.

Link: https://patch.msgid.link/20261107030126.90894-1-songmuchun@bytedance.com
Fixes: 14606001efb4 ("device-dax: compound devmap support")
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Closes: https://lore.kernel.org/r/wlrkqqvg.ritesh.list@gmail.com
Tested-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
  Link: https://lore.kernel.org/cxseojgn.ritesh.list@gmail.com
Cc: Vishal Verma <vishal.l.verma@intel.com>
Cc: Dave Jiang <dave.jiang@intel.com>
Cc: Alison Schofield <alison.schofield@intel.com>
Cc: Joao Martins <joao.m.martins@oracle.com>
Cc: Pavithra <pavrampu@linux.ibm.com>
Cc: <stable@vger.kernel.org>

 drivers/dax/pmem.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/drivers/dax/pmem.c~dax-pmem-fix-unaligned-compound-devmap-initialization
+++ a/drivers/dax/pmem.c
@@ -51,6 +51,12 @@ static struct dev_dax *__dax_pmem_probe(
 	/* adjust the dax_region range to the start of data */
 	range = pgmap.range;
 	range.start += offset;
+	/*
+	 * When the memmap is stored in RAM, compound page initialization
+	 * must start at a naturally aligned address.
+	 */
+	if (!pgmap_altmap(&pgmap))
+		pgmap.range.start = ALIGN(pgmap.range.start, nd_pfn->align);
 	dax_region = alloc_dax_region(dev, region_id, &range,
 			nd_region->target_node, le32_to_cpu(pfn_sb->align),
 			IORESOURCE_DAX_STATIC);
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-hugetlb_vmemmap-remove-the-vmemmap-savings-boot-message.patch
mm-hugetlb_vmemmap-fold-vmemmap_should_optimize-into-its-callers.patch
mm-hugetlb_vmemmap-drop-the-redundant-hstate-argument.patch
mm-hugetlb_vmemmap-open-code-free_vmemmap_page.patch
mm-hugetlb_vmemmap-drop-obsolete-restore-refcount-warning.patch
mm-vmemmap-optimization-centralize-the-vmemmap-optimization-support-check.patch
mm-memory-failure-fix-races-when-handling-free-hugetlb-folios.patch
mm-move-max_folio_vmemmap_align-to-mmzoneh.patch
xen-grant-table-reject-compound-pages-in-xen_page_foreign.patch
mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages.patch
mm-hugetlb_vmemmap-remove-hpg_vmemmap_optimized.patch
mm-sparse-vmemmap-use-page-table-constructors-for-runtime-tables.patch
mm-sparse-vmemmap-align-page-table-helpers-with-core-mm.patch
mm-sparse-vmemmap-introduce-vmemmap_optimizable_pte_populate.patch
mm-sparse-vmemmap-support-pmd-mappings-spanning-sections.patch
powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides.patch
powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix.patch
powerpc-mm-fix-uninitialized-zone_device-struct-pages-with-pmds.patch
powerpc-mm-reuse-generic-hvo-vmemmap-population.patch
mm-hugetlb_vmemmap-generalize-the-self-hosted-vmemmap-comment.patch
mm-hugetlb_vmemmap-rename-vmemmap-page-list-helpers.patch
mm-hugetlb_vmemmap-rename-vmemmap-remap-lock-helpers.patch
mm-vmemmap-optimization-move-folio-vmemmap-remapping-helpers.patch
mm-vmemmap-optimization-move-common-helpers-out-of-sparse-vmemmap.patch
mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static.patch
maintainers-add-vmemmap-optimization-reviewers.patch

