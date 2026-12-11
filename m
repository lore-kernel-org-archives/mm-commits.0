Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967175;
	b=PqLPesn14UKWihPVlaIrYK5Iz3D8dhKVs6rDgRgF0rp9xtX2tCBcXqRF55mi17dh8203
	 KvggjcRXKLTRJZUuyv91+jjyl1oJY3IVgK3E2NILOP/s3pvJxn/g9p71qEE4jPds+S6ca
	 qhC3BKKJqaEsKfpzG1k77M7IM7M8SOD/BsKr1C4dzaXR9kFlOUIg2RF+clSYF6aKbdijI
	 8YKdy5coioQabT1/AyNaOfKQqHPy8Ftmun5/3UVaNEm2xNuf7dZlwRV7/lBkjFSWpwXtQ
	 Kbx5eIUodt/2wh84MPDEz6Wh87kJSN4ah4s1/Ue050gSPQ/6Mape/To41XK0aZbChkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967175;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=hIEZUI3oXlr5LQiKPKZIuoULfM2BbHllqXk+uOxX1i8=;
	b=ok6evUf1qJ8NQMjg15nLjYV50NfEdJIbeA9NPnOLjjqyOqFw8a3AYHZ8byEL1uzNMiua
	 /lQh4v/SrkYT6ToTjIRsroN5U5D7u4iNvCNHf9X/AKC4ROp7jw8rzmGdIA2qxeJy1BPnK
	 mD1zuaOBIxIa4YuAlSY3/mhzmdJ9nYUi8nR+t8picaR6MK0voP8J27blCJzW5KcP+h43H
	 PjaLVv4Ua+LR9cSMWsed14NEkSlQuPO2ObTBBP+/mjXlO2XsIpbp8qt2EOVvZG3pM9Njs
	 dqpmcPdNqmA5HOMKcefBA1tLw6XwJFI/IDBMn0CckY6tqQhR50iP8HLQAW+QqFrzPPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mHd4rny2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18DF606A31A
	for <mm-commits@vger.kernel.org>; Fri, 11 Dec 2026 05:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mHd4rny2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 583EF1F00A04;
	Fri, 11 Dec 2026 05:32:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796967174;
	bh=hIEZUI3oXlr5LQiKPKZIuoULfM2BbHllqXk+uOxX1i8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mHd4rny2RGIbBftLF2rI9CFwILtIj97b9xrxrxxYAk1yPLcISPw0BbHwbutMdx2oP
	 DDS5IK+p2daY//4kDztnS6ErdQxpH+879TNcZ+jUJXM8t8t8g2gL4yxNDplaG93pd3
	 VjkboFeX2MTWoiBg82IQrokc43S1DXuQbRlrDFNE=
Date: Thu, 10 Dec 2026 21:32:53 -0800
To: mm-commits@vger.kernel.org,yuzhao@google.com,yuanchu@google.com,
	weixugc@google.com,wangzicheng@honor.com,vbabka@kernel.org,
	shakeel.butt@linux.dev,rppt@kernel.org,ridong.chen@linux.dev,
	qi.zheng@linux.dev,mhocko@suse.com,liam@infradead.org,kasong@tencent.com,
	hannes@cmpxchg.org,david@kernel.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261127031110.1034854-1-ridong.chen@linux.dev>
References: <20261127031110.1034854-1-ridong.chen@linux.dev>
Subject: [folded-merged] mm-mglru-deactivate-anon-folios-into-the-oldest-generation-fix-fix.patch removed from -mm tree
Message-Id: <20261211053254.583EF1F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: use the oldest generation in lru_deactivate_file()
has been removed from the -mm tree.  Its filename was
     mm-mglru-deactivate-anon-folios-into-the-oldest-generation-fix-fix.patch

This patch was dropped because it was folded into mm-mglru-deactivate-anon-folios-into-the-oldest-generation-fix.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm/mglru: use the oldest generation in lru_deactivate_file()
Date: Thu, 11 Dec 2026 10:40:00 +0800

lru_deactivate_file() adds a dirty or under-writeback folio back to the
LRU with lruvec_add_folio() after it has cleared PG_active.  With MGLRU,
lru_gen_folio_seq() then places a folio that still has PG_reclaim set into
the second youngest generation, not the oldest.  MADV_COLD and
DAMOS_LRU_DEPRIO therefore move such file folios less far towards eviction
than they ask for.

Use lruvec_add_deactivated_folio(), as lru_deactivate() does, which caps
the generation at the oldest one.

Link: https://lore.kernel.org/20261127031110.1034854-1-ridong.chen@linux.dev
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Zicheng Wang <wangzicheng@honor.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Ridong Chen <ridong.chen@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Wei Xu <weixugc@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Yu Zhao <yuzhao@google.com>
  Link: https://lore.kernel.org/179695513296.1693072.7105032761120722304@honor.com

 mm/folio.c |   38 +++++++++++++++++++-------------------
 1 file changed, 19 insertions(+), 19 deletions(-)

--- a/mm/folio.c~mm-mglru-deactivate-anon-folios-into-the-oldest-generation-fix-fix
+++ a/mm/folio.c
@@ -537,6 +537,25 @@ void folio_add_lru_vma(struct folio *fol
 		folio_add_lru(folio);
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
 /*
  * If the folio cannot be invalidated, it is moved to the
  * inactive list to speed up its reclaim.  It is moved to the
@@ -599,25 +618,6 @@ static void lru_deactivate_file(struct l
 	}
 }
 
-#ifdef CONFIG_LRU_GEN
-/* with MGLRU, add the folio to the head of the oldest generation */
-static inline void lruvec_add_deactivated_folio(struct lruvec *lruvec,
-						struct folio *folio)
-{
-	int type = folio_is_file_lru(folio);
-	unsigned long seq = lruvec->lrugen.min_seq[type];
-
-	if (!lru_gen_add_folio(lruvec, folio, MIN_SEQ_UNBOUNDED, seq, false))
-		lruvec_add_folio(lruvec, folio);
-}
-#else
-static inline void lruvec_add_deactivated_folio(struct lruvec *lruvec,
-						struct folio *folio)
-{
-	lruvec_add_folio(lruvec, folio);
-}
-#endif
-
 static void lru_deactivate(struct lruvec *lruvec, struct folio *folio)
 {
 	long nr_pages = folio_nr_pages(folio);
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch
lib-test_hmm-serialize-chunk-removal-with-migration.patch
mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-mglru-deactivate-anon-folios-into-the-oldest-generation-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
kernfs-fix-a-race-on-the-count-of-mmapped-files.patch
kernfs-list-directories-without-kernfs_rwsem-fix.patch
kernfs-path-lookup-scalability-improvements.patch
kernfs-make-getattr-lockless.patch
fs-move-kernfs_mode_permission-into-the-vfs.patch
fs-share-the-dac-override-checks-of-generic_permission-and-generic_mode_permission.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

