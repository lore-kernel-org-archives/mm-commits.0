Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793391;
	b=Xqtt5NHsFrHf4/YNLUTDXvp+jcSH52ub/JJwnRg30ns4FW0txLgRGJhFgHNDBaYov7Kq
	 jcS0bq47qft8AjHEEHCgqUIqjkywtIIDh0O/+sZywuaqhyrbLLoijdUl2M4q8lyYXhvnC
	 LU4AALpayjOeWz6faD9vZFbSzzQ8XY3vH0XZgl/dYYJIPVQEr464EYEPYuWWmiPyy1efu
	 Wz0qmdTBHEaCtX2KTitilhk42DtSwHlYgjoenSFRk5Bh0SftHjokfTpxiyFt2citUqlkn
	 0Oo97ST+o6vL4VixDjyAiGopBRQJDoyYAssUSybpkV0L9fotD4RHKANObhNgg/iQCvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793391;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=c8546X7bNI2thpipo39IBGEkuZdfvKTYzGnugHiJKWQ=;
	b=GHnn45U0yQw5OI4CMEp+uSUEoadWVmkzBolU08OrnUDQH2sn0mbhD3PkhdpdMOQyu2l5
	 pMJbGOaPyrxm3zhJOKio0i6tkXtPnARnSGxLO4wsNhklte9olXLyeJntqBEpfRVhSW0SB
	 Poykh7VkEXfzhEJju+1nsfDm0mXOuxIfbj4L08GuK53QqJiKmGVagmihrIWHFij5upmT+
	 et40dWMkuzUQEutAaOiKURMN07MPkW4bu7PZI1rXusw5uVKOsBqgfk8EEZw+yk9q0VBzh
	 PAdl/bMWAemNrW6VeyulMaYDILd9SUfyXGMM3RkgVtxpk/7hBcJ1BTaYiH6DZ2FitfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LyGB1Hra;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2DB606A32F;
	Wed,  9 Dec 2026 05:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LyGB1Hra
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BE6D1F00936;
	Wed,  9 Dec 2026 05:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796793390;
	bh=c8546X7bNI2thpipo39IBGEkuZdfvKTYzGnugHiJKWQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=LyGB1HraUI06t/2Yjh38hJ4XaqjrIl8/iF5FRO8kymUhSBv7sqN5TYQnI/Glae47C
	 LXaXVJ+/9M02KzwC0GHflVYvrt2NxRWwkEa6qb6V0V6IruxwQc06IYzvNI97w9Gbdm
	 iSuM5p9oFrMoh2IqoF+uvoJipgGz9D1RsNFarr7c=
Date: Tue, 08 Dec 2026 21:16:30 -0800
To: mm-commits@vger.kernel.org,yanquanmin1@huawei.com,stable@vger.kernel.org,
	sj@kernel.org,jm5905938@gmail.com,kyuwon.cho@skku.edu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207151050.88453-3-sj@kernel.org>
References: <20261207151050.88453-3-sj@kernel.org>
Subject: [merged mm-hotfixes-stable] mm-damon-paddr-prevent-address-wrap-in-lru-action-walks.patch removed from -mm tree
Message-Id: <20261209051630.9BE6D1F00936@smtp.kernel.org>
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

This patch was dropped because it was merged into the mm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


