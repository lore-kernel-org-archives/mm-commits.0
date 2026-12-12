Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065615;
	b=M6ghT6N1Gwti7NXm5PJAnDHyYNU4+WJxSvGPY0i5JkQha6b7KixTeXV5MI/oPkhTJiKL
	 Y8fdNa+mJb/GQaNxj7OqrJtDstTWpDq8tTmYW9iayJvwxwf4K3Ib4E5v8kOD2la9aqKWq
	 JUSBGyiq8OX8mO10dYApOsyQW/RyKh7Q5KnE5jM6BdkxhcLSr7+gO65y3JyKfKfdI66y8
	 OxIX1xVRTWmevtfgQBNPTwox8dZELaX04/AuxJpJeWwNIFg7GAE6abdxMOx453Zu6GCmp
	 nuQBNNUiG7NheYDmPRYxcec50Ct+0wE9VOZcuRvDbCmDiHBk81r3NPsfwEclQ8sLsMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065615;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=33yuFv6DDMYfUps83K1Wp35ytlK8lIvfOuJOm6ZHkOw=;
	b=tfh4TeJt6ww610P+Agm3vwcGbA5r2aIV0OBTQfncC3IphalToqk7+XKxegc/v84H9/R0
	 XbmpfstgonatJ8TuGgmn58PR1THQIAseu0bw2aWBrib05FVYpfFTQD5SRoabbNm6NeUHW
	 eIchBZSfo6cUUikZLRnb1Efxbc5CfHYXgYrA/DTN4iAe2csKSrS8A/pOsQ48J5GD3z2Du
	 srNVtohDVzgSI8BUTPVMpUjWlWZWzSVUMnB5IRWp1kAES/NeHEwrMbGtdA8929Z9/IcWw
	 DQWG4T0/IGQ5lmwiUAazliUFynBc0D9wL5LaNdjf425ESUFyqDTQSexRWeuyKNyGOew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nckItlp9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F1A60A383D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nckItlp9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F2621F0156D;
	Sat, 12 Dec 2026 08:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065615;
	bh=33yuFv6DDMYfUps83K1Wp35ytlK8lIvfOuJOm6ZHkOw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=nckItlp9kqT+w7EpXjg23hhQ/0Hs/5htm11xG1Fjd9h5oTZUvOjulWJNIQglbk3wc
	 jip/IosxlBX9gwm4rfaBFW6CnQvZU3nwi0Fx9MBzIwqLLmtyKrur2l4iuKQbSkXtVg
	 ZsFMXdrPyrrGFI0IAs8QgfcILTYvcnufEOM6M2hc=
Date: Sat, 12 Dec 2026 00:53:34 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,yosry@kernel.org,
	xlpang@linux.alibaba.com,usama.arif@linux.dev,shakeel.butt@linux.dev,
	ryncsn@gmail.com,roman.gushchin@linux.dev,qi.zheng@linux.dev,
	nphamcs@gmail.com,muchun.song@linux.dev,mkoutny@suse.com,mhocko@kernel.org,
	hannes@cmpxchg.org,gourry@gourry.net,david@kernel.org,david@fromorbit.com,
	chengming.zhou@linux.dev,baolin.wang@linux.alibaba.com,
	qinyuntan@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123105334.2524066-4-qinyuntan@linux.alibaba.com>
References: <20261123105334.2524066-4-qinyuntan@linux.alibaba.com>
Subject: [merged mm-stable] mm-thp-restore-shrinker_nonslab-on-the-deferred-split-shrinker.patch removed from -mm tree
Message-Id: <20261212085335.3F2621F0156D@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: thp: restore SHRINKER_NONSLAB on the deferred split shrinker
has been removed from the -mm tree.  Its filename was
     mm-thp-restore-shrinker_nonslab-on-the-deferred-split-shrinker.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Qinyun Tan <qinyuntan@linux.alibaba.com>
Subject: mm: thp: restore SHRINKER_NONSLAB on the deferred split shrinker
Date: Mon, 23 Nov 2026 18:53:33 +0800

On a system booted with cgroup.memory=nokmem, the deferred split
shrinker is demoted to a non-memcg-aware one.  As a result, partially
unmapped THPs are only split under global reclaim; memcg
(limit-induced) reclaim never splits them, so a cgroup under memory
pressure keeps its underused THPs intact.

The shrinker has carried SHRINKER_NONSLAB since commit 0a432dcbeb32
("mm: shrinker: make shrinker not depend on memcg kmem") precisely
so it would keep working with kmem accounting disabled.  Commit
fafaeceb89a5 ("mm: switch deferred split shrinker to list_lru")
dropped it knowingly: under nokmem the list_lru collapses into a
shared per-node list while __list_lru_add() still sets the shrinker
bit on whichever memcg happens to add the first item, and with the
flag set the shrinker would run twice per reclaim cycle.

NONSLAB-backed lrus keep their per-memcg lists under nokmem now, so
the shrinker bit identifies the owning memcg again.  Restore the
flag.

This was noticed by Michal during review of the patch "mm/list_lru:
don't copy stale shrinker id from non-memcg-aware shrinkers".

Link: https://patch.msgid.link/20261123105334.2524066-4-qinyuntan@linux.alibaba.com
Link: https://lore.kernel.org/all/ah9PGv12mqai84ES@cmpxchg.org/
Link: https://lore.kernel.org/lkml/697713c4-0857-485b-aba7-c74f37a3c8b4@linux.alibaba.com/
Fixes: fafaeceb89a5 ("mm: switch deferred split shrinker to list_lru")
Signed-off-by: Qinyun Tan <qinyuntan@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Michal Koutný <mkoutny@suse.com>
Acked-by: Zi Yan <ziy@nvidia.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Usama Arif <usama.arif@linux.dev>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Dave Chinner <david@fromorbit.com>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Yosry Ahmed <yosry@kernel.org>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Xunlei Pang <xlpang@linux.alibaba.com>
Cc: Kairui Song <ryncsn@gmail.com>
Cc: Gregory Price <gourry@gourry.net>

 mm/huge_memory.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/huge_memory.c~mm-thp-restore-shrinker_nonslab-on-the-deferred-split-shrinker
+++ a/mm/huge_memory.c
@@ -1058,7 +1058,8 @@ int folio_memcg_alloc_deferred(struct fo
 static int __init thp_shrinker_init(void)
 {
 	deferred_split_shrinker = shrinker_alloc(SHRINKER_NUMA_AWARE |
-						 SHRINKER_MEMCG_AWARE,
+						 SHRINKER_MEMCG_AWARE |
+						 SHRINKER_NONSLAB,
 						 "thp-deferred_split");
 	if (!deferred_split_shrinker)
 		return -ENOMEM;
_

Patches currently in -mm which might be from qinyuntan@linux.alibaba.com are


