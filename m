Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942398;
	b=PDXihgrbXj/0l8AMdrHF2XuukuPbawfAJtUYpLH6xpALM0VFZUZXHk9swGLZoV3q6J1w
	 ajiBnPgXGrgX2RUwo80J7usJRv0fDGkPh9qSwCKfih2yEOmbHgiSop6f4L1p3U5l4hKxo
	 rx9oUBNtvU1e1Uvt1THH7DPK1knxfP2yokx3K2heV0UZoSXcd6CS31Sn+OpGPN219v+Gj
	 yJuG7Mlj21Aca+tzl4vM+f3bateAPkhF/JL3ZFt818AzCFVmeGP8yJPQnM2aaRvDpLn8T
	 QGTGsAuUOWwWFidECZrdWtdH0js1k0f4aUsztAK+qwgCSZWbgvFjFYR8RpyCLr+usAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942398;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=cL5usIMRG+AXD+2tBzYqyi5zqsdBDy3ZBweQAb+Ejfc=;
	b=l9as1Xh8ilSGiH48Bpy/K+KOoHZiE+EAtUu0VfHKjzVyb/ZaFOLCH/tSba4WQRbHC/1W
	 B9qISrWQph2SCMjYNNcC1Qal42oThMbAlggzc9a88HBBw/2qoanmjeREjOmbuj+mQJAOY
	 vWa2ivmFU15L2bhJFMnc1QFkpsnGGGqt5waolHA0PN367zQ2ASAsOs4iM1wrP07KX9GHO
	 cyMCNHd8uxWGhpjTtLrFsokiA3BGJQQGDgLUpbiow7pPdJYrfcmloPEGK50PLYXeqg3mM
	 oJ3oRmUPASXlsk/FeY5gHQt3Sj1/BGlOK9leTXfReJV/X+ZxnHEw8yvF4JH8RojtH/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Dq306veK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D65606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Dq306veK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 753E81F00A04;
	Thu, 10 Dec 2026 22:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942398;
	bh=cL5usIMRG+AXD+2tBzYqyi5zqsdBDy3ZBweQAb+Ejfc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Dq306veKB2dsrzws7AgHnjQtfb8KLvAWOVi7hYPiKnA8qz/29EJKmayPhRkZbnuuo
	 tB9gEROLL/1irs+dHSmr6AIZAS9A2De2nrFk8DiXYnCrHDmNk/WKslrSmJaU/OoN0y
	 Xpgz1OQ5YBCDHsSka4BrtqE851rfDPQ9gvaIfx7Y=
Date: Thu, 10 Dec 2026 14:39:58 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,ycshark.kim@samsung.com,
	weixugc@google.com,shakeel.butt@linux.dev,roman.gushchin@linux.dev,
	qi.zheng@linux.dev,muchun.song@linux.dev,mkoutny@suse.com,mhocko@kernel.org,
	ljs@kernel.org,kasong@tencent.com,jason.sim@samsung.com,
	jaewon31.kim@samsung.com,hannes@cmpxchg.org,dskiba@google.com,
	david@kernel.org,david@fromorbit.com,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	tjmercier@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261106235904.1092712-1-tjmercier@google.com>
References: <20261106235904.1092712-1-tjmercier@google.com>
Subject: [merged mm-stable] mm-workingset-compare-shadow-nodes-node-wide-without-kmem-accounting.patch removed from -mm tree
Message-Id: <20261210223958.753E81F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: workingset: compare shadow nodes node-wide without kmem accounting
has been removed from the -mm tree.  Its filename was
     mm-workingset-compare-shadow-nodes-node-wide-without-kmem-accounting.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "T.J. Mercier" <tjmercier@google.com>
Subject: mm: workingset: compare shadow nodes node-wide without kmem accounting
Date: Fri,  6 Nov 2026 15:59:04 -0800

count_shadow_nodes() limits the number of xarray nodes holding shadow
entries to 1/8th of the pages that could be using them.  For a memcg, it
counts the LRU and slab pages local to that memcg.

With kmem accounting disabled (cgroup.memory=nokmem), shadow nodes are not
charged to any memcg and __list_lru_init() makes the shadow_nodes list_lru
non-memcg-aware, so all shadow nodes of a NUMA node are on a single list. 
shrinker_alloc() falls back to a non-memcg-aware shadow node shrinker,
which shrink_slab() only invokes for the root memcg.  count_shadow_nodes()
therefore compares every shadow node on the NUMA node against the pages
local to the root memcg.

When most tasks run in child memcgs, the root memcg only holds a small
fraction of all pages, so the shadow node limit derived from the root
memcg page count is far below the number of shadow nodes on the NUMA node.
Since the shrinker has seeks == 0, every root shrink_slab() call trims
about half of the "excess" shadow nodes.  Most refault information is
thrown away, so refaults of recently evicted file folios are not detected.
Refaulted folios lose PG_workingset and the workingset_refault and
workingset_restore stats drop.

In testing on devices with kmem accounting disabled, moving tasks from the
root memcg into per-application memcgs dropped workingset_nodes from
~37,000 to ~900 and raised workingset_nodereclaim 4.6x while pgsteal_file
rose by ~12%.

When kmem accounting is disabled, compare the shadow nodes against the
whole NUMA node, as is done without memcg.  Behavior with kmem accounting
enabled is unchanged.

Link: https://patch.msgid.link/20261106235904.1092712-1-tjmercier@google.com
Signed-off-by: T.J. Mercier <tjmercier@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Jaeseon Sim <jason.sim@samsung.com> # Galaxy A18 LTE
Tested-by: Youngchan Kim <ycshark.kim@samsung.com> # Galaxy S27
Tested-by: Dmitry Skiba <dskiba@google.com> # Pixel 10
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Cc: Jaewon Kim <jaewon31.kim@samsung.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Dave Chinner <david@fromorbit.com>
Cc: Michal Koutný <mkoutny@suse.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>

 mm/workingset.c |   11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

--- a/mm/workingset.c~mm-workingset-compare-shadow-nodes-node-wide-without-kmem-accounting
+++ a/mm/workingset.c
@@ -682,7 +682,16 @@ static unsigned long count_shadow_nodes(
 	 * PAGE_SIZE / xa_nodes / node_entries * 8 / PAGE_SIZE
 	 */
 #ifdef CONFIG_MEMCG
-	if (sc->memcg) {
+	/*
+	 * Without kmem accounting the shadow_nodes list_lru is not
+	 * memcg-aware. So the count above covers the whole NUMA node, and the
+	 * shrinker only runs for the root memcg, whose local pages can be a
+	 * small fraction of the node's when most tasks run in child memcgs.
+	 * Compare the shadow node count against the memcg page count only when
+	 * the shadow_nodes list_lru is memcg-aware. Otherwise use the NUMA node
+	 * page count as is done without memcg.
+	 */
+	if (sc->memcg && shadow_nodes.memcg_aware) {
 		struct lruvec *lruvec;
 		int i;
 
_

Patches currently in -mm which might be from tjmercier@google.com are


