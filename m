Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308649;
	b=aAjtxO0ChO/q5mTq0kjTpJgvllntN7dUxytezq47bJkRpmvs1PzZzkaJbYOG60UsIJ1x
	 S9Rx4wbFqhgjxS1lEokE+RJ3uCAI9hNJh2b9dsR6c3dKcsgDsvU8V9SqRJdPadKmFmg2h
	 IGxi4djaX9w6WrHdgMbgE+9N0jq6L/6zn8qj92Gm1Axb4a8FKoJp4lyUgccHRv2JtYYFX
	 tr0PmVxiONRMQiuI36UeOCP0UqPqBC41meBGqCrs5Jliq2Sd1qtOa6bmSY637hlxtydO5
	 aBPIAKWdGvdcfHYPrybJrudw5m+TZThlKXJx+Dc+n8QIABot/eXHvdgdCdb8S8PDyQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308649;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=+9z4iuZjJFkqZehrSaYt9C/cNhpWG++CmmOQy2zTGfU=;
	b=3oBr3BunH8Vbw/zrCwlUYZx8FIi9qX7iPx/uVSmu7tAA4XKuvLz0pbODyA6OuSOZFdHp
	 KTsxjH53ekM6xOcwXYMWKPgpPI49wFtyCvj132LKAh4jp5rjaF3a13CxchBd9HJYJnRjd
	 k/NTL4RsPyMhhxGPU2UjtHObTBMW6JEOqmFz7IyG8+BgQIAKXqIlEO4vPJHA8Sh1+l2B5
	 lhAZMOIpdrHjYuBQBn7BEjUFl2dpSaGmyRi4f0YsZ4Vn0aSbak+wMHRopZHtKXBvN4SXU
	 ERgrdqD/AS9xCP0d/jqpeOvy7eec7/vqMqvElzFLtz2h/Bj1QzRpGyAEDS8Xu8NiUPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=e8TzLjgM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CFE606A31D;
	Tue, 15 Dec 2026 04:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=e8TzLjgM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 812071F00936;
	Tue, 15 Dec 2026 04:24:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797308648;
	bh=+9z4iuZjJFkqZehrSaYt9C/cNhpWG++CmmOQy2zTGfU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=e8TzLjgMc1TcW3Jy/pZv6UVUZoq5qmrNPitvv6yqLEz6D5NzEflM7c8KiANBYc1VC
	 qY6vq0lf5+nzyBZ8L4cNUG6BsXpk6WYvMaOnkxPMrfN02GIdwqlZlsYmazcL/HKlHU
	 r420Cgze1sfYf6IXSW4RyT/zTNMcsFUvKEqArMWk=
Date: Mon, 14 Dec 2026 20:24:08 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,nphamcs@gmail.com,
	mason@kernel.org,hannes@cmpxchg.org,david@kernel.org,alexghiti@meta.com,
	alex@ghiti.fr,yosry@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209194716.661271-1-yosry@kernel.org>
References: <20261209194716.661271-1-yosry@kernel.org>
Subject: + mm-zswap-avoid-oom-kills-during-zswap-writeback.patch added to mm-unstable branch
Message-Id: <20261215042408.812071F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: zswap: avoid OOM kills during zswap writeback
has been added to the -mm mm-unstable branch.  Its filename is
     mm-zswap-avoid-oom-kills-during-zswap-writeback.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-zswap-avoid-oom-kills-during-zswap-writeback.patch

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
From: Yosry Ahmed <yosry@kernel.org>
Subject: mm: zswap: avoid OOM kills during zswap writeback
Date: Wed, 09 Dec 2026 19:47:16 +0000

Zswap writeback allocates a folio in the swap cache, decompresses the
previously stored page into it, and then writes it out to the backing swap
device.  The allocated folio is charged to the memory cgroup that the page
was originally swapped out from.

As the folio allocation uses GFP_KERNEL, the allocation can trigger the
OOM killer if reclaim fails.  This could lead to an idle cgroup getting an
OOM kill somewhat randomly due to a task in a different cgroup invoking
zswap writeback.  This is possible in the limit-based writeback worker as
well as non-reclaim shrinker paths like drop_caches, which unlike normal
reclaim do not run with PF_MEMALLOC and therefore do not force the cgroup
charge.

Use __GFP_NORETRY | __GFP_NOWARN when allocating a folio in the writeback
path, similar to readahead_gfp_mask(), to avoid invoking the OOM killer. 
To avoid the LRU walk hammering on memory cgroups that hit their limits,
return LRU_STOP from shrink_memcg_cb() to stop the walk on -ENOMEM.

zswap_writeback_entry() currently mistakenly returns -ENOMEM if a zswap
entry was already invalidated, which would unnecessarily halt the LRU
walk.  Return -ENOENT instead.

Link: https://patch.msgid.link/20261209194716.661271-1-yosry@kernel.org
Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instantiation")
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Suggested-by: Nhat Pham <nphamcs@gmail.com>
Reviewed-by: Alexandre Ghiti <alex@ghiti.fr>
Acked-by: Nhat Pham <nphamcs@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Alexandre Ghiti <alexghiti@meta.com>
Cc: <stable@vger.kernel.org>

 mm/zswap.c |   23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

--- a/mm/zswap.c~mm-zswap-avoid-oom-kills-during-zswap-writeback
+++ a/mm/zswap.c
@@ -1091,8 +1091,14 @@ static int zswap_writeback_entry(struct
 		return -ENOENT;
 
 	mpol = get_task_policy(current);
-	folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(0), NULL, mpol,
-					 NO_INTERLEAVE_INDEX);
+
+	/*
+	 * Avoid OOM kills, reclaim will fall back to other memcgs or using disk
+	 * swap if possible. Otherwise, an idle cgroup at its limit can be
+	 * randomly OOM killed from writeback.
+	 */
+	folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL | __GFP_NORETRY | __GFP_NOWARN,
+					 BIT(0), NULL, mpol, NO_INTERLEAVE_INDEX);
 	put_swap_device(si);
 
 	/*
@@ -1118,7 +1124,7 @@ static int zswap_writeback_entry(struct
 	 */
 	tree = swap_zswap_tree(swpentry);
 	if (entry != xa_load(tree, offset)) {
-		ret = -ENOMEM;
+		ret = -ENOENT;
 		goto err;
 	}
 
@@ -1230,9 +1236,9 @@ static enum lru_status shrink_memcg_cb(s
 	 *
 	 *    Temporary failures, where the same entry should be tried
 	 *    again immediately, almost never happen for this shrinker.
-	 *    We don't do any trylocking; -ENOMEM comes closest,
-	 *    but that's extremely rare and doesn't happen spuriously
-	 *    either. Don't bother distinguishing this case.
+	 *    We don't do any trylocking; -ENOMEM comes closest (e.g. when a
+	 *    memcg is at its limit), in which case retrying immediately is
+	 *    unlikely to help and the walk is stopped.
 	 */
 	list_move_tail(item, &l->list);
 
@@ -1259,10 +1265,15 @@ static enum lru_status shrink_memcg_cb(s
 		 * Encountering a page already in swap cache is a sign that we are shrinking
 		 * into the warmer region. We should terminate shrinking (if we're in the dynamic
 		 * shrinker context).
+		 *
+		 * Also stop hammering if the allocation is failing (e.g. hit
+		 * memcg limit).
 		 */
 		if (writeback_result == -EEXIST && ctl->encountered_page_in_swapcache) {
 			ret = LRU_STOP;
 			*ctl->encountered_page_in_swapcache = true;
+		} else if (writeback_result == -ENOMEM) {
+			ret = LRU_STOP;
 		}
 	} else {
 		zswap_written_back_pages++;
_

Patches currently in -mm which might be from yosry@kernel.org are

mm-zswap-rename-mem_cgroup_zswap_writeback_enabled.patch
mm-zswap-add-folio_memcg_zswap_writeback_enabled.patch
mm-zswap-avoid-oom-kills-during-zswap-writeback.patch

