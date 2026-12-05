Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796457934;
	b=LHFakJr1UvALNtrJjHiRDKq15eyFX/gehZvkBti4wBIbjn7OQrpY7iZOjDZjx8wzlgt7
	 gESGGJLTxkppKRoOPty6mjdOPTubp4RPiBQ1lNXKJwlqQqKUXCMmCAzThxnsTKoGTz0/2
	 DbJp8VOeWVi0uk0BO4BxBhHh7/TfLD2Tjb7cPD8DCYStOJvx8WHz+wWQATdn59Sw8C67f
	 W6dNcdhvT49aB24LBvwyTKTy0nRo39Wv2V8jSFrd+0w36BbBYQhOqOshcWa5bcz5OSYRs
	 Sdw/tkiezwlAIWZDvMhzsSV0ajuEPQdPp+yQ4FSxyL3eoMMmfYJjEB3cunXTbkd+xZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796457934;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=DYaEYWlRJhkQnwmnxiVtxqDj7NbZU/Wjx8fMw76AVXA=;
	b=5TWWry9KQch5aG6tW+LWO9SaQXbHAjDIDVON7yzBa0ob8XVmrDGkRf4E5Lbb1+ojSoe5
	 IAK7fDQk3adYNxAJg7V1dbazx8Ns7rpBeI7mEoFjpQV0xzLXr2VzJ79KeYNbcyV1Kii9y
	 JKThLm5N0p5XxISJSq6FDsoTy/ULpfSnEV8IT+vCoZgSt/GwBgZ9ZsKDJBRd4DfOEMLwa
	 0KsXqago3DraMtbfHDuYJMzsDSV4/CClrZ7Zr/Kdg6xSpnACA4efk0BsJxuri7MAesQEn
	 ERo6xiz8zCEzEN+RarOqC8oUpEEjGIcUdP7S5llCBPrNVZReCAHjvUWDVUFdyVBub/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JK3mOm8B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD4F606A322
	for <mm-commits@vger.kernel.org>; Sat,  5 Dec 2026 08:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JK3mOm8B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36EF61F0092B;
	Sat,  5 Dec 2026 08:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796457934;
	bh=DYaEYWlRJhkQnwmnxiVtxqDj7NbZU/Wjx8fMw76AVXA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=JK3mOm8B47E9Jbw0NFH/cHIde0exG2uRr9jJpGt2sPwHfJI0Tv1kR6DQS9C0xxvMm
	 gzzWnNM1rWOPO20qhOAhNl7npGcBcozOFVSKDvAvKljfyb8SYgBfTAa/kaf77mrjfS
	 QptIz9ikJ7wRRj6rOg2DPnURuhZS8xA+IGLyILPk=
Date: Sat, 05 Dec 2026 00:05:33 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,yosry@kernel.org,
	xlpang@linux.alibaba.com,usama.arif@linux.dev,shakeel.butt@linux.dev,
	ryncsn@gmail.com,roman.gushchin@linux.dev,qi.zheng@linux.dev,
	nphamcs@gmail.com,muchun.song@linux.dev,mkoutny@suse.com,mhocko@kernel.org,
	hannes@cmpxchg.org,gourry@gourry.net,david@kernel.org,david@fromorbit.com,
	chengming.zhou@linux.dev,baolin.wang@linux.alibaba.com,
	qinyuntan@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123105334.2524066-3-qinyuntan@linux.alibaba.com>
References: <20261123105334.2524066-3-qinyuntan@linux.alibaba.com>
Subject: + mm-list_lru-keep-per-memcg-lists-with-nokmem-for-nonslab-backed-lrus.patch added to mm-new branch
Message-Id: <20261205080534.36EF61F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: list_lru: keep per-memcg lists with nokmem for NONSLAB-backed lrus
has been added to the -mm mm-new branch.  Its filename is
     mm-list_lru-keep-per-memcg-lists-with-nokmem-for-nonslab-backed-lrus.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-list_lru-keep-per-memcg-lists-with-nokmem-for-nonslab-backed-lrus.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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
From: Qinyun Tan <qinyuntan@linux.alibaba.com>
Subject: mm: list_lru: keep per-memcg lists with nokmem for NONSLAB-backed lrus
Date: Mon, 23 Nov 2026 18:53:32 +0800

With cgroup.memory=nokmem, __list_lru_init() collapses every list_lru
into per-node lists.  That is fine for slab objects, which are not
charged per memcg without kmem accounting.  But a lru backed by a
SHRINKER_NONSLAB shrinker, e.g. the THP deferred split queue or the
zswap entries, holds user memory, which is charged regardless of
nokmem.  Collapsing such an lru loses the per-memcg view of its
objects.  Reclaim can no longer target just the cgroup under pressure.

Keep such lrus memcg aware under nokmem when their backing shrinker is
registered SHRINKER_NONSLAB.

This leaves the savings of nokmem intact: slab-backed lrus (e.g. the
superblock dentry/inode lrus) still fall back to the per-node lists,
and the per-memcg lists are allocated only when a memcg actually holds
such objects.

Link: https://patch.msgid.link/20261123105334.2524066-3-qinyuntan@linux.alibaba.com
Fixes: fafaeceb89a5 ("mm: switch deferred split shrinker to list_lru")
Signed-off-by: Qinyun Tan <qinyuntan@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Michal Koutný <mkoutny@suse.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Dave Chinner <david@fromorbit.com>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Yosry Ahmed <yosry@kernel.org>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Xunlei Pang <xlpang@linux.alibaba.com>
Cc: Kairui Song <ryncsn@gmail.com>
Cc: Gregory Price <gourry@gourry.net>

 mm/list_lru.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/mm/list_lru.c~mm-list_lru-keep-per-memcg-lists-with-nokmem-for-nonslab-backed-lrus
+++ a/mm/list_lru.c
@@ -712,7 +712,9 @@ int __list_lru_init(struct list_lru *lru
 	else
 		lru->shrinker_id = -1;
 
-	if (mem_cgroup_disabled() || mem_cgroup_kmem_disabled())
+	if (mem_cgroup_disabled() ||
+	    (mem_cgroup_kmem_disabled() &&
+	     (!shrinker || !(shrinker->flags & SHRINKER_NONSLAB))))
 		memcg_aware = false;
 #endif
 
_

Patches currently in -mm which might be from qinyuntan@linux.alibaba.com are

mm-list_lru-index-per-memcg-lists-by-memory-css-id.patch
mm-list_lru-keep-per-memcg-lists-with-nokmem-for-nonslab-backed-lrus.patch
mm-thp-restore-shrinker_nonslab-on-the-deferred-split-shrinker.patch
mm-zswap-mark-the-zswap-shrinker-shrinker_nonslab.patch

