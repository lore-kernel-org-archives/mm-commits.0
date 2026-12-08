Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754054;
	b=X2pHznC4xZDMqR2uyxhQ1UYRYZppl6eQuTUlqb1sulkyhcX4T6/NUQM6Mzcctq5/ypNw
	 9QQJKilp8Ap/3cTxavmp/5EYSw/IL647tQNfB6mQJzI+A76wXirWohiRQuh5Tn0AgrPdt
	 9B8NCvgIquZ8DT8i4IC9atnWONP2RKY1PqhvEaP1WzndXltn76HxKI+7h6Hncp8vtAgfp
	 gKyaHoSg3IMoDqHCVY5QmxGly8Q7NYEVPwGOjQCA9Am/+ihagBa4CzT5rxRLhf14cfz9o
	 NoJgp/rz6QkA/azA8r4EvO3NnM1HL4coS9D/jTUqxSAY/Pn1Fl7lpuQJaBXzCs3Qkaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754054;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=WKfH2cp1wOXrWydVc2ptpuFBdX6F9L36Nbcs+G2ktao=;
	b=lY/eKdqatZoBc1G+Sy7R9Fc20wAMU8VzUiy9x3KMq6FUR3LmXmx4mfRskcikCUWzf35R
	 RUXzE3qMuJqViTV+NUKpff2Oa3Ipy7xXAc6VCXKEnROSqYpeyUOpgEwsX8ZztkImZb3S4
	 1Kr+KYMCBo1LaBxj3bAysljDrSlNL3W37u7v0pn5vk5ONN80zFV3dEwu/aapkkwH3NQn1
	 ThjmCVmaS7wYVphYWC1jTUfaFM4dNBlRwI6QVcw9XWuB+I8rQQSPDji51rsjKCiI+ssjv
	 RFg3NdIpDDYHH3V5RRFAY/t9GLIVluXTTLTNYZMP5G+959eh0FkrBIPGAMpC9kAluTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OUjOc6Ow;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FBEE606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OUjOc6Ow
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE9C11F0092B;
	Tue,  8 Dec 2026 18:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796754053;
	bh=WKfH2cp1wOXrWydVc2ptpuFBdX6F9L36Nbcs+G2ktao=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=OUjOc6OwK97CcgL9H21k/2g7ZvvJC7hRbjiWM1QOSu9lSzKGBFxa2dfbghEM/zap1
	 4py3HmHX2FE/Q4e86UtD6s58UXJyQKFRyc309HzHalJ50zPAx54uTiDiYKGqf5HXKL
	 2rIjAmIKCjMdNICrw1Qg8i8r1ENC6208JCLcUcFY=
Date: Tue, 08 Dec 2026 10:20:53 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-21-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-21-9bbeabb555d2@kernel.org>
Subject: [to-be-updated] hugetlbfs-dont-skip-private-vmas-when-unmapping-on-truncation.patch removed from -mm tree
Message-Id: <20261208182053.CE9C11F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: hugetlbfs: don't skip private VMAs when unmapping on truncation
has been removed from the -mm tree.  Its filename was
     hugetlbfs-dont-skip-private-vmas-when-unmapping-on-truncation.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: hugetlbfs: don't skip private VMAs when unmapping on truncation
Date: Thu, 03 Dec 2026 12:37:44 +0100

When truncating a file or punching a hole, hugetlb_vmdelete_list() unmaps
the range from all VMAs that map the file. It skips VMAs whose VMA lock it
cannot trylock, which is fine for shared VMAs: remove_inode_hugepages()
unmaps their page cache folios later.

However, private VMAs that own their reservations have a VMA lock as
well, so, for example, a concurrent page fault or MADV_DONTNEED in such a
VMA makes us skip that VMA, and nobody unmaps its anonymous folios or, on
truncation, its uffd-wp markers later.

Consequently, they stay mapped beyond EOF after a truncation, or inside a
punched hole.

We only need the VMA lock here for PMD table sharing, which synchronizes
on the shareable lock. We already hold the i_mmap lock in write mode.

Let's fix it like commit da48afefa78d ("hugetlbfs: fix unmapping folios
from private VMAs") did for hugetlb_unmap_file_folio(): only take the VMA
lock for VMAs with a shareable lock, and always unmap other VMAs only
under i_mmap lock.

This has low urgency, as it requires racing with e.g., a page
fault in the private VMA.

Link: https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-21-9bbeabb555d2@kernel.org
Fixes: bf4916922c60 ("hugetlbfs: extend hugetlb_vma_lock to private VMAs")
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
Cc: <stable@vger.kernel.org>

 fs/hugetlbfs/inode.c |   16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

--- a/fs/hugetlbfs/inode.c~hugetlbfs-dont-skip-private-vmas-when-unmapping-on-truncation
+++ a/fs/hugetlbfs/inode.c
@@ -482,10 +482,16 @@ hugetlb_vmdelete_list(struct address_spa
 	 */
 	mapping_rmap_tree_foreach(vma, mapping, start,
 				  end ? end - 1 : ULONG_MAX) {
+		const bool need_vma_lock = __vma_shareable_lock(vma);
 		unsigned long v_start;
 		unsigned long v_end;
 
-		if (!hugetlb_vma_trylock_write(vma))
+		/*
+		 * We only need additional VMA locking here for PMD table
+		 * sharing, which synchronizes on the shareable lock. Other VMAs
+		 * never share PMD tables, so we can unmap them without it.
+		 */
+		if (need_vma_lock && !hugetlb_vma_trylock_write(vma))
 			continue;
 
 		v_start = vma_offset_start(vma, start);
@@ -493,12 +499,8 @@ hugetlb_vmdelete_list(struct address_spa
 
 		unmap_hugepage_range(vma, v_start, v_end, NULL, zap_flags);
 
-		/*
-		 * Note that vma lock only exists for shared/non-private
-		 * vmas.  Therefore, lock is not held when calling
-		 * unmap_hugepage_range for private vmas.
-		 */
-		hugetlb_vma_unlock_write(vma);
+		if (need_vma_lock)
+			hugetlb_vma_unlock_write(vma);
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

