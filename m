Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381671;
	b=Je7HPg3ESTRyIca/Gh11iSSIwFxXOnPRRhJL9wZ1qDBauODwtGdCAyJ5YGadpA1qSWmg
	 nZtcY9Qxnz7g1xzL2qbp9yHqstN2kD/P17VNV1FdartiKs2ZquekmScb6nb+fDq/qNkt2
	 YrAZebpGkUi6HXfeKd0ZdhmJOb+46+w6OfpCJ+K2Qmipi1KIhIiLkJHEr8uvfkqQI57Ed
	 xf4J6O6EHYaDOe0czgJPC+2Skb/nGdW5kmyauB6XgThE3ZFvORbGxIvLHfrvxuE8PHqH5
	 vazPikHkNSSnecvjSgSKL8VtYMz5qT03b/cleeVit9KDKm17IWUrZruYrHJFREd8hZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381671;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=6Ccr5xj36dkpQXMecmLDwvjs88vfWX7QS0u7/8jfT50=;
	b=gtBQJ/2g7qyQkYcj9kDu8W+i4SI23sAjavimrivPMKRWNJ09kkSie8DGyuzpZp7Qn10O
	 xlEyIkhZ3yOI6TPdyMEN0Z3FKlHAIel+3M9wnW3P8mpoyahiVc+owNrJ6ibeJmYTs0f/m
	 5JSUVVRGdxYcezBqx8uSRtYXScE0oYIxdNFqjrgXHhZ4Jmy6Ybzdh1JX8AhCKqDAv6GHF
	 DNDpyd55zwuvmSaXWxoizY+/pHkqUCdYaahfjAlOddvo3j3hursonM9RDtkzxOdbpa7Le
	 pA664pGRRVytZJpvDkPX+Dn+kagKbIz8WwvpovEcMJ1jR3aKhEaIK6Gx2we+HjV8Pmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LRZ1ernY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E16606A31D;
	Wed, 16 Dec 2026 00:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LRZ1ernY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7C871F00936;
	Wed, 16 Dec 2026 00:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381670;
	bh=6Ccr5xj36dkpQXMecmLDwvjs88vfWX7QS0u7/8jfT50=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=LRZ1ernYPVaPANMFoJQuf7l7MPznVoojQ87ZDNRLf0ziRddnMrLcMucLna/yl9V9W
	 UK5b1OVNtjSCmxfERE9MZxTkPE8X2r+mIh4sjytmvgK6AMLrS6XFMNwLkiXv/cSP5z
	 1jOEQME9MAxUkUcFLZShJ0SaJV9tjqnFRvuwQ7CY=
Date: Tue, 15 Dec 2026 16:41:10 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,nphamcs@gmail.com,
	mason@kernel.org,hannes@cmpxchg.org,david@kernel.org,alexghiti@meta.com,
	alex@ghiti.fr,yosry@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209194716.661271-1-yosry@kernel.org>
References: <20261209194716.661271-1-yosry@kernel.org>
Subject: [merged mm-stable] mm-zswap-avoid-oom-kills-during-zswap-writeback.patch removed from -mm tree
Message-Id: <20261216004110.A7C871F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: zswap: avoid OOM kills during zswap writeback
has been removed from the -mm tree.  Its filename was
     mm-zswap-avoid-oom-kills-during-zswap-writeback.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


