Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205986;
	b=OmwkrReh7N/H8tQr+xL2j80lShn7qFWWE+ULpdg8ajCEojptvnnQYpYehJ3BZxj9CIuA
	 Ex8g4MOuDKEqS+MWErg5ud51BuFTtc7KVOT+PFlziiKb+96SLGfQeiTeKlYormeehaG9x
	 HzJmN90agXtJRt3ZBT/or9n1ls7JCXp9BHbVWKPm5GrnC1mI/Fncxd/cm1q1CSWe07Tsn
	 mnBzWyvqYZLybtZ0wB7JWIT7n2Oy/6KUsvUOD4LzMdIgVk6T8XXzqLjnpAscfl3mjFzOP
	 GWn71jJkU4mrbdWroXFDHxYGySdGT5MOTAP9bG6vBaTM0hKH6pAmepofPzNMZb5GIuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205986;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Fwx+BzUcrtbkDqoR8jdD3K+F8RGIYBIYP2iar0NdnfM=;
	b=wsEuE2o46bBtQJs7k6fsEBmm8f7aXFw5G7e9DuvE9wm3vajZpwIf9cT91Bt8i1f7u3IN
	 64U0kkguYWxlcBGaUPQ/fc+Y5DWLtX2ftCzMVILDPSBUIJbe9OVLKOgjNAeLVhFbMNN5H
	 wC7pSdG4SNAlKsTaxbP5tt8MeQZXxcZY0y61msKeajmST9RHPM7VHDpbWTeXk1EiWMuM+
	 Bs1MJwdsIBzcOXjHoBsms922LyhBPmWbOqkLXPBysgKcF7/7ORbeYv92z3wX4YqKqxEOC
	 7pIoFivs0xtM4fqb9xkVTx2k/vAlc6L9RaiTpQAlvk7jB11fCcRs14hRJ2bsHpnBmgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RZfW7+Yw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BDF606A31D
	for <mm-commits@vger.kernel.org>; Sun, 13 Dec 2026 23:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RZfW7+Yw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 045901F00936;
	Sun, 13 Dec 2026 23:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797205986;
	bh=Fwx+BzUcrtbkDqoR8jdD3K+F8RGIYBIYP2iar0NdnfM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=RZfW7+YwUjclfJCLhMEIe8xVkdxE/KGlBWJ0OpmH3/lPGfSe8Hly2VgvwR0tSt+KB
	 OVw528BUthPOYIlnOdOWPLZkvv4LhB2eQIBnhc3M/G9F5p6rASvM3UXs5BOsenFo7e
	 swV4F9WsM1lYwBRIuaBb/39HKsgyWkEX1NW2ocd8=
Date: Sun, 13 Dec 2026 15:53:05 -0800
To: mm-commits@vger.kernel.org,qi.zheng@linux.dev,osalvador@suse.de,
	lance.yang@linux.dev,david@kernel.org,corbet@lwn.net,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261213085404.18807-3-songmuchun@bytedance.com>
References: <20261213085404.18807-3-songmuchun@bytedance.com>
Subject: + documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch added to mm-new branch
Message-Id: <20261213235306.045901F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
has been added to the -mm mm-new branch.  Its filename is
     documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/documentation-arch-powerpc-drop-the-vmemmap_deduprst-document.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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
Subject: Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
Date: Sun, 13 Dec 2026 16:54:00 +0800

PowerPC now uses the generic vmemmap optimization interface, so its
architecture-specific document is redundant. Remove it.

Link: https://patch.msgid.link/20261213085404.18807-3-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>

 Documentation/.renames.txt                   |    1 
 Documentation/arch/powerpc/index.rst         |    1 
 Documentation/arch/powerpc/vmemmap_dedup.rst |   47 -----------------
 Documentation/mm/vmemmap_dedup.rst           |    1 
 4 files changed, 50 deletions(-)

--- a/Documentation/arch/powerpc/index.rst~documentation-arch-powerpc-drop-the-vmemmap_deduprst-document
+++ a/Documentation/arch/powerpc/index.rst
@@ -36,7 +36,6 @@ powerpc
     ultravisor
     vas-api
     vcpudispatch_stats
-    vmemmap_dedup
     vpa-dtl
 
     features
diff --git a/Documentation/arch/powerpc/vmemmap_dedup.rst a/Documentation/arch/powerpc/vmemmap_dedup.rst
deleted file mode 100644
--- a/Documentation/arch/powerpc/vmemmap_dedup.rst
+++ /dev/null
@@ -1,47 +0,0 @@
-.. SPDX-License-Identifier: GPL-2.0
-
-==========
-Device DAX
-==========
-
-The device-dax interface uses the tail deduplication technique explained in
-Documentation/mm/vmemmap_dedup.rst
-
-On powerpc, vmemmap deduplication is only used with radix MMU translation. Also
-with a 64K page size, only the devdax namespace with 1G alignment uses vmemmap
-deduplication.
-
-With 2M PMD level mapping, we require 32 struct pages and a single 64K vmemmap
-page can contain 1024 struct pages (64K/sizeof(struct page)). Hence there is no
-vmemmap deduplication possible.
-
-With 1G PUD level mapping, we require 16384 struct pages and a single 64K
-vmemmap page can contain 1024 struct pages (64K/sizeof(struct page)). Hence we
-require 16 64K pages in vmemmap to map the struct page for 1G PUD level mapping.
-
-With 4K page size, 2M PMD level mapping requires 512 struct pages and a single
-4K vmemmap page contains 64 struct pages(4K/sizeof(struct page)). Hence we
-require 8 4K pages in vmemmap to map the struct page for 2M pmd level mapping.
-
-Here's how things look on device-dax after vmemmap-optimized sections are
-populated. ``N`` is the number of vmemmap pages required by the DAX mapping
-above::
-
-  Device DAX                  vmemmap pages (N pages)         backing page frames
- +-----------+ ---virt_to_page---> +-----------+   mapping to   +-------------+
- |           |                     |     0     | -------------> |      0      |
- |           |                     +-----------+                +-------------+
- |           |                     |     1     | ------+
- |           |                     +-----------+       |
- |           |                     |     2     | ------+
- |           |                     +-----------+       |
- |           |                     |     .     | ------+        +-------------+
- |  PMD/PUD  |                     +-----------+       |        | A single,   |
- |   level   |                     |     .     | ------+------> | per-zone    |
- |  mapping  |                     +-----------+       |        | shared tail |
- |           |                     |   N - 1   | ------+        | page        |
- |           |                     +-----------+                +-------------+
- |           |
- |           |
- |           |
- +-----------+
--- a/Documentation/mm/vmemmap_dedup.rst~documentation-arch-powerpc-drop-the-vmemmap_deduprst-document
+++ a/Documentation/mm/vmemmap_dedup.rst
@@ -194,7 +194,6 @@ the device (altmap).
 
 The following page sizes are supported in DAX: PAGE_SIZE (4K on x86_64),
 PMD_SIZE (2M on x86_64) and PUD_SIZE (1G on x86_64).
-For powerpc equivalent details see Documentation/arch/powerpc/vmemmap_dedup.rst
 
 The differences with HugeTLB are relatively minor.
 
--- a/Documentation/.renames.txt~documentation-arch-powerpc-drop-the-vmemmap_deduprst-document
+++ a/Documentation/.renames.txt
@@ -901,7 +901,6 @@ powerpc/transactional_memory arch/powerp
 powerpc/ultravisor arch/powerpc/ultravisor
 powerpc/vas-api arch/powerpc/vas-api
 powerpc/vcpudispatch_stats arch/powerpc/vcpudispatch_stats
-powerpc/vmemmap_dedup arch/powerpc/vmemmap_dedup
 process/clang-format dev-tools/clang-format
 process/magic-number staging/magic-number
 process/unaligned-memory-access core-api/unaligned-memory-access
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

