Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065540;
	b=JNzF088T7I9x3+xA6Z8jD5aZpz22+VVUCzz4xOEj6fG+z/6TBIlhMRG+KJA3K29/Klf/
	 Ok0G6ZS4KpnTUWzIhDuso67wgkg9JWRQIgazXqM0VPeZo6trM4Prv2DxJPyA2azDW55/k
	 +3X7/UafkTaOAWo4VtrSKKBSzHB+vszd/dJ3XGrNNROc1zAEts/6aInxEcgiUn8nxUMww
	 Gkn7/YkWm+0U5mA4sEbdrFZZwwNdOG0TwGdixBJYjaoVW5ifiBaeioQDWtN6qu8HUqLVA
	 XXavUs2eNcEd807Awdr7iz+V+H06YVzU7t3Us8VFwRrJR32ijuMak07UGwL7MNkjMHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065540;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=WNNZn35k176kRW6QP7/Mr3Pzor1sAGOzfHYGxSqJ3WE=;
	b=cM3d9dgGH7UWED5/csNB3lPHvLzyQkfEfE5JUQCZ1AaPRJU4xk3uBxUTLmLJ+HzXpwnD
	 tfi5v5Bk0EuOE6kXcx2g2KTAxntHOhszRZ/nvLQ8KdHzarqsX9Nfst4DLuu1LupOsae8f
	 EijjyBHvCTSx1lMBVFy+MvkDR97p4TFDBBfTE0b9AFxNhCsRrm/Kl8VQjVhCcbJuzyEUD
	 6ErPKNMeB9Jj66Y+XaHkjJiR3bF2Krtpe4DvIpKa/SkakYhzgiF6SrKvbKO6AWvDt03BW
	 Bw74CSz6q+O/6LzoQHJmWk1P8jIRB09M4ii9WsU0eetDbAEv1ZHu1qhWYKUDuHVtHyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ugWH1nSi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F16C606A335;
	Sat, 12 Dec 2026 08:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ugWH1nSi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C2371F01562;
	Sat, 12 Dec 2026 08:52:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065540;
	bh=WNNZn35k176kRW6QP7/Mr3Pzor1sAGOzfHYGxSqJ3WE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ugWH1nSiG1OUJiYIdJcXJOLKC+HtOTpxRTSiXi3hKp+ZCjZ/ZXYgEjEJ2s8+I+v9K
	 TMZv7wr6H6pJBGlngqRtuW3E6gj97XXMbtxaxByy5OaQA1YoXMmdjNXmfXReupMR24
	 j6RTsF7/V6jYl6xNDp6RV5EjeUEvfjGWMfAIJ1l8=
Date: Sat, 12 Dec 2026 00:52:19 -0800
To: mm-commits@vger.kernel.org,zhangpeng362@huawei.com,yi.zhang@huawei.com,
	willy@infradead.org,wangkefeng.wang@huawei.com,tytso@mit.edu,
	stable@vger.kernel.org,ojaswin@linux.ibm.com,mcgrof@kernel.org,
	libaokun1@huawei.com,john.garry@linux.dev,jack@suse.cz,
	huang.ying.caritas@gmail.com,hare@suse.de,david@kernel.org,
	brauner@kernel.org,mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129-filemap_fixes-v1-2-1546675e3c97@kernel.org>
References: <20261129-filemap_fixes-v1-2-1546675e3c97@kernel.org>
Subject: [merged mm-stable] mm-filemap-update-the-folio-order-range-atomically.patch removed from -mm tree
Message-Id: <20261212085220.0C2371F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/filemap: update the folio order range atomically
has been removed from the -mm tree.  Its filename was
     mm-filemap-update-the-folio-order-range-atomically.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/filemap: update the folio order range atomically
Date: Sun, 29 Nov 2026 10:05:10 +0100

mapping_set_folio_order_range() updates mapping->flags with a plain load
and store, assuming that nobody can modify the flags concurrently.
However, set_blocksize() and ext4_change_inode_journal_flag() call it on
active inodes, and none of their locks protects from concurrent
mm_take_all_locks():

    set_blocksize()               mm_take_all_locks()
    ===============               ===================
    load mapping->flags
                                  test_and_set_bit(AS_MM_ALL_LOCKS)
                                  down_write(i_mmap_rwsem)
    store mapping->flags
                                  mm_drop_all_locks()
                                    bit is clear, no up_write()

Consequently, we can lose concurrent setting/clearing of AS_MM_ALL_LOCKS,
resulting in i_mmap_rwsem staying write-locked forever or being released
by another task.

Let's fix it by updating the order bits atomically, and document what
callers on an active inode still have to ensure.

This has medium urgency, as an unsuspecting admin can trigger it,
leaving i_mmap_rwsem locked forever.

[david@kernel.org: adjust comment and description]
Link: https://patch.msgid.link/20261129-filemap_fixes-v1-2-1546675e3c97@kernel.org
Fixes: 3c20917120ce ("block/bdev: enable large folio support for large logical block sizes")
Fixes: 58fd191f99f3 ("ext4: make data=journal support large block size")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Ying Huang <huang.ying.caritas@gmail.com>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>
Cc: ZhangPeng <zhangpeng362@huawei.com>
Cc: Hannes Reinecke <hare@suse.de>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Luis Chamberlain <mcgrof@kernel.org>
Cc: John Garry <john.garry@linux.dev>
Cc: Zhang Yi <yi.zhang@huawei.com>
Cc: Baokun Li <libaokun1@huawei.com>
Cc: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: Theodore Ts'o <tytso@mit.edu>
Cc: <stable@vger.kernel.org>

 include/linux/pagemap.h |   11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

--- a/include/linux/pagemap.h~mm-filemap-update-the-folio-order-range-atomically
+++ a/include/linux/pagemap.h
@@ -411,8 +411,8 @@ static inline size_t mapping_max_folio_s
  * something the core cannot know).
  * Do not tune it based on, eg, i_size.
  *
- * Context: This should not be called while the inode is active as it
- * is non-atomic.
+ * Context: Safe to be called while the inode is active. However, the page
+ * cache must be empty and must be kept empty while setting the order range.
  */
 static inline void mapping_set_folio_order_range(struct address_space *mapping,
 						 unsigned int min,
@@ -430,8 +430,8 @@ static inline void mapping_set_folio_ord
 	if (max < min)
 		max = min;
 
-	mapping->flags = (mapping->flags & ~AS_FOLIO_ORDER_MASK) |
-		(min << AS_FOLIO_ORDER_MIN) | (max << AS_FOLIO_ORDER_MAX);
+	set_mask_bits(&mapping->flags, AS_FOLIO_ORDER_MASK,
+		      (min << AS_FOLIO_ORDER_MIN) | (max << AS_FOLIO_ORDER_MAX));
 }
 
 static inline void mapping_set_folio_min_order(struct address_space *mapping,
@@ -448,8 +448,7 @@ static inline void mapping_set_folio_min
  * indicate that the VFS can use large folios to cache the contents of
  * the file.
  *
- * Context: This should not be called while the inode is active as it
- * is non-atomic.
+ * Context: See mapping_set_folio_order_range().
  */
 static inline void mapping_set_large_folios(struct address_space *mapping)
 {
_

Patches currently in -mm which might be from mason@kernel.org are

mm-cachestat-count-each-page-only-once.patch
mm-cachestat-restart-the-walk-after-each-entry.patch
percpu-queue-the-balance-work-on-an-unbound-workqueue.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault.patch
mm-mglru-count-all-generations-as-evictable.patch
mm-mglru-test-pg_lru-before-taking-a-folio-reference.patch
mm-mglru-report-root-reclaim-to-memorypressure_level.patch
mm-hugetlb-fix-truncated-copy-result-in-uffdio_copy.patch
hugetlbfs-fix-deadlock-between-hole-punching-and-memory-failure.patch
hugetlbfs-recheck-the-vma-range-after-the-lock-wait.patch
mm-hugetlb-dont-zap-non-present-entries-when-unmapping-a-folio.patch
hugetlbfs-seal-shm_hugetlb-files-against-growth.patch
mm-hugetlb-unshare-pmds-of-a-split-vma-if-allocating-its-lock-fails.patch
mm-hugetlb_cgroup-track-in-use-folios-per-cgroup.patch
mm-hugetlb-resolve-protnone-faults-without-a-uffd-bit.patch
mm-execmem-make-sure-freed-memory-is-removed-from-busy_areas.patch
mm-make-mm_count-an-atomic_long_t.patch

