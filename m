Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065623;
	b=BouZJBp61qz9megQxlonJqyNGH3Zpzx1JjtwblZP0blypFa8gkRKC9LrykR4KXS5+wsy
	 JFuYXHyMYRJYy3jGXKdC9OMj6Ms6qwzeeLZt+/u+U4aNL7nm7ox+lQw37VonZvshcpp6W
	 dqjpKCCamrd0+C/2pjTOw+/QcBaTHPxlY1Z1AHxo++I5xJTGw2GBXuLtERsvabCCr+2PX
	 mslEQOdTU2vqQwV62KHUEvqI6Dx/Ja2c/pmtBH0FHp+Ba3eaaJAZ9VnQVX8PkTDv9HyMI
	 Lg00AlA5x4ktY3BUDDVgJXa4INOiNyJ+MeMvf09hvJjPGPO3RxgayvZhnIpVSNqQMnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065623;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=uYHLaYaNhNV92XOtI2W4uSrx6SL0Bq81qjxvOEmvVyc=;
	b=OcU9NyjCbp0fXE5E6VTy4Hw/zX5eswvO2IHorHo7bCqxTfDYDviKs6lHqqp3iFaz1DmS
	 gPyCeP/SR6OCBGKAJssFx8/eXADqCtSSCJZRI52ohaalp8NXKCXSagWWKNUlEZkJtWzVn
	 kvvHz/WCnEGQvOTmW1Yi5MG1bvdlJwOp2Ocwv2xHSP3As7wcYX0ineOU94b3RTO6qPW3/
	 R19oklToXWvVEKa7JbCJFcoguBxv5sGaxzhySrmDOhzlOarbZl+CxYHSf4srsN+XllzLa
	 XxxE0RrCjXVFWKBCJu7xp0LY868CF98Y56JDNgyvcYV1BpRRS1NKgcL0ZBw3sFYaV9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xmYo9Oec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8082606A327
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xmYo9Oec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52E3B1F00936;
	Sat, 12 Dec 2026 08:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065623;
	bh=uYHLaYaNhNV92XOtI2W4uSrx6SL0Bq81qjxvOEmvVyc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=xmYo9Oec2PgJB3H+lzyfLXUSE3r4BPZsBvJCezvBaVZJAxt07TVxfrsOfFYjpEOgK
	 QlWKUC/B0v0rBgNYStV88QcH2XvDhEOgi+ok9JcUZf/J9Kp1HfjGY6EEgdvczDusP8
	 alYRy8Xdw9EXXSmeYb2SL+Rkv5Ee8NPsWvT4i9Ac=
Date: Sat, 12 Dec 2026 00:53:42 -0800
To: mm-commits@vger.kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,qi.zheng@linux.dev,muchun.song@linux.dev,
	mhocko@kernel.org,kasong@tencent.com,harry@kernel.org,hannes@cmpxchg.org,
	david@kernel.org,david@fromorbit.com,chris@chrisdown.name,mason@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261204173929.2355221-1-hannes@cmpxchg.org>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
Subject: [merged mm-stable] mm-list_lru-fix-xarray-node-leak-at-destroy.patch removed from -mm tree
Message-Id: <20261212085343.52E3B1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: list_lru: fix XArray node leak at destroy
has been removed from the -mm tree.  Its filename was
     mm-list_lru-fix-xarray-node-leak-at-destroy.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm: list_lru: fix XArray node leak at destroy
Date: Fri, 04 Dec 2026 12:39:28 -0500

memcg_destroy_list_lru() tears down lru->xa by erasing its entries,
and relies on the XArray to free each node once its last entry is
gone. That is not how an XArray is torn down. A node can exist
without entries, and nothing frees that one; it also keeps the count
of its parent up, so the parent and everything above it stay
allocated as well. The API has xa_destroy() for this: free the
entries, then call it to free the nodes.

Empty nodes come from a store that gave up partway. xas_create()
builds the path to a new index one level at a time, and links each
node into the tree before it allocates the next. If that allocation
fails, the linked node stays. This is by design: once xas_nomem()
has refilled the cache, the retry descends into the node and
completes the path, and later stores reuse it too. But if the retry
cannot allocate either, the store returns -ENOMEM and the node stays
empty. __memcg_list_lru_alloc() gets there with GFP_NOWAIT when the
page cache allocates a node under memory pressure.

The leak is small, a few nodes per list_lru, and shows at umount.

Fix it by calling xa_destroy() once the entries are freed.

Link: https://patch.msgid.link/20261204173929.2355221-1-hannes@cmpxchg.org
Fixes: bbca91cca9a9 ("mm: list_lru: replace linear array with xarray")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Johannes Weiner <hannes@cmpxchg.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
  Link: https://lore.kernel.org/axXizDYakr9fde5J@chrisdown.name
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Cc: Dave Chinner <david@fromorbit.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Roman Gushchin <roman.gushchin@linux.dev>

 mm/list_lru.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/list_lru.c~mm-list_lru-fix-xarray-node-leak-at-destroy
+++ a/mm/list_lru.c
@@ -513,6 +513,9 @@ static void memcg_destroy_list_lru(struc
 		xas_store(&xas, NULL);
 	}
 	xas_unlock_irq(&xas);
+
+	/* Erasing the entries leaves nodes that never held one; free those too. */
+	xa_destroy(&lru->xa);
 }
 
 static void memcg_reparent_list_lru_one(struct list_lru *lru, int nid,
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

