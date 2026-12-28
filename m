Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798424034;
	b=ibX+xPzeVn4B4OuKthIE4tELYOnz2oeVYHXde9AbfV0W4j6ggQdLZV35oDPvfAp/xDVl
	 eTJTc54BpSqxh4GRpkDyT4eoQ8b2eCZ/FyptsE2P7/CGG0wLXSOo7pnydZABiVVhCAEjI
	 6sH5mnzFfcLwCD0YU1QZzApaRkeLOt4Paiw+4mQPEnDdjlhOsfZESOZ2AvJDvLB0JtvP8
	 APmdI+MbqAsNTth1FhlJFTeWCmdRwB7A0s90gRrUMWFmCsWGXzHbRPa6/vzlTE/A7gR0S
	 qmZWtfirE/D+dTI3M4VBrqpTY9VRItOEjxvm3x1GNOLgWjFaMMBGkIpw7CfsrXiUs4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424034;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=hEte5Uh0mMjlhGESSTFJ5xiaARGfOfen8vfs3oRcRK0=;
	b=07LyKW5VN9d6HyqvsMOKILJqoJue02mOAzjm8PNRwygrWpRKCULYlWXTxZhnSKBqNIgI
	 hzDVKqqaW4LBR8jiJnLuTHuysBSlWWmmlgMbsF6c80VZOSwcUulOLjnZ4ySo2YHj5tdht
	 yiF5ZFh1+BgNakWfADAQccYTaYtn7AEzjd5Ay1pnOarv8Ax4uXEm4/m0fvEl/Fh+ylkHw
	 hQTK+cZkhy9HmsKb2Sb+a/b0bcviZU8H55d3Zk4OiHNHPXOuMdJtXMwM1NGLWac7S9NZx
	 ANszl/wcMleHopldmCBSbSa9Wqllc/lSAWa/LbfUq7tmMAtS26F7KlNG4y/q7wHSQPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CXvE6Sqn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52554606A31F
	for <mm-commits@vger.kernel.org>; Mon, 28 Dec 2026 02:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CXvE6Sqn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD4691F000D9;
	Mon, 28 Dec 2026 02:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798424033;
	bh=hEte5Uh0mMjlhGESSTFJ5xiaARGfOfen8vfs3oRcRK0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=CXvE6SqnbyYX1WMdIGVPW7ULqzi8z+Pp+NI/ZjS5GkhxmxPmWlj1DAJCKp0GwHeNQ
	 b4h8Q76eFWP+4173lbE9lwOp7pq93WFIVDtLacYMy/DoHl8kEVBIuxcz4IsP7wyJmp
	 4xsYiuUtbO1CkcY+bxQkgTPVKSusU9YOcx3GxrXc=
Date: Sun, 27 Dec 2026 18:13:53 -0800
To: mm-commits@vger.kernel.org,shakeel.butt@linux.dev,qi.zheng@linux.dev,
	mhocko@kernel.org,kasong@tencent.com,hannes@cmpxchg.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	zhuhui@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261225070727.135310-1-hui.zhu@linux.dev>
References: <20261225070727.135310-1-hui.zhu@linux.dev>
Subject: + mm-mglru-unify-scan-batch-sizes-across-eviction-paths.patch added to mm-new branch
Message-Id: <20261228021353.CD4691F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/mglru: unify scan batch sizes across eviction paths
has been added to the -mm mm-new branch.  Its filename is
     mm-mglru-unify-scan-batch-sizes-across-eviction-paths.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-mglru-unify-scan-batch-sizes-across-eviction-paths.patch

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
From: Hui Zhu <zhuhui@kylinos.cn>
Subject: mm/mglru: unify scan batch sizes across eviction paths
Date: Fri, 25 Dec 2026 15:07:27 +0800

run_eviction() passed MAX_LRU_BATCH (4096 pages) to evict_folio_lists()
while try_to_shrink_lruvec() passed MIN_LRU_BATCH (64 pages).  Since
scan_folios() already caps isolation at MIN_LRU_BATCH internally, the
larger value does not isolate more pages - it only extends the scanning
phase under lruvec_lock_irq() when most folios are sorted rather than
isolated, keeping interrupts disabled for up to 4096 iterations instead of
64.

Drop the max_batch parameter and hardcode MIN_LRU_BATCH inside
evict_folio_lists() so both paths share the same batch limit.  The outer
while loop in run_eviction() iterates until nr_to_reclaim is satisfied, so
total reclaim throughput is unchanged.

Link: https://patch.msgid.link/20261225070727.135310-1-hui.zhu@linux.dev
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Barry Song <baohua@kernel.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>

 mm/vmscan.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/mm/vmscan.c~mm-mglru-unify-scan-batch-sizes-across-eviction-paths
+++ a/mm/vmscan.c
@@ -5615,7 +5615,7 @@ static bool should_abort_scan(struct lru
 
 static long evict_folio_lists(unsigned long nr_to_scan[], struct lruvec *lruvec,
 			     struct scan_control *sc, int swappiness,
-			     unsigned long max_batch, bool *drained)
+			     bool *drained)
 {
 	int type;
 	unsigned long batch, scanned, total_scanned = 0;
@@ -5628,7 +5628,7 @@ static long evict_folio_lists(unsigned l
 		if (!nr_to_scan[type])
 			continue;
 
-		batch = min(nr_to_scan[type], max_batch);
+		batch = min(nr_to_scan[type], MIN_LRU_BATCH);
 		scanned = evict_folios(batch, lruvec, sc, type, swappiness);
 
 		if (drained && !scanned)
@@ -5684,7 +5684,7 @@ static bool try_to_shrink_lruvec(struct
 			break;
 		}
 
-		scanned = evict_folio_lists(nr, lruvec, sc, swappiness, MIN_LRU_BATCH, &drained);
+		scanned = evict_folio_lists(nr, lruvec, sc, swappiness, &drained);
 
 		if (should_abort_scan(lruvec, sc))
 			break;
@@ -6367,7 +6367,7 @@ static int run_eviction(struct lruvec *l
 		lru_gen_balance_scan(lruvec, sc, swappiness,
 				     nr_to_reclaim - sc->nr_reclaimed, nr_to_scan);
 
-		if (!evict_folio_lists(nr_to_scan, lruvec, sc, swappiness, MAX_LRU_BATCH, NULL))
+		if (!evict_folio_lists(nr_to_scan, lruvec, sc, swappiness, NULL))
 			return 0;
 
 		cond_resched();
_

Patches currently in -mm which might be from zhuhui@kylinos.cn are

mm-vmscan-fix-overflow-in-proportional-reclaim-protection.patch
mm-mglru-unify-scan-batch-sizes-across-eviction-paths.patch

