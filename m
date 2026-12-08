Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754025;
	b=aRdR8/KJ0rhANMRzhEPTUAYYlr0XcmMh0jlJoStG+mFISbj74XySeVURVOVx9/7ZAO4w
	 Ff7HhguSsaS0cw7E32Dr1ljYuyawMHmC5cqdjHP7XEjOTW7VOQHQd9Ij/nq4Sx6k5O1jW
	 YdvloD4Af+tVOBOzdbVfdKaJoQkETY8uaTgBLtWPK/CZ8uHPKk5Zyd2o6850We0rKvB7o
	 nYLTOHngLkDUjXR92J1AT+qQH4uogP8lwJNiYBGvmq9m+vVG+Ea8mtxwexBfQjtjbdA0b
	 dT4LoOcFpXpoRDyy+bxTYoTTrtvJp3xH4Z40UJU1+KeoulpNze+4cs4EZTcNpazEUBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754025;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=/eUbymUA/aUgU9gCbEnrL0tlVAmtiem03ukdoWNP+uM=;
	b=iIyGozprlGLV8BHbn7Lk9cf9F7BwF4TUtt3YhQtkK+xmQ5uvmPE6evGPIovLZaRsan+l
	 bjBtFB60Uxj3Azcsi+dClmIzoKIdMJs7v7sTliYBB1WT41bBPbU2xoMmijqWL/f8MxlVf
	 Lal66h5neG0tI6kHbLf5fTDT8+Unks0ZZ3zhrEnFIFP//jzSofYswWglfbAndyTYz4YLW
	 ZVeUOTUU3losoLnc0bZB11fzJpwMyuDgF9i4oSSCWI9YdtUzdiuM/NkkadBsksRh6gQd+
	 QHLeB2hLEjFpWsOVvE+90xbsvBWU8MlQlTeax8dfl+2IO6SELcR0BYNmzJmfHMrSqYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qMMCTkqq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C80606A32F
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qMMCTkqq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBDD31F00936;
	Tue,  8 Dec 2026 18:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796754025;
	bh=/eUbymUA/aUgU9gCbEnrL0tlVAmtiem03ukdoWNP+uM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=qMMCTkqqeelQNemhM+7OdXZfZRkDgvcPPxJrKKFge9k5EoFApK2jSOg1cu29fwv5Y
	 Tf7iXkNKruHE+GW0tHNUSWKEUqnCq7gkyKUkG1sJdUbqksnMggTBTOAHkAVps1AdaS
	 RbOFWWg9WOip30lBu7/MiSgMgdDVNzujg5sLGOBs=
Date: Tue, 08 Dec 2026 10:20:24 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-4-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-4-9bbeabb555d2@kernel.org>
Subject: [to-be-updated] mm-hugetlb-return-the-reservation-to-the-subpool-on-error.patch removed from -mm tree
Message-Id: <20261208182024.EBDD31F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: return the reservation to the subpool on error
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-return-the-reservation-to-the-subpool-on-error.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/hugetlb: return the reservation to the subpool on error
Date: Thu, 03 Dec 2026 12:37:27 +0100

When we fault in a folio in a shared hugetlb mapping at an index that is
not reserved yet on a min_size= mount, alloc_hugetlb_folio() can take the
reservation from the subpool minimum, and we perform the reservation for
the folio's index in the reserve map.

If something goes wrong before adding the folio to the page cache,
restore_reserve_on_error() is supposed to undo the reservation in the
reserve map, and free_huge_folio() is supposed to return the reservation
to the subpool, like we do for CoW mappings already.

However, as the folio consumed a global reservation, it has
HPG_restore_reserve set. So restore_reserve_on_error() keeps the
reservation in the reserve map, and free_huge_folio() restores the global
reservation instead of returning it to the subpool.

Consequently, the reservation from the subpool minimum is stuck at that
index until truncation. As vma_commit_reservation() does not charge the
hugetlb cgroup reservation, a later fault at that index will consume it
without a cgroup charge.

Reproduced with a failing UFFDIO_COPY on a min_size= mount, followed by
a fault at the same index, inside a hugetlb cgroup:

	hugetlb.2MB.rsvd.current: 0 instead of 2097152

Let's fix it by clearing HPG_restore_reserve in shared mappings as well.
On success, adding the folio to the page cache clears the flag.

Note that we have to clear the flag before vma_commit_reservation()
now, such that the race handling can set it again when we raced with
another reservation.

This has low urgency, as it only affects the subpool minimum and the
hugetlb cgroup reservation accounting on min_size= mounts.

Link: https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-4-9bbeabb555d2@kernel.org
Fixes: 1c5ecae3a93f ("hugetlbfs: add minimum size accounting to subpools")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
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

 Documentation/mm/hugetlbfs_reserv.rst |    4 ++--
 mm/hugetlb.c                          |   24 +++++++++++++++---------
 2 files changed, 17 insertions(+), 11 deletions(-)

--- a/Documentation/mm/hugetlbfs_reserv.rst~mm-hugetlb-return-the-reservation-to-the-subpool-on-error
+++ a/Documentation/mm/hugetlbfs_reserv.rst
@@ -257,8 +257,8 @@ compensate.  See the section
 :ref:`Reservation Map Helper Routines <resv_map_helpers>` for more
 information on these routines.
 
-For CoW mappings, alloc_hugetlb_folio() calls
-folio_clear_hugetlb_restore_reserve() if the reservation came from the subpool.
+alloc_hugetlb_folio() calls folio_clear_hugetlb_restore_reserve() if the
+reservation came from the subpool.
 This makes free_huge_folio() return the reservation to the subpool on error.
 
 
--- a/mm/hugetlb.c~mm-hugetlb-return-the-reservation-to-the-subpool-on-error
+++ a/mm/hugetlb.c
@@ -2724,7 +2724,9 @@ static long vma_del_reservation(struct h
  * In case 2, simply undo reserve map modifications done by alloc_hugetlb_folio.
  *
  * For CoW mappings, allocations using a subpool reservation leave the
- * flag clear and the reserve map unchanged.  free_huge_folio returns the
+ * flag clear and the reserve map unchanged.  The same applies to shared
+ * mappings, except that case 2 removes the reservation from the reserve map,
+ * unless updating the reserve map fails.  free_huge_folio returns the
  * reservation to the subpool.
  */
 void restore_reserve_on_error(struct hstate *h, struct vm_area_struct *vma,
@@ -3202,6 +3204,18 @@ static struct folio *__alloc_hugetlb_fol
 
 	hugetlb_set_folio_subpool(folio, spool);
 
+	/*
+	 * On error, let folio freeing code return the reservation to the
+	 * subpool, unless we consumed a reservation from the reserve map.
+	 *
+	 * In private mappings, the reserve map might not exist or already
+	 * account for another folio at this index. In shared mappings,
+	 * restore_reserve_on_error() will remove the reservation we are about
+	 * to add to the reserve map, unless updating the reserve map fails.
+	 */
+	if (map_chg != MAP_CHG_REUSE)
+		folio_clear_hugetlb_restore_reserve(folio);
+
 	if (map_chg != MAP_CHG_ENFORCED) {
 		/* commit() is only needed if the map_chg is not enforced */
 		retval = vma_commit_reservation(h, vma, addr);
@@ -3232,14 +3246,6 @@ static struct folio *__alloc_hugetlb_fol
 		}
 	}
 
-	/*
-	 * Return subpool reservations to the subpool on error. A CoW mapping
-	 * might not have a reserve map, or it might already account for
-	 * another folio at this index.
-	 */
-	if (map_chg != MAP_CHG_REUSE && vma_is_cow_mapping(vma))
-		folio_clear_hugetlb_restore_reserve(folio);
-
 	return folio;
 
 out_subpool_put:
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

