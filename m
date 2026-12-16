Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381591;
	b=OrXj7kw4W1pxyoJQyPUJB2BBpu/88LjdlqGUoaQWH2/hJEpMcnuXX1zfzLBoCocJJLSg
	 1qljw//im+zunvurq5yurAysol4dSDXUP3KPTiHuB/yqo9sJJq7dETbcgyJZL7dGbFsM8
	 eN8UpUyW5njhBjpUMmuEZ3j1RwNDVKXMkpE9PER9TdiKVnD+XqXc+Pm7NfEz8rni0so1H
	 iqkDhubA5dVHahOL34CH0xDiVcGCNC2jNjASC8U4nVA6EVtRfkrfmSg3SS/732D0uZ5DT
	 G4BTe4jVvgBC5nsOVWuco3QliZecpgy+mEI3PXJDQPt1zSzej9x5QJde8DkmbCWTYew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381591;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=lnB+jixI//FJtvFSHOq0ijvjJFzoXNQzgo8NdpMmeTA=;
	b=5DsoO7usIu7LVl6fipNRCAeQYafhohSEuc90Cyfw2kj+/ORTpQWSdisCL5m14u7kvJrk
	 GI01HeH5cW44eDlPIeCfzwQ5aOdfOXAR2jXP9VFtnQL/axWm9/LdrYNvarBH+5MYVTvYq
	 QTsCjQTt5B5u4UiKsr2VdS7504cwQccAyhthiMEiuOvJzJZZHslPm2RmI1YzKPm6zrwPM
	 aYN6iH0X+ddShteSN1qCOv+XFrgJ//H0Q9JwP0V2KyFUv6iRr+yeUUqgLsIuy69D+EHwR
	 3iiLthXLN528epkDHBPYNEUslqZh3lHy6cmj40P1Sw/pMBj9No4MKpkB3OBTLQmideA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2icIPGGj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62044606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2icIPGGj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C2D51F01565;
	Wed, 16 Dec 2026 00:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381591;
	bh=lnB+jixI//FJtvFSHOq0ijvjJFzoXNQzgo8NdpMmeTA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=2icIPGGjZ0Adpg/M7TwzCtP5a1du0fIq2y7+Yfz4FFYrkz29GCys6iK99+JVVcleC
	 8PXEeke1c++4yBv9AP8L3eEd0qf4j7zgFHfzEPWroz2kgx53JseU14HF1dH+SVCzBw
	 YfPfBgqnmwGPf7QANe9SYX0IyfXbxXKwzjxVIfAs=
Date: Tue, 15 Dec 2026 16:39:50 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,osalvador@suse.de,
	muchun.song@linux.dev,david@kernel.org,lienze@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261128133954.87349-1-enze.li@linux.dev>
References: <20261128133954.87349-1-enze.li@linux.dev>
Subject: [merged mm-stable] mm-hugetlb-use-account_new_hugetlb_folio-in-add_hugetlb_folio.patch removed from -mm tree
Message-Id: <20261216003951.2C2D51F01565@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: use account_new_hugetlb_folio() in add_hugetlb_folio()
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-use-account_new_hugetlb_folio-in-add_hugetlb_folio.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Enze Li <lienze@kylinos.cn>
Subject: mm/hugetlb: use account_new_hugetlb_folio() in add_hugetlb_folio()
Date: Sat, 28 Nov 2026 21:39:54 +0800

Every other place that accounts a new huge page already calls
account_new_hugetlb_folio(), and add_hugetlb_folio() was the odd one out,
still open-coding the same two increments.  Swap it over.

No functional change intended.

Link: https://patch.msgid.link/20261128133954.87349-1-enze.li@linux.dev
Signed-off-by: Enze Li <lienze@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Muchun Song <muchun.song@linux.dev>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>

 mm/hugetlb.c |   32 ++++++++++++++------------------
 1 file changed, 14 insertions(+), 18 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-use-account_new_hugetlb_folio-in-add_hugetlb_folio
+++ a/mm/hugetlb.c
@@ -1251,6 +1251,19 @@ bool __vma_private_lock(struct vm_area_s
 		is_vma_resv_set(vma, HPAGE_RESV_OWNER);
 }
 
+static void account_new_hugetlb_folio(struct hstate *h, struct folio *folio)
+{
+	const int nid = folio_nid(folio);
+
+	lockdep_assert_held(&hugetlb_lock);
+	h->nr_huge_pages++;
+	h->nr_huge_pages_node[nid]++;
+	if (folio_test_hugetlb_temporary(folio)) {
+		h->temporary_huge_pages++;
+		h->temporary_huge_pages_node[nid]++;
+	}
+}
+
 void hugetlb_dup_vma_private(struct vm_area_struct *vma)
 {
 	VM_WARN_ON_ONCE_VMA(!vma_is_hugetlb(vma), vma);
@@ -1532,8 +1545,7 @@ void add_hugetlb_folio(struct hstate *h,
 				BIT(HPG_cma)), folio);
 
 	INIT_LIST_HEAD(&folio->lru);
-	h->nr_huge_pages++;
-	h->nr_huge_pages_node[nid]++;
+	account_new_hugetlb_folio(h, folio);
 
 	if (adjust_surplus) {
 		h->surplus_huge_pages++;
@@ -1902,22 +1914,6 @@ void free_huge_folio(struct folio *folio
 		kfree(spool);
 }
 
-/*
- * Must be called with the hugetlb lock held
- */
-static void account_new_hugetlb_folio(struct hstate *h, struct folio *folio)
-{
-	const int nid = folio_nid(folio);
-
-	lockdep_assert_held(&hugetlb_lock);
-	h->nr_huge_pages++;
-	h->nr_huge_pages_node[nid]++;
-	if (folio_test_hugetlb_temporary(folio)) {
-		h->temporary_huge_pages++;
-		h->temporary_huge_pages_node[nid]++;
-	}
-}
-
 void init_new_hugetlb_folio(struct folio *folio)
 {
 	__folio_set_hugetlb(folio);
_

Patches currently in -mm which might be from lienze@kylinos.cn are


