Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321631;
	b=TtmLUPZM5q6K2FH271Ir9mihD9sfqSkWdWlz1RZyrXQPkvBMyfpwQYgzVOuqKrFyhwqv
	 f9v8tB/TugK7bS3KvKhaNyuiPr2ex0Vfe7kZBIyrlbBnbT1u81dnM4a87K1Fhul0wx632
	 mYHgh2yP8rOp++IKLE5lWgm6K0A695Gkm0jdn83QN+Zqg6Vp0Oo9Qj7Al5N4SPjkKKGPt
	 r8vWRDYKXkpY1KsWjnSb49tmvvi0WS1FMfmoWw8HU2qKKBzwQmdMSMI5Dw2OwuOesdOxr
	 lG8tL4AMmQt2/ZamworYJOr864gs3DT8JCwOZL7u3+01eTMhu9ySjGk4CJqmWdkD/6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321631;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=to5id7pYV2zX+iEz9QYgXaFp+I85laCRr0Ng6mXLR3A=;
	b=0cQhhxPgHoiCa7ePJTtVy1lLabRVSOaSwjmvoPy8hTuYaUWZOfmB4gOa5pl3bc5Z13y7
	 9YxWdU6USp+rKiDcqdbK7PJsSajkWp2kSt9Cx5dRtmxnPTWDJAS9jE73nPH62eKYxDpGK
	 37gTLnr3ANkKiHRfeQx3/g+gKmkWQriAnEtNuq2KVCuZ2pBhnE0wM0KjJO2V0bCFd/HcX
	 XBQZRV4eBF580P56vwJNPVKUu52BYhn2bRijQ7M1B4MkGkPFV6MYMvLJNI/InVfYTgZfQ
	 nLUtpBxvGVTyekTzIgu4qgmJ68N4xpGhyNgrCi9FZebxyk+Kk0/0AjT6yDrFnFYi3Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dJEaPWyx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5489F606A32C
	for <mm-commits@vger.kernel.org>; Thu,  3 Dec 2026 18:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dJEaPWyx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CE811F00893;
	Thu,  3 Dec 2026 18:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796321631;
	bh=to5id7pYV2zX+iEz9QYgXaFp+I85laCRr0Ng6mXLR3A=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=dJEaPWyxuLUKMcxoE1pcYyVTfowqnsSj5kotG89/h9each5eheDdnJzmCBnXl3nmZ
	 ZFSUveRSlN6n5YddETcQxTdZMoT8C8Zg5duBLqSf3NpfCyhF6g5LjgZMkhOpN+sJ03
	 gg+a85igx73ElLTEaEx//JdIAwiwnrB3ptPHrI+o=
Date: Thu, 03 Dec 2026 10:13:50 -0800
To: mm-commits@vger.kernel.org,kasong@tencent.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261202-mglru-fg-v7-15-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-15-5965a96d86d0@tencent.com>
Subject: [to-be-updated] mm-factor-out-folio_mark_accessed_vma.patch removed from -mm tree
Message-Id: <20261203181351.1CE811F00893@smtp.kernel.org>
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
Date: Wed, 02 Dec 2026 04:18:55 +0800

The zap paths translate a young page table entry into folio hotness with
folio_mark_accessed(), but only for a VMA with recency: vma_has_recency()
is false for VM_SEQ_READ, VM_RAND_READ and FMODE_NOREUSE areas, where an
access carries no recency info by definition. [1]

Factor that rule out into folio_mark_accessed_vma(), so it lives in one
place instead of in every page table walk that feeds the LRU, and convert
the two zap paths. The huge mapping split paths will follow.

No functional change.

Link: https://patch.msgid.link/20261202-mglru-fg-v7-15-5965a96d86d0@tencent.com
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
Cc: Ridong Chen <ridong.chen@linux.dev>

 include/linux/mm_inline.h |   12 ++++++++++++
 mm/huge_memory.c          |    5 ++---
 mm/memory.c               |    4 ++--
 3 files changed, 16 insertions(+), 5 deletions(-)

--- a/include/linux/mm_inline.h~mm-factor-out-folio_mark_accessed_vma
+++ a/include/linux/mm_inline.h
@@ -797,6 +797,18 @@ static inline bool vma_has_recency(const
 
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
@@ -2525,9 +2525,8 @@ static void zap_huge_pmd_folio(struct mm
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

