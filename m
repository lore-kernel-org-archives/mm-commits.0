Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755551;
	b=GNe+iu2M0i8f/CDYwLzLLdEsGJEADbUVNrpIrS6KNakvrvMerIUovdAnHld+JRMUBa5f
	 K64Tu7hfWLkUejlKooBHiQ42DVIiBAteFZbA6D/UFIuMzOSzfvD+NqBDcmaHc4eBw8AUW
	 A+s6Mo/7qq5S8e42e45ocRf1W2vGEligDrck8H2JJ0mCjCGpLd/H9RKRisE1mmWX68TiT
	 0OFgmfv8R+X/gL09Xt8RnWsw2+JGsSqjvArMlntRFoMqzE4thCGwP0PbDLT1m52XZcXot
	 141zaEXYaDsQpKVek/AG+DICDjlJNU3bXGUIn8m7ojQpdxGlpU8lSsW4oFb3T+F+dwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755551;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=QRhdUcqI9UY1bpxOFD3fSECDS2s1Ojzx52om6DQp3w8=;
	b=igxZCOdUiexjMUxq+9zY29Ta0t6u1R8Sk7FTbdWa1vxnZONOwPCgH5kciKrj5QcYy7rL
	 ByaPd+qfxnLc3DHlkSy8x9vBOVzs3oDgq1mTgh/TvBB7rWNH/4QPuBV+wyMQ3TQZYjBN5
	 rt1PWBIIy3cvr7/rfor4n729g2FNkwKLjBkW6eYg43V+jUyHQhlyJ1kCjyjayw1nRdMbc
	 J9B8icfW2lkRrSCK2ARzPyvtUB9qRMyu0hVxbBIQgXimbQAhgqZwuNU79gDa3uoS4EtuH
	 WUKEYRz8rKKt4+fKba+eE0fP4ugP5pQa5pPNJ52h4iWP6F4FIAsNYRXnO7xSYwBRAtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=svlIIOv5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00327606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=svlIIOv5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D88A1F0092B;
	Tue,  8 Dec 2026 18:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796755550;
	bh=QRhdUcqI9UY1bpxOFD3fSECDS2s1Ojzx52om6DQp3w8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=svlIIOv5sieS6Mnw42uyM/G/i7wo9IQnu4zNmtwkQ6mKmYSg6l6q320HD1KuMF5c8
	 qZ0pMtqfS72cUIzCWPXt5o1CgnuHwQS0Q1JT2Q8fF8TS6XBMd1I2nZF1TFaB4d4cNi
	 AOCjizHekIEOTjlgl+bVdBiMYolfWn3LMwHOAxDg=
Date: Tue, 08 Dec 2026 10:45:50 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-16-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-16-c58829b0625c@kernel.org>
Subject: + hugetlbfs-dont-overflow-the-pseudo-vma-address-in-fallocate.patch added to mm-unstable branch
Message-Id: <20261208184550.7D88A1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: hugetlbfs: don't overflow the pseudo VMA address in fallocate()
has been added to the -mm mm-unstable branch.  Its filename is
     hugetlbfs-dont-overflow-the-pseudo-vma-address-in-fallocate.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/hugetlbfs-dont-overflow-the-pseudo-vma-address-in-fallocate.patch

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
Subject: hugetlbfs: don't overflow the pseudo VMA address in fallocate()
Date: Tue, 08 Dec 2026 15:50:08 +0100

hugetlbfs_fallocate() allocates folios through a pseudo VMA that starts
at address 0 and file offset 0. It passes the file offset of the folio
as the address. The reservation code then derives the reserve map index
of the folio from that address. Confusing.

However, on 32-bit, that address overflows for file offsets at or above
4 GiB, while we still add the folio to the page cache at the real index.

Consequently, fallocate() of a single hugetlb folio at offset 4 GiB
consumes or restores the reservation at index 0, messing up the reservation
accounting on truncation and eviction.

Let's fix it by setting the file offset of the folio in the pseudo VMA
instead, and passing address 0.

This has low urgency, as it only affects 32-bit kernels with hugetlb.
No need to CC stable.

Link: https://patch.msgid.link/20261208-hugetlb_fixes_2-v3-16-c58829b0625c@kernel.org
Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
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
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>

 fs/hugetlbfs/inode.c |    9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

--- a/fs/hugetlbfs/inode.c~hugetlbfs-dont-overflow-the-pseudo-vma-address-in-fallocate
+++ a/fs/hugetlbfs/inode.c
@@ -727,7 +727,6 @@ static long hugetlbfs_fallocate(struct f
 	struct hstate *h = hstate_inode(inode);
 	struct vm_area_struct pseudo_vma;
 	struct mm_struct *mm = current->mm;
-	loff_t hpage_size = huge_page_size(h);
 	unsigned long hpage_shift = huge_page_shift(h);
 	pgoff_t start, index, end;
 	int error;
@@ -774,10 +773,11 @@ static long hugetlbfs_fallocate(struct f
 	for (index = start; index < end; index++) {
 		/*
 		 * This is supposed to be the vaddr where the page is being
-		 * faulted in, but we have no vaddr here.
+		 * faulted in, but we have no vaddr here. Let the pseudo VMA
+		 * map the folio at address 0 to avoid overflows.
 		 */
+		const unsigned long addr = 0;
 		struct folio *folio;
-		unsigned long addr;
 
 		cond_resched();
 
@@ -790,8 +790,7 @@ static long hugetlbfs_fallocate(struct f
 			goto out;
 		}
 
-		/* addr is the offset within the file (zero based) */
-		addr = index * hpage_size;
+		pseudo_vma.vm_pgoff = index << huge_page_order(h);
 
 		/* mutex taken here, fault path and hole punch */
 		hash = hugetlb_fault_mutex_hash(mapping, index);
_

Patches currently in -mm which might be from david@kernel.org are

mm-mprotect-dont-skip-uffd-marker-install-when-racing-with-pte-table-reclaim.patch
mm-userfaultfd-prevent-poison-marker-loss.patch
mm-hugetlb-compare-against-persistent-count-when-freeing-lowmem-folios.patch
mm-hugetlb-preserve-reservations-when-shrinking-on-highmem.patch
mm-hugetlb-account-temporary-folios-separately.patch
mm-hugetlb-serialize-page-cache-allocations-with-truncation.patch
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
mm-hugetlb_cma-reset-hugetlb_cma_size-if-the-arch-doesnt-support-it.patch
fs-proc-task_mmu-dont-clear-vm_softdirty-on-hugetlb-vmas.patch
hugetlbfs-fix-integer-overflow-when-punching-holes.patch
hugetlbfs-dont-zero-poisoned-pages-in-a-hole-punch.patch
hugetlbfs-dont-overflow-the-pseudo-vma-address-in-fallocate.patch
hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit.patch
mm-hugetlb-check-eof-for-uffdio_copy-and-uffdio_poison.patch
hugetlbfs-zero-all-hugetlbfs-specific-fields-of-new-inodes.patch
mm-rmap-dont-fail-unmapping-hugetlb-folios-from-private-vmas.patch
mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios.patch
mm-migrate-check-hugetlb-pmd-sharing-in-move_pages.patch
mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect.patch
mm-hugetlb-dont-unshare-pmds-without-pmd-table-sharing.patch
mm-hugetlb-count-migration-entries-at-fork-and-unmap.patch
mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared.patch
mm-hugetlb_cgroup-charge-faults-to-mm-owner.patch

