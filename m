Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342779;
	b=GGhD7oeDkjolif2llkrVaXvAa9Ft0G3zu3jz8X/+az94NmZZuk/4PlsCKmD+qPMiaxu6
	 js+f5VbgBZjNP7IVmU/9UyzpAPUCdcF4A4E4vJj6KfR6O/oPMg9wAgPXt4jPF1lrD3f8Q
	 panDIdqT6RONPX96md5HJYQXgmXnzG85et6UY3sBfCwpZkadRLKGo5thKJO4HIWjBspFF
	 AKqu7njLqEVOfBdoqinsDxWwOwrehmaMlsysYpmZeKIfR52OO4SjJqNYXyAvytjEJcXdI
	 lR4q+rSAO85zgQp/HpSPRMY7SZLZbHbp1L486etFPkHtpEw1dRY27WnmClxLRDc+vHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342779;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mVvVkhTgPIxPs0RbO0jZpSvgLplszx3RMritVau9WGQ=;
	b=3TR9FOGhmfvRGwL5/z4jvjH2t1lT8sg+xUUNmTWUsC1qjpwK7Xprxh7cgCjQd63iTgWK
	 OvwbccN3lIr0BjH0NBhuYBAcfwvM1iF+oGhr+7qGBdY52fhZ81zhyH8Rve16IlwcnOFB1
	 XUArOwNNKUjAhkvCWQYCG9ZQ/aKwfj8fDHTqVwS/9K04Wxl0tDnkETUCU836J7YB+Vyc2
	 ebAPfRe2LU7tVVNVMFwgAT4CrhKw9Yw1l7fmljWmSmUIlZvtrdx+/kEqPnS/O8akThZ4Y
	 DEP1e50y2X/mADLVYl7idtPgom3a0qhcOC81Q57YmsL+yJIGxKeJAIC82nyMSIrBL1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mDsUFhVP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E61606A330;
	Fri,  4 Dec 2026 00:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mDsUFhVP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D96E1F000C2;
	Fri,  4 Dec 2026 00:06:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796342779;
	bh=mVvVkhTgPIxPs0RbO0jZpSvgLplszx3RMritVau9WGQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mDsUFhVPkANiKsp6Jemru/tmS+OsLvoUE5USVKnjn5uQlXZmj/i6GCy0ykKaYWhHM
	 fwcV++tbai9ryM26dXQy1N6YUu904kNRn/WG/N8ZIbLR7RNyAmiyA2V8UvSK/Q9nwy
	 aOecVVr21q9omWtLHanbM6qRytwhAesG8AbSgvw8=
Date: Thu, 03 Dec 2026 16:06:18 -0800
To: mm-commits@vger.kernel.org,will@kernel.org,vivek.kasireddy@intel.com,
	vbabka@kernel.org,svens@linux.ibm.com,surenb@google.com,
	stable@vger.kernel.org,skhan@linuxfoundation.org,rppt@kernel.org,
	riel@surriel.com,rdunlap@infradead.org,peterz@infradead.org,
	peterx@redhat.com,osalvador@kernel.org,npiggin@gmail.com,
	nao.horiguchi@gmail.com,muchun.song@linux.dev,mhocko@suse.com,
	mgorman@suse.de,ljs@kernel.org,linmiaohe@huawei.com,liam@infradead.org,
	leitao@debian.org,kraxel@redhat.com,josef@toxicpanda.com,jgg@ziepe.ca,
	hughd@google.com,hca@linux.ibm.com,gor@linux.ibm.com,corbet@lwn.net,
	borntraeger@linux.ibm.com,baolin.wang@linux.alibaba.com,arnd@arndb.de,
	apw@canonical.com,aneesh.kumar@kernel.org,airlied@redhat.com,
	agordeev@linux.ibm.com,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <68dcdfbc-2755-437f-bf58-d175b1740afd@kernel.org>
References: <68dcdfbc-2755-437f-bf58-d175b1740afd@kernel.org>
Subject: [folded-merged] mm-hugetlb-serialize-page-cache-allocations-with-truncation-fix.patch removed from -mm tree
Message-Id: <20261204000619.4D96E1F000C2@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fixup: mm/hugetlb: serialize page-cache allocations with truncation
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-serialize-page-cache-allocations-with-truncation-fix.patch

This patch was dropped because it was folded into mm-hugetlb-serialize-page-cache-allocations-with-truncation.patch

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: fixup: mm/hugetlb: serialize page-cache allocations with truncation
Date: Thu, 19 Nov 2026 17:57:41 +0100

Update documented locking order in mm/rmap.c.

Link: https://patch.msgid.link/68dcdfbc-2755-437f-bf58-d175b1740afd@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Oscar Salvador (SUSE) <osalvador@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Mel Gorman <mgorman@suse.de>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Hugh Dickins <hughd@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Vivek Kasireddy <vivek.kasireddy@intel.com>
Cc: Dave Airlie <airlied@redhat.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Breno Leitao <leitao@debian.org>
Cc: Will Deacon <will@kernel.org>
Cc: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Heiko Carstens <hca@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Sven Schnelle <svens@linux.ibm.com>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Gerd Hoffmann <kraxel@redhat.com>
Cc: Josef Bacik <josef@toxicpanda.com>
Cc: <stable@vger.kernel.org>

 mm/rmap.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/mm/rmap.c~mm-hugetlb-serialize-page-cache-allocations-with-truncation-fix
+++ a/mm/rmap.c
@@ -48,8 +48,9 @@
  * hugetlbfs PageHuge() take locks in this order:
  *   hugetlb_fault_mutex (hugetlbfs specific page fault mutex)
  *     vma_lock (hugetlb specific lock for pmd_sharing)
- *       mapping->i_mmap_rwsem (also used for hugetlb pmd sharing)
- *         folio_lock
+ *       mapping->invalidate_lock (when allocating page cache folios)
+ *         mapping->i_mmap_rwsem (also used for hugetlb pmd sharing)
+ *           folio_lock
  */
 
 #include <linux/mm.h>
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

