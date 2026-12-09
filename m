Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795015;
	b=HglwZY732j0eCw/bfYMyPfmgx1Daqr7YL41FNrdHUEE6eBDX5Q9590dzhOrDHK92YSAi
	 4/9XxXcU0t5WIwl+pWN/MGbOEpffArRN0hdknt6/icLHQZlIgPnV0HzPsIAQLX3QUXqa3
	 QwpPTP+fv7nNHoOWwGcZ4W3khcBgGWmyPpnTGu47iiPeb9jknt5t6YUegBfPB2gr0r9B+
	 dZSAqVdU+fhpOdyXu21HwzuskkmAIwhM/3eYtOH35X4h41i/8o9G4beYYht2tHAkKvT0S
	 5aaOsi+YTOOaTtmdV6gt0yfLJXTYRZwAz+RlH/c/gG4NnwNOVq5BzrLUOg9FPD59CPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795015;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=XkzaeqWH1r/6WcSPCCIUYrI028O2VbChmk8AmmxTh4A=;
	b=Q75uhHWqDh3BzvJxio6NoU4kpshYSfeUbNhxr+ZBPw/TcA6G6vQlY/XlMrWXP7scsbLD
	 pIWgnEyRu5dPcmqlzZJ2Y7EvOsTHlJvormUD5PyvkLPkWikQAAxrZSgmGj8+lZAyAYGqq
	 Sy/o5eBBcP419xdwNQ5gB9dO280i69Kn7snAa2qqQg0UCBxsPSVUhStWrJJ/p7krxXaA1
	 xoq8Je874vtWXGtn8V6INGOgd16LwfY1chg1qBfzU+AgpwYRe7TdsTTdg1nh+nSF3tPD+
	 waMEQy9b7dRkkcfR8dNbQGx3FqQwg2shTwOHGUfUHzzkGeTopNH+AzvYcz4H9sXkvYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0wG5RZGm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCF0606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0wG5RZGm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FBB11F0092B;
	Wed,  9 Dec 2026 05:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795015;
	bh=XkzaeqWH1r/6WcSPCCIUYrI028O2VbChmk8AmmxTh4A=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0wG5RZGmc5I+jpvKcqImEa/j8kxLxWurcSh0ndTdR/aQQ4mTKF/EXDci4MQfIYsVW
	 +rDjbQo9VS48p7JPMuwVXWJHgjphqycdRhba7nYZI7GR02mJenbbHRct+08VniPbqu
	 raRTRl0kD5rPlCwNM8uJQWTQgYY8I/GQku7mEnME=
Date: Tue, 08 Dec 2026 21:43:35 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,shakeel.butt@linux.dev,
	rppt@kernel.org,roman.gushchin@linux.dev,qi.zheng@linux.dev,
	osalvador@suse.de,osalvador@kernel.org,nao.horiguchi@gmail.com,
	muchun.song@linux.dev,mt4022@columbia.edu,mhocko@kernel.org,
	linmiaohe@huawei.com,joshua.hahnjy@gmail.com,hannes@cmpxchg.org,
	fvdl@google.com,david@kernel.org,chris@chrisdown.name,
	baolin.wang@linux.alibaba.com,chengkaitao@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261106100521.30099-2-kaitao.cheng@linux.dev>
References: <20261106100521.30099-2-kaitao.cheng@linux.dev>
Subject: [merged mm-stable] mm-hugetlb_cma-fix-incorrect-hugetlb_cma_size-assignment-on-malformed-input.patch removed from -mm tree
Message-Id: <20261209054335.9FBB11F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb_cma: fix incorrect hugetlb_cma_size assignment on malformed input
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_cma-fix-incorrect-hugetlb_cma_size-assignment-on-malformed-input.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kaitao Cheng <chengkaitao@kylinos.cn>
Subject: mm/hugetlb_cma: fix incorrect hugetlb_cma_size assignment on malformed input
Date: Fri, 06 Nov 2026 18:05:18 +0800

Patch series "mm/hugetlb: Fix CMA parsing, flags and usage accounting",
v3.

This series fixes three independent HugeTLB issues reported by Sashiko
and includes a follow-up cleanup of NR_HUGETLB accounting.

Patch 1 rejects a global hugetlb_cma size following node-specific entries.
This prevents malformed input from overwriting valid per-node reservations
with an incorrectly parsed global size.

Patch 2 preserves persistent folio flags when a failed vmemmap restore
returns a folio to the pool. This retains CMA allocation tracking and
raw hardware poison information, while ensuring transient flags are
cleared before returning the folio.

Patch 3 retains the minimal NR_HUGETLB accounting fix, as suggested by
Muchun Song, to keep it straightforward to backport. It balances the
counter before freeing unused surplus folios during reservation
gathering or after a failed overcommit recheck.

Patch 4 moves NR_HUGETLB node accounting to the underlying folio state
transitions and separates it from memcg statistics. This cleans up
the accounting in the allocation and surplus cleanup paths.


This patch (of 4):

When hugetlb_cma contains a global size after node-specific entries,
cmdline_parse_hugetlb_cma() enters the global branch and reparses the
original parameter string. For hugetlb_cma=1:2G,4G, this interprets the
initial node ID as a one-byte global size and clears the 2 GiB reservation
recorded for node 1.

Global and node-specific formats cannot be mixed. Return -EINVAL when a
global entry follows a node-specific entry, before updating any settings.
This preserves the valid prefix, so the example retains node 1's 2 GiB
reservation and reports the malformed option.

Link: https://lore.kernel.org/20261106100521.30099-1-kaitao.cheng@linux.dev
Link: https://lore.kernel.org/20261106100521.30099-2-kaitao.cheng@linux.dev
Fixes: 38e719ab2673 ("hugetlb: support node specified when using cma for gigantic hugepages")
Signed-off-by: Kaitao Cheng <chengkaitao@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-10f40d3e-3feb-4622-9da8-1fedecb2d0e2
Acked-by: Muchun Song <muchun.song@linux.dev>
Reviewed-by: Oscar Salvador <osalvador@suse.de>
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
Cc: "Oscar Salvador (SUSE)" <osalvador@kernel.org>

 mm/hugetlb_cma.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/hugetlb_cma.c~mm-hugetlb_cma-fix-incorrect-hugetlb_cma_size-assignment-on-malformed-input
+++ a/mm/hugetlb_cma.c
@@ -165,6 +165,9 @@ static int __init cmdline_parse_hugetlb_
 		} else {
 			char *next;
 
+			if (s != p)
+				return -EINVAL;
+
 			tmp = memparse(p, &next);
 			if (*next == '%') {
 				if (tmp > 100) {
_

Patches currently in -mm which might be from chengkaitao@kylinos.cn are


