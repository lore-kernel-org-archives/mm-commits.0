Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763509;
	b=3gUTDfQd+o1thzFGLwZsFlT2ZSVyK/NvrC2452NWjs3NwC+F3h1wYAz58Sn9Xmu/kkQK
	 dExaLgCIjuHs2njPIo/uP9eS1lEHwsSht39tf6nTWPWMkGtAHVFzLRvTlRZSGBnuLqkmA
	 k6A44uHvgmxRdk6y1pQT4btb9vSJcIi1kO8gSgFahsZcLFqKhqKWtxTXx+UbJAai/JwXS
	 5l9ssxunBKnGOUewuYzCrYktJunTV1rJ056VwwLyqsHywi3eLVapJX3eH3hkkbuAD5Xjc
	 R5OpHF/jZ41FXikPKjEZ0qSLGPxU4qTmLHhV6ebiv9MknU7afTHNd9h3QQ3xxvt+rVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763509;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=fOBgozeW4POb/OErekzvK7Cmh0ugB1PR53EgJ78vLBA=;
	b=1xYQvfLQYuotlNez3BJ3rpVN3Ne8RHilsuTbbiuGVtNmY3qPNW9oT5fPAcmvv4oXQ0I8
	 +G+iSHpMjqpnkeqo7VvbVuSMrAc6kwcPDZhxrSr1RsuCCkbYIuZr9cgv68im7XgmEGGEL
	 E0X6K0bTaSvTBvNO7muKZS2I+VmNopdsG9i3WTwooZYbu7mkrOx9jDxg7jtYdDSmIFphl
	 aMcy73AtoS8jxhGfosWWc8mPiBW2fOE8dgk6K037PEafEMHvr/0oU3avjuf96VUZ1WLZP
	 iD/LngfPAYf8CszCfB0RHyToqSivVpqthTNuNZaojXSKUEpxjtKLmqf1+CQd6bP/Txw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zihQ+7yu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7984606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 20:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zihQ+7yu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42E661F00A14;
	Tue,  8 Dec 2026 20:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796763509;
	bh=fOBgozeW4POb/OErekzvK7Cmh0ugB1PR53EgJ78vLBA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=zihQ+7yuy3vgSPrc+CUPlbp1kfQ2+VXOWDiuF03pUvQcbewJYPXWUIR1goMZj0pTG
	 JjxN3YhPq7wMyws2OfnHpWPMQrzU56lutKlZ0YJGydTwnSqQiq9ZMELiH7sZ/BFplx
	 EI35IgEQSPmP9roTjWPjgCmgPxC5R6DqZbStDYfg=
Date: Tue, 08 Dec 2026 12:58:28 -0800
To: mm-commits@vger.kernel.org,chenridong@xiaomi.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209-mglru-fg-v9-4-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-4-9a20fce0c70d@tencent.com>
Subject: + mm-mglru-rename-the-generation-offset-in-lru_gen_folio_seq.patch added to mm-unstable branch
Message-Id: <20261208205829.42E661F00A14@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/mglru: rename the generation offset in lru_gen_folio_seq()
has been added to the -mm mm-unstable branch.  Its filename is
     mm-mglru-rename-the-generation-offset-in-lru_gen_folio_seq.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-mglru-rename-the-generation-offset-in-lru_gen_folio_seq.patch

This patch will later appear in the mm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
From: Ridong Chen <chenridong@xiaomi.com>
Subject: mm/mglru: rename the generation offset in lru_gen_folio_seq()
Date: Wed, 09 Dec 2026 04:24:34 +0800

lru_gen_folio_seq() computes how many generations below max_seq a folio
should be added to, but stores it in a variable named "gen". Elsewhere in
MGLRU "gen" means an index into lrugen->folios[], i.e. seq % MAX_NR_GENS,
so reusing the name for a relative offset is confusing.

Rename it to "age", which matches what the value means: the newest
generation is age 1, and a larger age is an older generation.

No functional change.

[kasong@tencent.com: dropped the comment table part, the series rewrites it]
Link: https://patch.msgid.link/20261209-mglru-fg-v9-4-9a20fce0c70d@tencent.com
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Tested-by: Wang Lian (ByteDance) <lianux.mm@gmail.com>
Tested-by: Tianyi Chen <hi@tychen.cc>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Gregory Price <gourry@gourry.net>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Hugh Dickins <hughd@google.com>
Cc: David Rientjes <rientjes@google.com>
Cc: Yu Zhao <yuzhao@google.com>
Cc: Vernon Yang <vernon2gm@gmail.com>
Cc: wangzicheng <wangzicheng@honor.com>
Cc: Tal Zussman <tz2294@columbia.edu>
Cc: Kairui Song <ryncsn@gmail.com>
Cc: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Ehab Ababneh <ehab.ababneh@intel.com>
Cc: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Cc: Joanne Koong <joannelkoong@gmail.com>
Cc: Hui Zhu <hui.zhu@linux.dev>
Cc: Maxim Muzafarov <maxmuzaf@gmail.com>
Cc: Aveline Noir <jm5905938@gmail.com>

 include/linux/mm_inline.h |   10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

--- a/include/linux/mm_inline.h~mm-mglru-rename-the-generation-offset-in-lru_gen_folio_seq
+++ a/include/linux/mm_inline.h
@@ -322,7 +322,7 @@ static inline void lru_gen_update_size(s
 static inline unsigned long lru_gen_folio_seq(const struct lruvec *lruvec,
 					      const struct folio *folio)
 {
-	int gen;
+	int age;
 	int type = folio_is_file_lru(folio);
 	const struct lru_gen_folio *lrugen = &lruvec->lrugen;
 
@@ -339,15 +339,15 @@ static inline unsigned long lru_gen_foli
 	 * |<---------------------------- MAX_NR_GENS ---------------------------->|
 	 */
 	if (folio_test_active(folio))
-		gen = MIN_NR_GENS - folio_test_workingset(folio);
+		age = MIN_NR_GENS - folio_test_workingset(folio);
 	else if ((!folio_is_file_lru(folio) && !folio_test_swapcache(folio)) ||
 		 (folio_test_reclaim(folio) &&
 		  (folio_test_dirty(folio) || folio_test_writeback(folio))))
-		gen = MIN_NR_GENS;
+		age = MIN_NR_GENS;
 	else
-		gen = MAX_NR_GENS - (folio_test_workingset(folio) || folio_test_referenced(folio));
+		age = MAX_NR_GENS - (folio_test_workingset(folio) || folio_test_referenced(folio));
 
-	return max(READ_ONCE(lrugen->max_seq) - gen + 1, READ_ONCE(lrugen->min_seq[type]));
+	return max(READ_ONCE(lrugen->max_seq) - age + 1, READ_ONCE(lrugen->min_seq[type]));
 }
 
 /*
_

Patches currently in -mm which might be from chenridong@xiaomi.com are

mm-memcontrol-drop-unused-vmscan-tracepoint-include.patch
mm-vmscan-move-vmscan-tracepoints-to-a-local-header.patch
mm-vmscan-move-struct-scan_control-to-a-dedicated-header.patch
mm-vmscan-pass-scan_control-to-the-vmscan-tracepoints.patch
mm-mglru-add-tracepoint-for-scan_folios.patch
mm-mglru-add-lruvec_gen_size-helper.patch
mm-mglru-add-tracepoint-for-aging.patch
mm-mglru-pass-a-seq-range-to-lru_gen_add_folio.patch
mm-mglru-deactivate-anon-folios-into-the-oldest-generation.patch
mm-mglru-rename-the-generation-offset-in-lru_gen_folio_seq.patch
mm-mglru-skip-the-flags-cmpxchg-when-nothing-changes.patch
mm-mglru-prefetch-the-previous-folio-in-scan_folios.patch

