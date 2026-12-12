Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065617;
	b=nWFR0S5i2jSUmgfdq2Y4N5ar9cpY/fgKsAAN2j2fqmAWLikRVcmWkyx7JTCYVyOLdnVs
	 vJjOVQoP06wfWIqIX2dLnzDYRv+qMrcRrRfEvNEEAIXo+LMtJkzMABdGlLeYPbIBmYBcO
	 zQYHwjWCAIAMpEgk21kHERipAOyG85CLy9iZ23QlMhlQNRfqPqzpeXXu9jizmGeEr6Sre
	 ic6ryIuinlpSMuDf1c/VHM5Rjt6AX1N8aTbyxjNtT3tyJwkbdd4w3I3GH/GWwyQ5+Famp
	 GXrwoSo41fnPMREFC7cd3/5ONmr3fzCmhvUWHYQZ0baap9MNceab3gicAMF9tLnwknw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065617;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ZijhubNpOFMAq3FK10SVDPkpKI5HrWvjbk9tdZiz30k=;
	b=DeotTUkrpPrnckiv7fgSMsxu5o1kiwpie1Me7L6WDtELe70q2dX5MR3Q8QLGyUjiTRJl
	 5nuajHKu8WFECIyzKkFNDCdKkCYd1eQ2tvQ65NRBMkVzAu6kyyeXyQCaN7Jfrzhl1cL2/
	 LvzUN++4aum4gYEbS1tG6I+jQ2Vlrnhz3h3TVCR7EJEjQOr42l+sOtACHhUO0T+brlpG4
	 xKYcX4XYbgKnlnbWVlSuL5zgwfMCTn7PUaIigj/QMsHEAA5e3tSbfTmImxytZXpSe2VWh
	 0dDadXtou2jCzHvzzDTtJarIWzmhCGV7TdLEnK/FX9acRM3HhgbEQTvR23yupEjA3jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AfplsHuM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2755F60A2601
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AfplsHuM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D38F11F0156D;
	Sat, 12 Dec 2026 08:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065617;
	bh=ZijhubNpOFMAq3FK10SVDPkpKI5HrWvjbk9tdZiz30k=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=AfplsHuMIQQOhfn8E/BYeQeGYM3Yzzt8KMDW4cu2FTMue6B6tAo89NUrkYdm136cE
	 oLag1UrFD8YtI9DYmYE+7ZK3/eRpsi1QOLlQ3l6o8ShSrgXBXxYo3han7zOOpgF0Jz
	 GAGoc1xN+b6tc3PCI5+biWm4s0I2z66DaA2i8RiY=
Date: Sat, 12 Dec 2026 00:53:36 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,yosry@kernel.org,
	xlpang@linux.alibaba.com,usama.arif@linux.dev,shakeel.butt@linux.dev,
	ryncsn@gmail.com,roman.gushchin@linux.dev,qi.zheng@linux.dev,
	nphamcs@gmail.com,muchun.song@linux.dev,mkoutny@suse.com,mhocko@kernel.org,
	hannes@cmpxchg.org,gourry@gourry.net,david@kernel.org,david@fromorbit.com,
	chengming.zhou@linux.dev,baolin.wang@linux.alibaba.com,
	qinyuntan@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123105334.2524066-5-qinyuntan@linux.alibaba.com>
References: <20261123105334.2524066-5-qinyuntan@linux.alibaba.com>
Subject: [merged mm-stable] mm-zswap-mark-the-zswap-shrinker-shrinker_nonslab.patch removed from -mm tree
Message-Id: <20261212085336.D38F11F0156D@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: zswap: mark the zswap shrinker SHRINKER_NONSLAB
has been removed from the -mm tree.  Its filename was
     mm-zswap-mark-the-zswap-shrinker-shrinker_nonslab.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Qinyun Tan <qinyuntan@linux.alibaba.com>
Subject: mm: zswap: mark the zswap shrinker SHRINKER_NONSLAB
Date: Mon, 23 Nov 2026 18:53:34 +0800

With kmem accounting disabled (cgroup.memory=nokmem), memcg reclaim
never invokes the zswap shrinker: a cgroup under memory pressure does
not write back its own zswapped pages to make room; they are only
written back by global reclaim or once the global pool limit kicks in.

The zswap shrinker is registered memcg-aware but without
SHRINKER_NONSLAB, so under nokmem it is treated as a slab shrinker:
before commit 03375203e1da ("mm: do not allocate shrinker info with
cgroup.memory=nokmem") it was skipped by the !memcg_kmem_online()
check in shrink_slab_memcg(); since that commit it is demoted to
non-memcg-aware at registration.  But the zswap shrinker is not a slab
shrinker: it tracks zswap entries and resolves the owning memcg from
the folio's objcg, independent of kmem accounting.

This was noticed by Michal during review of the patch "mm/list_lru:
don't copy stale shrinker id from non-memcg-aware shrinkers".

Mark it SHRINKER_NONSLAB so it keeps its memcg awareness and runs
under memcg reclaim with nokmem.

This also fixes a NULL pointer dereference in zswap_shrinker_count()
when the mm-zswap debugfs count file is read with cgroup.memory=nokmem.


Link: https://patch.msgid.link/20261123105334.2524066-5-qinyuntan@linux.alibaba.com
Link: https://lore.kernel.org/lkml/697713c4-0857-485b-aba7-c74f37a3c8b4@linux.alibaba.com/
Fixes: b5ba474f3f51 ("zswap: shrink zswap pool based on memory pressure")
Fixes: 03375203e1da ("mm: do not allocate shrinker info with cgroup.memory=nokmem")
Closes: https://sashiko.dev/#/bug/linux-9e938a12-299b-45b6-bc3f-dfab34a0132a
Signed-off-by: Qinyun Tan <qinyuntan@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Michal Koutný <mkoutny@suse.com>
Acked-by: Usama Arif <usama.arif@linux.dev>
Acked-by: Nhat Pham <nphamcs@gmail.com>
Acked-by: Yosry Ahmed <yosry@kernel.org>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: David Hildenbrand <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Dave Chinner <david@fromorbit.com>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Xunlei Pang <xlpang@linux.alibaba.com>
Cc: Kairui Song <ryncsn@gmail.com>
Cc: Gregory Price <gourry@gourry.net>

 mm/zswap.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/mm/zswap.c~mm-zswap-mark-the-zswap-shrinker-shrinker_nonslab
+++ a/mm/zswap.c
@@ -1379,8 +1379,8 @@ static struct shrinker *zswap_alloc_shri
 {
 	struct shrinker *shrinker;
 
-	shrinker =
-		shrinker_alloc(SHRINKER_NUMA_AWARE | SHRINKER_MEMCG_AWARE, "mm-zswap");
+	shrinker = shrinker_alloc(SHRINKER_NUMA_AWARE | SHRINKER_MEMCG_AWARE |
+				  SHRINKER_NONSLAB, "mm-zswap");
 	if (!shrinker)
 		return NULL;
 
_

Patches currently in -mm which might be from qinyuntan@linux.alibaba.com are


