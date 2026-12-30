Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661808;
	b=2c8MkqsOLYWgJhH8DuTTXhuKUPKPcBrJ+ARnCOa1ErSDCd/NoES7UtiG4V0s0PqAf1Z6
	 KGNwY6m9P5ryd6TrRP2CCeq7rf0sS1XXRyRbSPn654hjq81zWQQafltUWKVndOVlCFCPa
	 LcZASie5dHKtLnXPEhz6KKb8n6nY1jOPit5zJpKKUYv5Abj6hQpFLRU18KqVdaZGqCiNH
	 8xLjCRpq4T6p87HM2Kz6zRiBnzWWEa19tYaltrKP2Qxj8eh02J9COmz/aYR0EoL6mJ99b
	 Ctki+IWzUEm2V8Ej6XUnIABo3IqB36X0VysFwgrQhrA4bHEJnFC5n5687L5GLMkCtMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661808;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=XBDx7fem6HL158gE4fwPfZdrC0SplADHSf4KyYqbM14=;
	b=dXUrpC4rzgw3fhPJiKfEeDGQKmQOeGGQ0TzRPa4NZoFdHgP5TIm+y/v6+n0/FkTyI6qW
	 E3bxKV9yBJ4OlmxmBtxEt0fxGdE2UmzgvwGEyKYIWdk7+GrSttD1mAM8sjUlvuDNhmREG
	 2gkOBSE7Qes0GScSH6GkB1Cnw55ZbMW47UtRuhAzeCCqHCZaBfa8jxHpyMRkq/mUNpH3s
	 EbS5pGG0omge8k5ymLH5DHVES80O4L2eGYh4zXP0W48R4tzV4dXbClyNSwh+cPcJIZLYn
	 ilp4gUwxZGSwBlwlhujJyIWRXeUVYBtILMk/evsbo10qfvyKo72n/ZvW/6+9zDLMKgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yFJGeNGo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D06C606A31F;
	Wed, 30 Dec 2026 20:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yFJGeNGo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B5061F000DB;
	Wed, 30 Dec 2026 20:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798661808;
	bh=XBDx7fem6HL158gE4fwPfZdrC0SplADHSf4KyYqbM14=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=yFJGeNGo6kRigHOHppFLRcjQnO5urQZ2bEu3SBDaAmpxQFVA+1r4z7MxxhYn39IB6
	 xvk0IGt7lLW8wctvioz9qzwYLn/wtVkrp+JqkDFXYk6TnycgRK5sxnjIulRdMQvyad
	 LCrvFVodv22dFwjHO6GJa1is1G9lc071SBd8Bb2s=
Date: Wed, 30 Dec 2026 12:16:47 -0800
To: mm-commits@vger.kernel.org,yanquanmin1@huawei.com,stable@vger.kernel.org,
	sj@kernel.org,jm5905938@gmail.com,hyeongtak.ji@sk.com,honggyu.kim@sk.com,
	kyuwon.cho@skku.edu,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207151050.88453-4-sj@kernel.org>
References: <20261207151050.88453-4-sj@kernel.org>
Subject: [merged damon.git] mm-damon-paddr-prevent-address-wrap-in-migration-walks.patch removed from -mm tree
Message-Id: <20261230201648.2B5061F000DB@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/paddr: prevent address wrap in migration walks
has been removed from the -mm tree.  Its filename was
     mm-damon-paddr-prevent-address-wrap-in-migration-walks.patch

This patch was dropped because it was merged into damon.git

------------------------------------------------------
From: Kyuwon Cho <kyuwon.cho@skku.edu>
Subject: mm/damon/paddr: prevent address wrap in migration walks
Date: Mon, 07 Dec 2026 07:10:47 -0800

damon_pa_migrate() advances its cursor by PAGE_SIZE or the current folio
size.  If the physical end of a region is near PHYS_ADDR_MAX, either
addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can migrate unexpectedly much memory and consume
system resources.  Users cannot stop it because the busy kdamond does not
respond to DAMON sysfs input.  Regions ending near PHYS_ADDR_MAX are rare
in practice, but the consequence is severe.

Calculate the converted end once before the loop and saturate each advance
at that end.

Link: https://patch.msgid.link/20261207151050.88453-4-sj@kernel.org
Fixes: b51820ebea65 ("mm/damon/paddr: introduce DAMOS_MIGRATE_COLD action for demotion")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: SJ Park <sj@kernel.org>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Cc: Quanmin Yan <yanquanmin1@huawei.com>
Cc: Honggyu Kim <honggyu.kim@sk.com>
Cc: Hyeongtak Ji <hyeongtak.ji@sk.com>
Cc: <stable@vger.kernel.org>

 mm/damon/paddr.c |   13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

--- a/mm/damon/paddr.c~mm-damon-paddr-prevent-address-wrap-in-migration-walks
+++ a/mm/damon/paddr.c
@@ -375,15 +375,18 @@ static unsigned long damon_pa_migrate(st
 		unsigned long addr_unit, struct damos *s,
 		unsigned long *sz_filter_passed)
 {
-	phys_addr_t addr, applied;
+	phys_addr_t addr, end, applied;
+	unsigned long size;
 	LIST_HEAD(folio_list);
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
 
@@ -400,7 +403,9 @@ static unsigned long damon_pa_migrate(st
 				folio_is_file_lru(folio));
 		list_add(&folio->lru, &folio_list);
 put_folio:
-		addr = PFN_PHYS(folio_pfn(folio)) + folio_size(folio);
+		addr = PFN_PHYS(folio_pfn(folio));
+		size = folio_size(folio);
+		addr = size < end - addr ? addr + size : end;
 		folio_put(folio);
 	}
 	applied = damon_migrate_pages(&folio_list, s->target_nid);
_

Patches currently in -mm which might be from kyuwon.cho@skku.edu are

mm-damon-paddr-prevent-address-wrap-in-stat-walks.patch

