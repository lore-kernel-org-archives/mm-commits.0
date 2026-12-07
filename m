Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667847;
	b=JEyIGKnYVUKnPlZgso1sRi1SqH1NFvTYtriixQKTHJb87giuUIKUvxgCoLKosw+sW1tY
	 2rcSBttgLWt5f7RwytLvnMT+FvVrkc3B29zD7FK2KXVqZQxHDdCrQQbMxdQKSqG9QcUL3
	 jK//M+LUIW7kVy/PvHKSYkg5vGuW0xinOIPFRmPXODXdUXdIsowNUER0NFdj3kCpTEKfq
	 bohFQeMrezj6wG22zz2MhMQIQeDDUuEWZ+TOrZpMxy9+eELsYstWL2RcaDWweOB04LNwP
	 93AdN12dL6uW584uYHcU6UrL5v+V1u1WPxNPItZuITQh7/fsDK/LBfJBispyUITEKaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667847;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Rq3VUuDQQLloDyLSxGj4wR9u1RIj5kydo6/2u/plIPQ=;
	b=B0GghcGvTroPhu42Yj09ysvq1fj4XwVY98qP+oqQWX3EIki/4YJ3qyla5m8aPDXLObvp
	 WbbRI4J09q/02BBbli/ElFzcD9a+kL40Fke8ogFP8GCataWXgUYodti5/zmn2IRL8BBVf
	 4srssYOTzFFkwYUIPUZmIf0hXqx/SDzogZRyr5oXcRdhSyzgBCmzaLSRlrjK78OQPCV95
	 50pFoUqhdQ7KGpMLR+7a0wXn1BZq7kyMMzPp/XAjCvVediokYR79YT9Oe//r392qIIaeP
	 Dspf1BTjleHbqEExLajmLxK8HN1UxjZj9Dx+UHW9bXRbuGYR/rvbVk3Mw3Fu5IRjbLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2nPnFwjH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A82606A686;
	Mon,  7 Dec 2026 18:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2nPnFwjH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EA341F00A06;
	Mon,  7 Dec 2026 18:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796667847;
	bh=Rq3VUuDQQLloDyLSxGj4wR9u1RIj5kydo6/2u/plIPQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=2nPnFwjH5SFz/qHm4z1XoMbpAgwVUW2gQxC7dH9mizRNHQwcuwc1j6afaiFMUMnW6
	 N/IcD1UKq6sgSJPc5dzdr8rRXQVg4pYPpej876yBY9v3wbChPvQOkPfwrAOSRAENU/
	 OsUrJAxMQwMozIY6SySWNkKTYKrseoo4BEHLyoJY=
Date: Mon, 07 Dec 2026 10:24:06 -0800
To: mm-commits@vger.kernel.org,yanquanmin1@huawei.com,stable@vger.kernel.org,
	sj@kernel.org,jm5905938@gmail.com,hyeongtak.ji@sk.com,honggyu.kim@sk.com,
	kyuwon.cho@skku.edu,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207151050.88453-4-sj@kernel.org>
References: <20261207151050.88453-4-sj@kernel.org>
Subject: + mm-damon-paddr-prevent-address-wrap-in-migration-walks.patch added to mm-hotfixes-unstable branch
Message-Id: <20261207182407.4EA341F00A06@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/damon/paddr: prevent address wrap in migration walks
has been added to the -mm mm-hotfixes-unstable branch.  Its filename is
     mm-damon-paddr-prevent-address-wrap-in-migration-walks.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-damon-paddr-prevent-address-wrap-in-migration-walks.patch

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
Cc: Quanmin Yan <yanquanmin1@huawei.com>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: Honggyu Kim <honggyu.kim@sk.com>
Cc: Hyeongtak Ji <hyeongtak.ji@sk.com>
Cc: <stable@vger.kernel.org>

 mm/damon/paddr.c |   13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

--- a/mm/damon/paddr.c~mm-damon-paddr-prevent-address-wrap-in-migration-walks
+++ a/mm/damon/paddr.c
@@ -361,15 +361,18 @@ static unsigned long damon_pa_migrate(st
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
 
@@ -384,7 +387,9 @@ static unsigned long damon_pa_migrate(st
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

mm-damon-paddr-prevent-address-wrap-in-pageout-walks.patch
mm-damon-paddr-prevent-address-wrap-in-lru-action-walks.patch
mm-damon-paddr-prevent-address-wrap-in-migration-walks.patch
mm-damon-paddr-prevent-address-wrap-in-stat-walks.patch

