Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065553;
	b=bvL2x5QIlApzEpxrK3mMD0olbxtDtJpxC/xmd5m5ZgDHNj31QYW6s2eNy4SGmLelPSD8
	 00vpZ3WgnjQ1BKcbaZbqKysFY8FXT45QujcZxFlfLKjHFpMu88EvM+Pu2KLTee8mr8RkG
	 osfghcFJYIpo4NE2b9aUQ6OOCH8t/Li4MqA0hG4Y8ib3TVZv5Wmu+8IiI5c1+QEM1L69R
	 EUPCsoLdpRuiEPOThGWSsOBVOQgM8BluwI7jOrA1Srz1YS92m9jYVfZiI5Tz3SJmpRQlu
	 wGN6nInN2dL7p3QJ6xNoRIefpl2izruGYLIZGhKtV8Lsk3TfWJYtY91MiPQSomrjFlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065553;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=xaryKhF6dc4oT3EHqaOOzUtLSpMhn5LDUubMISuhkoY=;
	b=UwZURtpbwyDuv/4j2s3mmSU7riFFUMsWFpTRA6x/5DcIkZMoTHA6EqdbLqFh4UddzgWe
	 QT+y7fJ4MTfeeiydA7r1xFrVS5X9SHP+k+xYpw88nkxGqMQCoFbHWnofIJVjK7NjUL089
	 2M6WqPdI29uTssJePsJ/BSkmzBp2QvwU3NXBSPhdf6deeRoB7i/BBwygxXhdfcdjQoAh1
	 JpEUX9UJhWcRO+6mxQUUUVHbLMAaEmEojD2TDOxLVP9+YqY8rs7AH0D5epUc7RAs+FGif
	 aerai+nGswruXTLI+yEapWyn5HM5Lofx76bImne5AgIJ4LzziWmka4VuilPmOFL6rmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sjY1kwPl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8CB606A31A
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sjY1kwPl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 147F41F00936;
	Sat, 12 Dec 2026 08:52:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065553;
	bh=xaryKhF6dc4oT3EHqaOOzUtLSpMhn5LDUubMISuhkoY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=sjY1kwPlyg3NApw8Septw3yk48Jh8ufIOlae89YGfeOejdFoMQil3mCZjKw139v16
	 8RdZyVwDEOOrZJMdA0hiPYi+PU1X/DSS8G+R3Qd/eveBAYSQRMvZlUtkMfErdNGs3y
	 iO7S4jm6llItAW1Bd+Z+687Gn/Y299qGbQGlbpKg=
Date: Sat, 12 Dec 2026 00:52:32 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,usama.anjum@arm.com,
	surenb@google.com,skhan@linuxfoundation.org,sfr@canb.auug.org.au,
	rppt@kernel.org,rientjes@google.com,riel@redhat.com,rdunlap@infradead.org,
	pfalcato@suse.de,mirq-linux@rere.qmqm.pl,mhocko@suse.com,ljs@kernel.org,
	liam@infradead.org,jannh@google.com,jaharkes@cs.cmu.edu,hughd@google.com,
	hannes@cmpxchg.org,david@readahead.eu,david@kernel.org,corbet@lwn.net,
	avagin@gmail.com,arnd@arndb.de,alexs@kernel.org,mason@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261127-mlock-madvise-mprotect-ai-fixes-v1-2-e46b2b1eb435@kernel.org>
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-2-e46b2b1eb435@kernel.org>
Subject: [merged mm-stable] mm-madvise-dont-declare-oom-for-madv_willneed-swapin.patch removed from -mm tree
Message-Id: <20261212085233.147F41F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/madvise: don't declare OOM for MADV_WILLNEED swapin
has been removed from the -mm tree.  Its filename was
     mm-madvise-dont-declare-oom-for-madv_willneed-swapin.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/madvise: don't declare OOM for MADV_WILLNEED swapin
Date: Fri, 27 Nov 2026 19:45:41 +0000

MADV_WILLNEED on memory in swap can OOM kill a task when the memcg that
the swap entries are charged to is at its limit.

The hint is only a prefetch, so it has to give up on a page when memory
is short. But swapin_walk_pmd_entry() and shmem_swapin_range() call
read_swap_cache_async() with GFP_HIGHUSER_MOVABLE and with the gfp mask
of the mapping, so the allocation and the memcg charge can both go as
far as the OOM killer.

The charge goes to the memcg of the swap entry, which need not be the
caller's.

The fix used here is to allocate with the gfp mask of readahead, and to
flush the block plug when a page fails. madvise_do_behavior() plugs the
whole walk, so the swap writes of reclaim can sit in that plug. Their
folios stay under writeback, and with no retries the rest of the range
can fail as well.

The hint can now skip pages when memory is short, whether in a memcg at
its limit or on the system as a whole, since neither the allocation nor
the memcg charge is retried any longer.

This applies in particular where reclaim has to write to swap to make
room. Skipped pages stay in swap until a fault reads them.

[ljs@kernel.org: commit message tweak]
Link: https://patch.msgid.link/20261127-mlock-madvise-mprotect-ai-fixes-v1-2-e46b2b1eb435@kernel.org
Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instantiation")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Pedro Falcato <pfalcato@suse.de> 
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Jan Harkes <jaharkes@cs.cmu.edu>
Cc: David Rheinsberg <david@readahead.eu>
Cc: Hugh Dickins <hughd@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Jann Horn <jannh@google.com>
Cc: Alex Shi <alexs@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: David Rientjes <rientjes@google.com>
Cc: Rik van Riel <riel@redhat.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Michał Mirosław <mirq-linux@rere.qmqm.pl>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Stephen Rothwell <sfr@canb.auug.org.au>
Cc: Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Andrei Vagin <avagin@gmail.com>

 mm/madvise.c |   19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

--- a/mm/madvise.c~mm-madvise-dont-declare-oom-for-madv_willneed-swapin
+++ a/mm/madvise.c
@@ -196,6 +196,8 @@ static int madvise_update_vma(vm_flags_t
 static int swapin_walk_pmd_entry(pmd_t *pmd, unsigned long start,
 		unsigned long end, struct mm_walk *walk)
 {
+	/* Only a prefetch, as in readahead_gfp_mask() */
+	const gfp_t gfp = GFP_HIGHUSER_MOVABLE | __GFP_NORETRY | __GFP_NOWARN;
 	struct vm_area_struct *vma = walk->private;
 	struct swap_io_ctx ctx = {};
 	pte_t *ptep = NULL;
@@ -221,10 +223,13 @@ static int swapin_walk_pmd_entry(pmd_t *
 		pte_unmap_unlock(ptep, ptl);
 		ptep = NULL;
 
-		folio = read_swap_cache_async(&ctx, entry, GFP_HIGHUSER_MOVABLE,
-					vma, addr);
-		if (folio)
+		folio = read_swap_cache_async(&ctx, entry, gfp, vma, addr);
+		if (folio) {
 			folio_put(folio);
+		} else {
+			/* Reclaim queues its swap writes in our plug */
+			blk_flush_plug(current->plug, false);
+		}
 	}
 
 	if (ptep)
@@ -267,9 +272,13 @@ static void shmem_swapin_range(struct vm
 		rcu_read_unlock();
 
 		folio = read_swap_cache_async(&ctx, entry,
-				mapping_gfp_mask(mapping), vma, addr);
-		if (folio)
+				readahead_gfp_mask(mapping), vma, addr);
+		if (folio) {
 			folio_put(folio);
+		} else {
+			/* Reclaim queues its swap writes in our plug */
+			blk_flush_plug(current->plug, false);
+		}
 
 		rcu_read_lock();
 	}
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

