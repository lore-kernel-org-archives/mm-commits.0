Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797205980;
	b=u1VGVjidCvJBiVf2acitDdffWgafalXnnrdrhj1n1frNyCAVyfluForVz4THyqSmJ/rQ
	 Cn7ODid3mYH69g6tVGNXwHDw/eEUuFqdoC3OtQLMqaNsTyop1cvt22tcLJKE3RcAvj1wq
	 D8dKwVYBRmzwMHjJyQ7KbUb/R4MP/X+F1mDbLhPH9W1rnaWDG2/anGjTWA1QRM45+9o0f
	 P9SdfKyvPcJg7fnJjccvNEoVE7v5iTr7Sz73qtsEICoU0aGTc5isJX2rIgLk1Kp7mDIuW
	 rCBYtbSdQJtUtyQes1fQ/BmLpX4rq4Hi4vESgexI/8mWaT4J4drUbxY/KWNe9Coir5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205980;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mwgQvWuBtz3fO34wH3wKXs2FDVjkvVOghyEcSYPMSwg=;
	b=tsK3Vvlw6I4Rb5eSmIV45K/VVpJ/8+hsQhtzwivwhscVS2AtmR5OwZRc7vjV8V7m5jn8
	 lE31cituFi+JAOLP7tqurull7ceDApyOB+tWowBu5nk0GUTY/VypbMDfRlwd3ESq9nZuX
	 cAjS9hGay4GGVw8Ngl29PCxXgk8BklKLb5EsrQn7mP24RICE6lasnf+rmdGrf6YCQJ9OD
	 7Zwe8c5sYUyiUvRQthMAxymjysckL4Tmx3Fti97kBgKiaUFZ3XkwyX1hhbsFoWY/RqkUl
	 GJnpfWtc1+SN3INdjWSRIw1eVqXrueG7djWm25w9ZrTEeXFcuP3m61n0pA2UHgKKn6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ei+WJV1X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38582606A31D
	for <mm-commits@vger.kernel.org>; Sun, 13 Dec 2026 23:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ei+WJV1X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D54A01F00936;
	Sun, 13 Dec 2026 23:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797205980;
	bh=mwgQvWuBtz3fO34wH3wKXs2FDVjkvVOghyEcSYPMSwg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ei+WJV1XHU5pCvE2W1NRRBJ2fZNGpvhfVIAwuFHi+s6RnFQAp8bQwoaBiv8zCW1fH
	 rP/ytiU0VUsIhr0E8K1tL4bAmUwbOeLh+6GUSd26w2j3jHnV2wvw3NeSdEE6tfz99B
	 Smwb1feXpXoT/agmaTRSxCBpxOPSV6oBgtHaBiIs=
Date: Sun, 13 Dec 2026 15:52:59 -0800
To: mm-commits@vger.kernel.org,qi.zheng@linux.dev,osalvador@suse.de,
	lance.yang@linux.dev,david@kernel.org,corbet@lwn.net,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261213085404.18807-2-songmuchun@bytedance.com>
References: <20261213085404.18807-2-songmuchun@bytedance.com>
Subject: + mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch added to mm-new branch
Message-Id: <20261213235259.D54A01F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
has been added to the -mm mm-new branch.  Its filename is
     mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization.patch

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
Subject: mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
Date: Sun, 13 Dec 2026 16:53:59 +0800

Patch series "mm: Vmemmap optimization documentation updates", v2.

This series updates the vmemmap optimization documentation to match the
current design.  HVO no longer refers only to HugeTLB vmemmap
optimization: the same optimization is now used for large compound pages
in general, including device DAX, so the existing HugeTLB-focused
terminology and description are too narrow.

The series first redefines HVO as Hugepage Vmemmap Optimization and
updates the generic documentation, Kconfig text, and comments.  It then
drops the powerpc-specific vmemmap_dedup.rst document, since PowerPC now
uses the generic interface, and replaces vmemmap_dedup.rst with a generic
vmemmap optimization document.  The new document covers the HVO design,
the section-based and folio-based interfaces, their locking and TLB-flush
rules, and the architecture and hardware requirements for enabling HVO. 
The interfaces and helpers are also documented with kernel-doc comments
included through a reference section.

No functional change.


This patch (of 3):

HVO no longer refers only to HugeTLB vmemmap optimization. The same
optimization is now used more broadly for large compound-page mappings,
so the old expansion is too narrow.

Redefine HVO as Hugepage Vmemmap Optimization and update the generic
documentation, Kconfig text, and comments accordingly.

Link: https://lore.kernel.org/20261213085404.18807-1-songmuchun@bytedance.com
Link: https://patch.msgid.link/20261213085404.18807-2-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>

 Documentation/admin-guide/kernel-parameters.txt |    2 +-
 Documentation/admin-guide/mm/hugetlbpage.rst    |    4 ++--
 Documentation/admin-guide/mm/memory-hotplug.rst |    2 +-
 Documentation/admin-guide/sysctl/vm.rst         |    3 ++-
 Documentation/mm/vmemmap_dedup.rst              |    3 ++-
 fs/Kconfig                                      |    9 +++++----
 mm/Kconfig                                      |    2 +-
 mm/hugetlb_vmemmap.c                            |    2 +-
 mm/hugetlb_vmemmap.h                            |    2 +-
 9 files changed, 16 insertions(+), 13 deletions(-)

--- a/Documentation/admin-guide/kernel-parameters.txt~mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization
+++ a/Documentation/admin-guide/kernel-parameters.txt
@@ -2097,7 +2097,7 @@ Kernel parameters
 	hugetlb_free_vmemmap=
 			[KNL] Requires CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP
 			enabled.
-			Control if HugeTLB Vmemmap Optimization (HVO) is enabled.
+			Control if Hugepage Vmemmap Optimization (HVO) for HugeTLB is enabled.
 			Allows heavy hugetlb users to free up some more
 			memory (7 * PAGE_SIZE for each 2MB hugetlb page).
 			Format: { on | off (default) }
--- a/Documentation/admin-guide/mm/hugetlbpage.rst~mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization
+++ a/Documentation/admin-guide/mm/hugetlbpage.rst
@@ -175,8 +175,8 @@ default_hugepagesz
 	will all result in 256 2M huge pages being allocated.  Valid default
 	huge page size is architecture dependent.
 hugetlb_free_vmemmap
-	When CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP is set, this enables HugeTLB
-	Vmemmap Optimization (HVO).
+	When CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP is set, this enables Hugepage
+	Vmemmap Optimization (HVO) for HugeTLB.
 
 When multiple huge page sizes are supported, ``/proc/sys/vm/nr_hugepages``
 indicates the current number of pre-allocated huge pages of the default size.
--- a/Documentation/admin-guide/mm/memory-hotplug.rst~mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization
+++ a/Documentation/admin-guide/mm/memory-hotplug.rst
@@ -682,7 +682,7 @@ block might fail:
   ZONE_MOVABLE for increasing the reliability of gigantic page allocation
   against the potential loss of hot-unplug reliability.
 
-- Out of memory when dissolving huge pages, especially when HugeTLB Vmemmap
+- Out of memory when dissolving huge pages, especially when Hugepage Vmemmap
   Optimization (HVO) is enabled.
 
   Offlining code may be able to migrate huge page contents, but may not be able
--- a/Documentation/admin-guide/sysctl/vm.rst~mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization
+++ a/Documentation/admin-guide/sysctl/vm.rst
@@ -670,7 +670,8 @@ This knob is not available when the size
 in include/linux/mm_types.h) is not power of two (an unusual system config could
 result in this).
 
-Enable (set to 1) or disable (set to 0) HugeTLB Vmemmap Optimization (HVO).
+Enable (set to 1) or disable (set to 0) Hugepage Vmemmap Optimization (HVO) for
+HugeTLB.
 
 Once enabled, the vmemmap pages of subsequent allocation of HugeTLB pages from
 buddy allocator will be optimized (7 pages per 2MB HugeTLB page and 4095 pages
--- a/Documentation/mm/vmemmap_dedup.rst~mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization
+++ a/Documentation/mm/vmemmap_dedup.rst
@@ -7,7 +7,8 @@ A vmemmap diet for HugeTLB and Device DA
 HugeTLB
 =======
 
-This section is to explain how HugeTLB Vmemmap Optimization (HVO) works.
+This section is to explain how Hugepage Vmemmap Optimization (HVO) for HugeTLB
+works.
 
 The ``struct page`` structures are used to describe a physical page frame. By
 default, there is a one-to-one mapping from a page frame to its corresponding
--- a/fs/Kconfig~mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization
+++ a/fs/Kconfig
@@ -261,13 +261,14 @@ menuconfig HUGETLBFS
 
 if HUGETLBFS
 config HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON
-	bool "HugeTLB Vmemmap Optimization (HVO) defaults to on"
+	bool "Hugepage Vmemmap Optimization (HVO) for HugeTLB defaults to on"
 	default n
 	depends on HUGETLB_PAGE_OPTIMIZE_VMEMMAP
 	help
-	  The HugeTLB Vmemmap Optimization (HVO) defaults to off. Say Y here to
-	  enable HVO by default. It can be disabled via hugetlb_free_vmemmap=off
-	  (boot command line) or hugetlb_optimize_vmemmap (sysctl).
+	  The Hugepage Vmemmap Optimization (HVO) for HugeTLB defaults to off.
+	  Say Y here to enable HVO by default. It can be disabled via
+	  hugetlb_free_vmemmap=off (boot command line) or
+	  hugetlb_optimize_vmemmap (sysctl).
 endif # HUGETLBFS
 
 config HUGETLB_PAGE
--- a/mm/hugetlb_vmemmap.c~mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization
+++ a/mm/hugetlb_vmemmap.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * HugeTLB Vmemmap Optimization (HVO)
+ * Hugepage Vmemmap Optimization (HVO) for HugeTLB
  *
  * Copyright (c) 2020, ByteDance. All rights reserved.
  *
--- a/mm/hugetlb_vmemmap.h~mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization
+++ a/mm/hugetlb_vmemmap.h
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * HugeTLB Vmemmap Optimization (HVO)
+ * Hugepage Vmemmap Optimization (HVO) for HugeTLB
  *
  * Copyright (c) 2020, ByteDance. All rights reserved.
  *
--- a/mm/Kconfig~mm-vmemmap-optimization-redefine-hvo-as-hugepage-vmemmap-optimization
+++ a/mm/Kconfig
@@ -458,7 +458,7 @@ config VMEMMAP_OPTIMIZATION
 
 #
 # Select this config option from the architecture Kconfig, if it is preferred
-# to enable the feature of HugeTLB/dev_dax vmemmap optimization.
+# to enable the feature of HVO.
 #
 config ARCH_WANT_OPTIMIZE_DAX_VMEMMAP
 	bool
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

