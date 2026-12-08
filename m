Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754024;
	b=fia8SQeRcM5MeXaSjFGHAIq7FUkxZNbAHyIfgQMpIbSmh+b7zH4DYlB+sJVa/1upzb/P
	 sOcnpMZyTFNUgDVBzQXcAmnoUl+I5pa3lJr56VuhJZCUlSmArJBJdUgriiWgo+Yn2wNYP
	 W8NGOjty0pRT/vmGggwoth/7yEWOjBrP3/jgoNd4sLX+SwgAEwUNkHj9fB3LS6fiUqZVm
	 XyAiCLmop1Rkugm22uUojwFMOYS5CMdzj6rjGvkq8ZwEJPvz83jXSMyXsVEs/ZYlFAfg3
	 7s/nL2ZIli4rGfiNz8CA4yQflMpwzHjzfSrXbUtcHycEWSISAupkmkOPo6vT8bdjmEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754024;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=/CRvYfGApg8VCZ5EkI1qYJc5GpVUZuPSxi6Fa2j3R4c=;
	b=SrO/CNYVA2N0s7gM4a72R+HxrU50r9E/aIkrhGYggvK7Fu3TlPylnAm60/DgzxqoEDtB
	 CIrcz24UbJ7DnkeX24IaxjDrt6g2Rm7BgGahJk06EcV995kdXN3IpvowprzLR2h20ojmu
	 QhxZnwNweGXxSPsJT8iVOBNEYCC1XOCOpiAqqJ2orq7CfwvyQ9L+MdzT0L4pqfI+1B/fV
	 UXktXYMTwTkM9Nfq1sDeLMeA/tmE6vBrSn4Md6fIhrOKWPgGUdBGtZ2JSxc66Mtvm3v7H
	 AVvcFhVWg1VhckR+HqvhbNnikDKTIi0ykSKWMYJj7HYSOVWRmg5fAXUy0R9ACe6Ydlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qw5+F4D+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63C9606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qw5+F4D+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97DF91F00A07;
	Tue,  8 Dec 2026 18:20:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796754023;
	bh=/CRvYfGApg8VCZ5EkI1qYJc5GpVUZuPSxi6Fa2j3R4c=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=qw5+F4D+VmFP1jfrlyrygys+Hkfh+Y4JmCpnx2U2Hrd/MumaDYVH0nQYMz5XohPF9
	 4Zy3p+AGZpoFNT3sHCyiEhNWAFmuEXZfTqqxUR5bs9ABN9DC8q0F4lRGRKa9Z4f+xg
	 UDiBFs22YYj+bjPoe9wMTac0Jm/+EF5iegXCZfOE=
Date: Tue, 08 Dec 2026 10:20:23 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-3-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-3-9bbeabb555d2@kernel.org>
Subject: [to-be-updated] mm-hugetlb-restore-the-reservation-when-racing-with-another-reservation.patch removed from -mm tree
Message-Id: <20261208182023.97DF91F00A07@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: restore the reservation when racing with another reservation
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-restore-the-reservation-when-racing-with-another-reservation.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/hugetlb: restore the reservation when racing with another reservation
Date: Thu, 03 Dec 2026 12:37:26 +0100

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

Link: https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-3-9bbeabb555d2@kernel.org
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

