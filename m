Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793393;
	b=EoJYV7m/SFfYQHA3K2Yfxmfymp7wCiAh81+zsVxb7m07kGyE12f9Mgb0gszwt5EOZ+V6
	 tyFONvaTKoASkjoVn5iAfIiKTYLQn4EFzMj09/29CG6jRG4L9hA6c1pYumsB1DaNktPIa
	 pAmGB4H5p3MauJTS38/YC2b7JwRtGzOpygVnfBApbdWAbZL1oRYGqzB99q2q6ZKBwlHHC
	 4y+4h87ZJSyco4epCavp8lGyDGBplesHt9qzEO6VI+CPjzlGS6UgJffHJJXhN3eBJKb/I
	 U3+QABJovjhech32CNq9VWHblGo30Ps7Fo1r/R1sk9YaIoObmRfSzJjNGMBOAazcZkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793393;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=PqPUGWK6Q40Hb5/6lF6DRqjpQ2zQOnm4N2S8H1vAN80=;
	b=eWCrRKVjdrBasDbxxKKj8C/qruodTMwEnadagdx8a8ITC7bqkhybtMQtDpCa9S7BrhGT
	 RoL+u+qrT/DH4SZ5e5DZyIuLe3+SBTBH/eZfPMP+TL6Y5tU3d/ksbRH1T3yJ8VbKcxzgk
	 NIET59EVObTME+aj2Y8FgsUX1Vf4oLTOUSP83awD9AVLSzLMTw66LFk7A7KNQpsPQk2Aa
	 rQDvv8oRH8h4rqGYFE+EhduslhznAj+crPeuErSGdK0iaVwgyMb2OrJCvbL/+R648KSO5
	 YUY/6GczxkYvuyhiVDRxJSRfQxAlO5HHFrJXkMrXgkJARzOPfV1oXjGaZ6Rp8HPVpyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oi06m5DH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897DD606A320;
	Wed,  9 Dec 2026 05:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oi06m5DH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44F2C1F0092B;
	Wed,  9 Dec 2026 05:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796793393;
	bh=PqPUGWK6Q40Hb5/6lF6DRqjpQ2zQOnm4N2S8H1vAN80=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=oi06m5DHGUZd+gPcYMbazBmmkOpcsBLhnvSrlMFgQYRg321oxhwq3Qz32kiHiSfNS
	 GLWrMzIugsWMZ9vD9MksGP26soxCifED2UR+YluqloOEKxfUqtbrN5bDd984kvHQVt
	 eEgriGf7nCm1J406LFc51Rx8r1VTG3h8IvIRyivc=
Date: Tue, 08 Dec 2026 21:16:32 -0800
To: mm-commits@vger.kernel.org,yanquanmin1@huawei.com,stable@vger.kernel.org,
	sj@kernel.org,jm5905938@gmail.com,kyuwon.cho@skku.edu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207151050.88453-5-sj@kernel.org>
References: <20261207151050.88453-5-sj@kernel.org>
Subject: [merged mm-hotfixes-stable] mm-damon-paddr-prevent-address-wrap-in-stat-walks.patch removed from -mm tree
Message-Id: <20261209051633.44F2C1F0092B@smtp.kernel.org>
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

This patch was dropped because it was merged into the mm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
Cc: Quanmin Yan <yanquanmin1@huawei.com>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: <stable@vger.kernel.org>

 mm/damon/paddr.c |   13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

--- a/mm/damon/paddr.c~mm-damon-paddr-prevent-address-wrap-in-stat-walks
+++ a/mm/damon/paddr.c
@@ -402,23 +402,28 @@ static unsigned long damon_pa_stat(struc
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


