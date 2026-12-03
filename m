Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325265;
	b=C4qREoFAF14JYBqiWnNyV8HZ5V5suwh/amvcVpuwwaOsdbAYU85AiaH15lyqXwlbTEEr
	 XB1jzakZleh8TYKYqaq2QhnMzMb3qa2pE3qqTr94+CvomVtqqNRqqU/SfF0TBO1e6uF0C
	 Y47fR5tDua64BXxY8ICEhsukMeD0XIOP6AcSTwEADHCfl3j4JJHSNuxNdn7JtZOkBV1Jj
	 PAIWViwgiv/xhD4WI6ot/Xx4dszeRHYND9Aaa66iIhI7ln3ymWzmjMrTC07J5Nt1fGtqo
	 FAsbtMUesznSA5TmD/HgkhA+/R2bGA0/e8An6x/kdR47ylLbb5sf2Cte9DK3zOZcy0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325265;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ZucFRwqL7iCqnMUfwqGNO84joeplVApkJbUP1Aaw89Q=;
	b=cczWMoi5Pfwc7Ra6M2Tlsw8pCD0JJrVkKGPIjBgFG+KmWAwt24Ua4FwbRhsTttA38EGq
	 pvtfECEfzWEiNGDwSA2hl6DAwwR8bUHWdWrEvJCto0mvOINTC3ZODSf2b1YpGk/xn9DLT
	 RF/O1kBWpp/bjD0o7e+s+4xbFk+TOjchjQb3OT4Dj40m24GXJgeEuTSJLc4ueI99W7w4y
	 U7M/bY8rAtV6sknxL/vTPqcpG5v6AQg8E21DGVz0j7XGVYzBGmBChSkMi2F2SX4ow7pDA
	 CQHzQaA2hwqWzJxugliQZh+V7ynmWUn4ZVpht78W0odJ+MakFSifZmFBjhknPtxld0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VrgCHsYl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A16E606A322
	for <mm-commits@vger.kernel.org>; Thu,  3 Dec 2026 19:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VrgCHsYl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10A421F000CE;
	Thu,  3 Dec 2026 19:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796325265;
	bh=ZucFRwqL7iCqnMUfwqGNO84joeplVApkJbUP1Aaw89Q=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=VrgCHsYlWdVrsF66GClNOjuPsVln7o7nDzlJaJ8GOMd5bPy0PUItgJM3Z8Vq843qf
	 1jASe1eAmNmpMGAMSvXOJivo83YAYQEp4KOE3HZVS9a7kN17RMujNwvlLGYkYr77Ez
	 R97LvX1i6Il+tu7oup9wB0Xc//Zu1MuroH8SMyzs=
Date: Thu, 03 Dec 2026 11:14:24 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-32-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-32-9bbeabb555d2@kernel.org>
Subject: + mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared.patch added to mm-unstable branch
Message-Id: <20261203191425.10A421F000CE@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb: stop accounting HugetlbPages once PMD tables were shared
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared.patch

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
Subject: mm/hugetlb: stop accounting HugetlbPages once PMD tables were shared
Date: Thu, 03 Dec 2026 12:37:55 +0100

Sharing hugetlb PMD tables can leave HugetlbPages in /proc/<pid>/status
too low or too high, or make it underflow: when (un)mapping a folio in a
shared PMD table, we only adjust mm->hugetlb_usage of the MM we process,
not of the other sharers.

Accounting this precisely is not worth it for a statistic, so let's just
give up: once an MM shares a PMD table, set mm->hugetlb_usage of both
MMs to LONG_MIN / 2, and report negative values as 0. Later updates
cannot realistically make it positive again, as PMD table sharing is
64-bit only.

Document that HugetlbPages is 0 once a process shared hugetlb PMD page
tables.

This has low urgency, as it only affects a statistic. Let's not CC
stable.

Link: https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-32-9bbeabb555d2@kernel.org
Fixes: 5d317b2b6536 ("mm: hugetlb: proc: add HugetlbPages field to /proc/PID/status")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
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
Cc: Jiaqi Yan <jiaqiyan@google.com>

 Documentation/filesystems/proc.rst |    3 ++-
 mm/hugetlb.c                       |    9 ++++++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

--- a/Documentation/filesystems/proc.rst~mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared
+++ a/Documentation/filesystems/proc.rst
@@ -268,7 +268,8 @@ It's slow but very precise.
  VmPTE                       size of page table entries
  VmSwap                      amount of swap used by anonymous private data
                              (shmem swap usage is not included)
- HugetlbPages                size of hugetlb memory portions
+ HugetlbPages                size of hugetlb memory portions (0 once the
+                             process shared hugetlb PMD page tables)
  CoreDumping                 process's memory is currently being dumped
                              (killing the process may lead to a corrupted core)
  THP_enabled                 process is allowed to use THP (returns 0 when
--- a/mm/hugetlb.c~mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared
+++ a/mm/hugetlb.c
@@ -4766,8 +4766,9 @@ void hugetlb_show_meminfo_node(int nid)
 
 void hugetlb_report_usage(struct seq_file *m, struct mm_struct *mm)
 {
+	/* Negative once the MM shared PMD tables, see huge_pmd_share(). */
 	seq_printf(m, "HugetlbPages:\t%8lu kB\n",
-		   K(atomic_long_read(&mm->hugetlb_usage)));
+		   K(max(atomic_long_read(&mm->hugetlb_usage), 0L)));
 }
 
 /* Return the number pages of memory we physically have, in PAGE_SIZE units. */
@@ -7324,6 +7325,12 @@ pte_t *huge_pmd_share(struct mm_struct *
 				(pmd_t *)((unsigned long)spte & PAGE_MASK));
 		hugetlbfs_pmd_sharing_inc(file_inode(vma->vm_file));
 		mm_inc_nr_pmds(mm);
+		/*
+		 * (Un)mapping folios with shared PMD tables would require
+		 * updating statistics of all MMs. Instead, give up accounting.
+		 */
+		atomic_long_set(&mm->hugetlb_usage, LONG_MIN / 2);
+		atomic_long_set(&svma->vm_mm->hugetlb_usage, LONG_MIN / 2);
 	} else {
 		ptdesc_pmd_pts_dec(virt_to_ptdesc(spte));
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

