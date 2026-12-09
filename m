Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794999;
	b=3nblZUu+EYLXjASe+VvlWJdGTUVl89fwYvQKIQ1yXqmklNDO4hRybUk564yKv59F0qmk
	 NxW7GZ9QRnvqxxb+Uf6ppr7v79R1n3ja7kf8PGPnWKVxptF8JvkdrC/bKUuSnK3ZBD+cu
	 hiOoJLMSVvRxdkJvboJbvwgaYPCY0sSXphhBjJVHnBkQuNuZtX3swwOiADl5q+XZWgO+4
	 2hwYLUCN8b/tT7FgDbqySlCwgmVQrwu/W1dg6cK1aNLB7VH7iulP+DYnve4qStjBzdI37
	 x2t/IQ1rRytShyIwotYz6G738+T359RW23YnMXTwm4QAVKQBMzuJROKeyFDHZAW+PQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794999;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=TiuAyC4CtNVD+ak/g+YpdY0cvjH3cxd8/iltMV4wB5s=;
	b=Ik+aZMIo4rkZ5DXAVMqB16MoqBUXISfZFzEWM4nspYOVHahXmdeZOWd3RIygtT61DwG3
	 p8wgNjW7quahdn9KAQi5n0KRvXqLW28ariceIYi7Dx8NZYZq+JGnLUWXgRUd14dJX1k9q
	 i/7zq4/nT+76Bvodv9GcyZDEo9Nd7f+Y5gX9+ARdPs7un7j3ucphUY7+p9wjCe3yCAt9u
	 BczG0D7nyGLuwXcRADcG6NuNytxV0qxbNBN+6QFL1Zy5gVLPA/QT2mauKvGJQK+TxHesU
	 BRQoNQRSgmwCnlwcCLwntQWRRptkOEWI+BWWUMDBjFswf+p2FUB9LNZaBK7eXge250A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vXl+SgEi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A456E606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vXl+SgEi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F66F1F0092B;
	Wed,  9 Dec 2026 05:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794999;
	bh=TiuAyC4CtNVD+ak/g+YpdY0cvjH3cxd8/iltMV4wB5s=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=vXl+SgEi4qq89EpP6QT2vIdaiHllLTGPZ4PAT9fbKCsHv1UxqZzlI7PWJvMkDBKKB
	 EEhtRdKlEisNs7JfTHIrAViQSxYkoWmHrGjkt94CTxVZ7e+xvVudbQ4loS54aLWQb0
	 YHReMC8zziKvZs2VNSV5pxaThpw9IlNlmI9X8U5o=
Date: Tue, 08 Dec 2026 21:43:19 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,sh@gentwo.org,
	ruanjinjie@huawei.com,manuelebnerli@mailbox.org,lienze@kylinos.cn,
	jaeyeon.lee.dev@gmail.com,bijan311@gmail.com,adrianhuang0701@gmail.com,
	jm5905938@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261102150757.93058-6-sj@kernel.org>
References: <20261102150757.93058-6-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-pvaddr-skip-folios-already-on-the-migration-target-node.patch removed from -mm tree
Message-Id: <20261209054319.6F66F1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/{p,v}addr: skip folios already on the migration target node
has been removed from the -mm tree.  Its filename was
     mm-damon-pvaddr-skip-folios-already-on-the-migration-target-node.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Aveline Noir <jm5905938@gmail.com>
Subject: mm/damon/{p,v}addr: skip folios already on the migration target node
Date: Mon, 02 Nov 2026 07:07:52 -0800

While measuring DAMOS migration overhead, I found that the target_nid
path isolates folios already on the target node, then puts them back on
the LRU without migrating them.

Skip them before isolation in vaddr and paddr, as the vaddr explicit
destinations path already does.

In a synthetic same-node fvaddr test on a two-node x86-64 KVM guest (8
interleaved runs per kernel), guest-kernel cycles fell by about 29% with
4 KiB regions and 90% with 16 MiB regions. Median kdamond CPU time fell
by about 76% with 16 MiB regions, with no clear change with 4 KiB
regions.

Link: https://patch.msgid.link/20261102150757.93058-6-sj@kernel.org
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Bijan Tabatabai <bijan311@gmail.com>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>
Cc: Enze Li <lienze@kylinos.cn>
Cc: Jaeyeon Lee <jaeyeon.lee.dev@gmail.com>
Cc: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: "Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>
Cc: "Shubhang Kaushik (Ampere)" <sh@gentwo.org>

 mm/damon/paddr.c |    2 ++
 mm/damon/vaddr.c |   18 ++++++++++--------
 2 files changed, 12 insertions(+), 8 deletions(-)

--- a/mm/damon/paddr.c~mm-damon-pvaddr-skip-folios-already-on-the-migration-target-node
+++ a/mm/damon/paddr.c
@@ -368,6 +368,8 @@ static unsigned long damon_pa_migrate(st
 		else
 			*sz_filter_passed += folio_size(folio) / addr_unit;
 
+		if (folio_nid(folio) == s->target_nid)
+			goto put_folio;
 		if (!folio_isolate_lru(folio))
 			goto put_folio;
 		node_stat_add_folio(folio, NR_ISOLATED_ANON +
--- a/mm/damon/vaddr.c~mm-damon-pvaddr-skip-folios-already-on-the-migration-target-node
+++ a/mm/damon/vaddr.c
@@ -786,14 +786,15 @@ struct damos_va_migrate_private {
  */
 static void damos_va_migrate_dests_add(struct folio *folio,
 		struct vm_area_struct *vma, unsigned long addr,
-		struct damos_migrate_dests *dests,
+		struct damos *s,
 		struct list_head *migration_lists)
 {
+	struct damos_migrate_dests *dests = &s->migrate_dests;
 	pgoff_t ilx;
 	int order;
 	unsigned int target;
 	unsigned int weight_total = 0;
-	int i;
+	int i, nid;
 
 	/*
 	 * If dests is empty, there is only one migration list corresponding
@@ -801,7 +802,8 @@ static void damos_va_migrate_dests_add(s
 	 */
 	if (!dests->nr_dests) {
 		i = 0;
-		goto isolate;
+		nid = s->target_nid;
+		goto check_nid;
 	}
 
 	order = folio_order(folio);
@@ -821,12 +823,13 @@ static void damos_va_migrate_dests_add(s
 			break;
 		target -= dests->weight_arr[i];
 	}
+	nid = dests->node_id_arr[i];
 
+check_nid:
 	/* If the folio is already in the right node, don't do anything */
-	if (folio_nid(folio) == dests->node_id_arr[i])
+	if (folio_nid(folio) == nid)
 		return;
 
-isolate:
 	if (!folio_isolate_lru(folio))
 		return;
 	node_stat_add_folio(folio, NR_ISOLATED_ANON +
@@ -840,7 +843,6 @@ static int damos_va_migrate_pmd_entry(pm
 	struct damos_va_migrate_private *priv = walk->private;
 	struct list_head *migration_lists = priv->migration_lists;
 	struct damos *s = priv->scheme;
-	struct damos_migrate_dests *dests = &s->migrate_dests;
 	struct folio *folio;
 	spinlock_t *ptl;
 	pte_t *start_pte, *pte, ptent;
@@ -858,7 +860,7 @@ static int damos_va_migrate_pmd_entry(pm
 			goto huge_out;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, NULL, pmd))
 			goto huge_out;
-		damos_va_migrate_dests_add(folio, walk->vma, addr, dests,
+		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
 				migration_lists);
 huge_out:
 		spin_unlock(ptl);
@@ -883,7 +885,7 @@ huge_out:
 			continue;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, pte, NULL))
 			continue;
-		damos_va_migrate_dests_add(folio, walk->vma, addr, dests,
+		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
 				migration_lists);
 		page_idx = folio_page_idx(folio, pte_page(ptent));
 		nr = folio_nr_pages(folio) - page_idx;
_

Patches currently in -mm which might be from jm5905938@gmail.com are

mm-damon-paddr-add-kunit-tests-for-addr_unit-conversion.patch
mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout.patch
mm-damon-core-skip-apply_probes-when-no-probes-are-installed.patch
selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds.patch
mm-hugetlb-serialize-subpool-release-with-folio-reserve-restoration.patch

