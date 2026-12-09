Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793389;
	b=FIF81bh6MPKVYjYTEmOVoPCV2d6WY7HTrusTcKRMZ3zR8QY42ro5yMh59ChQI/VYdFsG
	 47huZQ4aO8I6AF8RR94o7xk6JLc0kM9Sv7eJ0mrfFWU5+B+fTlW78eRUwa/d3EKQ977pe
	 kcUEhNycaz+YTcXMvN2cUTWIKUQS9xusyuQ6tafI1SqA7OLakecFVSZe26Wcbo9UeNTgn
	 Uik9BAie+YTx5wdjYdVYQFbG64vT/rvoYOI4fWf8PFESRQ7jwLxbb8fSakQOscP8koaoQ
	 axbYYYGV2Pq/ijHPmrcOZZamoatIUmcDl05gNJrS4YZc5Uy3lnM8ZsU0KcltngGrQ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793389;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=87xqFOjwcZCUvtpemnqpMdO1T3ZepRPFzUp08KEttSo=;
	b=INjOxXtD2ZVQ/mHWSH/qySd7ZUSOprW5zLsWlSfrbCmNRKA9F/ae2rHvTCUeJasYypaF
	 fqJdgYe/YaUaFQwHmKZ5db13rIb7WQAFSVrwqwEMzDnFmRNrS5cb6QmfbOxGEGdAqLkTC
	 cBATyBoJOGwlGbVDY3m6wIgT+VDnnjeWYcz/pbb2u4TmGULuKQYPwTfSQn20j4LTjO1FJ
	 IKvWmRMAwed3zuEbJlEVL0JZgN3QQ5eD5WAwCEhSdCn2cDfe+PRufj4LB3msxIqlA6lzM
	 6cvtixVPiZkGV6Z4XTj316iti6jHofOiozNThyjleT2GcfxgseHDMCX3WnOiy2P8v/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xsmjDKdI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E6C606A31D;
	Wed,  9 Dec 2026 05:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xsmjDKdI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 527DB1F0092B;
	Wed,  9 Dec 2026 05:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796793389;
	bh=87xqFOjwcZCUvtpemnqpMdO1T3ZepRPFzUp08KEttSo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=xsmjDKdIJd4TZ3LpBTZKfs02pciaJ/QrY03yM69o1WTmPOdCbrVDxAeEmKY7WA7wY
	 LrILS1SeXwmSzni1hq4aTDfsKddf3ejEIR21IzFwjjinPRXkyGlYtYRS7Qo37a0CMF
	 QwLlLkucQk835vss4uw/MuHvX6G05z8BxhBypnJU=
Date: Tue, 08 Dec 2026 21:16:28 -0800
To: mm-commits@vger.kernel.org,yanquanmin1@huawei.com,stable@vger.kernel.org,
	sj@kernel.org,jm5905938@gmail.com,kyuwon.cho@skku.edu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207151050.88453-2-sj@kernel.org>
References: <20261207151050.88453-2-sj@kernel.org>
Subject: [merged mm-hotfixes-stable] mm-damon-paddr-prevent-address-wrap-in-pageout-walks.patch removed from -mm tree
Message-Id: <20261209051629.527DB1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/paddr: prevent address wrap in pageout walks
has been removed from the -mm tree.  Its filename was
     mm-damon-paddr-prevent-address-wrap-in-pageout-walks.patch

This patch was dropped because it was merged into the mm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kyuwon Cho <kyuwon.cho@skku.edu>
Subject: mm/damon/paddr: prevent address wrap in pageout walks
Date: Mon, 07 Dec 2026 07:10:45 -0800

Patch series "mm/damon/paddr: prevent address wrap in action walks", v4.

The four physical-address DAMOS action walks advance a page-aligned cursor
by PAGE_SIZE or folio_size().  If the physical end of a region is near
PHYS_ADDR_MAX, either addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can affect unexpectedly much memory and consume
system resources.  Users cannot stop it because the busy kdamond does not
respond to DAMON sysfs input.  Regions ending near PHYS_ADDR_MAX are rare
in practice, but the consequence is severe.

Calculate each converted end once before its loop and saturate every
PAGE_SIZE or folio-size advance at that end.  Keep the fixes split by the
commits that introduced the walks so they can be backported independently.


This patch (of 4):

damon_pa_pageout() advances its cursor by PAGE_SIZE or the current folio
size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can page out unexpectedly much memory and consume
system resources.  Users cannot stop it because the busy kdamond does not
respond to DAMON sysfs input.  Regions ending near PHYS_ADDR_MAX are rare
in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Link: https://lore.kernel.org/20261207151050.88453-1-sj@kernel.org
Link: https://patch.msgid.link/20261207151050.88453-2-sj@kernel.org
Fixes: 57223ac29584 ("mm/damon/paddr: support the pageout scheme")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: SJ Park <sj@kernel.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: <stable@vger.kernel.org>

 mm/damon/paddr.c |   13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

--- a/mm/damon/paddr.c~mm-damon-paddr-prevent-address-wrap-in-pageout-walks
+++ a/mm/damon/paddr.c
@@ -245,7 +245,8 @@ static unsigned long damon_pa_pageout(st
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied;
+	phys_addr_t addr, end, applied;
+	unsigned long size;
 	LIST_HEAD(folio_list);
 	bool install_young_filter = true;
 	struct damos_filter *filter;
@@ -267,10 +268,12 @@ static unsigned long damon_pa_pageout(st
 	}
 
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
 
@@ -288,7 +291,9 @@ static unsigned long damon_pa_pageout(st
 		else
 			list_add(&folio->lru, &folio_list);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	if (install_young_filter)
_

Patches currently in -mm which might be from kyuwon.cho@skku.edu are


