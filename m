Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444868;
	b=DmPxgkWpT1cY+RGrjRQuc7ad1EFnHqRv3Ti5zCp2mHbIBS5wI1m0hLcraN9cI51vQJ7h
	 2CmcCGnbWdWU0GTf9NhuSuIHJTaWqW0paDtiPG7SQe8K/8HDRcI+h9t4Q4D+KXJucIyO7
	 a+bH1axbz5SBvOTynAIQ99KX13NR6+mbfOlb1h1ACvhcZnt0Hi8fYKzkpWVWDaD3JLpZT
	 kXputkSHriIVYFALPVsaog65ybA79yPd+Ml49Q3j19MC9I/rfluVlaQ1Jb/lVV6yexxtT
	 ivGcbqHesJcfAfTl4ZH7dcVd5pCyQ7p3/XnmnQ5gPwHedHwPi3Y3djhao5S51gRZi8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444868;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=IBpnXjJOrrbC+habSyQYB5oCYn4SNC9btndUZNxwPMw=;
	b=v2OEQ0MaPCkQy7Nel5FNoZmiJqkwKhSfFdRdH9limQMc7L/6KT76upISJInfad2D9hlm
	 JbO/QHzzZqobb+44ezWRAqrzFCxxqH27kPRDDoYD+sjAwEkge/Hw+nYiwvdNkE3mKiAbe
	 OEDDOodB/LvishDgeNJjsK1wsPOl7WmTizrjcSuQdPdwJTiwyyZiRsQeCb3J93wmmn54f
	 L9LNG/fJh58IdNJGMrAvX1kg6eoNN37DGXVQWk+1wPyqUYR4NMzZG4kcmtmsRuGuJVl/U
	 7UeiEKqT3G/YO/3T1Nw3S9XQDqhUhTPoxqgLx/eJKJ+9DzFYf4SDc2wFEiL2x8zTKiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qOox4kQq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4588C606A339;
	Wed, 16 Dec 2026 18:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qOox4kQq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEF4D1F00936;
	Wed, 16 Dec 2026 18:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797444868;
	bh=IBpnXjJOrrbC+habSyQYB5oCYn4SNC9btndUZNxwPMw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=qOox4kQqZgTsB4QRfTK5KpaJERJrXeJQoYs9y7XsZsSlzpzPBwCJrOFYrPM2UV1JQ
	 gO05EW63WFZsNN2Zwiol0VfVKitf1vJsXS/zIEEcPe+9THUgxSXmh6yOAoVgGoN4ma
	 HfwOyxdv5sXD9/oCir0hF7VBN0RNdaXhAX8CWd6k=
Date: Wed, 16 Dec 2026 10:14:27 -0800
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
Subject: [to-be-updated] mm-mlock-cap-mlock_count-at-1-for-batched-mlocks.patch removed from -mm tree
Message-Id: <20261216181427.DEF4D1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mlock: cap mlock_count at 1 for batched mlocks
has been removed from the -mm tree.  Its filename was
     mm-mlock-cap-mlock_count-at-1-for-batched-mlocks.patch

This patch was dropped because an updated version will be issued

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

mm-madvise-dont-hold-zapped-pages-over-a-uffd-wait.patch
mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch

