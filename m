Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697397;
	b=KRf+2ux7AHg4f8hwCtvj38kSMV6vUemM5vFMbxf56NQEZqGX7NPuTgPyNIdDriZdKHlW
	 ZHXX3jNEhhlWHMuYb+4ObcI4OWAda/znHMpuMDJ9IoAElk0HeSa85yt8zNksarY7/+m50
	 n56uDy93jwbcmIASw3yB3qocTXPoqtU1sEq17q4uo8OGBfjMWGVFv/CddFoAkw/QHTFeK
	 RTlLoYfpK7cuBsETqSbrqpAHrCzikalAFNGU+Ij3y2iDcr4FAo/3eZWtkH9AuKfUCYhmP
	 21mZoJmrryL/npFFt2kpVur12uefz6ZJY+3BUWOR0lca9BgHKx/3na1Wz4EZJLWxc6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697397;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=rhkH7SQI4Nn4BM2Mhen9NDznOyRt53bSsYFKJUoKqyA=;
	b=USSQ+NOB6P+KjeIwFL7Q/K+YOfS6BQrtA7rLDs8/OEfVK2F6TFNvo2s3+r+vZ+2xuBNg
	 04POGJJUDuFOcSb2rsjbU/y6L6lb6VgJ1c2gV2YBqkCGltxyEWRFCONUgHvkD11Nlwt7/
	 vWCBcjRAy9udehSN4PSA/T6bgjXH/YxJuBbV7UHW44DF9rSUrKZzP7rDcl9nvUcyGkj7h
	 /BVElYHN+zfa1o2v13c00D3K/vkHKcxxEcfJ30LuceerRM7Gxx7i1Jg5UKFKZT0AZ2RmU
	 2c5h7bh3pxRU/8a2w+diPnTUqot43+YgAZLFr99hl4H3kAfY1koWtfdn/SMoVnvDY0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uUE25XlK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B56606A31D;
	Tue,  8 Dec 2026 02:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uUE25XlK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE09C1F0092B;
	Tue,  8 Dec 2026 02:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796697396;
	bh=rhkH7SQI4Nn4BM2Mhen9NDznOyRt53bSsYFKJUoKqyA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uUE25XlK0XayvoNjoDt6BlPGWMATnHUdkwNzwaF0KtxhM44D92Qz+fvQ+KQId83Zv
	 2B+L/Vuv7EhLRyk4EdKTBI08amW4/CuYYF4nwy7ZVP+vXjrWbrTa3V6vedY4qprqoA
	 q4yTL4v1l99yO/WRB3c2snDBJ8FzdyyFnFGjhtwI=
Date: Mon, 07 Dec 2026 18:36:36 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	vbabka@kernel.org,stable@vger.kernel.org,shakeel.butt@linux.dev,
	rppt@kernel.org,roman.gushchin@linux.dev,qi.zheng@linux.dev,
	muchun.song@linux.dev,mhocko@suse.com,liam@infradead.org,kasong@tencent.com,
	hannes@cmpxchg.org,david@kernel.org,chris@chrisdown.name,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	axelrasmussen@google.com,harry@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
Subject: + mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones.patch added to mm-hotfixes-unstable branch
Message-Id: <20261208023636.BE09C1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: memcg: always move nr_pages on reparenting for all zones
has been added to the -mm mm-hotfixes-unstable branch.  Its filename is
     mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones.patch

This patch will later appear in the mm-hotfixes-unstable branch at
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
From: "Harry Yoo (Meta)" <harry@kernel.org>
Subject: mm: memcg: always move nr_pages on reparenting for all zones
Date: Mon, 07 Dec 2026 21:07:25 +0000

When a memcg is dying, commit de4660898b7a ("mm: mglru: fix stale batch
updates after memcg reparenting") made the MGLRU page table walker apply
its deltas to the first non-dying memcg to make sure they are not lost on
a child memcg whose memory might have been reparented already.

This implies that the parent of a dying memcg may have inconsistent
lrugen->nr_pages[] until the child is reparented. The deltas are applied
to the parent first, and then the child's folios and nr_pages[] are
moved to the parent at memcg offlining, so the stats become consistent
again.

However, if either 1) MGLRU is turned off or 2) all memory of a zone is
offlined while the child memcg waits for offlining with its deltas
already applied to the parent, nr_pages[] stay inconsistent and will
never recover. This also leads to inconsistent Active/Inactive LRU stats.

This shows up as a warning in lru_gen_exit_memcg() when freeing the
child (it triggers even when MGLRU is off) due to a non-zero value
in lrugen->nr_pages[]:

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

Split __lru_gen_reparent_memcg() into __lru_gen_reparent_folios() and
__lru_gen_reparent_size(), and add lru_gen_reparent_size() to move only
the sizes. Move nr_pages[] during reparenting even when MGLRU is turned
off at runtime.

As pointed out by Sashiko [1], walk all zones (not just managed ones)
during reparenting. This means __lru_gen_reparent_folios() will now go
through all zones, but the reparenting path should not be frequent
enough for that to matter in practice.

Link: https://patch.msgid.link/20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org
Link: https://lore.kernel.org/linux-mm/sashiko-outbox-253315@kernel.org [1]
Fixes: de4660898b7a ("mm: mglru: fix stale batch updates after memcg reparenting")
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Acked-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: <stable@vger.kernel.org>

 include/linux/mmzone.h |    6 +++
 mm/memcontrol.c        |    1 
 mm/vmscan.c            |   74 ++++++++++++++++++++++++++++-----------
 3 files changed, 61 insertions(+), 20 deletions(-)

--- a/include/linux/mmzone.h~mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones
+++ a/include/linux/mmzone.h
@@ -680,6 +680,7 @@ void lru_gen_release_memcg(struct mem_cg
 void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid);
 bool recheck_lru_gen_max_memcg(struct mem_cgroup *memcg, int nid);
 void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
+void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid);
 
 #else /* !CONFIG_LRU_GEN */
 
@@ -731,6 +732,11 @@ void lru_gen_reparent_memcg(struct mem_c
 {
 }
 
+static inline
+void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
+{
+}
+
 #endif /* CONFIG_LRU_GEN */
 
 struct lru_cost {
--- a/mm/memcontrol.c~mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones
+++ a/mm/memcontrol.c
@@ -313,6 +313,7 @@ retry:
 			lru_gen_reparent_memcg(memcg, parent, nid);
 		} else {
 			lru_reparent_memcg(memcg, parent, nid);
+			lru_gen_reparent_size(memcg, parent, nid);
 		}
 
 		objcg = __memcg_reparent_objcgs(memcg, parent, nid);
--- a/mm/vmscan.c~mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones
+++ a/mm/vmscan.c
@@ -4725,6 +4725,37 @@ void max_lru_gen_memcg(struct mem_cgroup
 	}
 }
 
+static void __lru_gen_reparent_size(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
+				    int zone, int type)
+{
+	struct lru_gen_folio *child_lrugen, *parent_lrugen;
+	enum lru_list lru = type * LRU_INACTIVE_FILE;
+	int gen;
+
+	child_lrugen = &child_lruvec->lrugen;
+	parent_lrugen = &parent_lruvec->lrugen;
+
+	for (gen = 0; gen < MAX_NR_GENS; gen++) {
+		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
+		int child_lru_active, parent_lru_active;
+
+		if (!nr_pages)
+			continue;
+
+		child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
+		parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
+
+		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
+		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
+			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
+
+		if (lru_gen_is_active(child_lruvec, gen) != lru_gen_is_active(parent_lruvec, gen)) {
+			__update_lru_size(child_lruvec, lru + child_lru_active, zone, -nr_pages);
+			__update_lru_size(parent_lruvec, lru + parent_lru_active, zone, nr_pages);
+		}
+	}
+}
+
 /*
  * Compared to traditional LRU, MGLRU faces the following challenges:
  *
@@ -4760,34 +4791,33 @@ void max_lru_gen_memcg(struct mem_cgroup
  * were skipped, the folio would stay behind on a memcg that is about to be
  * freed. The parent has MAX_NR_GENS gens here, so every index is valid in it.
  */
-static void __lru_gen_reparent_memcg(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
-				     int zone, int type)
+static void __lru_gen_reparent_folios(struct lruvec *child_lruvec, struct lruvec *parent_lruvec,
+				      int zone, int type)
 {
 	struct lru_gen_folio *child_lrugen, *parent_lrugen;
-	enum lru_list lru = type * LRU_INACTIVE_FILE;
 	int gen;
 
 	child_lrugen = &child_lruvec->lrugen;
 	parent_lrugen = &parent_lruvec->lrugen;
 
-	for (gen = 0; gen < MAX_NR_GENS; gen++) {
-		long nr_pages = child_lrugen->nr_pages[gen][type][zone];
-		int child_lru_active = lru_gen_is_active(child_lruvec, gen) ? LRU_ACTIVE : 0;
-		int parent_lru_active = lru_gen_is_active(parent_lruvec, gen) ? LRU_ACTIVE : 0;
-
-		/* Assuming that child pages are colder than parent pages */
+	/* Assuming that child pages are colder than parent pages */
+	for (gen = 0; gen < MAX_NR_GENS; gen++)
 		list_splice_tail_init(&child_lrugen->folios[gen][type][zone],
 				      &parent_lrugen->folios[gen][type][zone]);
+}
 
-		WRITE_ONCE(child_lrugen->nr_pages[gen][type][zone], 0);
-		WRITE_ONCE(parent_lrugen->nr_pages[gen][type][zone],
-			   parent_lrugen->nr_pages[gen][type][zone] + nr_pages);
+void lru_gen_reparent_size(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
+{
+	struct lruvec *child_lruvec, *parent_lruvec;
+	int type, zid;
 
-		if (lru_gen_is_active(child_lruvec, gen) != lru_gen_is_active(parent_lruvec, gen)) {
-			__update_lru_size(child_lruvec, lru + child_lru_active, zone, -nr_pages);
-			__update_lru_size(parent_lruvec, lru + parent_lru_active, zone, nr_pages);
-		}
-	}
+	child_lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
+	parent_lruvec = mem_cgroup_lruvec(parent, NODE_DATA(nid));
+
+	/* Walk all zones as offlined zones may still have nonzero nr_pages[] */
+	for (zid = 0; zid < MAX_NR_ZONES; zid++)
+		for (type = 0; type < ANON_AND_FILE; type++)
+			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
 }
 
 void lru_gen_reparent_memcg(struct mem_cgroup *memcg, struct mem_cgroup *parent, int nid)
@@ -4800,9 +4830,13 @@ void lru_gen_reparent_memcg(struct mem_c
 	child_lruvec = get_lruvec(memcg, nid);
 	parent_lruvec = get_lruvec(parent, nid);
 
-	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
-		for (type = 0; type < ANON_AND_FILE; type++)
-			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
+	/* Walk all zones as offlined zones may still have nonzero nr_pages[] */
+	for (zid = 0; zid < MAX_NR_ZONES; zid++) {
+		for (type = 0; type < ANON_AND_FILE; type++) {
+			__lru_gen_reparent_folios(child_lruvec, parent_lruvec, zid, type);
+			__lru_gen_reparent_size(child_lruvec, parent_lruvec, zid, type);
+		}
+	}
 
 	for_each_lru(lru) {
 		for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1) {
_

Patches currently in -mm which might be from harry@kernel.org are

maintainers-add-myself-as-reviewer-for-the-page-allocator.patch
maintainers-add-myself-as-reviewer-for-memcg.patch
mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones.patch

