Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762702;
	b=g/5ezC+hFXgRSB+J6A8PczU+mbuP+/C97bFFCS7UTtP+QtaIz0VBd2Onf7/SQuveVkxq
	 hGR/URNfTI+9joqIk316J0ZPYdmDLHGedUuqDbc9c9z/xBQODzGhbtI9HrkkabkAlgXdD
	 0IpfwXZqbi+544Xfw4ZEBxBhtI/6/kqUy+U5poxJapaLpwBMbJy1sME+PhcmB/wZBQaee
	 NqduFxDPPg2l5QcrtXqaDLz84oHwmpnPzOKQ1hyUExHZhmWuZdOaKcpc9Zg8m8x5IDujO
	 G7hLfpGsfeHuT3SEXAyJqBGZo+D/7rO7v6tK5EnXg91cyb2sQwAgmqmKi262U3u0C1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762702;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=rWYsxR+NveOh2Mjy7QDuzdsqpIu/YDOAcL3ksGk853A=;
	b=4syJ2B9tM3g/XJ6Dy6ypnS0b54d2Xa+S+D9szL2Ih1b8iOSszCieA0EpvJgdzmM2xBTC
	 4nTqpbvmsTu+mYpQI3+ZztxqcPeZJwGsSgpA/hTvRqBoQlwKERKzbGYMCKwPUHZxa7Vfh
	 J3hDX6ixskaZuRqBxkXLKP2VBzqn6jkpUEIRdlpWhliIVnSjHYZZJFd7Qcn7ryWf0j6qG
	 Hmxq5Y9tgJfFnW8hdFJy5mw6WpW/xhrVNoPnjyKU8opJdmgNHmV0NVX3wAG5FJLmvlej+
	 griiG9kKXICN4UiDvrHo6xt83EjMqNw5YDJHsjIJ266ysX6ffPkqrq7M9OKDyiDsZGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SK+UhKA6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E55606A32D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 20:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SK+UhKA6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8951F00936;
	Tue,  8 Dec 2026 20:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796762701;
	bh=rWYsxR+NveOh2Mjy7QDuzdsqpIu/YDOAcL3ksGk853A=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=SK+UhKA65lS9CpvInyrNEj/naudGkoHmXhkWhl0iF4yXyJg+5BalEsVw8In9Latji
	 7BtomAjexBanp3dQx1Ayea8ydOS9fccyjZ7a7xKcUMSBKLJjYvsom3c6OhiHYYFFQJ
	 YVZ3WP1BzLRkocKFAqzfzVkpMo9OW+Pa1DXb5HO4=
Date: Tue, 08 Dec 2026 12:45:01 -0800
To: mm-commits@vger.kernel.org,kasong@tencent.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261204-mglru-fg-v8-15-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-15-64f81c876c15@tencent.com>
Subject: [to-be-updated] mm-factor-out-folio_mark_accessed_vma.patch removed from -mm tree
Message-Id: <20261208204501.AF8951F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: factor out folio_mark_accessed_vma()
has been removed from the -mm tree.  Its filename was
     mm-factor-out-folio_mark_accessed_vma.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: Kairui Song <kasong@tencent.com>
Subject: mm: factor out folio_mark_accessed_vma()
Date: Fri, 04 Dec 2026 01:02:46 +0800

The zap paths translate a young page table entry into folio hotness with
folio_mark_accessed(), but only for a VMA with recency: vma_has_recency()
is false for VM_SEQ_READ, VM_RAND_READ and FMODE_NOREUSE areas, where an
access carries no recency info by definition. [1]

Factor that rule out into folio_mark_accessed_vma(), so it lives in one
place instead of in every page table walk that feeds the LRU, and convert
the two zap paths. The huge mapping split paths will follow.

No functional change.

Link: https://patch.msgid.link/20261204-mglru-fg-v8-15-64f81c876c15@tencent.com
Link: https://lore.kernel.org/linux-mm/awXABa3dYhEN0YEt@KASONG-MC4/ [1]
Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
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
Cc: Barry Song <baohua@kernel.org>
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
Cc: SJ Park <sj@kernel.org>
Cc: David Rientjes <rientjes@google.com>
Cc: Yu Zhao <yuzhao@google.com>
Cc: Vernon Yang <vernon2gm@gmail.com>
Cc: wangzicheng <wangzicheng@honor.com>
Cc: Tal Zussman <tz2294@columbia.edu>
Cc: Kairui Song <ryncsn@gmail.com>
Cc: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Ehab Ababneh <ehab.ababneh@intel.com>
Cc: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Cc: wang lian <lianux.mm@gmail.com>
Cc: Joanne Koong <joannelkoong@gmail.com>
Cc: Kunwu Chan <kunwu.chan@gmail.com>
Cc: Hui Zhu <hui.zhu@linux.dev>
Cc: Maxim Muzafarov <maxmuzaf@gmail.com>
Cc: Tianyi Chen <hi@tychen.cc>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: Ridong Chen <ridong.chen@linux.dev>

 include/linux/mm_inline.h |   12 ++++++++++++
 mm/huge_memory.c          |    5 ++---
 mm/memory.c               |    4 ++--
 3 files changed, 16 insertions(+), 5 deletions(-)

--- a/include/linux/mm_inline.h~mm-factor-out-folio_mark_accessed_vma
+++ a/include/linux/mm_inline.h
@@ -792,6 +792,18 @@ static inline bool vma_has_recency(const
 
 	return true;
 }
+
+/*
+ * Mark a folio accessed if the VMA has recency: accesses to a VM_SEQ_READ,
+ * VM_RAND_READ or FMODE_NOREUSE mapping do not predict reuse, so bumping
+ * the folio's LRU refs for them may even hurt the performance.
+ */
+static inline void folio_mark_accessed_vma(struct folio *folio,
+					   const struct vm_area_struct *vma)
+{
+	if (likely(vma_has_recency(vma)))
+		folio_mark_accessed(folio);
+}
 #endif
 
 /**
--- a/mm/huge_memory.c~mm-factor-out-folio_mark_accessed_vma
+++ a/mm/huge_memory.c
@@ -2526,9 +2526,8 @@ static void zap_huge_pmd_folio(struct mm
 			    mapping_can_writeback(vma->vm_file->f_mapping))
 				delay_rmap = tlb_can_delay_rmap();
 		}
-		if (is_present && pmd_young(pmdval) &&
-		    likely(vma_has_recency(vma)))
-			folio_mark_accessed(folio);
+		if (is_present && pmd_young(pmdval))
+			folio_mark_accessed_vma(folio, vma);
 	}
 
 	if (!is_present && !is_device_private)
--- a/mm/memory.c~mm-factor-out-folio_mark_accessed_vma
+++ a/mm/memory.c
@@ -1762,8 +1762,8 @@ static __always_inline void zap_present_
 				*force_flush = true;
 			}
 		}
-		if (pte_young(ptent) && likely(vma_has_recency(vma)))
-			folio_mark_accessed(folio);
+		if (pte_young(ptent))
+			folio_mark_accessed_vma(folio, vma);
 		rss[mm_counter(folio)] -= nr;
 	} else {
 		/* We don't need up-to-date accessed/dirty bits. */
_

Patches currently in -mm which might be from kasong@tencent.com are

mm-mglru-report-evictable-sizes-per-type.patch
mm-mglru-extract-lruvec_populated_min_seq-helper.patch
mm-mglru-reclaim-from-the-oldest-populated-gen.patch
mm-mglru-lift-the-forced-protection-of-reclaimer.patch
mm-mglru-skip-zones-above-reclaim_idx-instead-of-rotating-them.patch
mm-mglru-return-for-unavailable-anon-reclaim-earlier.patch
mm-mglru-balance-anon-and-file-scan-budget-by-refault-rate.patch
mm-mglru-lift-youngest-gen-protection-for-higher-priority.patch
mm-huge_memory-mark-folio-as-accessed-more-accurately-on-split.patch
mm-mglru-make-pg_workingset-helpers-work-based-on-folio-lru-refs.patch
mm-mglru-folio-lru-refs-based-active-inactive-number-accounting.patch
mm-mglru-make-folio_inc_lru_refs-lruvec-lockless.patch

