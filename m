Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277048;
	b=eplCSVwYX27ydJR4dLD6Y0QHNh4geI4JFiceNpmKEdYSVIvksK/H+7aH+Yzf11aGg8Kr
	 r3hEP1Bx99y5UFM04M/pGi6m9+v1G44cnW78vjEjPl6dBwk8IpL3AEWb6o9CEWFnc2dgl
	 MfacJdEL4E6BY+tyxmNlFoHLPF2Dn60KWcVhiVGJZ2eTmWvAEZsSN/++GEiv00HpLAEWd
	 zHh5upmhHF4Q6MXrIE2jOCxQnVrPl0ZkL+A2D5zSU+JH1NTGHwGrbcQ2ItYWycXrQew4I
	 HkJME8EkkIk/jrv0JMS5hcnQC8tPFsUzEdVAmMa91gBDZ006aSlzE8lN7k/ES/UgsDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277048;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=xcia3rBdYmGy13H0FyfhpsNXRqL6ROP7HRRTFMnKWzk=;
	b=I9+rADpwN98NjIA3UDhZC/txEJ1065CDN0IcTwq/StAJBEVHJ8zfz1aRCTDBD0WxKeXa
	 LDMLQa7J6Ad9kT8rEFQ7ZNmf/EpQSpNxBp/N2F7Z+VE6N4LDDPp8HYD6lPLsq4GePfl5x
	 uIICJfhQpgIvaG9SkLTnlgIqw/518whs6sStuxwJGejhefNs8obW6/VGnOL7FKqB0VKXV
	 KqqRnMICnSpAttMvNZH38dJR67uy/maxFxU5DzzZ/LVRPGPtheIkP0daopuqI8IWAo4st
	 dlo8qsirrPYANc1Lq5Vwi5iaWU85WCs5Tkcp8c8F7RABGTuTU0beotultuC0TZjmJGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1ChD9lFT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBE0606A31D;
	Mon, 14 Dec 2026 19:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1ChD9lFT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 975181F00936;
	Mon, 14 Dec 2026 19:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797277047;
	bh=xcia3rBdYmGy13H0FyfhpsNXRqL6ROP7HRRTFMnKWzk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=1ChD9lFTkmkrIis4AwME/BqqAactqw/NN+03kt/ENs4vh+814qdjxruIIWv+9hqD1
	 210U3chKEtAnBX6xBPsCYaKRuA0iKLjMJMWD8/Ckliy9r/5ZUIQVsRue8eBJm5DhEJ
	 otnE+1m+t5sZiGoFizjw3uIVv/yuqlYJdpOKL4ww=
Date: Mon, 14 Dec 2026 11:37:27 -0800
To: mm-commits@vger.kernel.org,yuzhao@google.com,yuanchu@google.com,
	weixugc@google.com,stable@vger.kernel.org,shakeel.butt@linux.dev,
	ryncsn@gmail.com,qi.zheng@linux.dev,mhocko@kernel.org,kaleshsingh@google.com,
	hannes@cmpxchg.org,david@kernel.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261214095956.75498-1-baohua@kernel.org>
References: <20261214095956.75498-1-baohua@kernel.org>
Subject: + mm-mglru-reset-the-bloom-filter-under-mm_list-lock-to-avoid-a-memory-leak.patch added to mm-new branch
Message-Id: <20261214193727.975181F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/mglru: fix a potential memory leak in reset_bloom_filter()
has been added to the -mm mm-new branch.  Its filename is
     mm-mglru-reset-the-bloom-filter-under-mm_list-lock-to-avoid-a-memory-leak.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-mglru-reset-the-bloom-filter-under-mm_list-lock-to-avoid-a-memory-leak.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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
mm-mglru-reset-the-bloom-filter-under-mm_list-lock-to-avoid-a-memory-leak.patch

