Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281930;
	b=4SUDD7Z03ELYv1/hrCGAsrVpGGmps4mz8yg+OHRRlbR9DQl7su6i7EYm4u6xt0kIF5dO
	 R+st8BnwTWxomjJMm1KHGUwQ2aQQjkwyIHqk+i/qKJA4o088T1Cq4xzEDCQUYhde2JXDj
	 pi12+QbIWoQzVvLzFoBEifWh5/ihxeCPfSTxoUZk4GC72LuhEHxiJ4I935Xl+uDr8ZQbm
	 yIfJSJi4qmWfLuwUi8gOCsF7IMjBhNDIi05IPzA7SY+WWxsVn4jfuBJkhmu/an6Z+RaDB
	 X2IxpFNWRbci2kJ/7V4G241h097OE48mn0/gCvQdHa2h1kTLUp1j/5kYBJy+ppxCpfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281930;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Ze2QPhgo6s8XmcgE/gocFqnmqjtPAab1S8Az18Gdjoo=;
	b=Hw3wB2xK3pjGNlt8s6khUOE1CfvsgU4+kLYeFbvXWcUJkIRhwKhpFCn4WCXja3irrqii
	 jmFcv23cnUhF2Qg5JyLJDV/50xJ6zv5nAmFtJh2q+SMk+aBWSFWYDZ1su6jZKrXW/9ZkY
	 mv7FCNd3njhWB5Fz3neNGPQKNWqw2LhQWa2X4W8Gl7yVGAguJk18gWVpUD/XCrNstm3z0
	 p+W/voj3dTdK8Fwf/Ux+vUO+mdhmbHXv1/GhZNCcvXjfFljqkmC+F5Ivtzr1NjgW+RPFJ
	 bnGTspbP9W4J8E9u4LX88mLNr/AQjmDxK7BAAqD5B0udnhaGMXtc5354poDj92S2IzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aO299RSu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE31606A31F;
	Mon, 14 Dec 2026 20:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aO299RSu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BB251F00936;
	Mon, 14 Dec 2026 20:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797281930;
	bh=Ze2QPhgo6s8XmcgE/gocFqnmqjtPAab1S8Az18Gdjoo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=aO299RSuEUln4UUkR36JKMH8pCH2Y3e6/L/C8q2FTthbxOPjdb0gjRNNJjicuF4M0
	 dQC1gOdtg9KDRnxsIzWwRL5fZ21k+kK+hU2uwBakt74hZh/WyW+DaWX42BUZ7Urk9w
	 efbB/2oNu3LJyEaQQWh+AulOCwIlpURkOraQ6fgg=
Date: Mon, 14 Dec 2026 12:58:49 -0800
To: mm-commits@vger.kernel.org,yuzhao@google.com,yuanchu@google.com,
	weixugc@google.com,stable@vger.kernel.org,shakeel.butt@linux.dev,
	ryncsn@gmail.com,qi.zheng@linux.dev,mhocko@kernel.org,kaleshsingh@google.com,
	hannes@cmpxchg.org,david@kernel.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261214095956.75498-1-baohua@kernel.org>
References: <20261214095956.75498-1-baohua@kernel.org>
Subject: [to-be-updated] mm-mglru-reset-the-bloom-filter-under-mm_list-lock-to-avoid-a-memory-leak.patch removed from -mm tree
Message-Id: <20261214205850.3BB251F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: fix a potential memory leak in reset_bloom_filter()
has been removed from the -mm tree.  Its filename was
     mm-mglru-reset-the-bloom-filter-under-mm_list-lock-to-avoid-a-memory-leak.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/mglru: fix a potential memory leak in reset_bloom_filter()
Date: Wed, 9 Dec 2026 12:35:13 +0100

reset_bloom_filter() leaks a Bloom filter if two page table walkers race
to allocate it for the same lruvec.

iterate_mm_list() picks the first walker of an iteration under
mm_list->lock, but that walker calls reset_bloom_filter() after dropping
the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
in between, which makes the next walker the first one too:

    walker 1                          walker 2
    ========                          ========
    iterate_mm_list()
      spin_lock(&mm_list->lock)
      first = true
      spin_unlock(&mm_list->lock)
      reset_bloom_filter()
        filters[gen] == NULL
                                      iterate_mm_list()
                                        first = true
                                        reset_bloom_filter()
                                          filters[gen] == NULL
                                          filters[gen] = bitmap_zalloc()
        filters[gen] = bitmap_zalloc()

Nothing points to walker 2's filter after that, so it is never freed.

Fix the race by using cmpxchg() to install the newly allocated Bloom
filter and bitmap_free() to free it if another walker has already
installed one.

[baohua@kernel.org: Changed the title and implemented Kairui's suggested fix using cmpxchg() and bitmap_free()]
Link: https://patch.msgid.link/20261214095956.75498-1-baohua@kernel.org
Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Kairui Song <ryncsn@gmail.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Kalesh Singh <kaleshsingh@google.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Wei Xu <weixugc@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Yu Zhao <yuzhao@google.com>
Cc: <stable@vger.kernel.org>

 mm/vmscan.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/mm/vmscan.c~mm-mglru-reset-the-bloom-filter-under-mm_list-lock-to-avoid-a-memory-leak
+++ a/mm/vmscan.c
@@ -3170,7 +3170,7 @@ static void reset_bloom_filter(struct lr
 	unsigned long *filter;
 	int gen = filter_gen_from_seq(seq);
 
-	filter = mm_state->filters[gen];
+	filter = READ_ONCE(mm_state->filters[gen]);
 	if (filter) {
 		bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
 		return;
@@ -3178,7 +3178,8 @@ static void reset_bloom_filter(struct lr
 
 	filter = bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
 			       __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWARN);
-	WRITE_ONCE(mm_state->filters[gen], filter);
+	if (filter && cmpxchg(&mm_state->filters[gen], NULL, filter))
+		bitmap_free(filter);
 }
 
 /******************************************************************************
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
mm-mglru-reparent-without-aging-the-parent-memcg.patch

