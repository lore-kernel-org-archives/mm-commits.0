Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755578;
	b=Bi38XuIFptrggoqSAs6X/ddgZJj82m/Jy7ExkVe7O3bjsy/kUJ5cyeIefuPLmYV9AAKr
	 otWGzdW5f6V8os6gcj2jgThvQ0CQ5M4llzzvfbxzI52emyjLpOb5rNcXlfSIDC7dhibtK
	 t3oSfhImqtfqQyIujXsWr6+mVNewpR6NNnoXtNysHoxkL15vlAb1OuSNpi5kyvrF3tK3i
	 FVQfEEByhN+/cz04Hrwua5E8OwvqnpPl17SgdCTbaevE3GgAbuKXML+zVoY7iSyXOQ3ON
	 YL+e+QqEBL5GguOuvwNcJm1Jaep3yomeaAtVoEHSpjMuji3e7ho3K66xZKgeO/4oWqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755578;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mt2g4TQWzdJNaegM0BOXewyGoNApVTrwZDr4wwoH6Ms=;
	b=f33GuwvNMa/eTCRj5zowJuCFXpVZtCJWM7YMGnxPMybjCBiAL1Pw8SQ2hwNti039d+Ur
	 MR60tTBx211E26zB/HofbhZEfnHVsaXwVrQnA1j5hMX5ZaYwH5rOzarmSDsm5k2RDCwB6
	 IrCT1TUFukvOr2WkfV7COY6HJe29v7JEVzseMDD4XonRkILZH1bBcRKkNTZ54UKrGS3dj
	 uu90YY4s2ERtHHIVELhCLgF7WM4okWxBfaCPeogwilX1fBx4fbjhgVzjbm60EcS1K7pRd
	 d1/aq/Q7ipFL89D66Y76GaRHAI4ltqIy3ytiA6ZXmRa7OvglfsbrcBw4TyHdRD0GqgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZFES+5GH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270A7606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZFES+5GH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE2FB1F0092B;
	Tue,  8 Dec 2026 18:46:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796755577;
	bh=mt2g4TQWzdJNaegM0BOXewyGoNApVTrwZDr4wwoH6Ms=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ZFES+5GHdIML2KN1tS2NVSzAhwuywJGl4t7CU6fO7C8zAXKqnpFciLAFaG8vZ4ZHn
	 qIsoHCwxpqFowUm1WRPUh9m3MjbcU2U+uNpccSd9JG1AA4lRlhhEDgPtYtsquAvd8s
	 Lm3b8GYrjdEa41TImBRLD9aMMNAJSnsL6IQgCXus=
Date: Tue, 08 Dec 2026 10:46:17 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org>
Subject: + mm-hugetlb-dont-unshare-pmds-without-pmd-table-sharing.patch added to mm-unstable branch
Message-Id: <20261208184617.CE2FB1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb: don't unshare PMDs without PMD table sharing
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb-dont-unshare-pmds-without-pmd-table-sharing.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb-dont-unshare-pmds-without-pmd-table-sharing.patch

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
Subject: mm/hugetlb: don't unshare PMDs without PMD table sharing
Date: Tue, 08 Dec 2026 15:50:19 +0100

When we split a hugetlb VMA, __split_vma() calls hugetlb_split()
between vma_prepare() and vma_complete(), and hugetlb_split() unshares
PMD tables in the PUD_SIZE interval surrounding the split address. When
we register a hugetlb VMA with userfaultfd, hugetlb_unshare_all_pmds()
unshares PMD tables in all PUD_SIZE intervals that the VMA fully covers.

However, on ARM and PA-RISC, vma_prepare() takes flush_dcache_mmap_lock(),
which is xa_lock_irq(), and hugetlb_unshare_pmds() calls
mmu_notifier_invalidate_range_start(), which might sleep. On s390, user
space can make ALIGN(vma->vm_start, PUD_SIZE) in hugetlb_unshare_all_pmds()
overflow to 0.

None of these architectures supports PMD table sharing, so there is
nothing to unshare in the first place.

Consequently, splitting a large shared hugetlb VMA on ARM or PA-RISC
might sleep in atomic context, and registering a hugetlb VMA in the
topmost PUD_SIZE interval with userfaultfd on s390x stalls for a long
time with locks held. It doesn't make any sense to try unsharing.

Let's fix it by returning early from hugetlb_unshare_pmds() if PMD table
sharing is not supported.

This has medium urgency, as unprivileged user space can stall the system
for a long time on s390x.

Link: https://patch.msgid.link/20261208-hugetlb_fixes_2-v3-27-c58829b0625c@kernel.org
Fixes: 081056dc00a2 ("mm/hugetlb: unshare page tables during VMA split, not before")
Fixes: 809cbe72ace8 ("mm/hugetlb: disable PMD sharing for UFFD missing mode")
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
Cc: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/hugetlb.c~mm-hugetlb-dont-unshare-pmds-without-pmd-table-sharing
+++ a/mm/hugetlb.c
@@ -7683,6 +7683,9 @@ static void hugetlb_unshare_pmds(struct
 	spinlock_t *ptl;
 	pte_t *ptep;
 
+	if (!IS_ENABLED(CONFIG_HUGETLB_PMD_PAGE_TABLE_SHARING))
+		return;
+
 	if (!(vma->vm_flags & VM_MAYSHARE))
 		return;
 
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

