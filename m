Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065628;
	b=1W6WTr8bzQoK65F0VjQhquAbCREo4SUmrZBnVrm8bHn5gfH7gaEA/vpmVpjK0weex9k7
	 R86q8KWlfM74YjqIm5lZS6bY0IY6tj71MIuoeKMFMDs7DtoKqlTlP6GY8jYxrLsQj1gSP
	 Lcm4MhzVx/Wer8gFkRSiG1xIcPepp9gRreyS65I4KB2Na7SzzeIfVR7VSfVeqWNfr7B6Z
	 t0GQy3wS+BNPW1wS05xHS0QkQz+xK6t+lf2x9V7lgWVLu876PBGg1c2vqqi/qlHLJlMAc
	 4YG2/tShnB/OaD6ZYKSbJXVTx7AOkXOzU92jouQkkr/b+vQyMjtOYyN6KNae9+Oyc+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065628;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=iSoHZKMYfp3Y4Y3AdBcStYg9yt3fd4xf/mNrNpiIHpU=;
	b=HjlYKW/UHOrC5sSGPgoXpXEIXZRwkQ26bT0VglU5P3MHZDaKlpO3KJNeJMfkw3dm7c72
	 pFINkbeLsKraJNmpnNA3dDGG3eyKossk2KoPr/URl5lp2S1mWP/9sgauvVt0fxa7W5B8b
	 kj339LXoA76is5NXAmUNQsh3Gk4ExJtENej4fa0D6sOyrMHJtQ6EHP4xHJA+utvieGywJ
	 1Zt5bgc4GLOaNmMG4Puo1GMt8buGX+3oBOy21+801CUiuHVmBtx4tYBc0IXfzXray2kV9
	 wCSCaE+xiNBnNoaaMuEx2bMxo7E9A+LMgFSJ/SKz1272jZlSkmWaaxWkkWWgfDsb88A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gOU7OzMB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AAB606A336
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gOU7OzMB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B2071F00936;
	Sat, 12 Dec 2026 08:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065628;
	bh=iSoHZKMYfp3Y4Y3AdBcStYg9yt3fd4xf/mNrNpiIHpU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=gOU7OzMBmrOAQ1PF9mQCTfHyPd7sbwQOZhwpFy/eoGvOpKnqnV3Ki8gUbaaRzcrdI
	 Nr+bEtNwkUVdFbbuJZWKv6o3PQO+ysERNLgNWNJ4YI/TV0Arns4PTSl2Q0Czgud+Yb
	 slnC8DX+MEcd17ENdS1CZTmgFB27ZHKyGjDwshTU=
Date: Sat, 12 Dec 2026 00:53:47 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,sstabellini@kernel.org,
	rppt@kernel.org,qi.zheng@linux.dev,osalvador@suse.de,
	oleksandr_tyshchenko@epam.com,mhocko@suse.com,liam@infradead.org,
	lance.yang@linux.dev,jgross@suse.com,david@kernel.org,azpijr@gmail.com,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208034431.2106799-2-songmuchun@bytedance.com>
References: <20261208034431.2106799-2-songmuchun@bytedance.com>
Subject: [merged mm-stable] mm-move-max_folio_vmemmap_align-to-mmzoneh.patch removed from -mm tree
Message-Id: <20261212085348.1B2071F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
has been removed from the -mm tree.  Its filename was
     mm-move-max_folio_vmemmap_align-to-mmzoneh.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
Date: Tue, 08 Dec 2026 11:44:28 +0800

Patch series "mm: Track vmemmap optimization state in shared backing
pages", v4.

Folio-based vmemmap optimization currently requires HugeTLB to maintain
HPG_vmemmap_optimized separately from the vmemmap mapping.  The runtime
update is counterintuitive: when TLB flushing is deferred, the flag must
be set before remapping so that it is copied to the replacement head
page, then cleared if optimization fails.  Boot-time HugeTLB setup also
needs an explicit transfer from section metadata into the flag.

The same representation is useful to future shared-vmemmap users [1].
The FS-DAX prototype currently determines whether a metadata page still
uses shared backing by looking up its vmemmap PTE and comparing the mapped
backing page with the shared template.  A future revision can instead
test the common flag directly through the vmemmap address, avoiding
page-table identity as the state representation for shared metadata.

Reuse PG_owner_priv_1 in the first struct page slot of each shared
backing page to record the optimization state, and provide
folio_test_vmemmap_optimized() as the common query.  This lets consumers
determine the state from the folio's vmemmap instead of maintaining and
transferring a separate copy.

Patch 1 moves MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h, which lets
vmemmap-optimization.h include linux/mm.h.  Patch 2 makes
xen_page_foreign() reject compound pages, a prerequisite for reusing
PG_owner_priv_1.  Patch 3 introduces the generic state representation and
query.  Patch 4 switches HugeTLB to it and removes the private flag and
its explicit state updates.


This patch (of 4):

Mask-encoded compound_info requires every folio's struct page array to be
naturally aligned to the folio size.  Move MAX_FOLIO_VMEMMAP_ALIGN next to
MAX_FOLIO_NR_PAGES in mmzone.h and gate it on compound_info_has_mask() to
express this requirement directly.

LoongArch and RISC-V include vmemmap-optimization.h only for this macro.
Drop those now-unneeded includes.  This allows vmemmap-optimization.h to
include linux/mm.h in the next patch without creating a circular include on
LoongArch.

Link: https://lore.kernel.org/20261208034431.2106799-1-songmuchun@bytedance.com
Link: https://patch.msgid.link/20261208034431.2106799-2-songmuchun@bytedance.com
Link: https://lore.kernel.org/20260903122128.12264-4-songmuchun@bytedance.com/ [1]
Link: https://lore.kernel.org/20261205121205.83068-1-songmuchun@bytedance.com/ [2]
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Juergen Gross <jgross@suse.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>

 arch/loongarch/include/asm/pgtable.h |    1 -
 arch/riscv/mm/init.c                 |    1 -
 include/linux/mmzone.h               |    2 ++
 include/linux/vmemmap-optimization.h |    9 ---------
 4 files changed, 2 insertions(+), 11 deletions(-)

--- a/arch/loongarch/include/asm/pgtable.h~mm-move-max_folio_vmemmap_align-to-mmzoneh
+++ a/arch/loongarch/include/asm/pgtable.h
@@ -72,7 +72,6 @@
 
 #include <linux/mm_types.h>
 #include <linux/mmzone.h>
-#include <linux/vmemmap-optimization.h>
 #include <asm/fixmap.h>
 #include <asm/sparsemem.h>
 
--- a/arch/riscv/mm/init.c~mm-move-max_folio_vmemmap_align-to-mmzoneh
+++ a/arch/riscv/mm/init.c
@@ -27,7 +27,6 @@
 #include <linux/hugetlb.h>
 #include <linux/kfence.h>
 #include <linux/execmem.h>
-#include <linux/vmemmap-optimization.h>
 
 #include <asm/alternative.h>
 #include <asm/fixmap.h>
--- a/include/linux/mmzone.h~mm-move-max_folio_vmemmap_align-to-mmzoneh
+++ a/include/linux/mmzone.h
@@ -95,6 +95,8 @@
 #endif
 
 #define MAX_FOLIO_NR_PAGES	(1UL << MAX_FOLIO_ORDER)
+#define MAX_FOLIO_VMEMMAP_ALIGN	\
+	(compound_info_has_mask() ? MAX_FOLIO_NR_PAGES * sizeof(struct page) : 0)
 
 enum migratetype {
 	MIGRATE_UNMOVABLE,
--- a/include/linux/vmemmap-optimization.h~mm-move-max_folio_vmemmap_align-to-mmzoneh
+++ a/include/linux/vmemmap-optimization.h
@@ -14,15 +14,6 @@
 #include <linux/mmdebug.h>
 #include <linux/mmzone.h>
 
-/*
- * HugeTLB Vmemmap Optimization (HVO) requires struct pages of the head page to
- * be naturally aligned with regard to the folio size.
- *
- * HVO which is only active if the size of struct page is a power of 2.
- */
-#define MAX_FOLIO_VMEMMAP_ALIGN					\
-	(vmemmap_optimization_supported() ? MAX_FOLIO_NR_PAGES * sizeof(struct page) : 0)
-
 /* The number of retained vmemmap pages with HVO enabled. */
 #define VMEMMAP_OPTIMIZATION_PAGES		1
 #define VMEMMAP_OPTIMIZATION_SIZE		(VMEMMAP_OPTIMIZATION_PAGES * PAGE_SIZE)
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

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

