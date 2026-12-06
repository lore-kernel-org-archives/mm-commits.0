Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590580;
	b=H1K6QrIYR6JAefDKewd8VhdW2CX6zFWZ4J2EyPlFUD6mLs3t4FAtZ7XpIk/DIUp7Qj4F
	 9qNcyGByo6hbzcRALA14bV88JgRW0vVu4TbC9cfYr5OTB/czIryyRphZtPU4C4pDoCY7L
	 DFuJwtUBGhD5WtUjJpWUn0fX2NWwNgRLZubuOeF1k0beb8hMdJI3diu5GbJOarKQbZvR4
	 6AlOANSK/BfrYFhaKNVvJWZlLgBkOCyze96JlvmdDw0QkHDfzuXawWhi0UN82PjkWfiy3
	 N0Td9manL5SJ+YsQcCTzP1c2h5cvHt6D6FwW1/TRgJyhWqCoE8JMrJ25I3ura7TOZXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590580;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=o9d0OufqYUhtMBTsvMycWbFLXeTx2dIGQPP+TrfNGdQ=;
	b=OJcYI9fr/SuS7tt8BAp7xKLNSddP7fE7Hka5XUm3VQlwG9ZOD7wkxgn8cA8dhg/AGYKb
	 q47DKooLGKu5MDtY9bu10RI1Me2llEZtPv2oEH8eZr3NN1IOtwOApkb/5w3D9s8KTphB5
	 LSrQUr402ShVpwRtNqjbpjvj2rgCmj/vbeWxbbhI0Eb8MMCs7/zcME4VpTTnC74qh40Dr
	 Hvds87GPGxzf91cCjOPq7ANUyAaQJJBYIwT1YZ1kVQIVeCcieViSo6L0uADDaGDR9MgQX
	 O+ic21VpOYnPHLsELiiNYiB9bjUV3htZ8c4QzD7WZ7dLm0sZ9luY8WkaugprGQ7ImiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=laXfxu7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB547606A31F
	for <mm-commits@vger.kernel.org>; Sun,  6 Dec 2026 20:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=laXfxu7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E82921F0092B;
	Sun,  6 Dec 2026 20:56:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796590580;
	bh=o9d0OufqYUhtMBTsvMycWbFLXeTx2dIGQPP+TrfNGdQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=laXfxu7HtBjD+uTeqYIFK/b3QcdfogukM2whp5gew3gViucCqaqrdEbnFID3U+QMf
	 vjQUdak6q40JHGyDHj+3MhiuYvk0THkikqj/kOGLhegq1PaFNEHL0AiOuVvFGdgWJz
	 ilmZTOjkf4K9CF2tDMoNne+wo+d+4vk4SNF2TSLs=
Date: Sun, 06 Dec 2026 12:56:19 -0800
To: mm-commits@vger.kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,qi.zheng@linux.dev,muchun.song@linux.dev,
	mhocko@kernel.org,kasong@tencent.com,hannes@cmpxchg.org,david@kernel.org,
	david@fromorbit.com,mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261204173929.2355221-1-hannes@cmpxchg.org>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
Subject: + mm-list_lru-fix-xarray-node-leak-at-destroy.patch added to mm-new branch
Message-Id: <20261206205619.E82921F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: list_lru: fix XArray node leak at destroy
has been added to the -mm mm-new branch.  Its filename is
     mm-list_lru-fix-xarray-node-leak-at-destroy.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-list_lru-fix-xarray-node-leak-at-destroy.patch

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
Cc: Dave Chinner <david@fromorbit.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>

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

