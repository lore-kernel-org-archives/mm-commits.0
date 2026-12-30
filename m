Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661809;
	b=z21J8oNOmjpsfRpgLt096tf5gvhrnxGQtnqlzAa3df9MTVQFBaFNZPZmejx8/YwRRUFg
	 FKnL6rNtcfS61k807toe3/voW+O7HcbgNGpLHgVmhF8IKsvvVPK1dV8Y1nWQQ0KPJ+pQ/
	 dFZbo3T3o7eJnrcXCL+cEhIrBOuI7a+mg0cWU4g4rbdJdQJba9fbvdROixYsL5CA0Txmi
	 UcYV1l+dfapH6oOvFUWwTAeuVrfml/+BwOBrUmA8tJjbvvWevPg52sZQS8oKMR6FgzAwx
	 AMj2vVgAF8RRbV0bdJ7HtpTCBCmraTIHRRYwFMRXI4Cch3H4oko4mcM2nNcZ6qV51jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661809;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=i6JypfgdpzjChdxkVj2h5HJ0Jd9ZiuQ058ZK8bqIZpA=;
	b=oJCNrg8nBfH9ctni7Edfqdwiiorms8CMRBmdDOx1t3m4b6vugz5vUbP4o9Pq0F8pvO4P
	 KTcce8ezoaWKdtds76hzjznbrQ7edlY5dn+KsSUWWaEn4O8nFRsHBBt6zl+nJEFx5DrV4
	 r8iKxhunfctIAtWIA/R77OmWdy2aqkNkcIXzUIglWg2ls0r+WV05qU0tjnzgFQ/h4MYG4
	 uSV/bx7iLS/IbOkdkWijvW8HuHT9FemS7GP3i/0KOVffPUHUvH//2ZF0qRZTLT/75/E5k
	 INmqD04n3vVNXKzAHDWKBhR5zi9ZQRqZpLeYFwcO4DmipDxBv1FL+4LNE7N/LmLHhqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ps+GEtYs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D093D606A31F;
	Wed, 30 Dec 2026 20:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ps+GEtYs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EA101F000DB;
	Wed, 30 Dec 2026 20:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798661809;
	bh=i6JypfgdpzjChdxkVj2h5HJ0Jd9ZiuQ058ZK8bqIZpA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ps+GEtYs6JDlKvDButvw/TLZDu2eNrpyOic6udxQ/DvksIIYOu0lgGO2IPuGsZNVQ
	 xgggXuYsoKsbNaqHTB6EpweYtAeA7OIXf57tRqOrj1Mowld6RmP4o8SQPjg4ybhkvA
	 CfrI8JJ9Ah5TRA99ndEp1I5d7/gqAJLxLi5ZTI4I=
Date: Wed, 30 Dec 2026 12:16:48 -0800
To: mm-commits@vger.kernel.org,yanquanmin1@huawei.com,stable@vger.kernel.org,
	sj@kernel.org,jm5905938@gmail.com,kyuwon.cho@skku.edu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207151050.88453-5-sj@kernel.org>
References: <20261207151050.88453-5-sj@kernel.org>
Subject: [merged damon.git] mm-damon-paddr-prevent-address-wrap-in-stat-walks.patch removed from -mm tree
Message-Id: <20261230201649.4EA101F000DB@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/paddr: prevent address wrap in stat walks
has been removed from the -mm tree.  Its filename was
     mm-damon-paddr-prevent-address-wrap-in-stat-walks.patch

This patch was dropped because it was merged into damon.git

------------------------------------------------------
From: Kyuwon Cho <kyuwon.cho@skku.edu>
Subject: mm/damon/paddr: prevent address wrap in stat walks
Date: Mon, 07 Dec 2026 07:10:48 -0800

damon_pa_stat() advances its cursor by PAGE_SIZE or the current folio
size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can consume CPU and system resources indefinitely
while accounting filter statistics.  Users cannot stop it because the
busy kdamond does not respond to DAMON sysfs input.  Regions ending near
PHYS_ADDR_MAX are rare in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Link: https://patch.msgid.link/20261207151050.88453-5-sj@kernel.org
Fixes: c0cb9d91bf29 ("mm/damon/paddr: report filter-passed bytes back for DAMOS_STAT action")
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

--- a/mm/damon/paddr.c~mm-damon-paddr-prevent-address-wrap-in-stat-walks
+++ a/mm/damon/paddr.c
@@ -418,23 +418,28 @@ static unsigned long damon_pa_stat(struc
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr;
+	phys_addr_t addr, end;
+	unsigned long size;
 	struct folio *folio = NULL;
 
 	if (!damos_ops_has_filter(s))
 		return 0;
 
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
 
 		if (!damos_pa_filter_out(s, folio))
 			*sz_filter_passed += folio_size(folio) / addr_unit;
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	s->last_applied = folio;
_

Patches currently in -mm which might be from kyuwon.cho@skku.edu are


