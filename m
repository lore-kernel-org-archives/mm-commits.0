Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590582;
	b=ZRLPDOJyIjgAyL6Q9hBxtYY9hHedTysZY20Yn1G+cQ7QgkSoqmpPs75GMoC2NW6yeAcM
	 lcl2NwouZb5OP3NTWk4w+mHu9NV8sTo50m/nEnX71/TZmV+r/e9Oad08x6zHUnhu50dtJ
	 VQQY+gOHK/REj8HqgQEmmJ9F38Au2S435/MI+ddYZ4lGurOgEgX7NrwGA+J03RUl6zdaU
	 /2P1YtgSwf5MjvNgol0RdZdEu5TlnnK29z+T3EkqGy4pKjxMTTejI8ppQcqoJcjs6WZcy
	 kZsQvMWCaNhEYgW7Fpbxiy5q8FHqIH7j6yWBSl2jQ/o9IqexmleXrKXoSOVu8MoFW8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590582;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=FQqqco+Z6gb5ED8DUeWIN65KC101HndHWis368U2my0=;
	b=zeqbRd5yMGrR9bwOY3gVW4C5nBj5rKyBmZFHoNyRtofKOju8jGzQtdKfR/AcNJdv4A/9
	 xeycN+rzdgimIL2lvEwmKSgSiWVrMkjQzlQVIaj62Kha7G5lfYmqX2yaReKXS7qyyLZM9
	 kTH3DfVk8AquK+9C8O1m34CtYahPMKgd+x3FCjOqRGjoYozVeISMIgFKUeacq593fGkN/
	 RVCcottLC3vglZ+WXf3V8G7zeqAzs4ovoCiS1yoRxhpIeLiHPfE/YHD6qWp6kRNAWFIEq
	 N+wrsFUhKdpk/yKd2pXdlI5/GoXhum2a9kfQAcMmqo4LvUdkdfXe0adr7l9Qy+YE2Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="q/44FOaw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3AF6606A321
	for <mm-commits@vger.kernel.org>; Sun,  6 Dec 2026 20:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=q/44FOaw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FB591F00A07;
	Sun,  6 Dec 2026 20:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796590582;
	bh=FQqqco+Z6gb5ED8DUeWIN65KC101HndHWis368U2my0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=q/44FOawYAGryU5x9M1Co0JgoXKBz24EG4kK/818OsnaP4Hmm8eovszS69W6Z0hZg
	 oaHMsK0Xt6XvOuPLEIafOnvfVVKUdRZVOScMZx5X6jxPHNC5ttSWFfdaCwlC4dboCr
	 SZPsxNKjn09Kh9VZ961UWt/8qg5dRWwZePVThytg=
Date: Sun, 06 Dec 2026 12:56:21 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,willy@infradead.org,
	vbabka@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,
	qi.zheng@linux.dev,qinyuntan@linux.alibaba.com,muchun.song@linux.dev,
	mhocko@kernel.org,kasong@tencent.com,hughd@google.com,harry@kernel.org,
	hannes@cmpxchg.org,david@kernel.org,david@fromorbit.com,
	baolin.wang@linux.alibaba.com,mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261204173929.2355221-2-hannes@cmpxchg.org>
References: <20261204173929.2355221-2-hannes@cmpxchg.org>
Subject: + mm-list_lru-charge-per-memcg-lists-and-xarray-nodes.patch added to mm-new branch
Message-Id: <20261206205622.4FB591F00A07@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: list_lru: charge per-memcg lists and XArray nodes
has been added to the -mm mm-new branch.  Its filename is
     mm-list_lru-charge-per-memcg-lists-and-xarray-nodes.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-list_lru-charge-per-memcg-lists-and-xarray-nodes.patch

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
Subject: mm: list_lru: charge per-memcg lists and XArray nodes
Date: Fri, 04 Dec 2026 12:39:29 -0500

If many child cgroups each create files on many filesystems, they can
consume several times their parent's memory.max in kernel memory that is
not charged to any memory cgroup.

A memcg-aware list_lru needs one struct list_lru_memcg per memory
cgroup, and each superblock has two such list_lrus: its dentry LRU and
its inode LRU. __memcg_list_lru_alloc() allocates the struct when the
cgroup first allocates an object for that list_lru, and stores it in the
XArray lru->xa. The struct stays until the cgroup goes offline or the
list_lru is destroyed, even if the object is freed right away. So N
child cgroups that each create a file on each of M filesystems leave
2 * N * M structs behind, plus the XArray nodes that hold them.

None of this memory is charged: __memcg_list_lru_alloc() masks
__GFP_ACCOUNT out of its gfp mask, and lru->xa lacks XA_FLAGS_ACCOUNT.

Charge the structs and the XArray nodes to the cgroup they belong to.
__memcg_list_lru_alloc() makes that cgroup the active memcg for the
duration and adds __GFP_ACCOUNT to its gfp mask, so the struct and
the nodes, which the XArray allocates itself, are billed to it rather
than to whichever task is running. This covers every list_lru,
whether the object came from kmem_cache_alloc_lru() or the caller
allocated the lists directly.

The deferred split lists are allocated right after a large folio was
charged. They now take the folio's gfp mask instead of GFP_KERNEL, so
a failed charge fails the way the folio's would, and the fault falls
back to smaller pages instead of invoking the OOM killer.

[hannes@cmpxchg.org: charge all callers, pass the folio's gfp for the deferred split lists]
Link: https://patch.msgid.link/20261204173929.2355221-2-hannes@cmpxchg.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Johannes Weiner <hannes@cmpxchg.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Dave Chinner <david@fromorbit.com>
Cc: Harry Yoo <harry@kernel.org>
Cc: Hugh Dickins <hughd@google.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Qinyun Tan <qinyuntan@linux.alibaba.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>

 include/linux/huge_mm.h |    4 ++--
 mm/huge_memory.c        |    7 ++++---
 mm/khugepaged.c         |    2 +-
 mm/list_lru.c           |   21 ++++++++++++++-------
 mm/memory.c             |    2 +-
 mm/migrate_device.c     |    2 +-
 mm/swap_state.c         |    2 +-
 7 files changed, 24 insertions(+), 16 deletions(-)

--- a/include/linux/huge_mm.h~mm-list_lru-charge-per-memcg-lists-and-xarray-nodes
+++ a/include/linux/huge_mm.h
@@ -424,7 +424,7 @@ static inline int split_huge_page(struct
 	return split_huge_page_to_list_to_order(page, NULL, 0);
 }
 
-int folio_memcg_alloc_deferred(struct folio *folio);
+int folio_memcg_alloc_deferred(struct folio *folio, gfp_t gfp);
 
 void deferred_split_folio(struct folio *folio, bool partially_mapped);
 
@@ -678,7 +678,7 @@ static inline int folio_split(struct fol
 	return -EINVAL;
 }
 
-static inline int folio_memcg_alloc_deferred(struct folio *folio)
+static inline int folio_memcg_alloc_deferred(struct folio *folio, gfp_t gfp)
 {
 	return 0;
 }
--- a/mm/huge_memory.c~mm-list_lru-charge-per-memcg-lists-and-xarray-nodes
+++ a/mm/huge_memory.c
@@ -1048,11 +1048,12 @@ static inline void hugepage_exit_sysfs(s
 }
 #endif /* CONFIG_SYSFS */
 
-int folio_memcg_alloc_deferred(struct folio *folio)
+int folio_memcg_alloc_deferred(struct folio *folio, gfp_t gfp)
 {
 	if (mem_cgroup_disabled())
 		return 0;
-	return folio_memcg_list_lru_alloc(folio, &deferred_split_lru, GFP_KERNEL);
+	/* The folio's gfp: a failed charge falls back the way the folio's does. */
+	return folio_memcg_list_lru_alloc(folio, &deferred_split_lru, gfp);
 }
 
 static int __init thp_shrinker_init(void)
@@ -1367,7 +1368,7 @@ static struct folio *vma_alloc_anon_foli
 		return NULL;
 	}
 
-	if (folio_memcg_alloc_deferred(folio)) {
+	if (folio_memcg_alloc_deferred(folio, gfp)) {
 		folio_put(folio);
 		count_vm_event(THP_FAULT_FALLBACK);
 		count_mthp_stat(order, MTHP_STAT_ANON_FAULT_FALLBACK);
--- a/mm/khugepaged.c~mm-list_lru-charge-per-memcg-lists-and-xarray-nodes
+++ a/mm/khugepaged.c
@@ -1273,7 +1273,7 @@ static enum scan_result collapse_huge_pa
 	if (result != SCAN_SUCCEED)
 		goto out_nolock;
 
-	if (folio_memcg_alloc_deferred(folio)) {
+	if (folio_memcg_alloc_deferred(folio, cc->policy.gfp)) {
 		result = SCAN_ALLOC_HUGE_PAGE_FAIL;
 		goto out_nolock;
 	}
--- a/mm/list_lru.c~mm-list_lru-charge-per-memcg-lists-and-xarray-nodes
+++ a/mm/list_lru.c
@@ -495,7 +495,7 @@ static struct list_lru_memcg *memcg_init
 static inline void memcg_init_list_lru(struct list_lru *lru, bool memcg_aware)
 {
 	if (memcg_aware)
-		xa_init_flags(&lru->xa, XA_FLAGS_LOCK_IRQ);
+		xa_init_flags(&lru->xa, XA_FLAGS_LOCK_IRQ | XA_FLAGS_ACCOUNT);
 	lru->memcg_aware = memcg_aware;
 }
 
@@ -606,10 +606,13 @@ static int __memcg_list_lru_alloc(struct
 {
 	unsigned long flags;
 	struct list_lru_memcg *mlru = NULL;
-	struct mem_cgroup *pos, *parent;
+	struct mem_cgroup *pos, *parent, *old_memcg;
 	XA_STATE(xas, &lru->xa, 0);
+	int ret;
 
-	gfp &= GFP_RECLAIM_MASK;
+	/* Charge the heads and the XArray nodes to @memcg, not to current. */
+	gfp = (gfp & GFP_RECLAIM_MASK) | __GFP_ACCOUNT;
+	old_memcg = set_active_memcg(memcg);
 	/*
 	 * Because the list_lru can be reparented to the parent cgroup's
 	 * list_lru, we should make sure that this cgroup and all its
@@ -629,8 +632,10 @@ static int __memcg_list_lru_alloc(struct
 
 		if (!mlru) {
 			mlru = memcg_init_list_lru_one(lru, gfp);
-			if (!mlru)
-				return -ENOMEM;
+			if (!mlru) {
+				ret = -ENOMEM;
+				goto out;
+			}
 		}
 		/* Set before the lists are published, and never changed after. */
 		mlru->memcg = pos;
@@ -646,10 +651,12 @@ static int __memcg_list_lru_alloc(struct
 		} while (xas_nomem(&xas, gfp));
 	} while (pos != memcg && !css_is_dying(&pos->css) && !xas_error(&xas));
 
+	ret = xas_error(&xas);
 	if (unlikely(mlru))
 		kfree(mlru);
-
-	return xas_error(&xas);
+out:
+	set_active_memcg(old_memcg);
+	return ret;
 }
 
 int memcg_list_lru_alloc(struct mem_cgroup *memcg, struct list_lru *lru,
--- a/mm/memory.c~mm-list_lru-charge-per-memcg-lists-and-xarray-nodes
+++ a/mm/memory.c
@@ -5496,7 +5496,7 @@ static struct folio *alloc_anon_folio(st
 			folio_put(folio);
 			goto next;
 		}
-		if (order > 1 && folio_memcg_alloc_deferred(folio)) {
+		if (order > 1 && folio_memcg_alloc_deferred(folio, gfp)) {
 			folio_put(folio);
 			goto fallback;
 		}
--- a/mm/migrate_device.c~mm-list_lru-charge-per-memcg-lists-and-xarray-nodes
+++ a/mm/migrate_device.c
@@ -843,7 +843,7 @@ static int migrate_vma_insert_huge_pmd_p
 		goto abort;
 	}
 
-	if (folio_memcg_alloc_deferred(folio)) {
+	if (folio_memcg_alloc_deferred(folio, gfp)) {
 		count_vm_event(THP_FAULT_FALLBACK);
 		count_mthp_stat(HPAGE_PMD_ORDER, MTHP_STAT_ANON_FAULT_FALLBACK);
 		ret = -ENOMEM;
--- a/mm/swap_state.c~mm-list_lru-charge-per-memcg-lists-and-xarray-nodes
+++ a/mm/swap_state.c
@@ -494,7 +494,7 @@ static struct folio *__swap_cache_alloc(
 		return ERR_PTR(-ENOMEM);
 	}
 
-	if (order > 1 && folio_memcg_alloc_deferred(folio)) {
+	if (order > 1 && folio_memcg_alloc_deferred(folio, gfp)) {
 		spin_lock(&ci->lock);
 		__swap_cache_do_del_folio(ci, folio, entry, shadow);
 		spin_unlock(&ci->lock);
_

Patches currently in -mm which might be from mason@kernel.org are

mm-swap-fix-large-swap-in-across-swap-file-extents.patch
hugetlbfs-do-not-grow-a-sealed-file-in-mmap.patch
mm-hugetlb-keep-surplus-folios-that-are-reserved.patch
mm-hugetlb-fix-reservation-leak-on-min_size=-mounts.patch
mm-vma-fix-uncharge-after-failed-stack-relocation.patch
mm-mremap-apply-the-mmap-offset-limits-on-expansion.patch
mm-mremap-respect-guard-gaps-on-in-place-expansion.patch
mm-vma-make-brk-mappings-non-executable-under-mdwe.patch
kfence-use-a-nofault-store-to-zero-the-guard-page.patch
mm-filemap-update-the-folio-order-range-atomically.patch
mm-userfaultfd-account-memory-allocated-for-unmap-events.patch
mm-userfaultfd-drop-fork-context-reference-outside-event_wqhlock.patch
mm-madvise-dont-declare-oom-for-madv_willneed-swapin.patch
mm-mprotect-fix-unpaired-notifier-start-at-address-0.patch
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
mm-list_lru-fix-xarray-node-leak-at-destroy.patch
mm-list_lru-charge-per-memcg-lists-and-xarray-nodes.patch

