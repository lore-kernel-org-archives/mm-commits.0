Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325241;
	b=5YkBwQX5gY1C0Qmz/6nRRrG7kYLe5wxK/zjMG2QCqGmwIh6GDXOBfj5zpRs4lMF+knDP
	 MszxB3yOwi1NmyZcsJBLeZlc+AG+18ZttaE6ECOVpAIQYf6DUhUnqiGHzSe9B42IXUEPo
	 77yBwD1UxaXu5fTa8imXar/ONeKti/eGmRu9SBpkXvs8SxPvL4S7t7CjzqR8dy3OBs4/y
	 xCGYq2/sz+JbJdKD0AuvmsZarU99HgtPRngSUPmVkpufcNx7g3azUj0oRAo9zew9rsmy7
	 Qe5Zvc2Zf/jbjnR7xRoFiw4sAjmjA3Lbqa5WKDI2zIi6kDha0oavc235z3HswlrDX9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325241;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=KzwS4yOYZQ7u3To7kcRaYp3pcKlvVkPLl6MvrNr5HpA=;
	b=WYHVTKNtBPLTP2upRDym2+BwhlKlIPYkS8XUIze5oAkL55vaiTgjxB6MJTlrmOL6IbwD
	 aUUoTPBJMklqIUzoTWgX+US1Q+8X7sSDjsX3ku1wPQULt2ASg+LMIdHAuKpWbycseW/sm
	 O7GNY5trFHDNnInSST9ThC6eBDgpWve6VCB+aMbYhgtCz5CdPWXosjrbPI2WAwJik8FBs
	 pqxSwXVaABXtoGvZvrCqWTGlpvrdvDq5uvoZhhCn++YGsHK6zXPD7PKeqyb9ZI0BD7vwz
	 aKSrxPA6HNAAgG+RFDLxKc6ld3AXGRW4F2XkgLi73y7UdbJAPoaXDCLbDmf9a/qdwWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hESg0VF9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004B7606A335
	for <mm-commits@vger.kernel.org>; Thu,  3 Dec 2026 19:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hESg0VF9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC6E71F000C2;
	Thu,  3 Dec 2026 19:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796325240;
	bh=KzwS4yOYZQ7u3To7kcRaYp3pcKlvVkPLl6MvrNr5HpA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=hESg0VF9Qf3waFtrZkI6RFMH3Ya4pfsLKOR4hsWevcG+i4y4VmsJtLIE4HRqQtj3j
	 USRXr3Lb2DEkVLtNMs00A3dpAkOmtYKzUmPm3NuwNG/tXd58twlxp27tif5Ue11jM3
	 z9MVufZmCnxwFtSuXv23nwQMTzSMYX9vQZOIa1sU=
Date: Thu, 03 Dec 2026 11:14:00 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-23-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-23-9bbeabb555d2@kernel.org>
Subject: + mm-hugetlb-check-eof-for-uffdio_copy-and-uffdio_poison.patch added to mm-unstable branch
Message-Id: <20261203191400.BC6E71F000C2@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb: check EOF for UFFDIO_COPY and UFFDIO_POISON
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb-check-eof-for-uffdio_copy-and-uffdio_poison.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb-check-eof-for-uffdio_copy-and-uffdio_poison.patch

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
Subject: mm/hugetlb: check EOF for UFFDIO_COPY and UFFDIO_POISON
Date: Thu, 03 Dec 2026 12:37:46 +0100

When UFFDIO_COPY places a new folio into a MAP_SHARED hugetlb mapping,
hugetlb_mfill_atomic_pte() checks EOF under
filemap_invalidate_lock_shared() and holds it until the folio is mapped,
such that a concurrent truncation either unmaps the new folio, or we see
the new i_size. For other file-backed mappings, mfill_file_over_size()
checks EOF for all userfaultfd operations.

However, we don't check EOF for UFFDIO_COPY into MAP_PRIVATE mappings,
where the new folio does not go into the page cache, and we don't check
it for UFFDIO_POISON at all.

Consequently, both can install an anonymous folio or a poison marker
beyond EOF, even without racing with truncation. Accessing that range
then maps the stale folio or reports memory poison instead of raising
SIGBUS, and once the file is extended again, the stale folio or poison
marker remains instead of a fresh folio getting faulted in.

Reproduced by truncating a file and using UFFDIO_COPY in a private
mapping or UFFDIO_POISON on the truncated range: both succeed, and after
extending the file again, accessing the page returns the copied data or
raises SIGBUS. Further, artificially delaying hugetlb_mfill_atomic_pte()
before allocating the folio, while another thread truncates the file,
leaves the page beyond EOF mapped.

Let's fix it by checking EOF under the invalidate lock for all
UFFDIO_COPY and UFFDIO_POISON, and holding it until we installed the PTE.
UFFDIO_CONTINUE maps an existing page cache folio under the fault
mutex, which serializes against its removal on truncation.

This has low urgency, as it requires UFFDIO_COPY into a private mapping
or UFFDIO_POISON beyond EOF. No need to CC stable.

Link: https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-23-9bbeabb555d2@kernel.org
Fixes: fa27759af4a6 ("hugetlb: clean up code checking for fault/truncation races")
Fixes: 8a13897fb0da ("mm: userfaultfd: support UFFDIO_POISON for hugetlbfs")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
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

 mm/hugetlb.c |   37 ++++++++++++++++++++++---------------
 1 file changed, 22 insertions(+), 15 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-check-eof-for-uffdio_copy-and-uffdio_poison
+++ a/mm/hugetlb.c
@@ -6534,13 +6534,31 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_
 	bool folio_in_pagecache = false;
 	pte_t dst_ptep;
 
+	/*
+	 * Check EOF and keep truncation out until we mapped the new folio or
+	 * installed the poison marker: truncation unmaps or removes it
+	 * afterwards.
+	 */
+	if (!is_continue) {
+		filemap_invalidate_lock_shared(mapping);
+		if (!hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
+			if (*foliop) {
+				folio_put(*foliop);
+				*foliop = NULL;
+			}
+			ret = -EFAULT;
+			goto out;
+		}
+	}
+
 	if (uffd_flags_mode_is(flags, MFILL_ATOMIC_POISON)) {
 		ptl = huge_pte_lock(h, dst_mm, dst_pte);
 
 		/* Don't overwrite any existing PTEs (even markers) */
 		if (!huge_pte_none(huge_ptep_get(dst_mm, dst_addr, dst_pte))) {
 			spin_unlock(ptl);
-			return -EEXIST;
+			ret = -EEXIST;
+			goto out;
 		}
 
 		VM_WARN_ON_ONCE(size == PMD_SIZE && hugetlb_pmd_shared(dst_pte));
@@ -6551,19 +6569,8 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_
 		update_mmu_cache(dst_vma, dst_addr, dst_pte);
 
 		spin_unlock(ptl);
-		return 0;
-	}
-
-	if (alloc_pagecache_folio) {
-		filemap_invalidate_lock_shared(mapping);
-		if (!hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
-			if (*foliop) {
-				folio_put(*foliop);
-				*foliop = NULL;
-			}
-			ret = -EFAULT;
-			goto out;
-		}
+		ret = 0;
+		goto out;
 	}
 
 	if (is_continue) {
@@ -6732,7 +6739,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_
 	spin_unlock(ptl);
 	ret = 0;
 out:
-	if (alloc_pagecache_folio)
+	if (!is_continue)
 		filemap_invalidate_unlock_shared(mapping);
 	return ret;
 out_release_unlock:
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

