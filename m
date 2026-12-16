Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381509;
	b=MaoHpHV854VsqGNBOjydLMYcMc3/zW0Ib0AOGrzdC9kv27EOSOVsTffySWn8lls1ee82
	 9xSCy5XBXxwJV1g6Hnd/9oJO13tzDE1kM7U0frIYhKE6Q+gWeG9lTnutc9cxKHb7SdMtM
	 NjeLhUh7y9dRdjMC2Xuy4WzgjxG3AexUSPph1iKr7HWG3Zt5EHS4DLOvWqUzasONWGh50
	 TS/3oLNI3gqm2mirgA+ZLd9bnKVTtIsJBhzH38riR1k8H8hbxHwLaMlv8dvyU9iYPzFMg
	 7uHibnakpusDGgb1+6KTsp3/npW7cHdwxKQaR2Jd8DQZ4zNlCV1bKJWveHKL1DVwFEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381509;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=OQ7fcyvptLl+HyQbJR+NCveLPgQq7O/vbYwiAAuimvA=;
	b=g0uBmQfRokeOIrqjR6ZwJ9kndNvYB/RrJ6AUx+Z2efNI5SzelxOffXgfgarveVC1VUL9
	 c+3bCnz7vSvWC0uL+lm0Dj4BOHel4mFwfpKECy34IIuxUtyGk9ob3f7AGICW7U3BVZHVI
	 EgD0aWNkgnUPawPvf9YXdowWIAdmnJVBKf/zz30Wh8MhFwdzJTBMPnatu8S0g5+HZN++r
	 13lmgMMshks1QJzM4Zd3wmA309NQH+3ebMmsVHM/B+fgWb8MAbnAjEunp2z6ZBGoWxB8e
	 zuqgzlHOXQIUzUNE6V5KFkD5i5gzn78HbBmCQh9/VjyaP9Oib/6BIHPPEIz1abvj1Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TsZLGLpT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1B1606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TsZLGLpT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBD801F00936;
	Wed, 16 Dec 2026 00:38:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381509;
	bh=OQ7fcyvptLl+HyQbJR+NCveLPgQq7O/vbYwiAAuimvA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=TsZLGLpT9kpPxftugweKjZINUTIQz+CRbjQX3zd30qTik7WEu4LsXH2U0NkCAMYPP
	 DItBlFmM86raaF4cMO+BZ6lQV6rNcptz8U7KceH7lT0dyT8U5JdkWi5QctIpFQjfeJ
	 515I1sM0OFEtFbsabJYVWWDp0NayJVXkb593T+CY=
Date: Tue, 15 Dec 2026 16:38:28 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,zhaozhengzhuo@uniontech.com,
	yuzhao@google.com,yuanchu@google.com,youngjun.park@lge.com,
	ying.huang@linux.alibaba.com,willy@infradead.org,weixugc@google.com,
	wangzicheng@honor.com,vernon2gm@gmail.com,vbabka@kernel.org,
	usama.arif@linux.dev,tz2294@columbia.edu,surenb@google.com,sj@kernel.org,
	shakeel.butt@linux.dev,ryncsn@gmail.com,ryan.roberts@arm.com,
	roman.gushchin@linux.dev,rientjes@google.com,qi.zheng@linux.dev,
	nphamcs@gmail.com,nico.pache@linux.dev,muchun.song@linux.dev,
	mhocko@kernel.org,maxmuzaf@gmail.com,ljs@kernel.org,
	liuxiang.277@bytedance.com,lianux.mm@gmail.com,liam@infradead.org,
	lance.yang@linux.dev,kunwu.chan@gmail.com,kasong@tencent.com,
	joannelkoong@gmail.com,jm5905938@gmail.com,hui.zhu@linux.dev,
	hughd@google.com,hi@tychen.cc,hannes@cmpxchg.org,gourry@gourry.net,
	ehab.ababneh@intel.com,dev.jain@arm.com,david@kernel.org,chrisl@kernel.org,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	axelrasmussen@google.com,akpm@linux-foundation.org,chenridong@xiaomi.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209-mglru-fg-v9-4-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-4-9a20fce0c70d@tencent.com>
Subject: [merged mm-stable] mm-mglru-rename-the-generation-offset-in-lru_gen_folio_seq.patch removed from -mm tree
Message-Id: <20261216003828.CBD801F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: rename the generation offset in lru_gen_folio_seq()
has been removed from the -mm tree.  Its filename was
     mm-mglru-rename-the-generation-offset-in-lru_gen_folio_seq.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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

mm-mglru-account-refaults-regardless-of-the-evicting-memcg.patch

