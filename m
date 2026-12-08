Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762682;
	b=2k74jz/eG7OdNTCMZ4a6jyEHmgJaePdb+yqxYR0R5ovv5KGLXqxh6cTBxQMHdd4uSGdx
	 Frg1FBynYi9EPNkzgiY8TbrsHiy97R6b+dNpGMvVH7/LLnj481a4jWFzMzEZoHflfT4Nn
	 fJmwc5tswd8Spffs68TJG4fmRSg/fRpCl1h1LzvaZqzmul2x6zfQVCzJ1vZmIJUEss5Ko
	 JefhPiH8RTKq/yIUQRn/rWSkTNE2DwtrhZCZeiN+uNx3Ie07oMn7GNQbolcIznN6entnK
	 kD9qPAg0ZAAUSse7ym831bzNLBwC5E2zOZqW5UmxOGqY91S3608ici8Qk+4TTV+af7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762682;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=5LHJO2LRRbqduf12N1c9QvY4qnzqi0LhEPQA42TzqL4=;
	b=nZEcRFF2OqfeIZioBSwRMaOIyRH57LKU+4WmFTmCpBrA3NqfSn0TFBpAK2hFxPGBFJPX
	 ur9UatA64U6lhh6wOFhVMmAxWBsTsM39fGnM8DNGWATX7tCwhurCEoxDT0jqSIheJMDfo
	 wtRgFm2JxiwYYr4fkU7Fgj2wF8cFv1FBvclYRZwZlKYZG2ynmS3LfEc++ppBhYiP3WbD3
	 oxIbJg05rJgjvhviIKM59BY4vWrXaNNPpLyly+ZtIcywe3Jmei+/rwSdg34cGYey/8Nko
	 +6obVOtN1y0b4GnascPH72yQUvYF3Z6JDOFc2P1dqUD1UL3SJ9N9KCIhXJ1r5MtoMHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="RLu+/D+e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC171606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 20:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RLu+/D+e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5E281F0092B;
	Tue,  8 Dec 2026 20:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796762682;
	bh=5LHJO2LRRbqduf12N1c9QvY4qnzqi0LhEPQA42TzqL4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=RLu+/D+eURvryD0elED9FTE810jRatJDM7Igica86TDIKPJjxL6mXB0YperlgF+DM
	 vU6oMl2Ht+YLBKczxrF2K1g4eao6G6hR6GPkJtOIfh5a1mGCtX+wR+zArcVAliQ9bj
	 zoeSVFNV+fxA+CNla35BStzgiLpL6b3SoGoWcT2E=
Date: Tue, 08 Dec 2026 12:44:42 -0800
To: mm-commits@vger.kernel.org,chenridong@xiaomi.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261204-mglru-fg-v8-4-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-4-64f81c876c15@tencent.com>
Subject: [to-be-updated] mm-mglru-rename-the-generation-offset-in-lru_gen_folio_seq.patch removed from -mm tree
Message-Id: <20261208204442.A5E281F0092B@smtp.kernel.org>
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

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: Ridong Chen <chenridong@xiaomi.com>
Subject: mm/mglru: rename the generation offset in lru_gen_folio_seq()
Date: Fri, 04 Dec 2026 01:02:35 +0800

lru_gen_folio_seq() computes how many generations below max_seq a folio
should be added to, but stores it in a variable named "gen". Elsewhere in
MGLRU "gen" means an index into lrugen->folios[], i.e. seq % MAX_NR_GENS,
so reusing the name for a relative offset is confusing.

Rename it to "age", which matches what the value means: the newest
generation is age 1, and a larger age is an older generation.

No functional change.

[kasong@tencent.com: dropped the comment table part, the series rewrites it]
Link: https://patch.msgid.link/20261204-mglru-fg-v8-4-64f81c876c15@tencent.com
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
Cc: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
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
mm-mglru-skip-the-flags-cmpxchg-when-nothing-changes.patch
mm-mglru-prefetch-the-previous-folio-in-scan_folios.patch

