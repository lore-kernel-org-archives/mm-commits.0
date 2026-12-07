Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667850;
	b=2/R3Cbr0viC8dz2vj6B53vQeez5Scu0mx5vYGZ94BVd7pUmMDSBY/AzyIw1a5FaXi546
	 alSGrmlwG7ZObTEPcvBevqo/XgrOmXF/KiBIiObCD/j81hq8eWel5l64F5E5k4VdqQEPf
	 ZHPsog0NQWi1pCeia+Ep+HHtKaxzrD3gmQOnpIAmPTziIaWoAnLpLfZ47VWO2PmRq+EeO
	 QpOIwu+2vlIg/MKdPvNgAKlbKOOv4jK2SlX0se9Qzeti/V81UVa2cs5XCm7AyGLHk4n/4
	 ejXlaFF+O+Owq1ZgOxHZPVY1VmX1mXMNXF3ZEphCcBbE6zhZxwkPm3zCami5KoQ8tvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667850;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=tFF2seYTjDMAFj9WLxLFRU9oAi4Nxyfz7nP8Kll9Mik=;
	b=GV4/EYqsAuikqWiVvvh/lpAwAN8Y+RqH6TbKBt+mqBhBFSwqlRp/NqdlgeIEifYUk2YH
	 1N1pbzxW7EjkIyNbW1TZkDUuqLX/2LVL9iXmnPCWGS8A5PV+gAcaaCL82kMhvfjjfpigY
	 ru9Hm60f/+OHJVnxj4zzuc8UCInxP/jOXtsg31/YtRsAcMkEEr919odSy6yEtzugO5BOY
	 C0fi3uL7uAMJ4AljOm82TuVb7YBeFWWosSzcOCynK+52+lc5CMbGiz5HonVGMTaJNUVCl
	 Y9pj1Mmll/Pz9tnIh3uHvT+5oSKbJ8Qybic2zJW2wSeZAnQ8dchAy6o/meE0vb7hJ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nA36Aw5n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A28606A6A6;
	Mon,  7 Dec 2026 18:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nA36Aw5n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C11F41F0093B;
	Mon,  7 Dec 2026 18:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796667849;
	bh=tFF2seYTjDMAFj9WLxLFRU9oAi4Nxyfz7nP8Kll9Mik=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=nA36Aw5njHMlDDVTKJ880vn/vLnSEpl7Qvv6J3CnoMcd+VwJTDoXExlWBJ7x9d59U
	 wE8fnC34FPF40IDaTQwbPD2MvRNohkzNolFCQJM4er89ap87NRXKYl1URtV2q83BNL
	 9fKAwjpCEtk90UrmhDhgm79QwU8+msz7fSjVGoT4=
Date: Mon, 07 Dec 2026 10:24:09 -0800
To: mm-commits@vger.kernel.org,yanquanmin1@huawei.com,stable@vger.kernel.org,
	sj@kernel.org,jm5905938@gmail.com,kyuwon.cho@skku.edu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207151050.88453-5-sj@kernel.org>
References: <20261207151050.88453-5-sj@kernel.org>
Subject: + mm-damon-paddr-prevent-address-wrap-in-stat-walks.patch added to mm-hotfixes-unstable branch
Message-Id: <20261207182409.C11F41F0093B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/damon/paddr: prevent address wrap in stat walks
has been added to the -mm mm-hotfixes-unstable branch.  Its filename is
     mm-damon-paddr-prevent-address-wrap-in-stat-walks.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-damon-paddr-prevent-address-wrap-in-stat-walks.patch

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

mm-damon-paddr-prevent-address-wrap-in-pageout-walks.patch
mm-damon-paddr-prevent-address-wrap-in-lru-action-walks.patch
mm-damon-paddr-prevent-address-wrap-in-migration-walks.patch
mm-damon-paddr-prevent-address-wrap-in-stat-walks.patch

