Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264495;
	b=jfsE0R4+0eYIuMVu3b6W/LMpeekp+KNGQzLSsumL95T/LIFYaGu9sixkDIHerQ0TFBn0
	 J2o/rS/hTUgQbdFGqEYDdThx07AkdvZdC0YKhitFZV5MwTvABvFWE0Z6YIExPYCcmn6FK
	 CabX7sz78rhmaX0Zfv3gfBhyanIghx8EJ6FR8qHjpaHrcF6IYd3TJHHU/XqbwexBgIguP
	 9f7r8935s+ING97uaej505YkpSBv6nUhx6NMkNX50oS5NKNk8Dxgr/AVug0I4OhDs2VRU
	 SMMqygYD8pYXVS8DaOpSl4t7X4H/AnwChQIMbmQGHmI9rYdPonpsK0qFPIjeDuzyeUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264495;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=A8EzsQUBD6c2ELD71FtVtwhyQEuohiLGiNScJ1PqDRc=;
	b=NNTlU6bRtBQgsVQA+opNw5FKIDDA9eI2dkZa4xTr6IoSqb1gweNEZzQjPTPg+JPhxkrH
	 yBS+Cs8j9mqxR0cM8LfEKQ+qY59IPyl/6aGwA9A2DC1tyLterCYrch7u0cEXZ3a5T+rt1
	 GV44zXQmQxIoFYqsiBCXd0oMNjAdlsuzXhtHis+fIjlTZl+liAWEODZVwZFH5G5SC7TSc
	 5lzLVoVEaih0GrlW8KSEbARP2llA2tA2ly3NihR7Opbj8ZtOda7eI2Ku7W4IXnK1dry7F
	 1Bo8cIMUJ1Yk/RfdaCAzrNcgy1p7pa8XUCBWLapN+Re5NH1V3EWQgrUscUgK0A1Bgvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TRbrySV+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D56060A2604;
	Mon, 14 Dec 2026 16:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TRbrySV+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBB981F01567;
	Mon, 14 Dec 2026 16:08:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797264495;
	bh=A8EzsQUBD6c2ELD71FtVtwhyQEuohiLGiNScJ1PqDRc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=TRbrySV+SB838Yj3mozrbeO/bbJVp75tveO7MVBex76wYNSPBNAyRTTPP6jd777U6
	 /qgWVLlER5fJARcdame9Pj7qHI0W9MpUwd3LH938a1eIk1YiCQcOFRhO47QEtTCXuE
	 u/oHcGzqXhP9xqxGRJGwuuQhG3+6vqRmi6DJX8Ws=
Date: Mon, 14 Dec 2026 08:08:14 -0800
To: mm-commits@vger.kernel.org,yuzhao@google.com,yuanchu@google.com,
	weixugc@google.com,stable@vger.kernel.org,shakeel.butt@linux.dev,
	qi.zheng@linux.dev,mhocko@kernel.org,kasong@tencent.com,
	kaleshsingh@google.com,hannes@cmpxchg.org,david@kernel.org,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	axelrasmussen@google.com,mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261212091933.58467-1-baohua@kernel.org>
References: <20261212091933.58467-1-baohua@kernel.org>
Subject: [to-be-updated] mm-mglru-reset-the-bloom-filter-under-mm_list-lock-to-avoid-a-memory-leak.patch removed from -mm tree
Message-Id: <20261214160814.DBB981F01567@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: reset the Bloom filter under mm_list->lock to avoid a memory leak
has been removed from the -mm tree.  Its filename was
     mm-mglru-reset-the-bloom-filter-under-mm_list-lock-to-avoid-a-memory-leak.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/mglru: reset the Bloom filter under mm_list->lock to avoid a memory leak
Date: Sat, 12 Dec 2026 17:19:33 +0800

reset_bloom_filter() leaks a Bloom filter if two page table walkers race
to allocate it for the same lruvec.

iterate_mm_list() picks the first walker of an iteration under
mm_list->lock, but that walker calls reset_bloom_filter() after dropping
the lock.  lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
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

The fix used here is to call reset_bloom_filter() before dropping
mm_list->lock.

[baohua@kernel.org: Clarify the patch title to highlight the memory leak]
Link: https://patch.msgid.link/20261212091933.58467-1-baohua@kernel.org
Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Yu Zhao <yuzhao@google.com>
Cc: Kalesh Singh <kaleshsingh@google.com>
Cc: <stable@vger.kernel.org>

 mm/vmscan.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/mm/vmscan.c~mm-mglru-reset-the-bloom-filter-under-mm_list-lock-to-avoid-a-memory-leak
+++ a/mm/vmscan.c
@@ -3418,11 +3418,11 @@ done:
 	if (*iter || last)
 		reset_mm_stats(walk, last);
 
-	spin_unlock(&mm_list->lock);
-
 	if (mm && first)
 		reset_bloom_filter(mm_state, walk->seq + 1);
 
+	spin_unlock(&mm_list->lock);
+
 	if (*iter)
 		mmdrop(*iter);
 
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

