Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667845;
	b=TYGpr3RmvomCxensZ6gRrOKzQ/sAXFPNwIrab+kRypsvDsspjtxzEioQO18TU9I8A2gb
	 jdMSsYbzoShq/9Iic2LyBY9JhQ6Pde4yx3a8F9GdKRl0xHpMUVG6rDUlr9xZkjTEyZawv
	 dcMFefA4aSlLsBTesfKJCZVODW0gfuJnHmVLoGsaWCSPCVG90dE/0PheQVv8pBXdq6+bC
	 G6nW45MZtyDKwypnNcrmcP7n3fOKMBLZzlANO0+IVrxdlhNisSkiaTOa2R0LHM7lVDb8T
	 XPcu075QfG+P9xLBS7G5WXOmYDumHZKNQxDEuvOAJOjLkDLUd0qBHGAUJo12tK87RSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667845;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=8IrHxmzlpceGamwWqLx6P5lMziVcfjtgMDGsGSDWxTk=;
	b=n+QsS5VMVgnLSz6JZ4SRPdNHo3XRu8P7F/9ojsUzhpBaLFczOb+di++GXrtj3zTXEoeK
	 Jp/5/TeRKEyH43z7bWmicYLCIc4Mn38L2Ed/x4ralSRxcckgTBkU/eqoOXYK0Q2XoNQ0m
	 PTu4y+oaUzd+GPgi17dA22HgKsMJlryu3E61kNMk75mTeArSjlmkciS6WHSapjwXeBSkd
	 s5rjTWjk9EM6oeq0mDsLK4GOPKC0Ur1V0L8IcyEUPXeOa7onTUOGce1/5af2DDGZZMLa/
	 pWFoh9j/2a6TiMxfI8rnoNMdS+5Mx9f0SkDrSmZUMyxsIoVE0lgCQ/DCOg4AjbaEUDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=abLCpiQo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58657606A686;
	Mon,  7 Dec 2026 18:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=abLCpiQo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAB841F0093B;
	Mon,  7 Dec 2026 18:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796667844;
	bh=8IrHxmzlpceGamwWqLx6P5lMziVcfjtgMDGsGSDWxTk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=abLCpiQoLa/xqwWpZGGzdAyZndOVm/WwKdPfpdqTKxCauIUgmzhgMouKBi6OSMNjj
	 Z2yKvs85xppHGrYTp3QyVKh/t7nfsozbF8wa2jhEtsNMbMIe1o6oon/uTFczWtmwZ9
	 PBJo4q8olnGKa0BZo/wRGRncZKxUrhumS/QmFN+U=
Date: Mon, 07 Dec 2026 10:24:04 -0800
To: mm-commits@vger.kernel.org,yanquanmin1@huawei.com,stable@vger.kernel.org,
	sj@kernel.org,jm5905938@gmail.com,kyuwon.cho@skku.edu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207151050.88453-3-sj@kernel.org>
References: <20261207151050.88453-3-sj@kernel.org>
Subject: + mm-damon-paddr-prevent-address-wrap-in-lru-action-walks.patch added to mm-hotfixes-unstable branch
Message-Id: <20261207182404.CAB841F0093B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/damon/paddr: prevent address wrap in LRU action walks
has been added to the -mm mm-hotfixes-unstable branch.  Its filename is
     mm-damon-paddr-prevent-address-wrap-in-lru-action-walks.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-damon-paddr-prevent-address-wrap-in-lru-action-walks.patch

This patch will later appear in the mm-hotfixes-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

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
Cc: Quanmin Yan <yanquanmin1@huawei.com>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: <stable@vger.kernel.org>

 mm/damon/paddr.c |   13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

--- a/mm/damon/paddr.c~mm-damon-paddr-prevent-address-wrap-in-lru-action-walks
+++ a/mm/damon/paddr.c
@@ -309,14 +309,17 @@ static inline unsigned long damon_pa_de_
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
 
@@ -331,7 +334,9 @@ static inline unsigned long damon_pa_de_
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

mm-damon-paddr-prevent-address-wrap-in-pageout-walks.patch
mm-damon-paddr-prevent-address-wrap-in-lru-action-walks.patch
mm-damon-paddr-prevent-address-wrap-in-migration-walks.patch
mm-damon-paddr-prevent-address-wrap-in-stat-walks.patch

