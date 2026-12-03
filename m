Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325197;
	b=rTj/j9U8AjIFS7mPf/oCgPXCC4IlnAO0xGPpJG8f9pOmYTAgQB952iGhObCn8E4BcsJO
	 l001GteTmHTc/C5SreHVLar0t46d4+74+9FAK+huRN1jglg+X911XRpHc7/KoWaxRSkVa
	 huTZ44Ir3wxtbwtTQhwYnnjPIZQAhL8GPXzGhhBBeBgveW7kuqzBS/eG7iTmhnq/NaOi9
	 DDO33mCDiYHxvXk3Qu7cvtaQsq5RcNpuFl+i+lSXN8oCEZbfmhVLESqAOgnFq430Gg6vc
	 VqHFHcl1hIWL0l7D2y9XW7okf0g9ofQ006QPtwXBkhzz+LHcuWxZADZmqklktJIIp3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325197;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=lgl933lhcmeVHMQW43dG76ZdfnD1LOEtRsSlZ5xUN7g=;
	b=h0G/i68ue+BXvnAmJfipGLItncujzlRKDmInYUkuzccsM/7jnMc9TpOAZclEmcgoaA+Y
	 jN+3ipchtHGUIvqdXNDQiKtoih9l4o00XkGi47rCGbqu0thexs7RnEJUa3Exf0m332Q9N
	 nk7oIz3ab6x9hvKQxy6hkCgSQHqmqm0tZjNeBX39g1SM20P4lx4zHWrzhgZyjdPdQku0E
	 A3oqJiDeGsowZfMbokn3ev0Ms2odv6bmZbIiqLsGDOwltJcAtoqabl2a5QNzZFtKH0O9c
	 Gfdr/mQwhpylt407z51dJ4O5FoIMnmRRAvcb4+FKsKxNhZV+8R1mT+2Z5oxjbAodLUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=IEw8pSSV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1CC606A32F
	for <mm-commits@vger.kernel.org>; Thu,  3 Dec 2026 19:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=IEw8pSSV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC19F1F00A0F;
	Thu,  3 Dec 2026 19:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796325197;
	bh=lgl933lhcmeVHMQW43dG76ZdfnD1LOEtRsSlZ5xUN7g=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=IEw8pSSVwM0hXsrz/23R90GuJ5MK4b6vHyxnthfZ56SEQCoUsicqxS/nU/qS8jxOg
	 EYzPn3DZvlr1VJ9tcO0yaAQD18Rz7P0TpjknNbkvJkdnx/3+c0qIph3YbjZ6iHxkvd
	 2SnOy4K+WYmSpE5zMCJbDdHSW5a2HoP/pr8v/zuI=
Date: Thu, 03 Dec 2026 11:13:16 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-5-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-5-9bbeabb555d2@kernel.org>
Subject: + mm-hugetlb-report-reservations-that-we-actually-added-from-hugetlb_reserve_pages.patch added to mm-unstable branch
Message-Id: <20261203191316.EC19F1F00A0F@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb: report reservations that we actually added from hugetlb_reserve_pages()
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb-report-reservations-that-we-actually-added-from-hugetlb_reserve_pages.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb-report-reservations-that-we-actually-added-from-hugetlb_reserve_pages.patch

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
Subject: mm/hugetlb: report reservations that we actually added from hugetlb_reserve_pages()
Date: Thu, 03 Dec 2026 12:37:28 +0100

memfd_alloc_folio() uses hugetlb_reserve_pages() to reserve the index
of the folio it is about to allocate. If allocating the folio or adding
it to the page cache fails, it undoes that reservation, but only if
hugetlb_reserve_pages() reported that it actually performed the
reservation.

If the index was already reserved, for example through an mmap() of the
same file, memfd_alloc_folio() must not undo that reservation.

However, if hugetlb_reserve_pages() races with another reservation for
the same index, region_add_limited() can reserve fewer pages than
region_chg() counted. hugetlb_reserve_pages() will then hand back the
surplus charges, but still report the number of pages that region_chg()
counted.

Consequently, after racing with hugetlbfs_file_mmap() reserving the same
index, memfd_alloc_folio() will undo the reservation of the mmap() caller
on error, and a later fault at that index can fail with SIGBUS.

Reproduced by artificially delaying hugetlb_reserve_pages() after
region_chg() during IOMMU_IOAS_MAP_FILE of a hugetlb memfd, while another
process mmap()s the memfd, and failing the page cache insertion with
fault injection. Once all unreserved huge pages are in use, the mmap()
caller gets SIGBUS on fault.

Let's fix it by only reporting the reservations that we actually added.
Other callers are not affected, as they only care about error vs.
success, not the actual number of reserved pages.

This has low urgency, as it requires an allocation failure after racing
with an mmap() of the same file.

Link: https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-5-9bbeabb555d2@kernel.org
Fixes: 717cf9357325 ("mm/memfd: reserve hugetlb folios before allocation")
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
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |   11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-report-reservations-that-we-actually-added-from-hugetlb_reserve_pages
+++ a/mm/hugetlb.c
@@ -6882,9 +6882,9 @@ next:
 /*
  * Update the reservation map for the range [from, to].
  *
- * Returns the number of entries that would be added to the reservation map
- * associated with the range [from, to].  This number is greater or equal to
- * zero. -EINVAL or -ENOMEM is returned in case of any errors.
+ * Returns the number of huge pages that we reserved in the range [from, to],
+ * or a negative error code.  On a later error, callers must only undo
+ * these reservations, not reservations that already existed in the range.
  */
 
 long hugetlb_reserve_pages(struct inode *inode,
@@ -7027,6 +7027,11 @@ retry:
 			rsv_adjust = hugepage_subpool_put_pages(spool,
 								chg - add);
 			hugetlb_acct_memory(h, -rsv_adjust);
+			/*
+			 * Only report the reservations that we added, such that
+			 * callers will not undo the racing reservations.
+			 */
+			chg = add;
 		} else if (h_cg) {
 			/*
 			 * The file_regions will hold their own reference to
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

