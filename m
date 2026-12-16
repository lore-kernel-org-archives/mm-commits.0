Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381435;
	b=qW8tujR9ab82EFZ8mIV2ijH6bMS3nN6xpKxDuy+W0ccHlFWGGe6T+QjuOCQV2FIhIF+b
	 tsZgATIBUyjNdTk0xOchYWT5+IldgcKxExiIcPyGukY9TZXDgzCLGmte99RO5xjc1F7fh
	 oVErT66WEDlMst+ZvHmzOcThAZ+1pqFRK+8WRVMzSV9IyjhTBGRBHAcpyt5BgKha+XAMy
	 ElmorG+EWcrLomVRrtE43pUQR7nXVZM7f6CMaVgS/GCQJhPvtAwDqjq9H4xmEM8URSaU2
	 CrYiO/urRWqNnrTSoiRpcscuuLJ+uI5yeCQ4Pgcn+uQF3pMF9+MqCItIC/qey/MsW3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381435;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=VJsfP0YIaX0zgx7F9BYUB8HVj7wn/8xB2t//UtcuGAk=;
	b=vOfPmepstb90X14RUKNOg7VpncCS9/JUUd+KIIwBa9hC79Dy14X/EMuKaayCIZpQBMRG
	 6oVXTqhY8ABcBZqc8St4boq+yiPwUJH/GHGqW74SEC7CLQW23L69yxhJmFlCufkiK8qOS
	 xbMASspGCIB/nV/8atQxET/AWCNSeLUewkQH93JRm/8F9pNgPMlxIbVHjHSVKXnxQAoFi
	 xHM1pfKII2c37ifzBJOEAjz9vSba3Vv2lKVrL/rge5iwSWhU/aptsV2re5GUyLevc3yQE
	 7zWr5RIH+sMyxj1Wn8CisgNBpKoD8A0RHl+u8xlYhcryiAC1c31APASr4qie+k7IE6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qiRoaOVY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B82606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qiRoaOVY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E5481F00936;
	Wed, 16 Dec 2026 00:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381434;
	bh=VJsfP0YIaX0zgx7F9BYUB8HVj7wn/8xB2t//UtcuGAk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=qiRoaOVYCijKqGJOY2AD+ZoKCfroGNYyIEfvAujGOEK68fu7DdSlEnxgXy32RJN6j
	 +Pbmy7KO3RrM6gOjoXcoUr/f2xcUXAjCI7FgwN3s9eXeDJP30YXZsqOQrCmqN6UMCs
	 kGpuDx9Le3snszEQowXJWvY2OEw8ARbb6CZN8BxY=
Date: Tue, 15 Dec 2026 16:37:14 -0800
To: mm-commits@vger.kernel.org,yuzhao@google.com,yuanchu@google.com,
	weixugc@google.com,shakeel.butt@linux.dev,ridong.chen@linux.dev,
	qi.zheng@linux.dev,mhocko@kernel.org,kasong@tencent.com,hannes@cmpxchg.org,
	david@kernel.org,baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,
	baohua@kernel.org,axelrasmussen@google.com,mason@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129143759.96221-2-baohua@kernel.org>
References: <20261129143759.96221-2-baohua@kernel.org>
Subject: [merged mm-stable] mm-mglru-count-all-generations-as-evictable.patch removed from -mm tree
Message-Id: <20261216003714.8E5481F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: count all generations as evictable
has been removed from the -mm tree.  Its filename was
     mm-mglru-count-all-generations-as-evictable.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/mglru: count all generations as evictable
Date: Sun, 29 Nov 2026 22:37:57 +0800

Patch series "mm/mglru: fix a few reclaim issues".

This series contains three MGLRU fixes originally proposed by Chris
Mason and passed on to us by David Hildenbrand.

The issues addressed are:

1. Reparented folios becoming unreclaimable due to generation accounting
   falling outside the parent's [min_seq, max_seq] range.
2. A potential deadlock between reclaim and compaction when isolating
   folios.
3. Missing vmpressure notifications for global reclaim on cgroup v1.

Kairui and I have reviewed the fixes and made minor adjustments where
necessary.


This patch (of 3):

With MGLRU enabled, clean page cache that was reparented from a removed
memory cgroup can stay unreclaimable for as long as the parent has no
other evictable folios on the same node.

try_to_shrink_lruvec() derives its scan count from
lruvec_evictable_size(), and with a count of 0 it runs neither eviction
nor aging. lruvec_evictable_size() adds up nr_pages[] only for the
generations from min_seq to max_seq. That sum is complete only if the
count of a generation is 0 by the time min_seq advances past it.

But try_to_inc_min_seq() ignores the counts: it advances min_seq past a
generation as soon as the lists of that generation are empty. A folio
that folio_update_gen() promoted is counted in its new generation, but
stays on the list of the generation that it came from. Normally min_seq
stops at that list, before it reaches the new generation.

Reparenting moves each list and each count to the same index in the
parent, where that index can stand for a different age:

    index (seq % MAX_NR_GENS)    0  1  2  3
    seq in the child             0  1  2  3
    seq in the parent            4  5  6  3

    folio F:  on folios[0], counted in nr_pages[3]
    child:    folios[0] holds min_seq at 0
    parent:   folios[3] is empty, so min_seq goes from 3 to 4
    sum:      nr_pages[0] + nr_pages[1] + nr_pages[2] = 0, without F

The fix used here is to add up nr_pages[] of all MAX_NR_GENS generations
in lruvec_evictable_size().

[baohua@kernel.org: Rebased onto mm-new and added comments]
Link: https://lore.kernel.org/20261129143759.96221-1-baohua@kernel.org
Link: https://patch.msgid.link/20261129143759.96221-2-baohua@kernel.org
Fixes: 163bc3d68c9f ("mm/mglru: restructure the reclaim loop")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Kairui Song <kasong@tencent.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Ridong Chen <ridong.chen@linux.dev>
Cc: Yu Zhao <yuzhao@google.com>

 mm/vmscan.c |    9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

--- a/mm/vmscan.c~mm-mglru-count-all-generations-as-evictable
+++ a/mm/vmscan.c
@@ -4262,8 +4262,6 @@ static void lruvec_evictable_size(struct
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
 	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
 	int nid = lruvec_pgdat(lruvec)->node_id;
-	DEFINE_MAX_SEQ(lruvec);
-	DEFINE_MIN_SEQ(lruvec);
 
 	nr[LRU_GEN_ANON] = 0;
 	nr[LRU_GEN_FILE] = 0;
@@ -4271,7 +4269,12 @@ static void lruvec_evictable_size(struct
 	for_each_evictable_type(type, swappiness) {
 		if (type == LRU_GEN_ANON && !can_reclaim_anon_pages(memcg, nid, sc))
 			continue;
-		for (seq = min_seq[type]; seq <= max_seq; seq++)
+		/*
+		 * Reparenting can leave folios accounted for in
+		 * generations outside [min_seq, max_seq]. Count
+		 * them as well to ensure reclaim makes progress.
+		 */
+		for (seq = 0; seq < MAX_NR_GENS; seq++)
 			nr[type] += lruvec_gen_size(lrugen, type, seq, max_zone);
 	}
 }
_

Patches currently in -mm which might be from mason@kernel.org are

mm-mglru-fix-a-potential-memory-leak-in-reset_bloom_filter.patch
mm-mlock-dont-mlock-zone_device-folios.patch
mm-madvise-stop-madv_guard_install-on-a-fatal-signal.patch

