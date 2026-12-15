Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363778;
	b=BL1zT5XvypKh/tbPqTBmSt6qtZmNZB3Kan8/1D8XJR40YCjmfTgmNDs10p7dPetYe6HF
	 BoEwRI/+1m4G2eWPrjrflN3szUeHeOY943RwdIt4rWTaW2H+axbsCZYo06dymtpXkDyb7
	 t4ff+b05qzCHcq/8isCwIRvztqJGSCiljJC8kOUSZDhoJScXG6xjDGo9EtbvYQ1P8aYFu
	 sfemtMiJeasU97Rpas6WtAwcB15SrCQps0qRoLbrqflOLrYuYwS5tlK3WF1AFCafdDAPx
	 zjHjsc3zX4x5A/wQcRHSwidhZ0BAZiR/nHBwREPLAr18YlDr5pvX+inY55XFRHLPDZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363778;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=aW2hQYiXqiT1PNELDvGjySsqfawHVvvMidn90e+XwYY=;
	b=jasM8CQmxXzrqJTtgqhlIMwS2PWksJWL+TiWp304brqoEiHsZNfKHS5wb5nVQ6IFz294
	 IQOaaYfNHQ2GRP2u0oq+SfMgu5nSMMzKNxsra5r9mGqL5a1ky8LDO0OLsIsd9V489HLZI
	 hzQi4jdhIBZs0i5iBvXhy4a835VWZaje3hgfmFiNW4B+95xpcLN4iDKPxo5/HBYxknq2m
	 42KSOnzfeLYEFHwxqcYyoHe6fcMu9KtpY5SkwWArZKnXgbuDxINfYdiT+Rq56zcV2bLvY
	 ofVB78xzNLGw4TRZ9kW6bHyVuj9og9TdJFAUq7DOjfFNc+WFP5LkjlMVSvCiSKxaLBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fUNDrUHw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C237606A31D;
	Tue, 15 Dec 2026 19:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fUNDrUHw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FD951F01564;
	Tue, 15 Dec 2026 19:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797363778;
	bh=aW2hQYiXqiT1PNELDvGjySsqfawHVvvMidn90e+XwYY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=fUNDrUHw0c0ZGCcgJh6ka9/Icae9Qt8gLGmcfQfHFJPiAQb1WD7RqoQi0Joub+FLa
	 luQW8qW7aGLYMgZlK7sEOytfvjFuKv3F0pvn18Mgfw4mzYCllQLGauNqtqMH/HgXVY
	 nt6RRygGAYRl6hv2VKIzz/JTsWkvLN+5HKxjuSmM=
Date: Tue, 15 Dec 2026 11:42:57 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,vbabka@kernel.org,
	surenb@google.com,stable@vger.kernel.org,skhan@linuxfoundation.org,
	sj@kernel.org,shakeel.butt@linux.dev,rppt@kernel.org,rdunlap@infradead.org,
	pfalcato@suse.de,mhocko@suse.com,mason@kernel.org,liam@infradead.org,
	josef@toxicpanda.com,jglisse@redhat.com,jannh@google.com,hughd@google.com,
	felix.kuehling@amd.com,david@kernel.org,corbet@lwn.net,apopple@nvidia.com,
	alex.sierra@amd.com,ljs@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261215-some-more-ai-fixes-v1-1-e6449ef993cc@kernel.org>
References: <20261215-some-more-ai-fixes-v1-1-e6449ef993cc@kernel.org>
Subject: + mm-mlock-cap-mlock_count-at-1-for-batched-mlocks.patch added to mm-unstable branch
Message-Id: <20261215194258.2FD951F01564@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/mlock: cap mlock_count at 1 for batched mlocks
has been added to the -mm mm-unstable branch.  Its filename is
     mm-mlock-cap-mlock_count-at-1-for-batched-mlocks.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-mlock-cap-mlock_count-at-1-for-batched-mlocks.patch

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
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: mm/mlock: cap mlock_count at 1 for batched mlocks
Date: Tue, 15 Dec 2026 15:47:35 +0000

Patch series "mm: yet further AI fixes".

The usual deal - some more fixes found by our algorithmic overlords,
filtered and beat into shape for your viewing pleasure.

I filtered 11 patches down to 4 (!), and we're left with:

* mlock (~medium priority) - per-CPU mlock batching could race in such
  a way that folios are left mlock()'d even after being munlock()'d.

* mlock (low priority) - don't mlock ZONE_DEVICE folios, which nothing
  ever munlocks, leaving the Mlocked count too high.

* madvise (low priority) - don't hold zapped pages while waiting for
  uffd.

* madvise (low priority) - stop MADV_GUARD_INSTALL on a fatal signal.

None really need to be prioritised for 7.4, can send all for the 7.5 merge
window.


This patch (of 4):

mlock_folio() and munlock_folio() batch per-CPU, and nothing orders the
batches of two CPUs, so a batched mlock can run after the munlock which
pairs with it:

    CPU 0                          CPU 1
    =====                          =====
    fault in a locked VMA
      mlock_folio()                /* queued */
                                   zap the pte
                                     munlock_folio()
                                   mlock_folio_batch()
                                     __munlock_folio()
                                       clear PG_mlocked
                                   fault again
                                     mlock_folio()
                                   mlock_folio_batch()
                                     __mlock_folio()
                                       mlock_count = 1
    mlock_folio_batch()
      __mlock_folio()
        mlock_count++              /* 2, for one mapping */

The last munlock then leaves the folio mlocked and unevictable until it
is freed.

Don't let a batched mlock add to a non-zero mlock_count. So that further
mappings are still counted, mlock an already unevictable folio directly
rather than batching it, as well as any folio whose batch would be
drained immediately anyway.

Link: https://lore.kernel.org/20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org
Link: https://patch.msgid.link/20261215-some-more-ai-fixes-v1-1-e6449ef993cc@kernel.org
Fixes: 2fbb0c10d1e8 ("mm/munlock: mlock_page() munlock_page() batch by pagevec")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Jann Horn <jannh@google.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Hugh Dickins <hughd@google.com>
Cc: Jérôme Glisse <jglisse@redhat.com>
Cc: Felix Kuehling <felix.kuehling@amd.com>
Cc: Alex Sierra <alex.sierra@amd.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: SJ Park <sj@kernel.org>
Cc: Josef Bacik <josef@toxicpanda.com>
Cc: <stable@vger.kernel.org>

 Documentation/mm/unevictable-lru.rst |    5 +-
 mm/mlock.c                           |   53 +++++++++++++++++--------
 2 files changed, 41 insertions(+), 17 deletions(-)

--- a/Documentation/mm/unevictable-lru.rst~mm-mlock-cap-mlock_count-at-1-for-batched-mlocks
+++ a/Documentation/mm/unevictable-lru.rst
@@ -321,8 +321,9 @@ mlock_folio() sets PG_mlocked immediatel
 mlock folio batch, to batch up the rest of the work to be done under lru_lock by
 __mlock_folio().  __mlock_folio() sets PG_unevictable, initializes mlock_count
 and moves the page to unevictable state ("the unevictable LRU", but with
-mlock_count in place of LRU threading).  Or if the page was already PG_lru
-and PG_unevictable and PG_mlocked, it simply increments the mlock_count.
+mlock_count in place of LRU threading).  If the page was already PG_unevictable,
+mlock_folio() skips the batch and increments mlock_count directly; a batched
+mlock which finds it so only raises an mlock_count of 0 to 1.
 
 But in practice that may not work ideally: the page may not yet be on an LRU, or
 it may have been temporarily isolated from LRU.  In such cases the mlock_count
--- a/mm/mlock.c~mm-mlock-cap-mlock_count-at-1-for-batched-mlocks
+++ a/mm/mlock.c
@@ -58,7 +58,8 @@ EXPORT_SYMBOL(can_do_mlock);
  * indicate the unevictable state.
  */
 
-static struct lruvec *__mlock_folio(struct folio *folio, struct lruvec *lruvec)
+static struct lruvec *__mlock_folio(struct folio *folio, struct lruvec *lruvec,
+				    bool batched)
 {
 	/* There is nothing more we can do while it's off LRU */
 	if (!folio_test_clear_lru(folio))
@@ -83,18 +84,26 @@ static struct lruvec *__mlock_folio(stru
 		goto out;
 	}
 
-	if (folio_test_unevictable(folio)) {
-		if (folio_test_mlocked(folio))
+	if (!folio_test_unevictable(folio)) {
+		lruvec_del_folio(lruvec, folio);
+		folio_clear_active(folio);
+		folio_set_unevictable(folio);
+		folio->mlock_count = !!folio_test_mlocked(folio);
+		lruvec_add_folio(lruvec, folio);
+		__count_vm_events(UNEVICTABLE_PGCULLED, folio_nr_pages(folio));
+	} else if (folio_test_mlocked(folio)) {
+		/*
+		 * It is always safe to raise an mlock_count of 0 to 1.
+		 *
+		 * Otherwise a batched mlock may run after its own munlock, so
+		 * undercount rather than double-count.
+		 */
+		if (!folio->mlock_count)
+			folio->mlock_count = 1;
+		else if (!batched)
 			folio->mlock_count++;
-		goto out;
 	}
 
-	lruvec_del_folio(lruvec, folio);
-	folio_clear_active(folio);
-	folio_set_unevictable(folio);
-	folio->mlock_count = !!folio_test_mlocked(folio);
-	lruvec_add_folio(lruvec, folio);
-	__count_vm_events(UNEVICTABLE_PGCULLED, folio_nr_pages(folio));
 out:
 	folio_set_lru(folio);
 	return lruvec;
@@ -197,7 +206,7 @@ static void mlock_folio_batch(struct fol
 		fbatch->folios[i] = folio;
 
 		if (mlock & LRU_FOLIO)
-			lruvec = __mlock_folio(folio, lruvec);
+			lruvec = __mlock_folio(folio, lruvec, true);
 		else if (mlock & NEW_FOLIO)
 			lruvec = __mlock_new_folio(folio, lruvec);
 		else
@@ -235,6 +244,14 @@ bool need_mlock_drain(int cpu)
 	return folio_batch_count(&per_cpu(mlock_fbatch.fbatch, cpu));
 }
 
+/* Can this mlock wait in the per-CPU batch? */
+static bool mlock_may_batch(struct folio *folio)
+{
+	/* If unevictable, mlock_count is maintained so update it directly. */
+	return !folio_test_unevictable(folio) &&
+	       folio_may_be_lru_cached(folio) && !lru_cache_disabled();
+}
+
 /**
  * mlock_folio - mlock a folio already on (or temporarily off) LRU
  * @folio: folio to be mlocked.
@@ -253,10 +270,16 @@ void mlock_folio(struct folio *folio)
 		__count_vm_events(UNEVICTABLE_PGMLOCKED, nr_pages);
 	}
 
-	folio_get(folio);
-	if (!folio_batch_add(fbatch, mlock_lru(folio)) ||
-	    !folio_may_be_lru_cached(folio) || lru_cache_disabled())
-		mlock_folio_batch(fbatch);
+	if (mlock_may_batch(folio)) {
+		folio_get(folio);
+		if (!folio_batch_add(fbatch, mlock_lru(folio)))
+			mlock_folio_batch(fbatch);
+	} else {
+		struct lruvec *lruvec = __mlock_folio(folio, NULL, false);
+
+		if (lruvec)
+			lruvec_unlock_irq(lruvec);
+	}
 	local_unlock(&mlock_fbatch.lock);
 }
 
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-vma-fix-mk_vma_flags-failing-to-constant-fold.patch
mm-vma-ensure-constant-folding-of-vma-flag-operations.patch
mm-mmap-free-gathered-pages-before-mmf_oom_skip.patch
percpu-fix-contig-hints-that-are-too-low.patch
percpu-search-the-whole-reserved-chunk.patch
mm-filemap-convert-fault-and-readahead-logic-to-use-vma_flags_t.patch
mm-madvise-convert-madvise_vma_behavior-to-use-vma_flags_t.patch
mm-convert-miscellaneous-vma-flag-tests-to-use-vma_flags_t.patch
fs-proc-task_mmu-convert-vma-flag-tests-to-use-vma_flags_t.patch
fs-coredump-convert-vma_dump_size-to-use-vma_flags_t.patch
uprobes-convert-vma-flag-tests-to-use-vma_flags_t.patch
perf-convert-vma-flag-tests-to-use-vma_flags_t.patch
apparmor-convert-vma-flag-tests-to-use-vma_flags_t.patch
ima-convert-vma-flag-tests-to-use-vma_flags_t.patch
ipe-convert-vma-flag-tests-to-use-vma_flags_t.patch
maintainers-remove-inactive-per-cpu-maintainers.patch
maintainers-remove-inactive-memory-failure-reviewer.patch
maintainers-remove-inactive-gup-reviewers.patch
maintainers-remove-inactive-migration-reviewers.patch
maintainers-remove-inactive-mglru-reviewers.patch
maintainers-remove-inactive-swap-reviewer.patch
maintainers-remove-inactive-ksm-reviewer.patch
maintainers-remove-inactive-slab-reviewers.patch
maintainers-remove-inactive-zswap-reviewer.patch
maintainers-remove-inactive-kho-reviewer.patch
maintainers-remove-inactive-thp-reviewers.patch
maintainers-remove-inactive-vma-reviewers.patch
maintainers-remove-inactive-rmap-reviewer.patch
mm-mlock-cap-mlock_count-at-1-for-batched-mlocks.patch
mm-madvise-dont-hold-zapped-pages-over-a-uffd-wait.patch
mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch

