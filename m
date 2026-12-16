Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381502;
	b=jZlnKaVrp+abOQbfvL/AkMDPcpo8emZGdOpM6/4EosZpDbMvNT/d4tDJHGjdeKR3viMC
	 0lcpqjrReA33tQddDMNWZAIMcc4sIOo/V3WxQTfyXJdX48Aw0GxLQLJv7fT0lyLqzovkt
	 BGvSsAa+E9dFIhToeq55yC23d48q4YiIIF2ka9IuDj2VJmuA/y3g9t9Tv0xay9GUy3jKV
	 Vv2VvJBA1y0oJIUH8G5WWXVR5WX3A9ABfPGrCllyEISUSaiuz9e+VfxOQWNI/wiSFuMTN
	 /D3Bi2g7oHIa+eYRguReeUzJZAijkkKXyQn2TMQidn9AGtxqQOe6Zo6WveuggFC4Oxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381502;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=xW9zwVUSM+k4QISLBXNvhbFtz1y9cMkU2YzGbcVk8rY=;
	b=B9iR79o7yToQ2T2GtOAiAP3/PJx8PeuKmPPnEP0K41gI2j8d6nT/S+6EiqTrGgdY3AKK
	 4ks1iyE5Jv88Jn4kPEwG/AhFqlBuDdy0RsLVaQLsVrRRUlPxkZ9Dnr+jzv6TY9EkfsXHo
	 JkZfcLMDCFNaLfd9YP+MTTs5otcIT0iAFF4lRsCTCG7s/yE2o4ItjmpB+QwyWwhIT2q+Z
	 LokvHUTy3ApUWp/WQl4L5IV6AnWCk35cBs46LDvQrccZr4v+i8ZDB8KmlAvbLIjNbyV6z
	 DDrvYIOeMu9LpPCaxt3TsCB+I8Y855vGU+1F7K3s71sDkU5XN7ZiCn4UZ1JR5A5H8+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Dg78igZv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C4B4606A31D;
	Wed, 16 Dec 2026 00:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Dg78igZv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AE761F00936;
	Wed, 16 Dec 2026 00:38:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381502;
	bh=xW9zwVUSM+k4QISLBXNvhbFtz1y9cMkU2YzGbcVk8rY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Dg78igZvO70HBPcy06Y9cy0Yn+opVOYHYEgeBfpANrVljkuzSj8Udsa891lR592cJ
	 +TDTHbjYhtUwv7z0SdJ+b9dcEIykVxV9anBlLUEvSYabN+EQgWKjjC5u11UdSzFS2R
	 7hzjsSNpOScueqjmyAt4XI9rVEmYZpmtmJyOdwOw=
Date: Tue, 15 Dec 2026 16:38:21 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	vbabka@kernel.org,stable@vger.kernel.org,shakeel.butt@linux.dev,
	rppt@kernel.org,roman.gushchin@linux.dev,qi.zheng@linux.dev,
	muchun.song@linux.dev,mhocko@suse.com,liam@infradead.org,kasong@tencent.com,
	hannes@cmpxchg.org,david@kernel.org,chris@chrisdown.name,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	axelrasmussen@google.com,harry@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
References: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
Subject: [merged mm-stable] mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones.patch removed from -mm tree
Message-Id: <20261216003822.2AE761F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: memcg: always move nr_pages on reparenting for all zones
has been removed from the -mm tree.  Its filename was
     mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Harry Yoo (Meta)" <harry@kernel.org>
Subject: mm: memcg: always move nr_pages on reparenting for all zones
Date: Tue, 08 Dec 2026 11:14:27 +0000

When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
updates after memcg reparenting") made the MGLRU page table walker apply
its deltas to the first non-dying memcg to make sure they are not lost on
a child memcg whose memory might have been reparented already.

This implies that the parent of a dying memcg may have inconsistent
lrugen->nr_pages[] until the child is reparented.  The deltas are applied
to the parent first, and then the child's folios and nr_pages[] are moved
to the parent at memcg offlining, so the stats become consistent again.

However, if either 1) MGLRU is turned off or 2) all memory of a zone is
offlined while the child memcg waits for offlining with its deltas already
applied to the parent, nr_pages[] stay inconsistent and will never
recover.  This also leads to inconsistent Active/Inactive LRU stats.

This shows up as a warning in lru_gen_exit_memcg() when freeing the child
(it triggers even when MGLRU is off) due to a non-zero value in
lrugen->nr_pages[]:

  WARNING: mm/vmscan.c:6223 at lru_gen_exit_memcg+0x2e3/0x3c0, CPU#2: kworker/2:0/32
  Workqueue: cgroup_free css_free_rwork_fn
  RIP: 0010:lru_gen_exit_memcg+0x2e3/0x3c0
  Call Trace:
   <TASK>
   mem_cgroup_css_free+0xc0/0x190
   css_free_rwork_fn+0x121/0xfa0
   process_one_work+0x98b/0x18b0
   worker_thread+0x4e6/0xdb0
   kthread+0x314/0x3f0
   ret_from_fork+0x5dc/0x770

Fix this by 1) calling lru_gen_reparent_memcg() even when MGLRU is
turned off, and by 2) walking all zones as pointed out by Sashiko [1].

When MGLRU is off, its folio lists are already empty and only
nr_pages[] and the active/inactive LRU stats are affected. This adds
a slight overhead in the reparenting path when MGLRU is
disabled at runtime. But let's fix the correctness problem and avoid
optimizing it prematurely with additional complexity.

Skip gens with zero nr_pages[] but only after splicing the list, as
it may still hold folios of another generation. Document that as well
as it is not immediately obvious.

Link: https://patch.msgid.link/20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org
Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Chris Down <chris@chrisdown.name>
Cc: <stable@vger.kernel.org>

 mm/memcontrol.c |    2 ++
 mm/vmscan.c     |   13 ++++++++++---
 2 files changed, 12 insertions(+), 3 deletions(-)

--- a/mm/memcontrol.c~mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones
+++ a/mm/memcontrol.c
@@ -312,6 +312,8 @@ retry:
 			lru_gen_reparent_memcg(memcg, parent, nid);
 		} else {
 			lru_reparent_memcg(memcg, parent, nid);
+			/* MGLRU may have left nr_pages[] behind */
+			lru_gen_reparent_memcg(memcg, parent, nid);
 		}
 
 		objcg = __memcg_reparent_objcgs(memcg, parent, nid);
--- a/mm/vmscan.c~mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones
+++ a/mm/vmscan.c
@@ -4685,13 +4685,19 @@ static void __lru_gen_reparent_memcg(str
 
 	for (gen = 0; gen < MAX_NR_GENS; gen++) {
 		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
-		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
-		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
+		int child_lru_active, parent_lru_active;
 
 		/* Assuming that child pages are colder than parent pages */
 		list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
 				      &parent_lrugen->folios[gen][type][zone]);
 
+		/* nr_pages can be 0 while the list holds folios of another gen */
+		if (!nr_pages)
+			continue;
+
+		child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
+		parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
+
 		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
 		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
 			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
@@ -4713,7 +4719,8 @@ void lru_gen_reparent_memcg(struct mem_c
 	child_lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
 	parent_lruvec = mem_cgroup_lruvec(parent, NODE_DATA(nid));
 
-	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
+	/* Walk all zones as unmanaged zones may still have nonzero nr_pages[] */
+	for (zid = 0; zid < MAX_NR_ZONES; zid++)
 		for (type = 0; type < ANON_AND_FILE; type++)
 			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
 
_

Patches currently in -mm which might be from harry@kernel.org are


