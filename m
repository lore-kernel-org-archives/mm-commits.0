Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782990;
	b=UZhGl/3T/C+Mwk2aKmcw2T36kFv6dFC96b9wI/gix2G/Xwu0ih5jXdukjVh9H7ChwrZL
	 UEriqYaEHoDNlhTEWWaQBI7F+L0zrc3L6O7z2H/cn5NtTMf44w4BD4aFEjfyN9L3f04gk
	 Ac46DzgkAB+XrIl6W/YxH4V6BqJ+0q3k1NO1iZ8uHwo0oQ7dNnRlrHWeJRK4nCIZSm3FF
	 XzsjOUeVHkeZZYmKrMt0NowfGn/TSTyosBplxVHhkgEO1yxJKXzeTha8RESu8zW5+XOHS
	 hdOnl/LlOZQ9JjpkqCg2fDzDzxyVg74ffHi8x6628AOzOP7pjKz6Sr37KVqotKvlhTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782990;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=KxCoY/gULv2DhSXuA7M3REhQ0kibruaRaOQ71z97874=;
	b=sgqyC2FTY7xN6Qkcp7tJMgDZ5JN1JvY+Znkmd/2wOtoaINDOxy9YVwf1G85bAHfDk/Uq
	 xZY/5Mou95rV1CEa+TUFCzmOE4NhJgdvp0AEJQVC9qnVcIg6Bu21aZxPrer47lDQNMdOK
	 0ni3ZmOaf7m3w1v2UE+zeCk9V39ruXASo03MT7xtYaFyUYH9w6HkXt5qRkIRK6eea4Kc2
	 dP647a0JcJMbkqbEmiRjo/zkgSDOPXidyvghoreRW4vspvXBgt/DeEGIUlbKmwLoWyxT0
	 pwBmlY9RvPAjAxLoIuvCY7n+cQCyVn6kiXjsYJ0J7yOgP6GGbjXVs4IoUJjsqNmAjwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="iogdY0B/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4302A606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 02:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iogdY0B/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F6A01F00936;
	Wed,  9 Dec 2026 02:23:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796782989;
	bh=KxCoY/gULv2DhSXuA7M3REhQ0kibruaRaOQ71z97874=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=iogdY0B/iaCK9g4Zfq9J2HER3dekuS1r8wZ79SqDK07SkG5C2yCPcfxCcduSE4V0M
	 OPaF2eaVT/x/Prr1nosdvu9iuqG2c1YpMdg5oiocBgaOsQwsnTiWdTaUIJSmYem6E7
	 1COZe3E/7/oL5wfBG/Brl4dudv6gN/BnxlD3zVH4=
Date: Tue, 08 Dec 2026 18:23:09 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,david@kernel.org,
	mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129-fixes-execmem-cache-free-v1-1-66a4c9c99272@kernel.org>
References: <20261129-fixes-execmem-cache-free-v1-1-66a4c9c99272@kernel.org>
Subject: + mm-execmem-make-sure-freed-memory-is-removed-from-busy_areas.patch added to mm-unstable branch
Message-Id: <20261209022309.8F6A01F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/execmem: make sure freed memory is removed from busy_areas
has been added to the -mm mm-unstable branch.  Its filename is
     mm-execmem-make-sure-freed-memory-is-removed-from-busy_areas.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-execmem-make-sure-freed-memory-is-removed-from-busy_areas.patch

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
From: Chris Mason <mason@kernel.org>
Subject: mm/execmem: make sure freed memory is removed from busy_areas
Date: Sun, 29 Nov 2026 17:16:40 +0200

When memory is freed to the ROX cache, __execmem_cache_free() adds it to
free_areas and then removes it from busy_areas by storing NULL over its
entry.

Even though this replaces a single existing entry, the maple tree may need
to allocate new nodes, e.g.  when the entry is the last one in its leaf. 
If that allocation fails, the error is ignored and the memory ends up in
both trees.

When the entire chunk is free, execmem_cache_clean() vfree()s it, but the
stale entry remains in busy_areas.  If an allocation outside the cache
later gets an address in that range, execmem_free() mistakes it for cache
memory.  Usually this leaks the allocation and causes endless CPA warnings
because the delayed work keeps trying to free it.

It is worse if new text was allocated at the start of the stale range. 
What is left of the stale entry still points there, so the new text
becomes non-executable.

For example:

	p0 = execmem_alloc(EXECMEM_BPF, SZ_4M);

	/*
	 * p0 is in both free_areas and busy_areas,
	 * execmem_cache_clean() frees the chunk
	 */
	execmem_free(p0);

	/* new 2M chunk at the same address, p1 == p0 */
	p1 = execmem_alloc(EXECMEM_MODULE_TEXT, SZ_64K);

	/* plain vmalloc() between p0 + 2M and p0 + 4M */
	p2 = execmem_alloc(EXECMEM_MODULE_DATA, SZ_64K);

	/*
	 * finds the stale entry at [p0 + 64K, p0 + 4M) that still points
	 * to p0, makes p1 non-executable and leaks p2
	 */
	execmem_free(p2);

The allocation can only fail when the system is nearly out of memory, so
this is unlikely to happen in practice.

Preallocate the maple tree nodes before adding the memory to free_areas. 
If this fails, let the delayed work free the memory later, just like for
any other error.

[rppt@kernel.org: rewrote the changelog and the comment, used goto for error handling]
Link: https://patch.msgid.link/20261129-fixes-execmem-cache-free-v1-1-66a4c9c99272@kernel.org
Fixes: 2e45474ab14f ("execmem: add support for cache of large ROX pages")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 mm/execmem.c |   18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

--- a/mm/execmem.c~mm-execmem-make-sure-freed-memory-is-removed-from-busy_areas
+++ a/mm/execmem.c
@@ -343,6 +343,11 @@ static inline void *pending_free_clear(v
 
 static int __execmem_cache_free(struct ma_state *mas, void *ptr, gfp_t gfp_mask)
 {
+	/*
+	 * Use a separate maple state because mas_preallocate() may modify it
+	 * and the callers need mas intact if freeing fails.
+	 */
+	MA_STATE(mas_busy, mas->tree, mas->index, mas->last);
 	size_t size = mas_range_len(mas);
 	int err;
 
@@ -353,12 +358,21 @@ static int __execmem_cache_free(struct m
 	execmem_fill_trapping_insns(ptr, size);
 	execmem_restore_rox(ptr, size);
 
-	err = execmem_cache_add_locked(ptr, size, gfp_mask);
+	err = mas_preallocate(&mas_busy, NULL, gfp_mask);
 	if (err)
 		return err;
 
-	mas_store_gfp(mas, NULL, gfp_mask);
+	err = execmem_cache_add_locked(ptr, size, gfp_mask);
+	if (err)
+		goto err_destroy_mas_busy;
+
+	mas_store_prealloc(&mas_busy, NULL);
+	mas_pause(mas);
 	return 0;
+
+err_destroy_mas_busy:
+	mas_destroy(&mas_busy);
+	return err;
 }
 
 static void execmem_cache_free_slow(struct work_struct *work);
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
mm-list_lru-fix-xarray-node-leak-at-destroy.patch
mm-list_lru-charge-per-memcg-lists-and-xarray-nodes.patch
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

