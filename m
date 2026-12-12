Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065580;
	b=TpMs8AGQVMZSIpSPYBZ4r4eErl57hSsnlmRrykqNhd+f5BqJq5jO0w9UegougVPd3sM0
	 EheEObHldladMKNiAi/F+PJRVVoRoTnDTPi1/S7kebtIjkt5gQCiaeNGb5idbEVE8z0hd
	 AYmPZZNucuEmrOt4aeXoZXIB6EwHz4Wsi0Ub/yAuK+LMDok4KYuAAO2UJT+EhztqI7z/m
	 XImgx6JTGgDJ+0Fq2b+Tsi+ziPwXhOUsH92YLzlK7H3P/zAKIMN7zn1p+HA124BHOBw3i
	 oGRVHyXxaRyHtGxDz6G8+CXg/4vx3TS5x6l6fbWdRfIMdBu0O52zBo3SxW6aqItHc3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065580;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Zpe+0NRvMl9hQAvtDMRCM6FyQ9gQFsXhpAmCoOonOvI=;
	b=FOPuVz17I6J7PiK/35otyRm+c45HIyHJEIjUdFUECPOdrWWdWoGaBTlJgfsPk+BDS6eu
	 b70H83x3M6xQwyS5y/yKpFWxjp55+9U8r4WoLew9QKV1o5mrhR0Ml/NWjFJ5pD/MWjNx5
	 syKhBxzEqDFy21VGruYL5kTqb2Xa6qrpx7h/soFXzXT0q8eHlMikbqOL4xZ/XfmBSTtZq
	 sad+lmRO4kRlkQHGS7N72pOjjwuWG2dR7gZ87GKsyKX0o1rnZ1W53S2yAAWbbSEcxYRCi
	 1pCBgkFaFsxN4MGmhhv3XhEwTOut8tVVDggY+GlvbvigdVhq7sp8I1RKFlMGOhk1kIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HmTAG5Rh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8229D606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HmTAG5Rh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 516B61F00936;
	Sat, 12 Dec 2026 08:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065580;
	bh=Zpe+0NRvMl9hQAvtDMRCM6FyQ9gQFsXhpAmCoOonOvI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=HmTAG5RhE1MTp5HOF2Xd52HFHm9fNXaXvD61Vene/hd/cK1okwZAMp4lVyYM/5HQ0
	 /2hI8Wc7wdh+zTJe2njbOZdOSdfYTjhUZL9/rdeWaNC1kBh4oROKC2JrHBxJYmuIg6
	 zbYzJAxpMjxGLSrYLvHHWWzHJqkn31ZdtYDn+h1o=
Date: Sat, 12 Dec 2026 00:52:59 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,mhocko@suse.com,
	liam@infradead.org,david@kernel.org,rppt@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261202113910.1412130-1-rppt@kernel.org>
References: <20261202113910.1412130-1-rppt@kernel.org>
Subject: [merged mm-stable] mm-cma-fix-handling-of-free-ranges-that-cross-4g-for-multi-range-areas.patch removed from -mm tree
Message-Id: <20261212085300.516B61F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/cma: fix handling of free ranges that cross 4G for multi-range areas
has been removed from the -mm tree.  Its filename was
     mm-cma-fix-handling-of-free-ranges-that-cross-4g-for-multi-range-areas.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: mm/cma: fix handling of free ranges that cross 4G for multi-range areas
Date: Wed, 02 Dec 2026 13:39:09 +0200

Multi-range CMA areas are placed only above 4G.  cma_find_free_range()
enforces this by skipping free ranges that start below 4G, including the
ranges that cross 4G.

On systems where RAM is contiguous across 4G, like QEMU arm64 virt
machines with more than 3G of RAM, the largest free range of a node may
cross 4G.  When hugetlb_cma falls back to a multi-range area, it cannot
use any part of that range and the reservation fails if the remaining
ranges are too small.

Use the part of such ranges above 4G instead of skipping them.

Comparing a phys_addr_t with SZ_4G causes warnings on 32-bit builds, so
make cma_find_free_range() a stub that returns 0.

Link: https://patch.msgid.link/20261202113910.1412130-1-rppt@kernel.org
Fixes: c009da4258f9 ("mm, cma: support multiple contiguous ranges, if requested")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-59c2cbb5-4dcf-49a5-90c2-72f5b734d510
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Vlastimil Babka <vbabka@kernel.org>

 mm/cma.c |   17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

--- a/mm/cma.c~mm-cma-fix-handling-of-free-ranges-that-cross-4g-for-multi-range-areas
+++ a/mm/cma.c
@@ -504,6 +504,7 @@ static int __init __cma_declare_contiguo
  * Find the largest free range above 4G that can hold a part of a multi-range
  * CMA area.
  */
+#ifdef CONFIG_PHYS_ADDR_T_64BIT
 static phys_addr_t __init cma_find_free_range(phys_addr_t align,
 		phys_addr_t size_align, int nid, phys_addr_t *basep)
 {
@@ -511,13 +512,9 @@ static phys_addr_t __init cma_find_free_
 	phys_addr_t max = 0;
 	u64 i;
 
-	/* no point searching if the system can't address above 4G */
-	if (!IS_ENABLED(CONFIG_PHYS_ADDR_T_64BIT))
-		return 0;
-
 	for_each_free_mem_range(i, nid, MEMBLOCK_NONE, &start, &end, NULL) {
-		if (!upper_32_bits(start))
-			continue;
+		if (start < SZ_4G)
+			start = SZ_4G;
 
 		start = ALIGN(start, align);
 		if (start >= end)
@@ -532,6 +529,14 @@ static phys_addr_t __init cma_find_free_
 
 	return max;
 }
+#else
+/* no point searching if the system can't address above 4G */
+static inline phys_addr_t __init cma_find_free_range(phys_addr_t align,
+		phys_addr_t size_align, int nid, phys_addr_t *basep)
+{
+	return 0;
+}
+#endif /* CONFIG_PHYS_ADDR_T_64BIT */
 
 static int __init cma_range_cmp(const void *a, const void *b)
 {
_

Patches currently in -mm which might be from rppt@kernel.org are


