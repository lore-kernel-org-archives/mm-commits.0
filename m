Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754045;
	b=caWPCRJjo4e42ZlCawSqEa1WDC0+3mMULjbUI7HLCc7UeqrjcwuZ7q4/Sd+VMPu77bBl
	 86H0IDc4EbXCJyKKhhPcwkolUjP/B4f5JnDVTghjg7tmfgUY1NyY+jH28leJxj0ybofJT
	 VFIJaKPjOdNrT4sgsRQfc+ZfdoUjfK+V2Y1p65CrCji53ro+GBkaM7b5RXbA40S9M1tvE
	 YwtZKwo1MlIR53FmDatdQ8tXbN2P9UuSXAfEtkuny/7bKMeBzontB/wW3BERBiyU3qdkw
	 Zkx4LHao30hzWvBDCkqvf6TAEOmFVL3oH4h5sV4YZ0wCSUWT+zAsUPaTluzLnzCer+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754045;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=uLBb01MSGjbxrPoTPuzVgMp6JKrkCy4NCaIb5bA8U/U=;
	b=QcXs6IjNNDB79K0NrLTStq/mZZUufbmMEWBYO9AHL61US0uqUzRxjKOz8DTqHfsoqAzo
	 zVGjzLojcH4Q84BEwpeKKT6T4KhScwp3xsdHOtuSqhgTDLVfYgTrW+x5dLSJCF4KxBcb6
	 utOKbxLxo7BFnN5rASazWz1ivvY2k3iXYk54l1BNFXZcRGJLqkvqTUOVPziQCPf8UDgbl
	 pOZBcRz1nNO0XrvYMmcsE3thGAftOCjUxNQPpyW3lnuZKODvXDovaSGavAxovRaTaHmfV
	 xW+N71/FBpbgKhK38Bt47KNM5riqlg9OUw+EHC8N00mk3EqY2BQkjJIsA4ICwQ731uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="iAB/NeEO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E9D606A32D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iAB/NeEO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BA901F0092B;
	Tue,  8 Dec 2026 18:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796754045;
	bh=uLBb01MSGjbxrPoTPuzVgMp6JKrkCy4NCaIb5bA8U/U=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=iAB/NeEOjds/GIHYsKyOKO4/ErBODtV+awhplT+bZpAOKTkbJ37Sqo7IShcGj1x7+
	 lzRbopPJWtF0PmDoErHpwQYvcEi9+oSnqyiHTlqRjlRBxBSL88wo0lG4kXM4Anytnf
	 qTRsl6EtHoauqIY+FlZZwZZyDsChkKcIGHvzRzB0=
Date: Tue, 08 Dec 2026 10:20:44 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-17-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-17-9bbeabb555d2@kernel.org>
Subject: [to-be-updated] hugetlbfs-dont-overflow-the-pseudo-vma-address-in-fallocate.patch removed from -mm tree
Message-Id: <20261208182045.4BA901F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: hugetlbfs: don't overflow the pseudo VMA address in fallocate()
has been removed from the -mm tree.  Its filename was
     hugetlbfs-dont-overflow-the-pseudo-vma-address-in-fallocate.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: hugetlbfs: don't overflow the pseudo VMA address in fallocate()
Date: Thu, 03 Dec 2026 12:37:40 +0100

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

Link: https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-17-9bbeabb555d2@kernel.org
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

