Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065513;
	b=JWCEV8p1mG1gORgoiLN1okQayYzwUkT2TrDEVe9vBQzsSXrmiS4hdYI8fvVcbU1ioq9V
	 HI0xRKmxml3ip73AsSGTUcUAc1Vx3kQcCG1jJxg9FmC5srnhR58/iMx6TwmOLvBi7PLbv
	 eL/CjJ0NGS6fApxo6QClxW5JH/7ippVp1PrFPmFJR5MBSWCnsZSOWVSuATEXqBaqgYsbN
	 TkgowXgWQ99CMzZeD1zJgNp77bbT3arFMQdnQSQeC7l3Qes1z6y8hZS1/aV+yO/Hx1np6
	 RaGUe8t2OtIFwPj2vPF+9Gesybat67+PfVvAv8vpWGSUWsI7vNUM/49Zm74pUSLIB1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065513;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=WaYH2AGYf0Mvzol6lPyVdCOV4up8WkWb9+tdlnv85AQ=;
	b=gAB2RPyvnlEHWKSKA+D3o52Q+QrEVEMVWWy1rb9jTggRuBuOSQI5WJ1kgMghPhWh+LS2
	 F4qZGV+MomAYfoBBuf6awIW1c8sO/3YYrvqkRhhCFjF9DKCu4/mYjNDK467OGqbgQ/B9B
	 CQ93saziUlEg9gO0m+Bxw6P7jP1BaXNcXTvhrcKmYBP7CqPfiQpDkT9Qugm9xqgTBsWSG
	 w1c7bkkP/Tg5V0C55VDvHTNcFGQwB6FRFwRFHLivEBLil1/SZQvXdxwclwUpsUcmUjkvl
	 YNenOnJWKILpsKFvg775GwH4xrNQGxAicx+bqgP9blOlP7DEpB0zjjTPukRQo9rLmSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0YZEpSq6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C56B606A33A
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0YZEpSq6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB44D1F00936;
	Sat, 12 Dec 2026 08:51:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065513;
	bh=WaYH2AGYf0Mvzol6lPyVdCOV4up8WkWb9+tdlnv85AQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0YZEpSq698g+39sbBft4uNSsb62qtZOEI9/7u6gKMQL8gBC+WCExO5n8c9Myo6/J9
	 z6Kc2b+YrWaVffjCDLFkd6Kh5rA2PJaxRxm261dpfzXKyBrn2/VoJSuLkzybeF02x4
	 4lomw5NTSZVhVidktu4p6kP8kSA8htc2+ik8UNV4=
Date: Sat, 12 Dec 2026 00:51:52 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129191416.92575-3-sj@kernel.org>
References: <20261129191416.92575-3-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-vaddr-use-damos-last_applied-for-migrate-action.patch removed from -mm tree
Message-Id: <20261212085152.EB44D1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/vaddr: use damos->last_applied for migrate action
has been removed from the -mm tree.  Its filename was
     mm-damon-vaddr-use-damos-last_applied-for-migrate-action.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/vaddr: use damos->last_applied for migrate action
Date: Sun, 29 Nov 2026 11:14:10 -0800

To avoid applying the same DAMOS action multiple times to folios that
are located across adjacent regions, damos->last_applied was introduced.
DAMOS_MIGRATE_{HOT,COLD} action support in vaddr is not utilizing it.
Use it to avoid unnecessarily applying the same action to the same folio
multiple times.

Link: https://patch.msgid.link/20261129191416.92575-3-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Enze Li <lienze@kylinos.cn>

 mm/damon/vaddr.c |   18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

--- a/mm/damon/vaddr.c~mm-damon-vaddr-use-damos-last_applied-for-migrate-action
+++ a/mm/damon/vaddr.c
@@ -837,6 +837,12 @@ check_nid:
 	list_add(&folio->lru, &migration_lists[i]);
 }
 
+static inline bool damos_va_invalid_folio(struct folio *folio,
+		struct damos *s)
+{
+	return !folio || folio == s->last_applied;
+}
+
 static int damos_va_migrate_pmd_entry(pmd_t *pmd, unsigned long addr,
 		unsigned long next, struct mm_walk *walk)
 {
@@ -856,8 +862,9 @@ static int damos_va_migrate_pmd_entry(pm
 		if (!pmd_present(pmde))
 			goto huge_out;
 		folio = vm_normal_folio_pmd(walk->vma, addr, pmde);
-		if (!folio)
+		if (damos_va_invalid_folio(folio, s))
 			goto huge_out;
+		s->last_applied = folio;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, NULL, pmd))
 			goto huge_out;
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
@@ -885,6 +892,9 @@ huge_out:
 			continue;
 		page_idx = folio_page_idx(folio, pte_page(ptent));
 		nr = folio_nr_pages(folio) - page_idx;
+		if (damos_va_invalid_folio(folio, s))
+			continue;
+		s->last_applied = folio;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, pte, NULL))
 			continue;
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
@@ -993,12 +1003,6 @@ struct damos_va_stat_private {
 	unsigned long *sz_filter_passed;
 };
 
-static inline bool damos_va_invalid_folio(struct folio *folio,
-		struct damos *s)
-{
-	return !folio || folio == s->last_applied;
-}
-
 static int damos_va_stat_pmd_entry(pmd_t *pmd, unsigned long addr,
 		unsigned long next, struct mm_walk *walk)
 {
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

