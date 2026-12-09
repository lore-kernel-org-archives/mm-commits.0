Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795017;
	b=VvdnLrcmb+cSb2HFphi/B2ZfzfQ5X6Nx45jHkivOInE0Ww4wCSIBIaWpIkQmPPh65uPa
	 hxL0wElCgVYE1csWCz/7cSjlC6pDtlGNeqGuRcQro7rGpRRzgfQENEMdNXXJL/06O2cD5
	 6G74zgsjbxS1TJgfR2OR6EUKS0lhyG7luJFkzqUpabXnKv46uhBJrvZXr9psJjPYqLnHg
	 r8usSMWR+gXY+EsUmP0zMgCwY4HOitXm9vlBM+BC6+SXZzj5400+6OSkZdsEz9ygPzsyV
	 QfppyWWYCYtA+mZ3+wo13LlJDw2TX/megEjYUhsegud+VnkwuMmdw0j+7tCBD2XfTrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795017;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=nQ6svNVs+0AIaKYD94N+XAc6QumDMID+FJIG5M8XckA=;
	b=hJOIEq+laRrCMShF7tnAh+mzv2rJxX3t4qmZtyQx6UtNrXRyds1iqrMdUs1IjPVjr3Iz
	 U/LkKaJJQeLnQnjj+F/cA8ZuGlaVAFsj59GKHFGNbLUqu3kOU10RU9qy0pmnyNkArGzTt
	 K3l/vdTbqaHdSG+xDDuIzACXqkdfCxp/rVN3v4TfFcXa2xyAO+4fY9bXCjrCTca1TPwtL
	 5hwallmpjb18CMc1vprbUQbeFJYucjD5FCoHoTYyP6m5/exGO0E+kaW1EO18DlEnhlj50
	 CGc+WKBXuWNZMNS80LF8wZrU33twmis8fnX/AQf4dA9D9E0Uuk/ZtxIE9f8TLhUjzzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JiPf6avu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6732A606A31D;
	Wed,  9 Dec 2026 05:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JiPf6avu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 383F61F0092B;
	Wed,  9 Dec 2026 05:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795017;
	bh=nQ6svNVs+0AIaKYD94N+XAc6QumDMID+FJIG5M8XckA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=JiPf6avuG6WMXwCD7st5E7LvAUR9PbQJ/cLoMl5A9B3/JC2cDvZ13mKOaHcSaKbh/
	 Vt3u5stnKf5K707Y3tgf9ftZdx/07i0R/4YgQymMmmLfPrZtJChJdkYmqmt7nYJ4KL
	 eLVdomE0L1IiqkK7rwqVuXs70vMhnb8JQ2EkQqe0=
Date: Tue, 08 Dec 2026 21:43:36 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,stable@vger.kernel.org,
	shakeel.butt@linux.dev,rppt@kernel.org,roman.gushchin@linux.dev,
	qi.zheng@linux.dev,osalvador@suse.de,nao.horiguchi@gmail.com,
	muchun.song@linux.dev,mt4022@columbia.edu,mhocko@kernel.org,
	linmiaohe@huawei.com,joshua.hahnjy@gmail.com,hannes@cmpxchg.org,
	fvdl@google.com,david@kernel.org,chris@chrisdown.name,
	baolin.wang@linux.alibaba.com,chengkaitao@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261106100521.30099-3-kaitao.cheng@linux.dev>
References: <20261106100521.30099-3-kaitao.cheng@linux.dev>
Subject: [merged mm-stable] mm-hugetlb-preserve-persistent-flags-when-returning-folios-to-the-pool.patch removed from -mm tree
Message-Id: <20261209054337.383F61F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: preserve persistent flags when returning folios to the pool
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-preserve-persistent-flags-when-returning-folios-to-the-pool.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kaitao Cheng <chengkaitao@kylinos.cn>
Subject: mm/hugetlb: preserve persistent flags when returning folios to the pool
Date: Fri, 06 Nov 2026 18:05:19 +0800

add_hugetlb_folio() returns a folio to the HugeTLB pool when vmemmap
restoration fails. It clears folio->private and restores only
HPG_vmemmap_optimized, losing other flags that must survive the rollback.

Clearing HPG_cma causes a later free to bypass the CMA release path,
leaving the CMA allocation bitmap set. Clearing HPG_raw_hwp_unreliable
loses the indication that the locations of poisoned subpages are unknown,
undermining the checks that prevent freeing or unpoisoning such folios.

Preserve the existing flags instead of resetting folio->private. Callers
already clear HPG_restore_reserve, HPG_migratable and HPG_freed before
returning a folio to the pool. Clear HPG_temporary in free_huge_folio()
before attempting to free a temporary folio, so a failed vmemmap restore
does not leave that flag set on a folio returned as surplus.

Add a VM_WARN_ON_ONCE_FOLIO() check for flags other than
HPG_vmemmap_optimized, HPG_raw_hwp_unreliable and HPG_cma to detect
incomplete transient flag cleanup.

akpm: add cc:stable to this because the later "mm/hugetlb: clear the
hugetlb flag before leaking a hwpoisoned folio" series requires these
changes.

Link: https://patch.msgid.link/20261106100521.30099-3-kaitao.cheng@linux.dev
Fixes: 161df60e9e89 ("mm, hwpoison, hugetlb: support saving mechanism of raw error pages")
Fixes: d2d786714080 ("mm/hugetlb: enable bootmem allocation from CMA areas")
Signed-off-by: Kaitao Cheng <chengkaitao@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-5363eb09-9c3c-4f8b-9f3c-a998a8c4b258
Suggested-by: David Hildenbrand <david@kernel.org>
Suggested-by: Muchun Song <muchun.song@linux.dev>
Suggested-by: Zi Yan <ziy@nvidia.com>
Acked-by: Muchun Song <muchun.song@linux.dev>
Acked-by: Zi Yan <ziy@nvidia.com>
Acked-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Mani Tofigh <mt4022@columbia.edu>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Frank van der Linden <fvdl@google.com>
Cc: Chris Down <chris@chrisdown.name>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |   10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-preserve-persistent-flags-when-returning-folios-to-the-pool
+++ a/mm/hugetlb.c
@@ -1450,6 +1450,12 @@ void add_hugetlb_folio(struct hstate *h,
 
 	lockdep_assert_held(&hugetlb_lock);
 
+	/* Callers must clear transient flags before returning to the pool. */
+	VM_WARN_ON_ONCE_FOLIO((unsigned long)folio->private &
+			      ~(BIT(HPG_vmemmap_optimized) |
+				BIT(HPG_raw_hwp_unreliable) |
+				BIT(HPG_cma)), folio);
+
 	INIT_LIST_HEAD(&folio->lru);
 	h->nr_huge_pages++;
 	h->nr_huge_pages_node[nid]++;
@@ -1460,9 +1466,6 @@ void add_hugetlb_folio(struct hstate *h,
 	}
 
 	__folio_set_hugetlb(folio);
-	/* Clear all folio->private flags except hugetlb_vmemmap_optimized. */
-	folio->private = NULL;
-	folio_set_hugetlb_vmemmap_optimized(folio);
 
 	arch_clear_hugetlb_flags(folio);
 	enqueue_hugetlb_folio(h, folio);
@@ -1750,6 +1753,7 @@ void free_huge_folio(struct folio *folio
 		h->resv_huge_pages++;
 
 	if (folio_test_hugetlb_temporary(folio)) {
+		folio_clear_hugetlb_temporary(folio);
 		remove_hugetlb_folio(h, folio, false);
 		spin_unlock_irqrestore(&hugetlb_lock, flags);
 		update_and_free_hugetlb_folio(h, folio, true);
_

Patches currently in -mm which might be from chengkaitao@kylinos.cn are


