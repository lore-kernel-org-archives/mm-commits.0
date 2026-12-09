Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795037;
	b=CUrRXMcV9hDq1aByQuPk5u8klD1H7q4/zaNWmTs8Y93GdRYh3IxB2g9vPQuqlynRwcfx
	 Soxv2uuGDGbFf1PnVChqcgbiDqbEBKa3Z/BD4QwRTpeTqWSYmFTFj4Gpdq54RcMDScaNI
	 oXoFNyuRkvCd8v3bIA8zwULvo/klN0YavpiLhWaXCnq4o+gG+SpwT7rb0/EuLWQ6R7FGn
	 BtdLz58y7Wb+xOdUkAEPWRsV7wqWkCeW4lZTGotnsRrHJ8YO1rzhJEAcLsE0nje2NhkTd
	 REQou2N9oPLgPbjHDD5wfuBZu1sGea0wCxwMCX2dE71ZnwiYmhoZh6ad1ywfB2I7KYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795037;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=xZZGMltjnE997gqcseep2cvvkNQ9JW9m5uZeV70lpUQ=;
	b=aP7kp3ZtACgdfpgJ+64A+oWp3jrebaBJ2e15iidNDhi21kqLk90BynVxRojGvrVaZb9P
	 sWgeBB/b9BIJqhIeEoMQHm9LeWCccGKjuvMAIwGmW56CQl7y92pLxppSYWtEWFnechCok
	 DDNgO6Ev5TRo723N7xFkeleaUwtd31PIDInbv9NUFkladTLvjC3jc2jw3mh7iy6TBS50n
	 0vHL7Pk0fmpk2A287StqVwK2kqJKnC/vxnxmwLLCX6jHyD9Eb67byxhxET5vun7JGs8DB
	 vUiHO+d13GB4flSrotI4HNW/naL+ouZOL3ggs2alLhCQaXvrCK+MGASd1IH0eHGKBEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=V15NWBTS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E236F606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=V15NWBTS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACAF41F0092B;
	Wed,  9 Dec 2026 05:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795036;
	bh=xZZGMltjnE997gqcseep2cvvkNQ9JW9m5uZeV70lpUQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=V15NWBTSnLnpXs668DltAjOCwgRhzO/T0p6J6FMUbHffCFiULNdd1wmcBHf+A2hfW
	 PxRlm8RzMvfhCTt6EGEQ3SlNVoySnbPb7QCIBcmRoPQjapjjKzSaY/jLebxjDqnG9E
	 1K3k9IJa80FqO/YXBifaNAsAO7V4Yv25Q/4wxATI=
Date: Tue, 08 Dec 2026 21:43:56 -0800
To: mm-commits@vger.kernel.org,wujianyue000@gmail.com,
	shikemeng@huaweicloud.com,ryncsn@gmail.com,nphamcs@gmail.com,
	kasong@tencent.com,david@kernel.org,chrisl@kernel.org,baoquan.he@linux.dev,
	baohua@kernel.org,youngjun.park@lge.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261104-swap-hibernation-slots-v4-3-0ba9393609e1@tencent.com>
References: <20261104-swap-hibernation-slots-v4-3-0ba9393609e1@tencent.com>
Subject: [merged mm-stable] mm-swap-drop-the-swap-cache-guard-and-reclaim-in-swap_free_hibernation_slot.patch removed from -mm tree
Message-Id: <20261209054356.ACAF41F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm, swap: drop the swap cache guard and reclaim in swap_free_hibernation_slot()
has been removed from the -mm tree.  Its filename was
     mm-swap-drop-the-swap-cache-guard-and-reclaim-in-swap_free_hibernation_slot.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Youngjun Park <youngjun.park@lge.com>
Subject: mm, swap: drop the swap cache guard and reclaim in swap_free_hibernation_slot()
Date: Wed, 04 Nov 2026 00:25:47 +0800

Both are there for a folio that readahead might have put on the slot.  A
hibernation entry is not a shadow and has no swap count, so the swap cache
turns it away and no such folio can exist.

Link: https://patch.msgid.link/20261104-swap-hibernation-slots-v4-3-0ba9393609e1@tencent.com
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

 mm/swapfile.c |   12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

--- a/mm/swapfile.c~mm-swap-drop-the-swap-cache-guard-and-reclaim-in-swap_free_hibernation_slot
+++ a/mm/swapfile.c
@@ -2283,18 +2283,8 @@ void swap_free_hibernation_slot(swp_entr
 	pgoff_t offset = swp_offset(entry);
 
 	ci = swap_cluster_lock(si, offset);
-	/*
-	 * A slot with a folio in the swap cache is freed when the folio
-	 * leaves the cache, the same rule swap_put_entries_cluster() follows.
-	 * Readahead can put a folio here, and freeing the slot now would
-	 * leave that folio with no entry behind it.
-	 */
-	if (!swp_tb_is_folio(__swap_table_get(ci, offset % SWAPFILE_CLUSTER)))
-		__swap_cluster_free_entries(si, ci, offset % SWAPFILE_CLUSTER, 1);
+	__swap_cluster_free_entries(si, ci, offset % SWAPFILE_CLUSTER, 1);
 	swap_cluster_unlock(ci);
-
-	/* In theory readahead might add it to the swap cache by accident */
-	__try_to_reclaim_swap(si, offset, TTRS_ANYWAY);
 }
 
 static int __find_hibernation_swap_type(dev_t device, sector_t offset)
_

Patches currently in -mm which might be from youngjun.park@lge.com are


