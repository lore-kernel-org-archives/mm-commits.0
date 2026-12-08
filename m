Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754040;
	b=FZ9tXk/TDQBpTMkD66wDUthW3ea91xgj6ZkDulu5SmYjbC5OTQx6blE21+3sk2IOCru9
	 SSmXooupzZ1QzcLZpUJf2GZhAbGUW0Xxavq1yewoZCFkOVFqmFYWe264ORbPB8d2/pQx2
	 ZGdD2CelGntiLZBrcRnGRGeCO0L585FChoTbHYg/ydIWf+0WzJ1wlaU6bVw4uXB6RRcaN
	 X9yNRJQhfiI/MuFvx320pKXmrEZB4d/Vdr66yFCMNALQ6Pxye1+DOyWykwp0ggmqT+TBj
	 O5o+AyjN78yW+0rbbowkRKkDWhfp0z7F6WAGCv3ibRvBsZB9VO7SmPianZicQuGrZ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754040;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=UjVpwLSUZRf4LTSQDcLWTYkYhw9zFqKGP+dsTCJKhmQ=;
	b=roDTUhHCmQICEGI/kScChuC0JGK/nlMbB89Pm5pHIEnGv3Qd8ybTKyKJNpd+XX7kRHTe
	 ayg6R9VCgSQUdox8DomA5526JJqPcAqbynaKSL78YgXdYA3lnoljGNaMWQvg5KINdO1Al
	 Tzx+z8WVNUTwBVOR5bgE9ZJa15ewq7mqRif3FdkmmQUYARMnQxLOXttHgqzRckizwSmm0
	 QiMZqQ0PPUeAhFmWtH0mzBm4+ugVSLCX8mXM2+PxA8iFViX844C42la6GJrcR9naxDvTB
	 AtcSim0uEw9vzyJG5ZEo4kLhXXdXYd3ksVNfUqXmTHvPhAxKsfuk9I3KtL6X/372xnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sqt+n4qc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CDD606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sqt+n4qc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8381F0092B;
	Tue,  8 Dec 2026 18:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796754040;
	bh=UjVpwLSUZRf4LTSQDcLWTYkYhw9zFqKGP+dsTCJKhmQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=sqt+n4qcQ5ooyBQoEJ5VH2e/xGNAnhGZsxCBlmXDr+3PTr6DvUAMJKeL/lEHk/S8q
	 2BVqRsjUY9w2QjPHFLcMKJa4y9sNuxnBk5CkzB3lt31Xoap5Nv/hIg3UKn2kLvyqg8
	 Zc0KQ9wYtLLYFJ3THdDfNBHJHPTQh2xuHXCF/HjI=
Date: Tue, 08 Dec 2026 10:20:40 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-14-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-14-9bbeabb555d2@kernel.org>
Subject: [to-be-updated] hugetlbfs-fix-integer-overflow-when-punching-holes.patch removed from -mm tree
Message-Id: <20261208182040.6B8381F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: hugetlbfs: fix integer overflow when punching holes
has been removed from the -mm tree.  Its filename was
     hugetlbfs-fix-integer-overflow-when-punching-holes.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: hugetlbfs: fix integer overflow when punching holes
Date: Thu, 03 Dec 2026 12:37:37 +0100

hugetlbfs_punch_hole() rounds up the offset to find the first full huge
page in the hole, and zeroes the partial huge page before it, starting at
the offset.

However, if the offset falls into the last possible huge page below
LLONG_MAX, but not at its start, rounding up overflows and hole_start
becomes LLONG_MIN.

Consequently, we will zero from the start of that huge page, not from the
offset.

Reproduced by allocating that huge page with fallocate(), placing data in
it through udmabuf, and punching a hole starting inside it: the data
before the hole gets zeroed.

Let's fix it by clamping hole_start to offset + len on overflow, as
there are no full huge pages in the hole in that case.

This has low urgency: hugetlbfs supports neither write() nor mmap() of
that last huge page, so only something like udmabuf could place data
there, which no reasonable use case does. No need to CC stable.

Link: https://patch.msgid.link/20261203-hugetlb_fixes_2-v2-14-9bbeabb555d2@kernel.org
Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate hole punch")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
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

 fs/hugetlbfs/inode.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/fs/hugetlbfs/inode.c~hugetlbfs-fix-integer-overflow-when-punching-holes
+++ a/fs/hugetlbfs/inode.c
@@ -672,8 +672,12 @@ static long hugetlbfs_punch_hole(struct
 
 	/*
 	 * hole_start and hole_end indicate the full pages within the hole.
+	 * If rounding up overflows, there are no full pages in the hole.
 	 */
-	hole_start = round_up(offset, hpage_size);
+	if (check_add_overflow(offset, hpage_size - 1, &hole_start))
+		hole_start = offset + len;
+	else
+		hole_start = round_down(hole_start, hpage_size);
 	hole_end = round_down(offset + len, hpage_size);
 
 	inode_lock(inode);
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

