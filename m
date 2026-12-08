Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755569;
	b=qO0W7rnNlrFl4yualIlyVIqxH/VYviDpDRdPIsxQFnfN6H3ZlqR10bpMYSTzwGt/ge9O
	 rPfgngeyaaOUKyLgvUwr8438ooPKVSJUOLv6anxBK7vm57FYgJLu0vzRQlf/LVq07iIQL
	 AT0WpuNCbZEy0ilCf42GM7ZzkYdz8e+pqbPqm0UGNE9tDk5Cw8gt6M2XQb9fiVli7oFbk
	 ggJbqQhrHCWySAXXkSYgh+imUnUxKkag3BGwpIarLexpRKfrm5esrOh2z+1WzyZvVtYD1
	 NqG38lYLmvDdm9hi6qdnYwc0b+eZfycT7guDvOIs8EkV+00fSSRYGz8dtNVxJnJu6UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755569;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ayOtz15ZLGW9GB40wDt55Rz8qDOewdYfZ9+dHUl1Dwc=;
	b=enWMaza1uSHx0vTTRKI4ao0utk+YwXOE8EKQ4IFHxSBv+93VimM7aq9i1s1N4nSKfgRs
	 GuLhCIMp9fWXsjzQNQB/0NCOLpGsQEacGqvChdTArvJNXGTXs1zpKuUEqujgRjukqmhBc
	 KppvTv6LNUPZb+uKMebZAYcEXnxJyHi6gOkAN8nmUo1reAO5YpzbJdtuns7SGcB0+HPal
	 10ZcdEGkdcxknKuIsQO0OuHkG9ORAAzcp95c0xixKs5NqOOGNOF6z8Vqo8Bn3Xt+5Nx4q
	 CaS+iQR0bVl4KETUErMCQ9W7JYkgnsYEClwVjMpD2/44D5y3zHNDqFAsmKLjJBs8TVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uoGmRaxc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95254606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uoGmRaxc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5196B1F00936;
	Tue,  8 Dec 2026 18:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796755569;
	bh=ayOtz15ZLGW9GB40wDt55Rz8qDOewdYfZ9+dHUl1Dwc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uoGmRaxcWnYpN3NPqCAsx4p75S5Pc3ULLi+5Nid6fktH0vBu8SZJXxLDxjvIuji/1
	 zhSnslt9icpIaoNB4spHwhNbK8oZiwWKoynkuXgQCwzq4kV1qvgMA9pqeYsG3WjJmL
	 jPJzdJQpkRnmyOhEI7mTQdCsgrK+653Z9eimNQyc=
Date: Tue, 08 Dec 2026 10:46:08 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-24-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-24-c58829b0625c@kernel.org>
Subject: + mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios.patch added to mm-unstable branch
Message-Id: <20261208184609.5196B1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb: only check PMD table sharing for PMD-sized folios
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios.patch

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
Subject: mm/hugetlb: only check PMD table sharing for PMD-sized folios
Date: Tue, 08 Dec 2026 15:50:16 +0100

hugetlb_pmd_shared() reads "pt_share_count" from the ptdesc of the page
table that maps a hugetlb folio, independent of the folio size, to tell
whether that page table is shared. Only PMD tables have a valid
"pt_share_count"; for other folio sizes, such as 1 GiB folios on x86
that are mapped by a PUD table, we read whatever another user of the
union left behind.

As a result, such folios might be reported as shared in smaps and as not
exclusively mapped in pagemap, and mbind(MPOL_MF_MOVE) and
migrate_pages() might skip them.

Let's fix it by adding hugetlb_folio_maybe_mapped_shared(), which
combines folio_maybe_mapped_shared(), documented to not care about page
table sharing, with a check for PMD table sharing only for PMD-sized
folios, and using it in the affected callers.

This has low urgency.

Link: https://patch.msgid.link/20261208-hugetlb_fixes_2-v3-24-c58829b0625c@kernel.org
Fixes: ca1a47cd3f5f ("mm/hugetlb: fix hugetlb_pmd_shared()")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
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
Cc: Jiaqi Yan <jiaqiyan@google.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: <stable@vger.kernel.org>

 fs/proc/task_mmu.c      |    6 ++----
 include/linux/hugetlb.h |   16 ++++++++++++++++
 include/linux/mm.h      |    4 ++--
 mm/mempolicy.c          |    2 +-
 4 files changed, 21 insertions(+), 7 deletions(-)

--- a/fs/proc/task_mmu.c~mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios
+++ a/fs/proc/task_mmu.c
@@ -1216,8 +1216,7 @@ static int smaps_hugetlb_range(pte_t *pt
 
 	if (folio) {
 		/* We treat non-present entries as "maybe shared". */
-		if (!present || folio_maybe_mapped_shared(folio) ||
-		    hugetlb_pmd_shared(pte))
+		if (!present || hugetlb_folio_maybe_mapped_shared(folio, pte))
 			mss->shared_hugetlb += huge_page_size(hstate_vma(vma));
 		else
 			mss->private_hugetlb += huge_page_size(hstate_vma(vma));
@@ -2140,8 +2139,7 @@ static int pagemap_hugetlb_range(pte_t *
 		if (!folio_test_anon(folio))
 			flags |= PM_FILE;
 
-		if (!folio_maybe_mapped_shared(folio) &&
-		    !hugetlb_pmd_shared(ptep))
+		if (!hugetlb_folio_maybe_mapped_shared(folio, ptep))
 			flags |= PM_MMAP_EXCLUSIVE;
 
 		if (huge_pte_uffd(pte))
--- a/include/linux/hugetlb.h~mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios
+++ a/include/linux/hugetlb.h
@@ -1386,6 +1386,22 @@ static inline bool hugetlb_pmd_shared(pt
 }
 #endif
 
+#ifdef CONFIG_HUGETLB_PAGE
+static inline bool hugetlb_folio_maybe_mapped_shared(struct folio *folio,
+		pte_t *ptep)
+{
+	if (folio_maybe_mapped_shared(folio))
+		return true;
+	return folio_size(folio) == PMD_SIZE && hugetlb_pmd_shared(ptep);
+}
+#else /* !CONFIG_HUGETLB_PAGE */
+static inline bool hugetlb_folio_maybe_mapped_shared(struct folio *folio,
+		pte_t *ptep)
+{
+	return true;
+}
+#endif /* CONFIG_HUGETLB_PAGE */
+
 bool want_pmd_share(struct vm_area_struct *vma, unsigned long addr);
 
 #ifndef __HAVE_ARCH_FLUSH_HUGETLB_TLB_RANGE
--- a/include/linux/mm.h~mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios
+++ a/include/linux/mm.h
@@ -3199,8 +3199,8 @@ static inline size_t folio_size(const st
  *    #. If the folio might get mapped in the (near) future (e.g., swapcache,
  *       pagecache, temporary unmapping for migration).
  *    #. If the folio is mapped differently (VM_PFNMAP).
- *    #. If hugetlb page table sharing applies. Callers might want to check
- *       hugetlb_pmd_shared().
+ *    #. If hugetlb page table sharing applies. Callers might want to use
+ *       hugetlb_folio_maybe_mapped_shared().
  *
  * Return: Whether the folio is estimated to be mapped into more than one MM.
  */
--- a/mm/mempolicy.c~mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios
+++ a/mm/mempolicy.c
@@ -833,7 +833,7 @@ static int queue_folios_hugetlb(pte_t *p
 	 * cannot easily detect if a folio is shared.
 	 */
 	if ((flags & MPOL_MF_MOVE_ALL) ||
-	    (!folio_maybe_mapped_shared(folio) && !hugetlb_pmd_shared(pte)))
+	    !hugetlb_folio_maybe_mapped_shared(folio, pte))
 		if (!folio_isolate_hugetlb(folio, qp->pagelist))
 			qp->nr_failed++;
 unlock:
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

