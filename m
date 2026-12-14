Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209216;
	b=r+nE2tgfDhJ2JMGpPlsBIufYkLU+uFM0AG21rYEO91UrYCffC4yrdULopaJRMr+evge6
	 ylIupu+Adp8GT4baXMNSA0DrEVtCoMFbVvpshcT9bpManFgaOoSbfY4QWTqzTsc7KT3aE
	 usbL0ux+zi4s7ce9hb8WWh+wmSNk/4yaQsz9gTel2tVbB7Gco9B4dncc8wAh+ELcrBjsv
	 OyDuWkDCy5DcWiIa/0Se3/CEi+odlFjCgipL/7FD/qu/XX7A4OaNoz6auMDK//283NktI
	 BqUhdhxZhKPX8c81+UlaNVWmXRx39jSxOBLX5aXXV4dprkSZdBGB0/4CIpoKgBLKFYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209216;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=cDX2FvqTMvn8tHFGVoHbJcmQ3c+4z5nB7qopRw4o884=;
	b=oQamNZkNrYUVI43sGd1TkpntD5KbJymr6qewV3YyDemYHI19c0/riD7msgUmJfd52gIn
	 4KEUqHAGZhhf+8bKeOIikbOeougTsL/aXhJYvP0HF4ZsmJ2VkqkGpCy6xiZjlZNRyLL90
	 hYLOZIImhqrlbKed7zh+Auv7Xa4wzpZ08Kziru6Fr2+VCaIPatCfTys0Tl8/GLiwfWzYE
	 i0NE2nWyq7R2khHM0YiquenF/bfesGFua4Cl4/GePUlrj1/6GdyZVyOkfJblQ52KTZ1k/
	 xlp3FbeG00nVszW/05Ggz9w7DwvQpw41IDgmcQrZb1tq/S9QDN3he53DU8Oc8WJsrPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=m5PNKlsA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDAA2606A31D;
	Mon, 14 Dec 2026 00:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=m5PNKlsA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 584951F01563;
	Mon, 14 Dec 2026 00:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797209215;
	bh=cDX2FvqTMvn8tHFGVoHbJcmQ3c+4z5nB7qopRw4o884=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=m5PNKlsAjh5GGgoXO25fYeuuAvTfomhk5nrimr3bjwKK+ml4F0CiadJXZukJNR994
	 oiwrp9Kjx/Q1vuyIwPJHpCUL0k0QJvz5OdqBd7HM1i1cSEdOln2QB2ga1uHeGN6g+V
	 iEHWJIbzIGvY5N93v7ad56YusFEHNsO0yrK9oAi8=
Date: Sun, 13 Dec 2026 16:46:54 -0800
To: mm-commits@vger.kernel.org,yuzhao@google.com,yuanchu@google.com,
	weixugc@google.com,stable@vger.kernel.org,shakeel.butt@linux.dev,
	qi.zheng@linux.dev,mhocko@kernel.org,kasong@tencent.com,
	kaleshsingh@google.com,hannes@cmpxchg.org,david@kernel.org,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	axelrasmussen@google.com,mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261212091933.58467-1-baohua@kernel.org>
References: <20261212091933.58467-1-baohua@kernel.org>
Subject: + mm-mglru-reset-the-bloom-filter-under-mm_list-lock-to-avoid-a-memory-leak.patch added to mm-unstable branch
Message-Id: <20261214004655.584951F01563@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/mglru: reset the Bloom filter under mm_list->lock to avoid a memory leak
has been added to the -mm mm-unstable branch.  Its filename is
     mm-mglru-reset-the-bloom-filter-under-mm_list-lock-to-avoid-a-memory-leak.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-mglru-reset-the-bloom-filter-under-mm_list-lock-to-avoid-a-memory-leak.patch

This patch will later appear in the mm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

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
Cc: Kairui Song <kasong@tencent.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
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
mm-mglru-reset-the-bloom-filter-under-mm_list-lock-to-avoid-a-memory-leak.patch

