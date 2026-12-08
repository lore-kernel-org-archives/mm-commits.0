Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755518;
	b=QwSNkAozmYckX5ySOaDbS7OkXhL9v9Ut4pXWEsDfo+yU2GoDDPgoT/wtRfXZOJSiVb5S
	 chHXazbunqZGhKfJNIkfzeIXN6vkHdPGxkCr39nyvdY2nq8daYAR6ipkQhSstsA4Hr7aW
	 CUUnRIFQKJLndpV/RWHGfEJQeIlud77Y11tho3B72oYuu2srOvRknt984h0VB9QK0wZkB
	 /EZMPJZy41DmGHmgbgm7Gehcy+dI0JsKNJl1FPJubhaJvpVXwc+ZborSjogl/EcuyyrgV
	 GJc9yMs+f4AEFRw5sN/CwqAwiX2iVS3nnfqrwhXbBgdozbXjOF6fd0+td5uEHkDdVww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755518;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=QjAZSWSpEtKLG8lmB8t47aEDoiZYhmubDXvinvOtZ2w=;
	b=DNMp9CyC+AuRfbAJiR5VhPGnGF41xS/EsGWVUdbjX4MkPlU2z+78O0aqZ6iWtysR7wo9
	 pLBXHu9MobXxE7Bb0+z1vjuhkBJg3ilMXq/Lx5mFxfuwXLQm9gncMx/WhZAF9pJa9Z6cn
	 aunpKm07Z0eufS1RGBgEuRPH9Mi75NPCH2jt6SrH6DOuCBWWMrnBnoBEZ/Rg571miauMn
	 id+hGystSvQAOjXR8fvidDBsrlBWsKixYdoCf7jGYAMJJ178F1HONSUHpmDNWOwk/nIw0
	 8ByDxFIPFsik5tRBmPGuU1w4JCDdOxBtSZxG+hYowoxlNnL95h2PUyOGWoeMd50j5fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HCp4yfve;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421CE606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HCp4yfve
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C574A1F0092B;
	Tue,  8 Dec 2026 18:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796755517;
	bh=QjAZSWSpEtKLG8lmB8t47aEDoiZYhmubDXvinvOtZ2w=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=HCp4yfveXujgBYMiC25cKv+39PjqaJajEbuW2KNtxvKbL44SB65dece9sj7LfEiY5
	 sGWRrqZomsQPwNBuc3ew0tvwZOIptkewXkmjCNNw93wF4dBqod14oZp0g66wJtVf/U
	 dik81kAWVtGZqBX+2f81jyKjW7WlKtzbNqAbeTHs=
Date: Tue, 08 Dec 2026 10:45:17 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-3-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-3-c58829b0625c@kernel.org>
Subject: + mm-hugetlb-restore-the-reservation-when-racing-with-another-reservation.patch added to mm-unstable branch
Message-Id: <20261208184517.C574A1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb: restore the reservation when racing with another reservation
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb-restore-the-reservation-when-racing-with-another-reservation.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb-restore-the-reservation-when-racing-with-another-reservation.patch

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
Subject: mm/hugetlb: restore the reservation when racing with another reservation
Date: Tue, 08 Dec 2026 15:49:55 +0100

When we fault in a folio in a shared hugetlb mapping at an index that is
not reserved yet, alloc_hugetlb_folio() can race with
hugetlb_reserve_pages() reserving that index, for example, because
another process mmap()s the same file without MAP_NORESERVE.

vma_commit_reservation() will then find the racing reservation in the
reserve map after allocating the folio, and we consume that reservation
instead: we return our subpool charge, drop a global reservation and
uncharge the cgroup reservation of the folio. However, we don't set
HPG_restore_reserve on the folio.

If we then hit an error before the folio gets added to the page cache,
restore_reserve_on_error() assumes that alloc_hugetlb_folio() performed
the reservation in the reserve map and removes it, and free_huge_folio()
doesn't restore the global reservation. The reservation of the racing
mmap() is then gone, and a later fault at that index can fail with
SIGBUS.

Reproduced by artificially delaying alloc_hugetlb_folio() right before
vma_commit_reservation() during a failing UFFDIO_COPY, while another
process mmap()s the same file: once all unreserved huge pages are in
use, that process gets SIGBUS when touching its page.

Let's fix it by setting HPG_restore_reserve, so the error path keeps the
reservation in the reserve map and free_huge_folio() restores the global
reservation. On success, adding the folio to the page cache clears the
flag.

This has low urgency, as it requires an error after racing with another
mapping reserving the same index.

Link: https://patch.msgid.link/20261208-hugetlb_fixes_2-v3-3-c58829b0625c@kernel.org
Fixes: 33039678c8da ("mm/hugetlb: handle races in alloc_huge_page and hugetlb_reserve_pages")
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
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/mm/hugetlb.c~mm-hugetlb-restore-the-reservation-when-racing-with-another-reservation
+++ a/mm/hugetlb.c
@@ -3224,6 +3224,11 @@ static struct folio *__alloc_hugetlb_fol
 			hugetlb_cgroup_uncharge_folio_rsvd(
 			    hstate_index(h), pages_per_huge_page(h), folio);
 			spin_unlock_irq(&hugetlb_lock);
+			/*
+			 * We consumed that existing reservation and must
+			 * restore it when freeing the folio due to errors.
+			 */
+			folio_set_hugetlb_restore_reserve(folio);
 		}
 	}
 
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

