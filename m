Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795012;
	b=y0I5WKkaO8r8HYy0MEqXhWTFDBdr4+kA1NDVPLC6y9jgMY4B09B5i0xPWwKcNjfXg3Fa
	 fyLUn2eHulxqe1aaAEMEz8icpWNDxki/prDhwHDHar9aNFC7j57Bzfnk9DDcdANzNFYRw
	 NGWS9rhX+pf1oDU05kf/Jh+JA+YTiEw9sqJG0uIefeMKpKnNzrHbtr2lwlHxsMpDvda8U
	 VkcbzVXpx1PkcQOed8AGSbM8x1eMlxFpzF7iM/6cXsmAwXQ3zlkzacybJdKlfch0ELr5n
	 AdBFu+mNu+8fTzD4C4QBFwsvmrYDXV54lFymbiTFTkNeuW3dOLTrU8fxIp0Zer0soOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795012;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=wvIHA5KVjbmWHV4rd2MyY46C36wO4ou8Evoyt9M6Mzw=;
	b=azStFID1E48bqOS8QOE9Mu2+RaQ1plb6fum/+kSLV+kDei9v8r+ZA/5gFkN5k/VJipMR
	 SS2AvcwPKeS8ZaR2iadkWt19Y6RDEARVqySq6NDnBiSF/ckMAoY0nYUBhbKXzfMK/dRSX
	 Bgv/3fUfnbIPAK+EFKtqYsz/zefi2FPBZkNMbcZNBbixpSJSiB+u1/Ve3mS+Bd3J7M57z
	 q6EDYtJJ8+9v/BZxmqdWmhmlNiXXKMGiKzXU2HvCU7NaHC9Wf8WK6u6bMzr5ImlRHJFS6
	 scDtquZSoyndvMES0pOQ+Mc2fv02Kb02Kg7UkoyX3ZLsDuu9f82nXdsmeeOc2ILhazg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AXYyXRzu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4745E606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AXYyXRzu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15E071F0092B;
	Wed,  9 Dec 2026 05:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795012;
	bh=wvIHA5KVjbmWHV4rd2MyY46C36wO4ou8Evoyt9M6Mzw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=AXYyXRzukI7/FwYz2R8t2wLquslcqltfPU0yfDB8ltOTBYOTX0PG8HrqOrUILxH2o
	 BHJt6VmARx3mOvctJLQclBHfTUWkqNPAbQSbj5ja32h9453LzzkvDsxcejco1jQlt/
	 GyhT5OBJLnRrB77wPID9qldcsbyMZdPmJq95vrVk=
Date: Tue, 08 Dec 2026 21:43:31 -0800
To: mm-commits@vger.kernel.org,youngjun.park@lge.com,yosry@kernel.org,
	shikemeng@huaweicloud.com,shakeel.butt@linux.dev,rkeilty@meta.com,
	riel@surriel.com,nphamcs@gmail.com,kasong@tencent.com,hughd@google.com,
	hannes@cmpxchg.org,dgreid@meta.com,david@kernel.org,chrisl@kernel.org,
	chengming.zhou@linux.dev,baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,
	baohua@kernel.org,atish.patra@linux.dev,alex@ghiti.fr,usama.arif@linux.dev,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203180253.2129141-1-usama.arif@linux.dev>
References: <20261203180253.2129141-1-usama.arif@linux.dev>
Subject: [merged mm-stable] mm-shmem-bypass-swap-readahead-for-zswap.patch removed from -mm tree
Message-Id: <20261209054332.15E071F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/shmem: bypass swap readahead for zswap
has been removed from the -mm tree.  Its filename was
     mm-shmem-bypass-swap-readahead-for-zswap.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Usama Arif <usama.arif@linux.dev>
Subject: mm/shmem: bypass swap readahead for zswap
Date: Thu,  3 Dec 2026 10:02:53 -0800

"mm: bypass swap readahead for zswap" made do_swap_page() skip
readahead for zswap entries, but shmem_swapin_folio() still only skips
it for SWP_SYNCHRONOUS_IO devices.

zswap decompresses in the faulting task, so readahead has no I/O to
overlap and only slows the fault down.  And since zswap loads are
exclusive, pages read ahead but never used stay uncompressed in memory
until reclaim compresses them again.

Use swap_entry_synchronous() in shmem_swapin_folio(), like do_swap_page().
zswap entries then take the SWP_SYNCHRONOUS_IO path, which already uses
order-0 folios once zswap has been enabled.  Entries on the backing device
keep cluster readahead.

On productions hosts that run VM workloads backed by shmem guest memory
with memfds and swaps only to zswap, about a third of shmem readahead
pages were never used.  In a QEMU guest with a 2 GB memfd in zswap and
page-cluster=3, faulting in 10% of it left 36 MiB in the swap cache before
this change and none after.  The memcg grew 24 MiB less and the faults
took 12% less time.

Link: https://patch.msgid.link/20261203180253.2129141-1-usama.arif@linux.dev
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Yosry Ahmed <yosry@kernel.org>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Hugh Dickins <hughd@google.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>
Cc: Rik van Riel <riel@surriel.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: <rkeilty@meta.com>
Cc: <atish.patra@linux.dev>
Cc: <dgreid@meta.com>

 mm/shmem.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/mm/shmem.c~mm-shmem-bypass-swap-readahead-for-zswap
+++ a/mm/shmem.c
@@ -2570,8 +2570,8 @@ static int shmem_swapin_folio(struct ino
 	/* Look it up and read it in.. */
 	folio = swap_cache_get_folio(swap);
 	if (!folio) {
-		if (data_race(si->flags & SWP_SYNCHRONOUS_IO)) {
-			/* Direct swapin skipping swap cache & readahead */
+		if (swap_entry_synchronous(si, swap)) {
+			/* Skip readahead: synchronous device or zswap */
 			folio = shmem_swap_alloc_folio(inode, vmf, index,
 						       swap, order, gfp);
 		} else {
_

Patches currently in -mm which might be from usama.arif@linux.dev are

fs-proc-task_mmu-read-the-pmd-once-in-smaps_pmd_entry.patch
fs-proc-task_mmu-dont-read-young-dirty-from-a-non-present-pmd-in-smaps.patch
fs-proc-task_mmu-account-device-private-pmds-as-present-in-smaps.patch

