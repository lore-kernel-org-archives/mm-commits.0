Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794913;
	b=n53c6qG2DQj2ZV+acD6hg5ZmBBivPygDbz58VBBVZq3RmFnAIjkL5qJjBpKU0Pzpg2Cs
	 O9M3S6Ca/TznCOCnnfphbbVdNJYcZJLFStK9+nj1sDQJDYq01uMgVZdbrHJLUWsPbuwLu
	 zVJ6mKZMX0eigiRibXpscF0NEe0hxWEib7VddAunACxeUZ7zKtFBGla7UCBBDKPioZMo1
	 FGW2qdOvH2kT2nSNCTLWilZWGLizk0RHk7LXOv4BIc8AorayyoHqS6jKV2KvbmeSwAe2p
	 jwim7H5I20ZvQX1koEuqyKQ2l5p5t5G8vpHnbkFOm7B6++/7rJtw0DQBk84BbL2TYqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794913;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Wf5jdvhEhg1UqgJ286m0V677Vi2TaRBgpeX/JT4otS4=;
	b=Bzjp3e7COzjy9uUOk8Q/4eaoP7ybTyKDovDiEOVNCDRFAIr3iOol3vEVUUbop2mLV0dA
	 GMAuKOhGb7B34WSuDcYv3wNujQHwm0adsFUgIkxpYERa/7y4t6kVWy7l0r5ypcdTwvXGP
	 JoVR0hS5y9zpY2TdzoKaAqcx0pSY/6Y/trVeijuZQ0lo3Bi/p5nv4BDEdzdo3lD4Hd9Pv
	 PmfDgWo9HvwxigPc2eFzYGW1r1qMebyuFDjVF23anR3mXFerNjl2E7pp07/bmgq3LFLrK
	 5yB69/jW7tmXt6W3VtTClBKEEPO0fgQ+rBPrw9Gh6doubTn/Y8sjncGL1LBRqCuD7KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mJ2PeJiR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8F3606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mJ2PeJiR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F4A31F00936;
	Wed,  9 Dec 2026 05:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794913;
	bh=Wf5jdvhEhg1UqgJ286m0V677Vi2TaRBgpeX/JT4otS4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mJ2PeJiRoB/tkI+q/K9zfNQ5PbDS+PdiWjMUoZ0P5ktL60FHqlSEcl6FFPCgUDIYT
	 QoSrPQXrzFgiSOQkUw0EVdVRpFIY6YNwFrxGu+KBCCiXXjxY1tgAPY5KY3V277oTdl
	 OVFBQsvP2zfaRZPBktuI3CJ6aq0u98jar6ejlJYw=
Date: Tue, 08 Dec 2026 21:41:53 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	usama.arif@linux.dev,surenb@google.com,ryan.roberts@arm.com,rppt@kernel.org,
	nico.pache@linux.dev,mhocko@suse.com,ljs@kernel.org,liam@infradead.org,
	lance.yang@linux.dev,kas@kernel.org,dev.jain@arm.com,david@kernel.org,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,zenghui.yu@linux.dev,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261028100119.11340-1-zenghui.yu@linux.dev>
References: <20261028100119.11340-1-zenghui.yu@linux.dev>
Subject: [merged mm-stable] selftests-mm-skip-collapse_compound_extreme-on-thp-allocation-failure.patch removed from -mm tree
Message-Id: <20261209054153.6F4A31F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: skip collapse_compound_extreme() on THP allocation failure
has been removed from the -mm tree.  Its filename was
     selftests-mm-skip-collapse_compound_extreme-on-thp-allocation-failure.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Zenghui Yu (Huawei)" <zenghui.yu@linux.dev>
Subject: selftests/mm: skip collapse_compound_extreme() on THP allocation failure
Date: Wed, 28 Oct 2026 18:01:19 +0800

collapse_compound_extreme() needs hpage_pmd_nr PMD-order allocations in a
row, and it kills the whole test binary via ksft_exit_fail_msg() as soon
as one of them fails.

Gating the case by PMD size (commit b36bec6a01b1) -- the current
workaround for arm64 with 64K base pages, where a 512M PMD makes every
construction step an order-13 allocation -- is not enough: the case still
dies below the cutoff, e.g.  on an arm64 VM with 16K base pages and 8G of
RAM, where the construction would need ~64G worth of PMD-order
allocations.

Remove the PMD-size gating and treat a failure to allocate a huge page
during the construction as a skip: whether the allocator can hand out that
many PMD-order folios in a row depends on the memory available on the
machine, not on the kernel.

Link: https://patch.msgid.link/20261028100119.11340-1-zenghui.yu@linux.dev
Signed-off-by: Zenghui Yu (Huawei) <zenghui.yu@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Link: https://lore.kernel.org/all/atiQmWnz8zx2AKI7@thinkstation
Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>

 tools/testing/selftests/mm/khugepaged.c |   26 +++++++++++-----------
 1 file changed, 14 insertions(+), 12 deletions(-)

--- a/tools/testing/selftests/mm/khugepaged.c~selftests-mm-skip-collapse_compound_extreme-on-thp-allocation-failure
+++ a/tools/testing/selftests/mm/khugepaged.c
@@ -953,23 +953,25 @@ static void collapse_compound_extreme(st
 	void *p;
 	int i;
 
-	/*
-	 * This needs hpage_pmd_nr PMD-order allocations in a row, which the
-	 * allocator will not supply if the PMD is very large.
-	 */
-	if (hpage_pmd_size > (32UL << 20)) {
-		ksft_test_result_skip("%s: PMD too large for fault-time THP construction\n",
-				      __func__);
-		return;
-	}
-
 	p = ops->setup_area(1);
 	ksft_print_msg("Construct PTE page table full of different PTE-mapped compound pages\n");
 	for (i = 0; i < hpage_pmd_nr; i++) {
 		madvise(BASE_ADDR, hpage_pmd_size, MADV_HUGEPAGE);
 		ops->fault(BASE_ADDR, 0, hpage_pmd_size);
-		if (!ops->check_huge(BASE_ADDR, hpage_pmd_size, 1, hpage_pmd_size))
-			ksft_exit_fail_msg("Failed to allocate huge page\n");
+		if (!ops->check_huge(BASE_ADDR, hpage_pmd_size, 1, hpage_pmd_size)) {
+			/*
+			 * Constructing the PTE table requires hpage_pmd_nr
+			 * PMD-order allocations in a row.  Whether the
+			 * allocator can supply them depends on the memory
+			 * available on the machine, not on the kernel: skip
+			 * instead of failing the test run.
+			 */
+			ops->cleanup_area(BASE_ADDR - i * page_size,
+					  i * page_size + hpage_pmd_size);
+			ksft_test_result_skip("%s: Failed to allocate huge page\n",
+					      __func__);
+			return;
+		}
 		madvise(BASE_ADDR, hpage_pmd_size, MADV_NOHUGEPAGE);
 
 		p = mremap(BASE_ADDR - i * page_size,
_

Patches currently in -mm which might be from zenghui.yu@linux.dev are


