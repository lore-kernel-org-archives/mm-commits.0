Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942384;
	b=A1KD/1IPZ9RrJiYdHpyo7bv6w6QLQirCfN/8FP9g0+Ftgh03xSa0sMuAjca9GZo/JrCk
	 zZVe08+9/wOAhm7HSrIRU9WAvg9M4xFHCTZxGnd4q20GYyesl3EQ9aNzepKr8l8nUOfB3
	 //BDz3VJpZKhJLsSDsmvPTBL38QA55AsQwLC5eRjJemN3sotlMlyUD/cbeNoZnCAsQcj4
	 I8kXzu4JMaXYrLhEB02P/oU9CmWCDdRZrl/yaCQ7IxIeQFf8/TzjKVWz/MMyH0rNo+nRV
	 A1IKUxqCv3efHlFHKg9gyugoncFkfyovP9Cwy1npTbJI+/V3T9t8eMzOPfh48xUyH1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942384;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=oSTsWRsJCu4nFfSmkwXsftLm0ivHX7k3FIALBk75XnA=;
	b=jGA9GQ+Uy+BSTLHpA2iYf0TzWlNuEsC2YTAgKH9eD2JpBnm3c6vj5BZ6CvYxcM8D8THs
	 J8nwhw01qT/b2Ud/p9P0MdAA/u+Tt/GB4XFvK2Unpb/pd0PaxDNXg+490tJzKtiS5G0HC
	 qtPfJR/6e3KcPEr80s8tlKQM1bsddnX4YLpZIYFG5vTH2LHeCBza3KgGyqPmAdLdpV11P
	 1x8A37/hlb1EiH853PQ5j0c1iJGjS4v7bT+qJJFW9HwnEqfjUli/o/SCPcNGphJ9dyS5+
	 TZRATGp6ZYqEY7+asbF0YA7jBMFobTJl7LgnS7XMwIRpgseLkpH0UPq33Yp7ZS7cltw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xF5sZBZp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49044606A325;
	Thu, 10 Dec 2026 22:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xF5sZBZp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FB4D1F0092B;
	Thu, 10 Dec 2026 22:39:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942384;
	bh=oSTsWRsJCu4nFfSmkwXsftLm0ivHX7k3FIALBk75XnA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=xF5sZBZpgJOE8p12xf4hKsv5O2p28UIoI9PyDIk2+uVISKvaSr2scu0xSlDzoghwC
	 KjW8RQABZe2TDqrJvJg+1qyu/iKirNjIe5fjn9PQRwyqPpoYom0hyslpL3CIZNYMyr
	 GO1lujfY+UPeY5rd55kvkUaWj92rgDbzUQ+j+G5k=
Date: Thu, 10 Dec 2026 14:39:43 -0800
To: mm-commits@vger.kernel.org,will@kernel.org,vivek.kasireddy@intel.com,
	vbabka@kernel.org,svens@linux.ibm.com,surenb@google.com,
	stable@vger.kernel.org,skhan@linuxfoundation.org,rppt@kernel.org,
	riel@surriel.com,rdunlap@infradead.org,peterz@infradead.org,
	peterx@redhat.com,osalvador@suse.de,osalvador@kernel.org,npiggin@gmail.com,
	nao.horiguchi@gmail.com,muchun.song@linux.dev,mhocko@suse.com,
	mgorman@suse.de,mason@kernel.org,luojiajun3@huawei.com,ljs@kernel.org,
	linmiaohe@huawei.com,liam@infradead.org,leitao@debian.org,kraxel@redhat.com,
	josef@toxicpanda.com,jgg@ziepe.ca,hughd@google.com,hca@linux.ibm.com,
	gourry@gourry.net,gor@linux.ibm.com,corbet@lwn.net,borntraeger@linux.ibm.com,
	baolin.wang@linux.alibaba.com,arnd@arndb.de,apw@canonical.com,
	aneesh.kumar@kernel.org,airlied@redhat.com,agordeev@linux.ibm.com,
	ackerleytng@google.com,4ncienth@gmail.com,david@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261116-fixes_hugetlb-v2-2-4dd9e94ea9ac@kernel.org>
References: <20261116-fixes_hugetlb-v2-2-4dd9e94ea9ac@kernel.org>
Subject: [merged mm-stable] mm-hugetlb-compare-against-persistent-count-when-freeing-lowmem-folios.patch removed from -mm tree
Message-Id: <20261210223944.0FB4D1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: compare against persistent count when freeing lowmem folios
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-compare-against-persistent-count-when-freeing-lowmem-folios.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/hugetlb: compare against persistent count when freeing lowmem folios
Date: Mon, 16 Nov 2026 19:29:23 +0100

try_to_free_low() gets a target number of persistent folios, but
compares it with "nr_huge_pages", which includes surplus folios. As a
result, it can free lowmem folios below that target.

For example, with two persistent folios and one surplus folio, a target
of two can still end up freeing one persistent folio.

Compare against persistent_huge_pages() instead. Convert the macro to a
helper function and place it before try_to_free_low().

Link: https://patch.msgid.link/20261116-fixes_hugetlb-v2-2-4dd9e94ea9ac@kernel.org
Fixes: 7893d1d505d5 ("hugetlb: Try to grow hugetlb pool for MAP_PRIVATE mappings")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song <muchun.song@linux.dev>
Reviewed-by: Rik van Riel <riel@surriel.com>
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Mel Gorman <mgorman@suse.de>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: Michal Hocko <mhocko@suse.com>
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
Cc: Chris Mason <mason@kernel.org>
Cc: Daehyeon Ko <4ncienth@gmail.com>
Cc: luojiajun <luojiajun3@huawei.com>
Cc: Ackerley Tng <ackerleytng@google.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-compare-against-persistent-count-when-freeing-lowmem-folios
+++ a/mm/hugetlb.c
@@ -1348,6 +1348,11 @@ static unsigned long available_huge_page
 	return h->free_huge_pages - h->resv_huge_pages;
 }
 
+static unsigned long persistent_huge_pages(const struct hstate *h)
+{
+	return h->nr_huge_pages - h->surplus_huge_pages;
+}
+
 static struct folio *dequeue_hugetlb_folio(struct hstate *h, gfp_t gfp_mask,
 					   struct mempolicy_interpreted *mpoli)
 {
@@ -3799,7 +3804,7 @@ static void try_to_free_low(struct hstat
 		struct folio *folio, *next;
 		struct list_head *freel = &h->hugepage_freelists[i];
 		list_for_each_entry_safe(folio, next, freel, lru) {
-			if (count >= h->nr_huge_pages)
+			if (count >= persistent_huge_pages(h))
 				goto out;
 			if (folio_test_highmem(folio))
 				continue;
@@ -3853,7 +3858,6 @@ found:
 	return 1;
 }
 
-#define persistent_huge_pages(h) (h->nr_huge_pages - h->surplus_huge_pages)
 static int set_max_huge_pages(struct hstate *h, unsigned long count, int nid,
 			      nodemask_t *nodes_allowed)
 {
_

Patches currently in -mm which might be from david@kernel.org are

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

