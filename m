Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795019;
	b=Hu6JRx44/ObaaQWWaQr/SKovsQPFp2yBUwCD0vVDIhxEZNI2Hn1ns4GMULj9d/AyVbqp
	 jDy9UB9r3hQKTLIv8Bwv4rZscoaSmJBUTg2hVpFHIYyR+ThGXizA0l04skoB7TUE+JEuh
	 E9JtD5QxLcaQUwdA8p+XW63SgAHmeOpdUaWlrfyqjRpjsiJTY/Ej214KtkrFrMwVAwMlS
	 qg06FfmewaMmCzXVknQrzwEFY89/WuIo5W1sJduri5Qd+gc7kjDxiX1kjec8tGCAgkGMV
	 qKVmkk66YkDp7pEEsGGgKqtSxhR2XkyjI4DtgOKd6ad4lP7LP3c98JGUd5JEpU6gfQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795019;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=q4W6cmhAS/80iXcaM5FwWhig3mzoXulkucocjfUmFz0=;
	b=DU+I7cO8hIFFPrqIIsx6rCv3059/s+Es4yQ438Q350YQUOxzK9L3mjyXZm8R8KZRK2aW
	 CU4NOnJqdQl7nABDd8C4Sq4A+qTnXNHG6aq5G0qwLYzjEB/XTB1s52TZxqX1JysWf0dpr
	 RlSQULWq6RqdcWRYMwoOBfm4W/M8BfbPGLzMgzvfymPq4Cgd8BATud3C6YFMvfau4IOoY
	 2CsTNtvQlEdcatUydCNcW42VeHv1HCHHWjJYO+Pr8RGNvsHkgHbJnC8yFMy7E31hLSVv8
	 +Uj8s3Nii+ACbzIL1ax/qaxj4huQEATRHT34N0ZZeLk/xbUX+D522DEsMBuGNfHhkLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2PRHp7Su;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDFB606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2PRHp7Su
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1C871F00936;
	Wed,  9 Dec 2026 05:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795018;
	bh=q4W6cmhAS/80iXcaM5FwWhig3mzoXulkucocjfUmFz0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=2PRHp7SuJrOS4JiPX7v6EtHxXN6/wfC5KJmjcYnAQpV8HKt4d9jrURQuMsXnLek6B
	 CLETHwiud1D/51TDoF+x3r+RCBYIy4mgfBSYZhElZPpooze6GU2ium+2U6ayPVZbMQ
	 oh9NQVRziBu/UH/TrAVR76fi79i7XcfhA3I2cZ34=
Date: Tue, 08 Dec 2026 21:43:38 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,shakeel.butt@linux.dev,
	rppt@kernel.org,roman.gushchin@linux.dev,qi.zheng@linux.dev,
	osalvador@suse.de,nao.horiguchi@gmail.com,muchun.song@linux.dev,
	mt4022@columbia.edu,mhocko@kernel.org,linmiaohe@huawei.com,
	joshua.hahnjy@gmail.com,hannes@cmpxchg.org,fvdl@google.com,david@kernel.org,
	chris@chrisdown.name,baolin.wang@linux.alibaba.com,chengkaitao@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261106100521.30099-4-kaitao.cheng@linux.dev>
References: <20261106100521.30099-4-kaitao.cheng@linux.dev>
Subject: [merged mm-stable] mm-hugetlb-fix-nr_hugetlb-accounting-for-unused-surplus-folios.patch removed from -mm tree
Message-Id: <20261209054338.C1C871F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: fix NR_HUGETLB accounting for unused surplus folios
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-fix-nr_hugetlb-accounting-for-unused-surplus-folios.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kaitao Cheng <chengkaitao@kylinos.cn>
Subject: mm/hugetlb: fix NR_HUGETLB accounting for unused surplus folios
Date: Fri, 06 Nov 2026 18:05:20 +0800

free_huge_folio() unconditionally decrements NR_HUGETLB, but freshly
allocated surplus folios can be freed before the counter has been
incremented.

This happens when alloc_surplus_hugetlb_folio() rejects a fresh folio
after its second surplus limit check. It also happens when
gather_surplus_pages() frees folios because a reservation cannot be
satisfied, or because concurrent pool changes leave excess folios
after the reservation succeeds.

These paths leave unmatched decrements, causing HugeTLB usage to be
underreported and potentially underflowing the counter.

Increment NR_HUGETLB before calling free_huge_folio() in both paths
to balance its unconditional decrement.

Link: https://patch.msgid.link/20261106100521.30099-4-kaitao.cheng@linux.dev
Fixes: 05d4532b60e3 ("memcg/hugetlb: add hugeTLB counters to memcg")
Signed-off-by: Kaitao Cheng <chengkaitao@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-860a3b8f-0b07-4cd5-a122-aa2288463bee
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Mani Tofigh <mt4022@columbia.edu>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Frank van der Linden <fvdl@google.com>
Cc: Chris Down <chris@chrisdown.name>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Qi Zheng <qi.zheng@linux.dev>

 mm/hugetlb.c |    8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

--- a/mm/hugetlb.c~mm-hugetlb-fix-nr_hugetlb-accounting-for-unused-surplus-folios
+++ a/mm/hugetlb.c
@@ -2140,6 +2140,8 @@ static struct folio *alloc_surplus_huget
 	if (h->surplus_huge_pages >= h->nr_overcommit_huge_pages) {
 		folio_set_hugetlb_temporary(folio);
 		spin_unlock_irq(&hugetlb_lock);
+		/* Balance the NR_HUGETLB decrement in free_huge_folio(). */
+		lruvec_stat_mod_folio(folio, NR_HUGETLB, pages_per_huge_page(h));
 		free_huge_folio(folio);
 		return NULL;
 	}
@@ -2384,9 +2386,13 @@ free:
 	/*
 	 * Free unnecessary surplus pages to the buddy allocator.
 	 * Pages have no ref count, call free_huge_folio directly.
+	 * These pages were not accounted in NR_HUGETLB, so balance the
+	 * decrement in free_huge_folio().
 	 */
-	list_for_each_entry_safe(folio, tmp, &surplus_list, lru)
+	list_for_each_entry_safe(folio, tmp, &surplus_list, lru) {
+		lruvec_stat_mod_folio(folio, NR_HUGETLB, pages_per_huge_page(h));
 		free_huge_folio(folio);
+	}
 	spin_lock_irq(&hugetlb_lock);
 
 	return ret;
_

Patches currently in -mm which might be from chengkaitao@kylinos.cn are


