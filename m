Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381433;
	b=pjXqFT2tHmQdR8VyrVRaQ01NgXuCbfa0pqAVxgo9CBPcK1tRVcscujYbVTDiDkICuwi6
	 uN3FeGVDuJ2HuFGy/h47mz2X+xK87WdRP79b8ia/l1FDCNDRq4ndFLa6VSgO8kS6giSpW
	 hTwzQsPROddHWdriEOBMnSYp8PIwx15GttVg0dsV8vWXs3oH+lcthQ/NteuPbzFff8U7o
	 iapR0192Z1sip3VwI0eIXTTTvEXctwUGVfc0MSXubuIvID2eS2tN3X8f/YOyAWR8/Zs3b
	 /HhGyar0tAi4hWp/2HHTM8yH3GN3nD3wcB79A7I4AFGeYmHKDMuVpz3L9hBBER8uuZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381433;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=jh0yaxvyBbHw/eIMgoAFK//sUub+IoDR4BZY2jqVI4A=;
	b=vAjWj/RXn1qi7QLHs+NdQHZWcVI/EdTPuCRbRPrDeHk04EG3M8TdDVsSQwoGLUaCsVs6
	 0jy7z+MCMt1OmKsN30c8eWmmPApCz/RkDrLvKEHZm5ki57SzFr0LnOgJavBj1bIJie2k9
	 W9odR1k/dfm/MWPlyRe8QmGzBC/5dp5ex65DowlU/4KJZ7RW3qlKTyrzE2fGoGyx3Zk0U
	 vx0baw5uZejtpWO8fLLVkydpSsPw9u2Bi7gJK35TMJXzLsg5/cwryPZd8/+iVp8WZd6Vi
	 IAcAQj6gJp2a8IsjZDqHmvARTwQXYyB9ReyzyaLLqbxJAjjYfL8nQpF7Uw07/znt7jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uRJwynvA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A6B606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uRJwynvA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3889E1F00936;
	Wed, 16 Dec 2026 00:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381432;
	bh=jh0yaxvyBbHw/eIMgoAFK//sUub+IoDR4BZY2jqVI4A=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uRJwynvAJLcs+1+z08zshfhmn8YB9SRKJ1s0U7yUHx/fr+WOo11GPLCQmf3EmgtLp
	 Wkzz4WMJ8ENZIUTtPRg0Ua3tAdkPX5vnMTzkuWkFHmQ15KRyQloXrkbXDABP+iG73s
	 lUDgFAGksbwWgLBbPuUsplWUmf60BtxExdoc/AgU=
Date: Tue, 15 Dec 2026 16:37:11 -0800
To: mm-commits@vger.kernel.org,yuzhao@google.com,yuanchu@google.com,
	weixugc@google.com,wangzicheng@honor.com,vbabka@kernel.org,
	shakeel.butt@linux.dev,rppt@kernel.org,qi.zheng@linux.dev,mhocko@suse.com,
	liam@infradead.org,kasong@tencent.com,hannes@cmpxchg.org,david@kernel.org,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	axelrasmussen@google.com,chenridong@xiaomi.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261127031110.1034854-3-ridong.chen@linux.dev>
References: <20261127031110.1034854-3-ridong.chen@linux.dev>
Subject: [merged mm-stable] mm-mglru-deactivate-anon-folios-into-the-oldest-generation.patch removed from -mm tree
Message-Id: <20261216003712.3889E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: deactivate anon folios into the oldest generation
has been removed from the -mm tree.  Its filename was
     mm-mglru-deactivate-anon-folios-into-the-oldest-generation.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Ridong Chen <chenridong@xiaomi.com>
Subject: mm/mglru: deactivate anon folios into the oldest generation
Date: Fri, 27 Nov 2026 11:11:10 +0800

folio_deactivate() is used by MADV_COLD and DAMOS_LRU_DEPRIO to move a
folio towards eviction.  lru_deactivate() does that by deleting the folio
from its LRU list, clearing PG_active and PG_referenced, and adding it
back with lruvec_add_folio().

With MGLRU, lru_gen_folio_seq() places a swap-backed folio that is not in
the swap cache, i.e.  an anon or shmem folio, into max_seq - 1, regardless
of its refs.  So a folio that has aged into an older generation, e.g. 
min_seq + 1, is moved to a younger generation instead, while PGDEACTIVATE
is still counted.  Other folios go to an older generation with their refs
cleared: the oldest one, or the second oldest if PG_workingset is set. 
The ones that have PG_reclaim set and are dirty or under writeback also go
to max_seq - 1.

As a result, MADV_COLD can make anon memory less likely to be reclaimed. 
It can be reproduced with a single process in a memcg with swap enabled:

  1) map two 64MB anon regions A and B, and fault in A;
  2) age the memcg once through /sys/kernel/debug/lru_gen, then fault
     in B, so that B is one generation younger than A;
  3) apply MADV_COLD to B only, A is the control;
  4) reclaim the size of one region from anon only:
     echo "64M swappiness=max" > memory.reclaim;
  5) count the swapped out pages of A and B from /proc/self/pagemap.

B is expected to be swapped out instead of A.  Before this patch, B stays
in its generation after MADV_COLD, so A is swapped out instead.  After it,
B is moved to min_seq.  Three runs on mm-new with this patch:

  A swapped out        B (MADV_COLD) swapped out
  0 ~ 190 pages        16384 pages

Cap the generation to min_seq[type] for MGLRU, so that the folio is added
to the head of the oldest generation.  This matches the classic LRU, which
adds a deactivated folio to the head of the inactive list, and is where
most file folios already go.  Folios that have PG_reclaim set and are
dirty or under writeback are now placed there too, as the classic LRU puts
them on the inactive list.  min_seq only advances under the LRU lock,
which is held here.

Link: https://patch.msgid.link/20261127031110.1034854-3-ridong.chen@linux.dev
Fixes: 081488051d28 ("mm/mglru: fix underprotected page cache")
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Barry Song <baohua@kernel.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Yu Zhao <yuzhao@google.com>
Cc: Zicheng Wang <wangzicheng@honor.com>

 mm/folio.c |   21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

--- a/mm/folio.c~mm-mglru-deactivate-anon-folios-into-the-oldest-generation
+++ a/mm/folio.c
@@ -599,6 +599,25 @@ static void lru_deactivate_file(struct l
 	}
 }
 
+#ifdef CONFIG_LRU_GEN
+/* with MGLRU, add the folio to the head of the oldest generation */
+static inline void lruvec_add_deactivated_folio(struct lruvec *lruvec,
+						struct folio *folio)
+{
+	int type = folio_is_file_lru(folio);
+	unsigned long seq = lruvec->lrugen.min_seq[type];
+
+	if (!lru_gen_add_folio(lruvec, folio, MIN_SEQ_UNBOUNDED, seq, false))
+		lruvec_add_folio(lruvec, folio);
+}
+#else
+static inline void lruvec_add_deactivated_folio(struct lruvec *lruvec,
+						struct folio *folio)
+{
+	lruvec_add_folio(lruvec, folio);
+}
+#endif
+
 static void lru_deactivate(struct lruvec *lruvec, struct folio *folio)
 {
 	long nr_pages = folio_nr_pages(folio);
@@ -609,7 +628,7 @@ static void lru_deactivate(struct lruvec
 	lruvec_del_folio(lruvec, folio);
 	folio_clear_active(folio);
 	folio_clear_referenced(folio);
-	lruvec_add_folio(lruvec, folio);
+	lruvec_add_deactivated_folio(lruvec, folio);
 
 	__count_vm_events(PGDEACTIVATE, nr_pages);
 	count_memcg_events(lruvec_memcg(lruvec), PGDEACTIVATE, nr_pages);
_

Patches currently in -mm which might be from chenridong@xiaomi.com are

mm-mglru-account-refaults-regardless-of-the-evicting-memcg.patch

