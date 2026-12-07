Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667842;
	b=LrCe0B6kcS/8zZzhq+E6sVEeOpnwEW+8LVHimobXqYT/n8ufDefICzSsvBNsejpcaU3B
	 LritdKw8FkTzZlaCS/4+sW0PP5y1920b2/eRJfJtMKrsXs1lIFeyIYmK48FvQ5GgirN2B
	 FWAS7hFbuJrW3VqwGOqkhTylByyFWegPTvBuC0R9C27/ykq6N5HKHNsg2aslbJgN2UUGx
	 MyjRFnU/ixLL4eROPI06q4BYa9eLLJ1tW2/YJ9WqGkQK7y73XKbcDGJo1NTtTCrdqXEwX
	 b5qEbtCwdsrn6BdHPk2tY7txPP2f2teYxCtQriYpBN6wp4LCfJzjI19g2hXgjkiNemQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667842;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=q7gtnNsLBw1KpeXQL5/FnRoHM9VmDNAYqAyg+MTqih4=;
	b=oT0nIL4WvDy00+4wr0VrFaQbAjTh7SXRFT0V/5HTEaer1y6SikxhQrMsj91pRBwzCXXm
	 x/2+G/E3iZvOArLdgY57JSFKcshvnpXGZ359R7/8+cKyOSh2TFQj+PMnnuAYwWUvRRQpp
	 v+pPBzwShV7thTPjwlz/56ffsIvyWkxZupYpFidm7ILAtds15EXOQtYz4jsGODW8sT2Wt
	 jAklWb/hCP0xt1Gw1/UchLNQ36ATrbu1EzazQvjjmV1wnzXuIxxYv//VtXfqjiwwt5TtG
	 Wu9JTcPmGPpemBLjlUSDQlqrgXQDtRj645Lx9+cw4D989SgfcD9IJGDb/n+VmaPO+1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uOZ0I3QW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29F6606A686;
	Mon,  7 Dec 2026 18:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uOZ0I3QW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 559DF1F00936;
	Mon,  7 Dec 2026 18:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796667842;
	bh=q7gtnNsLBw1KpeXQL5/FnRoHM9VmDNAYqAyg+MTqih4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uOZ0I3QWCyAExeeF638WR6QA2qdXGaouB3kqBGxdRTegUO5M2c8Ji6bkACXikEdW3
	 ap+4rXVZTXzbVcBq+1LgQ8heuzjG2gyHQPEBZDxFZYB9sMZtBMg7nQbB2fDPCl3tnE
	 LUNZ4mRIlcBIk0p2rlEGroySLpUw2sVMtNe456+4=
Date: Mon, 07 Dec 2026 10:24:01 -0800
To: mm-commits@vger.kernel.org,yanquanmin1@huawei.com,stable@vger.kernel.org,
	sj@kernel.org,jm5905938@gmail.com,kyuwon.cho@skku.edu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207151050.88453-2-sj@kernel.org>
References: <20261207151050.88453-2-sj@kernel.org>
Subject: + mm-damon-paddr-prevent-address-wrap-in-pageout-walks.patch added to mm-hotfixes-unstable branch
Message-Id: <20261207182402.559DF1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/damon/paddr: prevent address wrap in pageout walks
has been added to the -mm mm-hotfixes-unstable branch.  Its filename is
     mm-damon-paddr-prevent-address-wrap-in-pageout-walks.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-damon-paddr-prevent-address-wrap-in-pageout-walks.patch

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

mm-damon-paddr-prevent-address-wrap-in-pageout-walks.patch
mm-damon-paddr-prevent-address-wrap-in-lru-action-walks.patch
mm-damon-paddr-prevent-address-wrap-in-migration-walks.patch
mm-damon-paddr-prevent-address-wrap-in-stat-walks.patch

