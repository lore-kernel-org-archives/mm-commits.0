Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065606;
	b=bbteOxEYUTWaB2nDTLaP/NbU0Bfb5o3iG+F98oTcr7KY0zMVtF5ZtAT6kN5uIJ5Dau6W
	 UaCe4FBrIXwoiHQ0oq2nl9gKI9O+6s+9+caijfHenrIJ131i/zXUGrfiSSF2zaZ/mVhen
	 uqNN44eQGrTg5If/K+s4woc2DiNn+Hgdwog2ico/oX+B7kQSRT+G2spGNoiQZV23I/Yly
	 bpu9qO/z2bkkpXOSPc8nr4DMbpfBVWqXMEzUvHUo59dS8oSZWUg/iUIxCOnT7MuRuyBDa
	 8mmNifO7k7+hCO3FW6HS7+v/gXVNaXoDO9rC3Cvy3kmZN0EacUPUxksKOkjc1nAkFlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065606;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=XxkevxMoucKPeV+DZR2qnINbd9Mpb+BEz3MeCcYaGtc=;
	b=5ZiK1p1pG9gXylpJRlub2L7TKe0fcEfQdipq2LuJmO9UAQpuX9vNObVNEiOD4GKfNOcf
	 GWe/lyIZAYgI9tqk14GyMoW+3ygYMsJJi0cElcCz0aKWnaPSFMLzdZt6BCtSqyUjMs3Cy
	 QadWc7CYBu39t9kE/feXBzGMmjvg6trLXRDeh99jV4O0EFPrsc+xJGxKKM2Cx2rtwgmTc
	 Qs65dg6iXV+BeuZSrfDJ95lh0hw9DZB4kNyaB3z6L1w5VEFV8NWeSv0ij5WuU2L/iJnm5
	 uYUcb3xtSM2ZQD+BNjoCpMqTs1upd9Xdz3ekHH3m1ndYlwaD8ckjguDyaMI6pPTcg3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2hWcwFpV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FADA60A2606;
	Sat, 12 Dec 2026 08:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2hWcwFpV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C761F0156A;
	Sat, 12 Dec 2026 08:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065606;
	bh=XxkevxMoucKPeV+DZR2qnINbd9Mpb+BEz3MeCcYaGtc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=2hWcwFpVXwd50ZunZCkOd4gORvKpDonE1rW/uNNjCYaQw9Wkpi4IvhCOQ1SZXPTvR
	 yWFWDELVZKGpXAdOi0rP7HNjRBB+LF5fHRV5cvjv3WDXrCOBSm5/KmBY5OZj2XCGtq
	 qFAI/PB7iueoxwS59AsccFY3Qo7mo+2TjkEFHP+c=
Date: Sat, 12 Dec 2026 00:53:25 -0800
To: mm-commits@vger.kernel.org,youngjun.park@lge.com,stable@vger.kernel.org,
	nphamcs@gmail.com,kasong@tencent.com,chrisl@kernel.org,baoquan.he@linux.dev,
	baohua@kernel.org,albinwyang@tencent.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205031449.319131-1-albin_yang@163.com>
References: <20261205031449.319131-1-albin_yang@163.com>
Subject: [merged mm-stable] mm-swap-skip-devices-without-swp_page_discard-in-swap_sync_discard.patch removed from -mm tree
Message-Id: <20261212085326.48C761F0156A@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/swap: skip devices without SWP_PAGE_DISCARD in swap_sync_discard()
has been removed from the -mm tree.  Its filename was
     mm-swap-skip-devices-without-swp_page_discard-in-swap_sync_discard.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Wei Yang <albinwyang@tencent.com>
Subject: mm/swap: skip devices without SWP_PAGE_DISCARD in swap_sync_discard()
Date: Sat,  5 Dec 2026 11:14:49 +0800

swap_sync_discard() walks swap_active_head and, for every device, drops
and re-takes the global swap_lock and does a get/put_swap_device() round
trip.  A device without SWP_PAGE_DISCARD can never make this function
return true, because swap_do_scheduled_discard() is only reached under
that flag.  For such devices all of that work is pure overhead.

Skip them without dropping swap_lock.  A skipped device cannot affect ret
or any global state, so folio_alloc_swap() behaves identically.  Holding
the lock keeps 'next' on the list (plist_del() takes the same lock), so
the plist_node_empty() re-check below is unnecessary here; visited devices
still unlock/relock and re-validate as before.  The inner check after
spin_unlock() is redundant, so drop it as well.

We backported the upstream swap sync-discard changes into our 6.6-based
kernel.  LTP/stress-ng swap stress testing then drove swap 100% full and
triggered a hung_task panic: the vmcore showed 17 of 256 CPUs spinning on
swap_lock here, with 25 active devices and none carrying SWP_PAGE_DISCARD,
while the mmap_read_lock holder starved on block tags.

With swap full, each failed folio_alloc_swap() on an order-0,
non-swapcache folio walks all N devices, costing 1+N+N+1 global swap_lock
operations plus N get/put round trips.  The walk is over swap_active_head,
so an empty avail list no longer lets it exit early.  The same code is
present in current mainline.

Measured on v7.4-rc4, strictly paired on the same machine (26 x 256MB swap
devices, 16 concurrent workers, 512MB MADV_PAGEOUT chunks, swap 100%
full), unpatched vs patched:

  folio_alloc_swap avg      32.745 us  ->  1.505 us   (21.8x)
  allocations in 30s         916,734   ->  6,216,609  (6.8x)
  per-page                   30.2 us   ->  4.0 us     (7.6x)
  spinlock slowpath/alloc     27.1     ->  1.87       (14.5x lower)

The per-allocation cost used to grow linearly with the device count and is
now independent of it.

Semantics are unchanged: swap stayed 100% full in both runs, so allocation
outcomes were identical, and swap_do_scheduled_discard() had 0 hits.  A
separate test with 25 no-flag devices plus one enabled with
--discard=pages confirmed that flag-bearing devices still take the
original path: swap_do_scheduled_discard() was called once per
folio_alloc_swap() call, with no hung tasks or regression.

Link: https://patch.msgid.link/20261205031449.319131-1-albin_yang@163.com
Fixes: f9e82f99b377 ("mm/swapfile: fix list iteration when next node is removed during discard")
Signed-off-by: Wei Yang <albinwyang@tencent.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Acked-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Baoquan He <baoquan.he@linux.dev>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: <stable@vger.kernel.org>

 mm/swapfile.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/mm/swapfile.c~mm-swap-skip-devices-without-swp_page_discard-in-swap_sync_discard
+++ a/mm/swapfile.c
@@ -1509,10 +1509,11 @@ static bool swap_sync_discard(void)
 	spin_lock(&swap_lock);
 start_over:
 	plist_for_each_entry_safe(si, next, &swap_active_head, list) {
+		if (!(si->flags & SWP_PAGE_DISCARD))
+			continue;
 		spin_unlock(&swap_lock);
 		if (get_swap_device_info(si)) {
-			if (si->flags & SWP_PAGE_DISCARD)
-				ret = swap_do_scheduled_discard(si);
+			ret = swap_do_scheduled_discard(si);
 			put_swap_device(si);
 		}
 		if (ret)
_

Patches currently in -mm which might be from albinwyang@tencent.com are


