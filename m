Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321985;
	b=Fi12eiPLLpLQjL2fzsmxv4bhTCXdoFydwqI4iu7n9MQf2Gq66Un9/gVbHJovy03LGbH+
	 34h323micScQutgYcO/PPb51+QrQV9izKAahKsPPFOHWBfd/YOUUFjlnOiU20P9VSTvTE
	 ow92EL6fUQERSAAJtrDHt/S+OcS+v2xPO/EEu8gBkTFdb9Z7Iug0MVZ4RsrZl8cK/3nqE
	 YEx+N2y73vk6nZxEmTODAqqkh4cQKIhXSN7VHIme0HbMHfXBqdbKjI5DrhRzTEajZ297s
	 q3EZ3QSqPmblrANQNMM0YPlj1npsHr+Uv7iNU/WRokmG/R/NfUD7BMqka2ZyonGpl3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321985;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=UhgjyhF6kynpo4i141NVdNWpGg2PEz0RcdJP6dfDNYU=;
	b=1R+KZ73QZpLgo0lvJdd36Jwd6aqrrWAnScqFHIsOZAMKpCP9IfdiuprF5Sxcs0pfQjsf
	 KF/fiZXsLh7PRvVkSNYhgJKC5FDt323VOOQDhk4mfjFzlUGr47kkgddnJP0dkr40djK7m
	 xdxH0jeDF4EbDQ+q83et/DP6F8xS1efYGNW9uo/y+nPUW3in2uWJAFfYPS/H4dEmruqDH
	 WQinDIj1E1BLUQORvHU6LXs66ChSVbH4Qxqx6CQFBkKxRE+vgVpvyOl3LQC6EExXcUhPM
	 hwmFMXkJ5kgHPF8hTkxdOf1GK5wsVLD9TjbnBx5UHmSz/11K+QdILLVL6k7wgOrMO6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DNWUSN4r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F6B606A333
	for <mm-commits@vger.kernel.org>; Thu,  3 Dec 2026 18:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DNWUSN4r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 544B71F000C1;
	Thu,  3 Dec 2026 18:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796321985;
	bh=UhgjyhF6kynpo4i141NVdNWpGg2PEz0RcdJP6dfDNYU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DNWUSN4rQJGSaFYmaecfcTkwqWb8cR9sD08hmC+AEaiu5SJjmiUUg2UuFTQhpqkMk
	 NXhEvdwclaUB3/eCr2Kif4/Sn1rE2lOXvNfySZ2VOxXbQl3dKP+7XT8Fooy57UjgFH
	 izP2mGF40QLsPJsL9Dwk53+3fLPTzSGyoUPWjdHA=
Date: Thu, 03 Dec 2026 10:19:44 -0800
To: mm-commits@vger.kernel.org,kasong@tencent.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261204-mglru-fg-v8-15-64f81c876c15@tencent.com>
References: <20261204-mglru-fg-v8-15-64f81c876c15@tencent.com>
Subject: + mm-factor-out-folio_mark_accessed_vma.patch added to mm-unstable branch
Message-Id: <20261203181945.544B71F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: factor out folio_mark_accessed_vma()
has been added to the -mm mm-unstable branch.  Its filename is
     mm-factor-out-folio_mark_accessed_vma.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-factor-out-folio_mark_accessed_vma.patch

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
mm-memcontrol-allow-update-of-lru-statistic-without-holding-lru-lock.patch
mm-memcontrol-avoid-potential-counter-leak-when-reparenting-local-stats.patch
mm-memcg-add-folio-based-lruvec-live-helper.patch
mm-mglru-make-generation-page-counters-atomic.patch
mm-mglru-frequency-guided-workingset-promotion-mglru-fg.patch
mm-mglru-make-folio-lru-referenced-times-count-a-generic-api.patch
mm-mglru-move-add-del-lru-size-accounting-out-of-lru_gen_update_size.patch
mm-mglru-gup-mark-folios-referenced-via-a-fast-helper.patch
mm-mglru-smaps-convert-to-lru-refs-based-operations-for-mglru.patch
mm-damon-convert-to-lru-refs-based-operations-for-mglru.patch
mm-khugepaged-convert-to-lru-refs-based-operations-for-mglru.patch
mm-madvise-adapt-for-lru-refs-based-operations-for-mglru.patch
mm-factor-out-folio_mark_accessed_vma.patch
mm-huge_memory-mark-folio-as-accessed-more-accurately-on-split.patch
mm-mglru-make-pg_workingset-helpers-work-based-on-folio-lru-refs.patch
mm-mglru-folio-lru-refs-based-active-inactive-number-accounting.patch
mm-mglru-make-folio_inc_lru_refs-lruvec-lockless.patch

