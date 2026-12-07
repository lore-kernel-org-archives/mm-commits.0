Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668522;
	b=fiiDEYLxfsaic4x8ySDBiQ6ncqDSLwCFKJ/+Uhbv1Eerg4BsTQ53vIMzkZnpsm+MBwf5
	 FQZj8+zo2Ax0wJ9xSsmfrwSB4KGgF6O/n5okox2e874loVAXkzLVwUmIUnZJxjtPv8X/j
	 iMmDQZ11Q4dYd23stIuK7Tyfi5Pbi/MJUPH+3c+vAY5MSM9AsUh7Inwl9fT21TsCLIFQY
	 +oXLtTh6SRCIHf0Th9h4SUgq+Ttbsc+bBr5v/0n1Xg823mrSS2PO9W0UJ8mLrc5v1dRKM
	 n4qQqEvs7ymnQj9WlxUlRf5euI4M7S+9U3YtLOCXQaUhBhmUi+isAks6m8Kw7hceLew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668522;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=7346ygK/BSGo6gP6nWsZf/aG+N8u/eQIKw4LkVphaYQ=;
	b=PmN8sWLZiwzl9bvYvCtdy/pl8QmukVtk96BuNPnPK8+PQYAgtIsaUrKd7QWyO11cn6xG
	 aHUxgt4+nyvb4yq+B80JuDH+FbJSwe93YhCu247RJbLUUnGOZqwGFwg93e6WgzOk/CXcg
	 e9gNNYxx1k2iEdRn4SoXnmQZ73JfhPmGSWqllR48ZBN7oZFaum0hJ5GhSyeWZHN8R1d4o
	 z2/jt6QBX9eMTX8P90fg05omUPOAERy9zGbpiYqu7VV5p8HIGVWv0q7fpRKBUjiPq5Pg7
	 sshBdBFS+WUj51x12StpsKE/Hxq5r7a8Z5VevG95FjrJy70NvuP1zndGMCoPMluUKvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Ty8Wug16;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B84606A32D
	for <mm-commits@vger.kernel.org>; Mon,  7 Dec 2026 18:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Ty8Wug16
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261A01F00936;
	Mon,  7 Dec 2026 18:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796668522;
	bh=7346ygK/BSGo6gP6nWsZf/aG+N8u/eQIKw4LkVphaYQ=;
	h=Date:To:From:Subject;
	b=Ty8Wug161eg/IgtuGdUJ06mSvadAzuFGJF13m74XvSQgHyrrIW5t76a3zChFJqEr2
	 7xpgM0uV41Z3R/kIzhf7zRUEg7rzdWpBBdkabTpPFLJ/Q3vBbWhv5Hu4Exmy5hz3xG
	 +hREwT61PefssPpRfQU52/5poLoqysyxbiAXbm+c=
Date: Mon, 07 Dec 2026 10:35:21 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,vbabka@kernel.org,
	surenb@google.com,shakeel.butt@linux.dev,pfalcato@suse.de,ljs@kernel.org,
	liam@infradead.org,kasong@tencent.com,jannh@google.com,hughd@google.com,
	hang.zhengyang1010@gmail.com,david@kernel.org,baolin.wang@linux.alibaba.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] mm-madvise-make-madv_willneed-read-all-of-a-large-shmem-swap-entry-fix.patch removed from -mm tree
Message-Id: <20261207183522.261A01F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm-madvise-make-madv_willneed-read-all-of-a-large-shmem-swap-entry-fix
has been removed from the -mm tree.  Its filename was
     mm-madvise-make-madv_willneed-read-all-of-a-large-shmem-swap-entry-fix.patch

This patch was dropped because it was folded into mm-madvise-make-madv_willneed-read-all-of-a-large-shmem-swap-entry.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm-madvise-make-madv_willneed-read-all-of-a-large-shmem-swap-entry-fix
Date: Sun, 06 Dec 2026 20:55:00 -0800

shmem_swapin_range() reads the order of a swap entry with xas_get_order()
under rcu_read_lock() only, so the entry can be replaced between its
lookup and xas_get_order().  If an order-0 swap entry is replaced by a
large folio, xas_get_order() takes the folio's sibling slots for the swap
entry's.  MADV_WILLNEED then reads swap slots which are not this file's
into the swap cache, or get_swap_device() logs "Bad swap offset entry" if
they are past the end of the swap device.

Look at the entry again after reading its order.  If it has changed, look
it up again.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Hugh Dickins <hughd@google.com>
Cc: Jann Horn <jannh@google.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
---
Not compiled and not tested.  It applies on top of
mm-madvise-make-madv_willneed-read-all-of-a-large-shmem-swap-entry.patch.

As in
mm-mincore-check-each-pages-own-swap-slot-in-a-large-shmem-entry-fix.patch,
a lookup while shmem_split_large_entry() is running can still get slots of
other pages of the same large entry.  Here that only reads in pages of
that entry which were not asked for.

FOR THE TESTING CHAT

Kernel and setup as for the run of the four patches, with this patch
added.

1. tools/testing/selftests/mm/madv_willneed as root: tmpfs_huge_whole and
   tmpfs_huge_from_middle pass and do not skip.

2. If the hook of the earlier run can be reused: replace an order-0 swap
   entry by an order-5 folio between the lookup and xas_get_order() in
   shmem_swapin_range().  The walk must look the index up again and go on,
   and dmesg must not have "Bad swap offset entry".

Control: the same kernel without this patch and without
mm-madvise-make-madv_willneed-read-all-of-a-large-shmem-swap-entry.patch.
Both tests fail there.

 mm/madvise.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/mm/madvise.c~mm-madvise-make-madv_willneed-read-all-of-a-large-shmem-swap-entry-fix
+++ a/mm/madvise.c
@@ -273,6 +273,12 @@ static void shmem_swapin_range(struct vm
 		 * the range may start or end in the middle of it.
 		 */
 		order = xas_get_order(&xas);
+		/* The entry can be replaced under us: look at it again */
+		smp_rmb();
+		if (xas_reload(&xas) != folio) {
+			xas_reset(&xas);
+			continue;
+		}
 		first = round_down(xas.xa_index, 1UL << order);
 		last = min(first + (1UL << order) - 1, end_index);
 		index = max(first, start_index);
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
ipc-msg-clamp-negative-msg_info-usage-counts.patch
squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

