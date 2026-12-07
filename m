Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668495;
	b=UTj7EVsHOJDAWVkpKCFkJYuHyBkHSfEUiuNINHlWX58hf4GU1K6cO6/9qyQAZWNjmbMv
	 W+Cj6tSuaBrU9rwMivyW/0oXVnh9v4g9VJZfhkB7J5iSIQQiequsaTkUbfnCnohoJi5nU
	 dpaYd+NU+jATne+dXyELAJitn1/qrpPFAeSNRNUu9BKNe/m9RXy9+jjjiTpWmBRDhXgu6
	 Ql7acoyDYguQdClRGJ91FXQmoDHcGC8HXp42OyaJ6x3fvhCq+XIJJHsFMe8T96d1tkFTe
	 Su6EbUGGoDeccIQahuZ9EFdD2K0n1BcCByTGS+/iSyek7lrmLuyYfZI1Y2Jt5nv2umg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668495;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=9/eZRq087fRipnzA50VQMvPzRLPHiQm3UTwKTDq85Rc=;
	b=t+FMB0Y3qDdguXl44gpppHOM1Uu/N7E4irAK5XLYWr6XVzh8+vc9bpURmXmNY/HSvZ4W
	 LJU1SgZurZ2edxNDhQB6rJrBhYPjjzdVIzuj4CEaXvialtVNnHVCjvva71WFoK22iunDk
	 sdwprujm9XKq8wjjSAI72ANLb5YSAnipdpjFq4gIZBdkJq3VvoynT/5i3lYPFB9jGdFPD
	 5F2OVwy+dvZ+OBHzA7hFsLxUCC03sz3Yr9R/zxGkgzcYc2X5QC2Xzgl330EncJeKijm3D
	 BhSPsa92kbVcjJxINEqqpP2C88ou6n5cgDUJuTfrLgMUbyInD0OylOyAkgkwSonh47Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zNKUczKs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99778606A686
	for <mm-commits@vger.kernel.org>; Mon,  7 Dec 2026 18:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zNKUczKs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32DD61F00936;
	Mon,  7 Dec 2026 18:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796668495;
	bh=9/eZRq087fRipnzA50VQMvPzRLPHiQm3UTwKTDq85Rc=;
	h=Date:To:From:Subject;
	b=zNKUczKsFBhcR0o6/KV5/Lf2dxS0HvFIR2c32cy/2SIJdf5ezUX7k5TcQmhdkuzuN
	 1GjNwP7uuaIfXCLdXZMdWH9hGhGsZxdObwspYBV+f8MIEmKUgux/bPlUKqRBcB/DLc
	 U2V7OHKF+3wQ00gt7WtRl2yrwggkPqqE/2NNnCWM=
Date: Mon, 07 Dec 2026 10:34:54 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,wangkefeng.wang@huawei.com,
	vbabka@kernel.org,usama.arif@linux.dev,surenb@google.com,
	shakeel.butt@linux.dev,pfalcato@suse.de,ljs@kernel.org,liam@infradead.org,
	kasong@tencent.com,jannh@google.com,hughd@google.com,
	hang.zhengyang1010@gmail.com,david@kernel.org,baolin.wang@linux.alibaba.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] mm-mincore-check-each-pages-own-swap-slot-in-a-large-shmem-entry-fix.patch removed from -mm tree
Message-Id: <20261207183455.32DD61F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm-mincore-check-each-pages-own-swap-slot-in-a-large-shmem-entry-fix
has been removed from the -mm tree.  Its filename was
     mm-mincore-check-each-pages-own-swap-slot-in-a-large-shmem-entry-fix.patch

This patch was dropped because it was folded into mm-mincore-check-each-pages-own-swap-slot-in-a-large-shmem-entry.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm-mincore-check-each-pages-own-swap-slot-in-a-large-shmem-entry-fix
Date: Sun, 06 Dec 2026 20:45:00 -0800

look the entry up once in mincore_page(), and check its order

Sashiko found three problems with the second, lockless lookup in
mincore_shmem_entry() [1]:

- The entry can be replaced between xas_load() and xas_get_order().  If an
  order-0 swap entry is replaced by a large folio, xas_get_order() takes
  the folio's sibling slots for the swap entry's, and mincore() looks at a
  swap slot which is not this page's.  That slot can be another file's.
  If it is past the end of the swap device, get_swap_device() logs "Bad
  swap offset entry".

- If the large entry is split between the two lookups, the page gets the
  answer for the entry's first page.  That is the bug which this patch
  fixes.

- Every swapped-out shmem page is looked up twice.

So look the entry up once.  mincore_get_entry() is filemap_get_entry()
which also reads the order of a shadow or swap entry and then looks at the
entry again.  If the entry has changed, it starts over.

A lookup which runs while shmem_split_large_entry() is splitting the entry
can still get the swap slot of another page of the same large entry,
because the new entries hold the old swap value until the split has stored
their own.  Closing that needs the xa_lock for every swapped-out page,
which isn't worth it: the slot is always one of that entry's own, the next
call gets it right, and mincore()'s answer can be stale by the time it
returns anyway.

Link: https://sashiko.dev/#/patchset/20261206042154.2023282-1-hang.zhengyang1010@gmail.com?part=1 [1]
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Hugh Dickins <hughd@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Matthew Wilcox <willy@infradead.org>
---
Not compiled and not tested.  It applies on top of
mm-mincore-check-each-pages-own-swap-slot-in-a-large-shmem-entry.patch.

One window is left.  shmem_split_large_entry() splits the entry with
xas_try_split() and then stores the new swap values, so for a moment the
new entries all hold the old value.  A lockless lookup at that moment gets
the slot of another page of the same large entry.  It is always one of
that entry's own slots.  Only the xa_lock would close this.

shmem_confirm_swap() and shmem_swapin_range() read the order in the same
way and are not changed here.

FOR THE TESTING CHAT

Kernel: mm-new with this patch.  CONFIG_THP_SWAP=y, CONFIG_ZRAM=y,
CONFIG_KASAN=y, CONFIG_PROVE_LOCKING=y, CONFIG_ZSWAP off, swap on zram
only, as for the run of the four patches.

1. tools/testing/selftests/mincore/mincore_selftest as root: all six tests
   pass, and check_tmpfs_huge_swapped does not skip.

2. If the hook of the earlier run can be reused: replace an order-0 swap
   entry by an order-5 folio between xas_load() and xas_get_order() in
   mincore_get_entry().  The lookup must start over, mincore() must give
   the answer for the folio, and dmesg must not have "Bad swap offset
   entry".

Control: the same kernel without this patch and without
mm-mincore-check-each-pages-own-swap-slot-in-a-large-shmem-entry.patch.
check_tmpfs_huge_swapped fails there.

 mm/mincore.c |   62 ++++++++++++++++++++++++++++++-------------------
 1 file changed, 39 insertions(+), 23 deletions(-)

--- a/mm/mincore.c~mm-mincore-check-each-pages-own-swap-slot-in-a-large-shmem-entry-fix
+++ a/mm/mincore.c
@@ -86,33 +86,44 @@ static unsigned char mincore_swap(swp_en
 }
 
 /*
- * A large shmem swap entry holds the swap slot of its first index. If the
- * entry at @index is still @radswap, return the slot of @index in it;
- * otherwise return the slot @radswap holds.
+ * filemap_get_entry(), which also returns the order of a shadow or swap
+ * entry in @order.
  */
-static swp_entry_t mincore_shmem_entry(struct address_space *mapping,
-				       pgoff_t index, void *radswap)
+static void *mincore_get_entry(struct address_space *mapping, pgoff_t index,
+			       int *order)
 {
-	swp_entry_t entry = radix_to_swp_entry(radswap);
 	XA_STATE(xas, &mapping->i_pages, index);
-	int order = 0;
-	void *cur;
-
-	if (!softleaf_is_swap(entry))
-		return entry;
+	struct folio *folio;
 
 	rcu_read_lock();
-	do {
-		cur = xas_load(&xas);
-		if (cur == radswap)
-			order = xas_get_order(&xas);
-	} while (xas_retry(&xas, cur));
+repeat:
+	xas_reset(&xas);
+	folio = xas_load(&xas);
+	if (xas_retry(&xas, folio))
+		goto repeat;
+	if (!folio)
+		goto out;
+
+	if (xa_is_value(folio)) {
+		*order = xas_get_order(&xas);
+		/* The entry can be replaced under us: look at it again */
+		smp_rmb();
+		if (xas_reload(&xas) != folio)
+			goto repeat;
+		goto out;
+	}
+
+	if (!folio_try_get(folio))
+		goto repeat;
+
+	if (unlikely(folio != xas_reload(&xas))) {
+		folio_put(folio);
+		goto repeat;
+	}
+out:
 	rcu_read_unlock();
 
-	if (order)
-		entry = swp_entry(swp_type(entry), swp_offset(entry) +
-				  index - round_down(index, 1 << order));
-	return entry;
+	return folio;
 }
 
 /*
@@ -125,6 +136,8 @@ static unsigned char mincore_page(struct
 {
 	unsigned char present;
 	struct folio *folio;
+	swp_entry_t entry;
+	int order = 0;
 
 	/*
 	 * When tmpfs swaps out a page from a file, any process mapping that
@@ -132,15 +145,18 @@ static unsigned char mincore_page(struct
 	 * any other file mapping (ie. marked !present and faulted in with
 	 * tmpfs's .fault). So swapped out tmpfs mappings are tested here.
 	 */
-	folio = filemap_get_entry(mapping, index);
+	folio = mincore_get_entry(mapping, index, &order);
 	if (!folio)
 		return 0;
 
 	if (xa_is_value(folio)) {
 		if (!shmem_mapping(mapping))
 			return 0;
-		return mincore_swap(mincore_shmem_entry(mapping, index, folio),
-				    true);
+		/* A large swap entry holds the swap slot of its first page */
+		entry = radix_to_swp_entry(folio);
+		if (order && softleaf_is_swap(entry))
+			entry.val += index - round_down(index, 1UL << order);
+		return mincore_swap(entry, true);
 	}
 	present = folio_test_uptodate(folio);
 	folio_put(folio);
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize-fix.patch
selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps-fix.patch
selftests-mm-retain-move-pmd-coverage-and-verify-huge-pmds.patch
lib-test_xarray-check-unused-spare-node-after-range-creation.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache.patch
selftests-mm-memory-failure-truncate-poisoned-fuse-page-cache-before-teardown.patch
selftests-mm-memory-failure-skip-poisoned-dirty-page-cache-on-nilfs2.patch
selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup.patch
selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup-fix.patch
selftests-mm-memory-failure-skip-hard-dirty-page-cache-test-on-cephfs.patch
selftests-mm-memory-failure-close-dirty-page-cache-files-before-unlinking-them.patch
selftests-mm-memory-failure-extend-page-cache-test-files-with-pwrite.patch
selftests-mm-memory-failure-write-the-whole-page-cache-test-file-for-omfs.patch
selftests-mm-memory-failure-accept-eio-from-close-after-poisoning-dirty-data.patch
selftests-mm-test-mlock-and-munlock-range-normalisation-fix.patch
selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch
selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix.patch
lib-test_hmm-serialize-chunk-removal-with-migration.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit-fix.patch
mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch
selftests-mincore-test-swapped-out-large-tmpfs-folios.patch
selftests-mm-test-madv_willneed-on-a-swapped-out-large-tmpfs-folio.patch
mm-mincore-check-each-pages-own-swap-slot-in-a-large-shmem-entry.patch
mm-madvise-make-madv_willneed-read-all-of-a-large-shmem-swap-entry.patch
mm-madvise-make-madv_willneed-read-all-of-a-large-shmem-swap-entry-fix.patch
ipc-msg-clamp-negative-msg_info-usage-counts.patch
squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

