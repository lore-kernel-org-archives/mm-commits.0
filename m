Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793392;
	b=tsrs2ylB96GGz5198Ny9zBaxzwMOvub8X0nm3SXf/BQFuYLSwWE/w82FYvcPZz1woIlc
	 kWLc83N/x16uW+8c+I09kpIyFb+85+KJ9RENsn6L+sqzKikbX4e+FMVP8FlncA5a4WTwB
	 gljhK5wZKojlNM4mSlASy1vfv56ZXi9yYC8UshU8OPszR4J9+WsCY0Aor1x6F4W2SXJgc
	 3OTJdTn7GnErQPMqiJxr7wFzdimtRet0+/IJYtt/pnWNV0gQ9bBJaM2uj+Q9+axsrdwix
	 qkm5+ohn87QZIt9wWChKDYcb5NXlYFWag9GBYHCQ2FQ0MT4EKCl5Q38W8TkuztS6FEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793392;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=hPUG/57hFTG/WZo3+IgrnbeFVwG9+ICXqEeM4gqjGdk=;
	b=DxFChcWh7zxMjaHKlteFnYrWPR4qiFxormVF61tL9jdQZ/J9zhijK+a8sM0f27RfYbcd
	 TRQ8kJbkyPM707f/+yXYTj4nQXKGi4ZhaSqVu7lILPXosXZCQZPaMwQynHVhBKKGmngsg
	 WOT+hMBgvOC48ToxF5H9qI3mGl62vadlDtJBBbNZHkLCAuN9JDORkRyMEokuQUlUjWwAZ
	 Cp8KDVfGtD5LtInZ5EVgYb4Xpp6qySGXKhO9TnmKiS9r4HffgUeP/NdFX1kxkDtW42pf0
	 t6H7q8Jn2KIXCxb8toeqwY5w9cyOHVCMftSEXkUrWyH8ndNGnkLbwCY/KJw0ET3m6zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZM+Przov;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B896606A335;
	Wed,  9 Dec 2026 05:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZM+Przov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EABD81F0092B;
	Wed,  9 Dec 2026 05:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796793392;
	bh=hPUG/57hFTG/WZo3+IgrnbeFVwG9+ICXqEeM4gqjGdk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ZM+PrzovlwiUkehh/MBcKesDgL5Eu4bXRdm5lFkvVqCzH5bqbHXGHIN82KTCL/nhy
	 QGVN+JbdQ+SqwfYmVzFLoQObeG9v/Yn8Y53buN/xr0tcKE3rGs7eG/u9Rex1hTCnB0
	 x2Tq9YooQ956FpmrCr9BLum/mc1mkQ877k3y4qSU=
Date: Tue, 08 Dec 2026 21:16:31 -0800
To: mm-commits@vger.kernel.org,yanquanmin1@huawei.com,stable@vger.kernel.org,
	sj@kernel.org,jm5905938@gmail.com,hyeongtak.ji@sk.com,honggyu.kim@sk.com,
	kyuwon.cho@skku.edu,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207151050.88453-4-sj@kernel.org>
References: <20261207151050.88453-4-sj@kernel.org>
Subject: [merged mm-hotfixes-stable] mm-damon-paddr-prevent-address-wrap-in-migration-walks.patch removed from -mm tree
Message-Id: <20261209051631.EABD81F0092B@smtp.kernel.org>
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

This patch was dropped because it was merged into the mm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


