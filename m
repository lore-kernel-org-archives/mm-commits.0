Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754065;
	b=WwcxtHGWhjLFQYY2ZuwMmwWjhXcGlyDjwTObZqe6g6g6ue/pSAyZqUU+YGvXSVEV7Q71
	 UqZWsnXPd6Qtlg5j4/50nt/Hq+CaU6rcVftsYxFvw0EhYlg1Tyt7ZUKKpCRDV14MLfucn
	 MChmRkpL1v27ugJ1cDNYlnr96OlctivoKIkJYyh5aWsw/oKTn4BbVZfF7i2byrhHHqpCf
	 QGZy99bmlY5RWvEopqiYaFuyHs9hCZXRRU50F9fuRZRjW3VcApF/4OQ3U25aVRw9ElWjl
	 S+GAe1xtKTDTjc6YZrWxdoIWJyw6cAljg5dvI0Lf0emM9I8BbOdoXsTjIlMMS0fNMbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754065;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=p3LVfrbkrNweUlO69SRzMDnE0D+nK92KCIpWnvzhOzs=;
	b=WHIB1wPNC78wjblNeMIItQ0H/uWX5aZ/xe/KKX2Zrlsa9AJn3f9BsgT5J7eZ1vcNZjNy
	 dXzea2+jj1ui/sTj0jPzNSO9CrlZs/sCCoAK3uet59CPndt7TAPsFHNgacGidbFl4uzMj
	 99s3+1zeMynB1vISJS8zTEWmy1Xcb9s7gvZ0HxFphPvLW9BeoJ7lkY6lkjBbMhKq5C5F+
	 HJlj8J8uiAYF3lZYb0sWn/MMzQsCLYiNTu9r2wJZY1Rb7hvZoC88AycHL8OWA3fSaREY7
	 TFKGfljxaQep9BFhRLFRLKwjfJyIfqkfGU4wgmeg5Z+lNSB6TYJIqEpyMb8ehcwrSeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2pDzToP+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A12606A330
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2pDzToP+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E42D1F0092B;
	Tue,  8 Dec 2026 18:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796754065;
	bh=p3LVfrbkrNweUlO69SRzMDnE0D+nK92KCIpWnvzhOzs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=2pDzToP+nL7YMAVIhg0d+XygNMYriF70mtd8GxHslgLQdlLZJJQWX3lkahxxnrtP3
	 1uikgO69sUGTOrFG0GuBGgByEw23CRMj2ey26xAqpEJF4UC5JH2ubV9lzLinakRKYx
	 FWNTRVpoOJLCX/147yun1GEdQppHAiCDAsmGdeTw=
Date: Tue, 08 Dec 2026 10:21:04 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-29-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-29-9bbeabb555d2@kernel.org>
Subject: [to-be-updated] mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect.patch removed from -mm tree
Message-Id: <20261208182105.2E42D1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: don't share page tables of a VMA during mprotect()
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/hugetlb: don't share page tables of a VMA during mprotect()
Date: Thu, 03 Dec 2026 12:37:52 +0100

When mprotect() of a shared hugetlb mapping races with a hugetlb fault
in another process that can share the same PMD table, we can end up with
page table entries that don't match the VMA flags, such as writable ones
in a PROT_READ mapping or PROT_NONE ones in accessible VMAs.

huge_pmd_share() takes i_mmap_rwsem and shares a PMD table if the flags
of the two VMAs match, so while that lock is held the entries in a
table have to match the flags of its VMA.

However, mprotect_fixup() stores the new flags without i_mmap_rwsem, and
only hugetlb_change_protection() takes it. A fault in between shares a
table that still has the old entries, and the walk then unshares the
table instead of changing them:

    process A                        process C
    VMA is RW, entries are RW        VMA is R, PUD is empty
    =========================        ======================
    mprotect_fixup()
      VMA flags = R
                                     huge_pmd_share()
                                       i_mmap_lock_read()
                                       flags match, take A's table
                                       i_mmap_unlock_read()
      hugetlb_change_protection()
        i_mmap_lock_write()
        huge_pmd_unshare()
          clear A's PUD, return 1
        skip the entries
                                     VMA is R, entries are RW

mprotect() changes both the flags and the entries while holding the
mmap lock in write mode.

Let's fix it by only sharing the page tables of another VMA if we can
try-read-lock the mmap lock of its mm. If the trylock fails, we simply
try the next VMA, or allocate our own page table.

A trylock is fine, as we hold i_mmap_rwsem, which is usually taken under
the mmap lock.

This has medium urgency, as it can result in endless page fault loops if
mprotect() races with PMD table sharing and we end up with PROT_NONE
entries in accessible VMAs. If the kernel accesses such memory, for
example in copy_to_user(), the loop happens in the kernel and the task
cannot be killed.

Link: https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-29-9bbeabb555d2@kernel.org
Fixes: 39dde65c9940 ("[PATCH] shared page table for hugetlb page")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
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
Cc: Jiaqi Yan <jiaqiyan@google.com>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |   14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect
+++ a/mm/hugetlb.c
@@ -7267,15 +7267,23 @@ pte_t *huge_pmd_share(struct mm_struct *
 		if (svma == vma)
 			continue;
 
+		/*
+		 * Stabilize the svma flags, as mprotect() changes flags
+		 * before adjusting page tables.
+		 */
+		if (!mmap_read_trylock(svma->vm_mm))
+			continue;
+
 		saddr = page_table_shareable(svma, vma, addr, idx);
 		if (saddr) {
 			spte = hugetlb_walk(svma, saddr,
 					    vma_mmu_pagesize(svma));
-			if (spte) {
+			if (spte)
 				ptdesc_pmd_pts_inc(virt_to_ptdesc(spte));
-				break;
-			}
 		}
+		mmap_read_unlock(svma->vm_mm);
+		if (spte)
+			break;
 	}
 
 	if (!spte)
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
mm-hugetlb-count-migration-entries-at-fork-and-unmap.patch
mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared.patch
mm-hugetlb_cgroup-charge-faults-to-mm-owner.patch

