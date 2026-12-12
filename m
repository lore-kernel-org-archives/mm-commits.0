Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065514;
	b=twiIwZgZGizBapEAGiM2ZTm8UtKjv0Pcb033JsVB/TpSwXnqcf5mwqmNQsOvguScD4lT
	 ClwweMzrl2gF9VMwrN4pdh9AdkT4coatpAfzZEiM2Ek1JwlcGTi8wbvk8qfMlcIcw1Fx2
	 tKufwsCKajmj7IF27YreH2odhYHDPHbbI2p0r5fgaGNSb2Qaw/q25+dw0sm3HP3668mns
	 XhdWQo6yJGfZVHK7groAIu2c15qOWIjTrJZe+hLtAWgLGMGz7l0I3Uq6YccKa1Rjs/AWb
	 N2S0kAAraJBwc3dzQkkyjkqWQamscEcIMb3ZJZth+iQgYnny/FWsf+Ois0QRJQ/UZmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065514;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=iNW/fsmtW6xOT82a7QZUT8508Snw6LVGhkhqGJdJwfI=;
	b=qsesNoVJ5vJ9Qg9PyNYP+/onsWYpA0a6Dns9ivkRiFJO2QXXC6OS34ojUvon2HlBgCWu
	 7TVA2Pmi5V83iBmj90Pnn2g4HvrYC8qS3aZc83CrbwphoLVlmp7HHQQwR6NDPWPFu6m/5
	 EDmQ2HLgUNwLTC2aoKrQCN+WP6/LAaD2tmsHhpVzD3xonGRlzRMtnBX1Y3VQP12l2EVdw
	 1KSlc3zTxCuouBSPLM7PihSsQhL6qzKn3KybxtponRYt5jaMCsVZPi8DjDDshZ7Y1kYZj
	 vAunQ4UAHaOmmeOoxiX8Uv1Rc296Tlq8TEDpxQYLPDLjM/LCVWVCsmAjPbWiZY5X4mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=z4TIVwby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE034606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=z4TIVwby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A6891F01565;
	Sat, 12 Dec 2026 08:51:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065514;
	bh=iNW/fsmtW6xOT82a7QZUT8508Snw6LVGhkhqGJdJwfI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=z4TIVwbyZyAN4/cqPl3N/pih3upElnY3kP8TXCi1Y0NoCSowodgAeDZ/DYSmkHp9c
	 78wErS2YO3tdLP2S2oxi0g2gxCll038YP8/NcHTyR6N4H8scdux4r6upFL1I3opvk/
	 tfdXOjY+OpMgwt3wF2acjkBjZczoV7jyJDNEeH5Q=
Date: Sat, 12 Dec 2026 00:51:53 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129191416.92575-4-sj@kernel.org>
References: <20261129191416.92575-4-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-vaddr-implement-sz_filter_passed-for-migrate_hotcold-action.patch removed from -mm tree
Message-Id: <20261212085154.3A6891F01565@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/vaddr: implement sz_filter_passed for migrate_{hot,cold} action
has been removed from the -mm tree.  Its filename was
     mm-damon-vaddr-implement-sz_filter_passed-for-migrate_hotcold-action.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/vaddr: implement sz_filter_passed for migrate_{hot,cold} action
Date: Sun, 29 Nov 2026 11:14:11 -0800

Support of DAMOS ops filter and sz_filter_passed support is up to each
operation set.  DAMON_VADDR supports both for only damos_stat action.
It intentionally does not support those for madvise-based actions
because applying filters could make it unnecessarily complicated and
expensive.  The vaddr implementation of migrate_{hot,cold} action does
support DAMOS ops filters but sz_filter_passed.  There is no real reason
to not support sz_filter_passed.  Add the support.

Pass the sz_filter_passed pointer to the filter applying logic and
accumulate the number.

Link: https://patch.msgid.link/20261129191416.92575-4-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-986e8b64-8e65-4e32-970f-4d3ebdf8206e
Tested-by: Enze Li <lienze@kylinos.cn>
  Link: https://lore.kernel.org/b3c2c706-03fc-4f10-9a71-4afb213d0901@kylinos.cn
Reviewed-by: Enze Li <lienze@kylinos.cn>

 mm/damon/vaddr.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/mm/damon/vaddr.c~mm-damon-vaddr-implement-sz_filter_passed-for-migrate_hotcold-action
+++ a/mm/damon/vaddr.c
@@ -776,6 +776,7 @@ static bool damos_va_filter_out(struct d
 struct damos_va_migrate_private {
 	struct list_head *migration_lists;
 	struct damos *scheme;
+	unsigned long *sz_filter_passed;
 };
 
 /*
@@ -849,6 +850,7 @@ static int damos_va_migrate_pmd_entry(pm
 	struct damos_va_migrate_private *priv = walk->private;
 	struct list_head *migration_lists = priv->migration_lists;
 	struct damos *s = priv->scheme;
+	unsigned long *sz_filter_passed = priv->sz_filter_passed;
 	struct folio *folio;
 	spinlock_t *ptl;
 	pte_t *start_pte, *pte, ptent;
@@ -867,6 +869,7 @@ static int damos_va_migrate_pmd_entry(pm
 		s->last_applied = folio;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, NULL, pmd))
 			goto huge_out;
+		*sz_filter_passed += folio_size(folio);
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
 				migration_lists);
 huge_out:
@@ -897,6 +900,7 @@ huge_out:
 		s->last_applied = folio;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, pte, NULL))
 			continue;
+		*sz_filter_passed += folio_size(folio);
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
 				migration_lists);
 	}
@@ -975,6 +979,7 @@ static unsigned long damos_va_migrate(st
 	priv.migration_lists = kmalloc_objs(*priv.migration_lists, nr_dests);
 	if (!priv.migration_lists)
 		return 0;
+	priv.sz_filter_passed = sz_filter_passed;
 
 	for (int i = 0; i < nr_dests; i++)
 		INIT_LIST_HEAD(&priv.migration_lists[i]);
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

