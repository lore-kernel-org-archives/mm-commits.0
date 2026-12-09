Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795034;
	b=rdfZwg0+QL3VN0Ltc1pM3heNgE4Zq1PKy3S9ewRHMeL0mTRRsUZL3uULtcjVD3O0O2Wd
	 qhgFFU/HPCmzpcK1rQ0BS3w46iaiikDJka8TDYiJJutrXLvua5hiA9vHuph20bIkGq92A
	 uW8+tQdX6mTDz85rN0PxlqqWGE253hC6MOq2H81mfkPb7up54YtHQyPdZeuLvpzbMdpx9
	 L62uYdKFYx3xktNYcjnW2JNlAX4GqGwyCXHYtU/EPmTvpHV2Z0TmjPhXK+hXChe0+mjzm
	 MHsSL8hUm9GN1vD0ChkAOu9up/IbgodFzOll7LqExqRT3PG5MmubfyeJad9OslViXAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795034;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=TZIvjBeLzJ/ARa0BslIRl9G4hQmQYBVdyW1sxGEpzHQ=;
	b=Z0rz5UhfvrmqGcQAVFfizmFdVp2w/by6q6kDSUc9nCRs4du5ilUMHxNUAUN4Zbx0JBwr
	 PpM2HNMZzsaNo/KNaMsdjtUgJXd4xPHAXWEUNblSvtjgny4O2gbUPu3lEtx7GnAa0+wAy
	 pcgUIF1K7vdsnIqPWpL9ilEb/X5WvpyF36PVihPyDbhmFphFW8+Ll3yhHWYaVEQdmTQeL
	 wFJQBKFi0pkZSC9GKsgIIT6rdtErGEXhbpqWK/iiVrQSR0RLTK2lN5d2fb/yOHOxKkzb3
	 20AcNNHGs2G1fHeCg6lF1FHB0bA9fCTyKQgXCfXjGQNwUrpAOjpTKB9aNuXD1y2L0PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FK+E+Uny;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899AC606A333
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FK+E+Uny
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 534D21F0092B;
	Wed,  9 Dec 2026 05:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795034;
	bh=TZIvjBeLzJ/ARa0BslIRl9G4hQmQYBVdyW1sxGEpzHQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=FK+E+Uny/NUCibEkoqMMXOUwxwyipcnKpy+YkpSfRbcG2wuaizQOEogdJVA/qHbb0
	 1UCc/UmKhtMjZ2AhmN/vRIvWKV2OQXuOBnL1yNuAGrnZDNEr266yFBd+06eLAaKF3n
	 BMMPE/ZzBKqKpGil/1oYdvr1rGq0a8DTcp2+RlPY=
Date: Tue, 08 Dec 2026 21:43:53 -0800
To: mm-commits@vger.kernel.org,wujianyue000@gmail.com,
	shikemeng@huaweicloud.com,ryncsn@gmail.com,nphamcs@gmail.com,
	kasong@tencent.com,david@kernel.org,chrisl@kernel.org,baoquan.he@linux.dev,
	baohua@kernel.org,youngjun.park@lge.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261104-swap-hibernation-slots-v4-1-0ba9393609e1@tencent.com>
References: <20261104-swap-hibernation-slots-v4-1-0ba9393609e1@tencent.com>
Subject: [merged mm-stable] mm-swap-only-allow-swapped-out-slots-into-the-swap-cache.patch removed from -mm tree
Message-Id: <20261209054354.534D21F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm, swap: only allow swapped-out slots into the swap cache
has been removed from the -mm tree.  Its filename was
     mm-swap-only-allow-swapped-out-slots-into-the-swap-cache.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Youngjun Park <youngjun.park@lge.com>
Subject: mm, swap: only allow swapped-out slots into the swap cache
Date: Wed, 04 Nov 2026 00:25:45 +0800

Patch series "mm, swap: keep hibernation swap slots out of the swap cache",
v4.

The original series is sent by YoungJun, now with a few nits fixed,
rebased and re-send, dropping already merged one.  Especially recently
there is LLM code inspecting suggesting patch 1/3 of this resent is needed
as it avoids reading into bad slots.

Cluster readahead walks a raw page_cluster sized window of offsets around
the faulting entry.  A hibernation slot looks like an ordinary swapped out
slot, so __swap_cache_add_check() lets it in.  Readahead reads the offset
off the device into a folio and puts that folio in the swap table where
the hibernation entry was.  This has been possible for a long time.  It
only wasted a folio and a read.

That changed with commit 0d6af9bcf383 ("mm, swap: use the swap table to
track the swap count").  A slot with a folio in the swap cache should only
be freed when the folio leaves the cache.  swap_put_entries_cluster()
still does that, but the conversion left swap_free_hibernation_slot()
freeing the slot either way.  Nothing points at the folio after that, and
when reclaim drops it later, it writes to the table entry at the old
offset, which someone else may own by then.

That one is fixed in v3 1/4, which is upstream as commit 10d9012e83ef
("mm, swap: don't free a hibernation slot that is in the swap cache")
already.

What is left removes the cause.  Readahead should not touch these slots at
all, so patch 1 lets only swapped out slots into the swap cache, which
also puts back a bad slot check the swap cache rework dropped, patch 2
gives hibernation slots their own swap table entry type so that check
covers them too, and patch 3 drops the guard and the reclaim in
swap_free_hibernation_slot(), since no such folio can exist any more.

For any of this a task has to hold hibernation slots while the system is
still running.  The in kernel path does not, it allocates, writes and
frees the slots with everything frozen.  Userspace hibernation is
different.  The process writing the image is not frozen, and
SNAPSHOT_ALLOC_SWAP_PAGE does not check that anything is frozen.  The swap
device must also not be SWP_SYNCHRONOUS_IO, or swapin takes the direct
path and never reaches cluster readahead.

Tested with a debug patch generated by AI that counts hibernation slots
through the swap cache paths.  virtio-blk swap, page-cluster 3,
SNAPSHOT_ALLOC_SWAP_PAGE interleaved with MADV_PAGEOUT of a shmem region
so the hibernation slots land in the readahead windows.

                                unpatched   fix only   this series
  hibernation slots allocated       2732       2732         2732
  readahead landed on the slot      2731       2731         2731
  admitted to the swap cache        2731       2731            0
  reclaim found the folio              0       2731            -
  slot left unfreed                    0          0            0
  VM_WARN in the free path          2731          0            0

The VM_WARN is the existing assertion in __swap_cluster_free_entries(),
not something the debug patch adds.


This patch (of 3):

__swap_cache_add_check() turns away folio entries and slots with no count
and lets everything else in.  That is safe only when the caller owns the
slot.  Cluster readahead owns nothing, it walks a raw page_cluster sized
window of offsets around the faulting entry, so it can land on any slot.

A bad slot gets in.  The check reads the count with __swp_tb_get_count(),
which shifts the count bits out without looking at the type, and
SWP_TB_BAD has all of them set, so the slot reads as SWP_TB_COUNT_MAX.
Readahead then allocates a folio and reads the offset off the device for a
slot nothing will ever swap in, and the folio entry that replaces it drops
the bad marker.

Readahead used to be guarded by swap_entry_swapped(), which goes through
swp_tb_get_count() and gets -EINVAL for a bad slot.  That call went away
when the swap cache checks moved into __swap_cache_add_check(), and the
raw accessor there does not do the same type test.

Require a shadow entry instead.  A slot dropped from the swap cache always
gets one, empty if there is no workingset value.  The type test runs first,
so the count is only read off a countable entry, and the check as a whole
runs before the folio allocation in __swap_cache_alloc().

The large folio walk in the same function does the same raw reads.  A bad
slot cannot be in its range, but the range is not pinned, so a slot freed
and then taken by hibernation still trips the countable assertion there.
Give the walk the same shadow test, the folio check folds into it.

Reproduced with a badpages list written into the swap header by hand.
Readahead took over four bad slots before this patch and none after.  It
needs a crafted header, so a normal setup will not hit it.

Link: https://lore.kernel.org/20261104-swap-hibernation-slots-v4-0-0ba9393609e1@tencent.com
Link: https://lore.kernel.org/20261104-swap-hibernation-slots-v4-1-0ba9393609e1@tencent.com
Fixes: e1e6750df3b4 ("mm, swap: add support for stable large allocation in swap cache directly")
Signed-off-by: Youngjun Park <youngjun.park@lge.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Cc: Chris Li <chrisl@kernel.org>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: Jianyue Wu <wujianyue000@gmail.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Kairui Song <ryncsn@gmail.com>

 mm/swap_state.c |   11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

--- a/mm/swap_state.c~mm-swap-only-allow-swapped-out-slots-into-the-swap-cache
+++ a/mm/swap_state.c
@@ -191,9 +191,14 @@ static int __swap_cache_add_check(struct
 	old_tb = __swap_table_get(ci, ci_off);
 	if (swp_tb_is_folio(old_tb))
 		return -EEXIST;
-	if (!__swp_tb_get_count(old_tb))
+	/*
+	 * Only a swapped-out slot may be brought into the swap cache.
+	 * Cluster readahead walks raw offset ranges, so it can land on
+	 * slots that are free, bad, or owned by hibernation.
+	 */
+	if (!swp_tb_is_shadow(old_tb) || !__swp_tb_get_count(old_tb))
 		return -ENOENT;
-	if (shadowp && swp_tb_is_shadow(old_tb))
+	if (shadowp)
 		*shadowp = swp_tb_to_shadow(old_tb);
 	if (memcg_id)
 		*memcg_id = __swap_cgroup_get(ci, ci_off);
@@ -206,7 +211,7 @@ static int __swap_cache_add_check(struct
 	ci_end = ci_off + nr;
 	do {
 		old_tb = __swap_table_get(ci, ci_off);
-		if (unlikely(swp_tb_is_folio(old_tb) ||
+		if (unlikely(!swp_tb_is_shadow(old_tb) ||
 			     !__swp_tb_get_count(old_tb) ||
 			     is_zero != __swap_table_test_zero(ci, ci_off) ||
 			     (memcg_id && *memcg_id != __swap_cgroup_get(ci, ci_off))))
_

Patches currently in -mm which might be from youngjun.park@lge.com are


