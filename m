Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661807;
	b=MJ3HLqO03iiXbeK6QnuMKeDGTFYdTO39Zd4N3i7dYN2rC978srhGjTLUBZO8W/IW4oIg
	 qkrdRavx9grNTrNeyyqURk0ZCayZs9syMWdhKAptWYqefTOu5LHZAfeYtPxVN8entwwBP
	 QxJ/SsPRlo6Ye6GJVtbqhIanlHE9cvvMQFjpVe5iGGxLRRdaKmoBW0CRXnIHeutzcadja
	 dZ9ic/wz0KMHuWlUlrS6tnNwkI+pjq0BQSyLjdQNgbw9uyDhzBe4tAkT3YDBj4fPjYDUB
	 0IQnqAX7B6Lwrm35/V8r1lIJRMrlfQUpMhz2k89fTcNH/e8oa2A9RL3RAZ0jBfu6CtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661807;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=blfjWaRZdv0LFXnqIb2ZIugJ1hUzzIDkk6mHpR6Nubg=;
	b=lBUaf+HJQ3SRhOt29YKj+GBNqlV99wTInLTU5z+mZyp9EFqPYVSa+J3RiRVxWfDVBEYN
	 wrUmB7tFVN1QRFxoa04uZE+VkZjQ7xrlMfDJ9/LLIJGTgh37dg1xJukmJ0SE7uAeWm7A6
	 t6szrbStJploy0XRbhQLL7ETPqAASVctq3pBHSxHIgMtq+sSsAlmo1akd6TeQU6R+iyi7
	 4344bEbiBCaCq51n9l1cSGVj0+JtH/wmID0SOnP1DmdE+qWfxfPzKcWJmM8iyIc79Vj+F
	 cuv33qJrGBIdlV6Ol26AK0Twyu6gUJlA6k7pK7yz1hzi8vMppqF0FT1s//5A1M6g8+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=m+tsyxTl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB16606A68A;
	Wed, 30 Dec 2026 20:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=m+tsyxTl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E4E61F000DB;
	Wed, 30 Dec 2026 20:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798661807;
	bh=blfjWaRZdv0LFXnqIb2ZIugJ1hUzzIDkk6mHpR6Nubg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=m+tsyxTlNoLzaxfC9/kbe1ODZEDGKkvBmddcmj4s2dPjYXNBUfS3PhdUp6uxufDir
	 0Fb5N3YfQXIZ1KKHHZF/8G9K3AMbUEWte+jG1Gwv/ms5RBnZNqOK07ok+9YRj1kuAZ
	 Y5x2QWwWHlvpbiwanIpTn9CboNY+Nq9f5dP8dSqM=
Date: Wed, 30 Dec 2026 12:16:46 -0800
To: mm-commits@vger.kernel.org,yanquanmin1@huawei.com,stable@vger.kernel.org,
	sj@kernel.org,jm5905938@gmail.com,kyuwon.cho@skku.edu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207151050.88453-3-sj@kernel.org>
References: <20261207151050.88453-3-sj@kernel.org>
Subject: [merged damon.git] mm-damon-paddr-prevent-address-wrap-in-lru-action-walks.patch removed from -mm tree
Message-Id: <20261230201647.0E4E61F000DB@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/paddr: prevent address wrap in LRU action walks
has been removed from the -mm tree.  Its filename was
     mm-damon-paddr-prevent-address-wrap-in-lru-action-walks.patch

This patch was dropped because it was merged into damon.git

------------------------------------------------------
From: Kyuwon Cho <kyuwon.cho@skku.edu>
Subject: mm/damon/paddr: prevent address wrap in LRU action walks
Date: Mon, 07 Dec 2026 07:10:46 -0800

damon_pa_de_activate() advances its cursor by PAGE_SIZE or the current
folio size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can activate or deactivate unexpectedly many folios
and consume system resources.  Users cannot stop it because the busy
kdamond does not respond to DAMON sysfs input.  Regions ending near
PHYS_ADDR_MAX are rare in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Link: https://patch.msgid.link/20261207151050.88453-3-sj@kernel.org
Fixes: 8cdcc532268d ("mm/damon/schemes: add 'LRU_PRIO' DAMOS action")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: SJ Park <sj@kernel.org>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Cc: Quanmin Yan <yanquanmin1@huawei.com>
Cc: <stable@vger.kernel.org>

 mm/damon/paddr.c |   13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

--- a/mm/damon/paddr.c~mm-damon-paddr-prevent-address-wrap-in-lru-action-walks
+++ a/mm/damon/paddr.c
@@ -323,14 +323,17 @@ static inline unsigned long damon_pa_de_
 		struct damos *s, bool activate,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied = 0;
+	phys_addr_t addr, end, applied = 0;
+	unsigned long size;
 	struct folio *folio = NULL;
 
 	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
-	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
+	end = damon_pa_phys_addr(r->ar.end, addr_unit);
+	while (addr < end) {
 		folio = damon_get_folio(PHYS_PFN(addr));
 		if (damon_pa_invalid_damos_folio(folio, s)) {
-			addr += PAGE_SIZE;
+			size = PAGE_SIZE;
+			addr = size < end - addr ? addr + size : end;
 			continue;
 		}
 
@@ -345,7 +348,9 @@ static inline unsigned long damon_pa_de_
 			folio_deactivate(folio);
 		applied += folio_nr_pages(folio);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	s->last_applied = folio;
_

Patches currently in -mm which might be from kyuwon.cho@skku.edu are

mm-damon-paddr-prevent-address-wrap-in-migration-walks.patch
mm-damon-paddr-prevent-address-wrap-in-stat-walks.patch

