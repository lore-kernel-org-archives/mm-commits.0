Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325211;
	b=4U14Zzg+8sr8tHbJYr9DgrHFAodmjb4bxksGTDeLFFDAEtS5mq5BS6EfWODns+Szvo23
	 2gCL6OEqw99+NAkBaa/FpUliVjN5Aap+cYS74zk2/seMdoQ4sB0sm8HRvKGogr3guEhrK
	 nDyaT5q2P/U2cfRCQfhHHmNRItVT1R0ZxhNpp0MDc5J/qW2Z0/w/JgPJUWjxFxohWpPI0
	 2WCko4jfK/x4do/D8600GgdMoRWyKe8VE425zcM13U7XjLfKp5+qdi/UtbkIzE4fWANOv
	 gKXQpbbCMe+kAYLwKD1VxLFbtwQyBS04l3+nM1w4MdUajG6xYTo+sQ/qDK3/YWRqEtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325211;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=7bTbsDlRZL9HGd5pDXClXQADydVgzuOt35qkuUCLRlQ=;
	b=axHl1WJ+jn885RiLhXKF6oGyNf0vMw+JmzsVfQElnsKr6jDjSPcHr+WBrjBFOmJQUHIt
	 iONjLJ+zdvD4pnXu1Eoy4i/kBper1gbly9Rzpoqax58Mw22iLlEtMD6motKc2QkHew9Lc
	 DG09k4PwN/XTP8EiZ8tUKScrBbKfgKlV+Uqa7mHwuUYjrtlM4OGCKE6B9YhJ++bTqoj5d
	 t6u02lKJRUWLzlAqBE3ylsGF/VB3yGLk7wSqVTTXBbj9u8lbf2GZ/hAbQi2AEWW7l9ksA
	 xZTrjUS8a+/yrmi/sZYZLiC7Et+jk3Mtveqx+3q4xRLHlhzi0IwZ83/NdlxONdxIRfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sr0jaMjG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0587606A333
	for <mm-commits@vger.kernel.org>; Thu,  3 Dec 2026 19:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sr0jaMjG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31F131F000C2;
	Thu,  3 Dec 2026 19:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796325211;
	bh=7bTbsDlRZL9HGd5pDXClXQADydVgzuOt35qkuUCLRlQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=sr0jaMjG92aWhzEiX2glYGR1Z76+pfSua8uA9cdUXWyElmlWHf2KEAC/0WG3pI/iI
	 17cBcp8jY+vYEnRLDSW/aw7wB9380jkN5flr9Vcr0rOyshiikbWnPa7X24A7g2L32u
	 iQBcTzY3K4yaHEcvSUs59D+2dkXOeNHAotD8ULgE=
Date: Thu, 03 Dec 2026 11:13:30 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org>
Subject: + mm-hugetlb_cma-reset-hugetlb_cma_size-if-the-arch-doesnt-support-it.patch added to mm-unstable branch
Message-Id: <20261203191331.31F131F000C2@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb_cma: reset hugetlb_cma_size if the arch doesn't support it
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb_cma-reset-hugetlb_cma_size-if-the-arch-doesnt-support-it.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb_cma-reset-hugetlb_cma_size-if-the-arch-doesnt-support-it.patch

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
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/hugetlb_cma: reset hugetlb_cma_size if the arch doesn't support it
Date: Thu, 03 Dec 2026 12:37:34 +0100

With hugetlb_cma=, hugetlb_cma_reserve() reserves CMA areas for gigantic
huge pages. If it ends up not reserving anything, it sets
hugetlb_cma_size to 0, as it is the signal to the rest of hugetlb that
the hugetlb CMA area exists.

However, if the architecture does not support hugetlb CMA,
hugetlb_cma_reserve() only warns and returns, but leaves
hugetlb_cma_size as set by the command line.

Consequently, we skip the boot-time allocation of gigantic huge pages,
which matters on architectures where gigantic huge pages are allocated at
boot, like powerpc with the hash MMU in an LPAR, where the firmware
provides 16G pages. Further, we disable demotion of small huge pages and
don't clear hugetlb_cma_only, so gigantic huge pages cannot be allocated
at all.

This only affects architectures with gigantic huge pages but without
hugetlb CMA support, such as sparc64, sh, or powerpc with the hash MMU in
an LPAR.

The fix is trivial, so let's just reset hugetlb_cma_size like we do on
the other paths that don't reserve anything.

This has low urgency, as it requires passing hugetlb_cma= on one of these
architectures. No need to CC stable.

Link: https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-11-9bbeabb555d2@kernel.org
Fixes: dbda8feadfa4 ("mm/hugetlb: avoid hardcoding while checking if cma is enabled")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@kernel.org>
Cc: Hongfu Li <lihongfu@kylinos.cn>
Cc: Jinmeng Zhou <jinmengzhou22@gmail.com>
Cc: Mina Almasry <almasrymina@google.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Vivek Kasireddy <vivek.kasireddy@intel.com>
Cc: Mel Gorman <mgorman@suse.de>
Cc: Hugh Dickins <hughd@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Dave Airlie <airlied@redhat.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Jann Horn <jannh@google.com>
Cc: Guillaume Morin <guillaume@morinfr.org>
Cc: Yang Shi <shy828301@gmail.com>
Cc: James Houghton <jthoughton@google.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Harry Yoo <harry@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: Sasha Levin <sashal@kernel.org>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Hongbo Li <lihongbo22@huawei.com>
Cc: Gregory Price <gourry@gourry.net>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Rakie Kim <rakie.kim@sk.com>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Andi Kleen <ak@linux.intel.com>
Cc: David Rientjes <rientjes@google.com>
Cc: Joern Engel <joern@lazybastard.org>
Cc: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
Cc: Gerd Hoffmann <kraxel@redhat.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Chris Mason <mason@kernel.org>
Cc: Jiaqi Yan <jiaqiyan@google.com>

 mm/hugetlb_cma.c |    1 +
 1 file changed, 1 insertion(+)

--- a/mm/hugetlb_cma.c~mm-hugetlb_cma-reset-hugetlb_cma_size-if-the-arch-doesnt-support-it
+++ a/mm/hugetlb_cma.c
@@ -249,6 +249,7 @@ void __init hugetlb_cma_reserve(void)
 	order = arch_hugetlb_cma_order();
 	if (!order) {
 		pr_warn("hugetlb_cma: the option isn't supported by current arch\n");
+		hugetlb_cma_size = 0;
 		return;
 	}
 
_

Patches currently in -mm which might be from david@kernel.org are

mm-mprotect-dont-skip-uffd-marker-install-when-racing-with-pte-table-reclaim.patch
mm-userfaultfd-prevent-poison-marker-loss.patch
mm-hugetlb-compare-against-persistent-count-when-freeing-lowmem-folios.patch
mm-hugetlb-preserve-reservations-when-shrinking-on-highmem.patch
mm-hugetlb-account-temporary-folios-separately.patch
mm-hugetlb-account-temporary-folios-separately-fix.patch
mm-hugetlb-serialize-page-cache-allocations-with-truncation.patch
mm-hugetlb-serialize-page-cache-allocations-with-truncation-fix.patch
mm-memfd-recheck-the-page-cache-before-allocating-a-hugetlb-folio.patch
mm-hugetlb-count-again-if-the-reserve-map-shrank.patch
mm-hugetlb-account-restored-reservations-before-freeing-folios.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush.patch
mm-userfaultfd-reject-dax-mappings.patch
mm-filemap-avoid-retrying-faults-on-uffd-wp-markers.patch
mm-hugetlb-restore-the-reservation-if-vma_needs_reservation-fails.patch
mm-hugetlb-restore-the-reservation-when-racing-with-another-reservation.patch
mm-hugetlb-return-the-reservation-to-the-subpool-on-error.patch
mm-hugetlb-report-reservations-that-we-actually-added-from-hugetlb_reserve_pages.patch
mm-hugetlb-keep-hpage_resv_unmapped-when-forking.patch
mm-hugetlb-always-mark-new-page-cache-folios-migratable.patch
mm-memfd-mark-new-hugetlb-folios-migratable.patch
mm-hugetlb-free-surplus-folios-of-other-nodes-on-free.patch
mm-hugetlb-wait-for-deferred-frees-before-failing-an-allocation.patch
mm-hugetlb_cma-reset-hugetlb_cma_size-if-the-arch-doesnt-support-it.patch
fs-proc-task_mmu-dont-clear-vm_softdirty-on-hugetlb-vmas.patch
hugetlbfs-fix-integer-overflow-when-punching-holes.patch
hugetlbfs-dont-zero-poisoned-pages-in-a-hole-punch.patch
hugetlbfs-dont-overflow-the-pseudo-vma-address-in-fallocate.patch
hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit.patch
hugetlbfs-dont-skip-private-vmas-when-unmapping-on-truncation.patch
mm-hugetlb-serialize-private-faults-with-truncation.patch
mm-hugetlb-check-eof-for-uffdio_copy-and-uffdio_poison.patch
hugetlbfs-zero-all-hugetlbfs-specific-fields-of-new-inodes.patch
mm-rmap-dont-fail-unmapping-hugetlb-folios-from-private-vmas.patch
mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios.patch
mm-migrate-check-hugetlb-pmd-sharing-in-move_pages.patch
mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect.patch
mm-hugetlb-count-migration-entries-at-fork-and-unmap.patch
mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared.patch
mm-hugetlb_cgroup-charge-faults-to-mm-owner.patch

