Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763499;
	b=cDusNhvQZCyGenr6MgMxv9k9ZjE2aOtSCW1h4gJc0b1FUyMDgI0aHWE6rMjeMtFW+Zex
	 Zx2jwrfM1gDiTMh85XFi3Ewx7kfWNAOto0NjfoUFgQnlwdr+JN9sx4CUhnAO8oLiCXD3H
	 ct/2TpoyFkb/k6t2okGxc/IfmUYZZUvNlj4gl072ieLWVsCTPBdRjauKW+9qPekjGr5/T
	 QgLKkpyyw2wRnZZG3DHrpjxfDz6pHWJ56jwY9QDGpM4C7uWJeDS1v1d8qh1bxqJnvWrdp
	 fWAXRAPHdfS4IdqrdS2PHavSrm9yeWnU2YzQWPen0vCYxXFDkwdZk/v9CD6A5jD5Rlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763499;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=pem8bTtVUSi3d20aCXUcFLI0OAxqSKLdSBRF43LSdkE=;
	b=Xhn89KRXPhcR9d5+o0xympnQiIgzSGzHtVsGCbVLcMLk0srqnlPZgdg3bu7G1mUXpFqO
	 ILEyf6RM22yAJ9IUE9Gl7NwSk7UuEOx3qMYiyMqzb1w9A/ary/AWuV6QWVOPKUvIqy75r
	 75zmqAuIo3GbP4VU1MznjYaLdyuuljX9ewTHh0ust5XzHTMkQrraaIDLiwbocKgeznbg5
	 Tk3DAVyNadoULbofNmHjj+nEXBPkoOm+wyGYvuqSp5So7rQJLUDN7hDS8pALXLGIXXQk3
	 BEdqLuhc0W1SvDyAMinFzUKMJ6I+/3r9DN3QcVDS34XSJuj6f3IDW3Z3n+sB+siianA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yYkEF7gJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B204E606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 20:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yYkEF7gJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BB891F00936;
	Tue,  8 Dec 2026 20:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796763499;
	bh=pem8bTtVUSi3d20aCXUcFLI0OAxqSKLdSBRF43LSdkE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=yYkEF7gJn4P4yJ5ZBUFznGh/xUZDmQ1wN9YoEkkemoFNWVwKKc3aO5zBDaK2W4DzS
	 YDzNb4nGgh3JB6669RWMoeCDIMkdZiYDJa/IQkbBwS5wbte9KIWhAt6WmTWgfVMB9F
	 1zUbHFskqtbmS7GT/ljgkzV6X6wWt6Dc/7DcOQo8=
Date: Tue, 08 Dec 2026 12:58:18 -0800
To: mm-commits@vger.kernel.org,harry@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
References: <20261208-mglru-reparent-fix-v3-1-d0de7818ba38@kernel.org>
Subject: + mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones.patch added to mm-unstable branch
Message-Id: <20261208205819.2BB891F00936@smtp.kernel.org>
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
has been added to the -mm mm-unstable branch.  Its filename is
     mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones.patch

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
Cc: Kairui Song <kasong@tencent.com>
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
@@ -4695,13 +4695,19 @@ static void __lru_gen_reparent_memcg(str
 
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
@@ -4723,7 +4729,8 @@ void lru_gen_reparent_memcg(struct mem_c
 	child_lruvec = mem_cgroup_lruvec(memcg, NODE_DATA(nid));
 	parent_lruvec = mem_cgroup_lruvec(parent, NODE_DATA(nid));
 
-	for_each_managed_zone_pgdat(zone, NODE_DATA(nid), zid, MAX_NR_ZONES - 1)
+	/* Walk all zones as unmanaged zones may still have nonzero nr_pages[] */
+	for (zid = 0; zid < MAX_NR_ZONES; zid++)
 		for (type = 0; type < ANON_AND_FILE; type++)
 			__lru_gen_reparent_memcg(child_lruvec, parent_lruvec, zid, type);
 
_

Patches currently in -mm which might be from harry@kernel.org are

maintainers-add-myself-as-reviewer-for-the-page-allocator.patch
maintainers-add-myself-as-reviewer-for-memcg.patch
mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones.patch

