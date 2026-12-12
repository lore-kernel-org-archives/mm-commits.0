Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065614;
	b=wQB77PIo/Zi/YENdvgO8JLEg3OXxuk506cAnP4eMJc82Ujboz0RTJ2IidopG8xpBaTQy
	 PJsXIff6NXuTrhgJtHGZ+u7ibQ+664a0+Q+2uhKqchIfBoLOZWWmFHwF7wZUd6WZTVjRf
	 d41/4+HPp+veISyLaJAzKFOa8g8NRiHqXU2uuybFi67EuiK9jfxwnoGLkLZ+oEJejmznN
	 uPnovA0J9NfvG34/IzL81vMnYTYjlXR0ZvoprqJAau4ZYyXGsj4Ldfaze1oA5G8eoSm+U
	 NRQbEfl+mfigUjL3AXhl1wPEm3dal3pq5n3WchsTgmwznhBrJh1Ik3GnB5mqCzGhbVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065614;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Zzi+fu6Z3VOps12OlTnOuO1K6Y6fG7rU414mP5zuXAU=;
	b=3Sey1gKpEwgrF6OsDKJcRUuf9r9oBYior6GPjHOuf7dQNWMUz4j7stPUOwABumrG8OYQ
	 lXp8p8xywDGRIpy60ixjn8x+qMiZ/5V6Lc76tEuVtR7SvkpYd/xpfuUpfr3k/trXmTkfo
	 R0ojvtS1u0l/7W1nvZRMyY69NHqoLHi/cMPal4dZeHru4yZv326D7MT2fTDRcm9UEIbtS
	 VIq9XmfYytO5Fu04SIP7zD34cu7XqMqhRheH0dbqdaMfAJCBXffwXksR635O94XmQylhS
	 PBHfas3ZfhUm5XVFJY71dsyNHkPE6mfrZNZlCX/3FiFREsYDFqg0lLnP3KTipu8fTaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=etxTLSEX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173EF606A680
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=etxTLSEX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 966181F0156D;
	Sat, 12 Dec 2026 08:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065613;
	bh=Zzi+fu6Z3VOps12OlTnOuO1K6Y6fG7rU414mP5zuXAU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=etxTLSEXD42mpGVuY/Bv1RJj9wfYGp77tuWUVeTcMqRzsWTXiOs6dsFcwLnKdOkfc
	 w/qzpypw+1Tw7rM16fatZdrLBpm1R+0lwWT3vgq7qxBIu/2rIBDYotBxKlBR8fwhVd
	 emkaPFbdoAc+HbeIPvjn/JacscMK5LMMwN8CozPk=
Date: Sat, 12 Dec 2026 00:53:33 -0800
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
Subject: [merged mm-stable] mm-list_lru-keep-per-memcg-lists-with-nokmem-for-nonslab-backed-lrus.patch removed from -mm tree
Message-Id: <20261212085333.966181F0156D@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: list_lru: keep per-memcg lists with nokmem for NONSLAB-backed lrus
has been removed from the -mm tree.  Its filename was
     mm-list_lru-keep-per-memcg-lists-with-nokmem-for-nonslab-backed-lrus.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


