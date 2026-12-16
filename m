Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381529;
	b=y2lr644ggNDDDHTBE+H0E8hhTZaQYS+YQ7QBHYtgxkat4V9X+KDAXkjztQu9iusepky1
	 nqz/kEEqjpO9RRSnQr0zOm2qAS7RGktudOjmXxOBx4ZADpZPo9Vf0M8tqpne8PSQRmXHh
	 n4ZSRICCPCSw/qqUkNP6lrG2XfUAP7/RccEySbWCshmCcCHOhrFOnmS9T7PP7i/L+Xb11
	 +//HGRYxwmGo09sDTQu0/w3QM5hAB3UYnHllf9/UOsNhodA3cJaemcSn1zGiacq5EqCaC
	 OOy+5IVqtzFAlve24DGjnUtnAJl6rE/dDws4tUDTzVyVWn94pYfX9SFKwzgKIUJMmKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381529;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4YioFMLG1IAtqRjrr9Ozr0wyLETLVm1FDFrIhLA8v9Q=;
	b=EUBWKg6TN/lSFDIg7keY1HwC7vj83eMHqIAxBcDpH/jtxZx46cs7VRMmHpGE2xRENKZu
	 qzzL6I+NixAt8skHU/JApMBPVgfRyt/YuJqFKKzaxeJw0DOykoMgi7v4+eXKlBwy4AGZ+
	 nTWOXochUWAA0QR/NBKdZmi7P6LfeaPp7bLHyqytPjLLlLpfvP/79pVEyR9R0qWTc9lw5
	 uhifKqhx/k0YZKCm7Iuw8fpsa0ozjt4d4sc/vnNJxsKGyJYhh4ylOSivM7IOfgJHhC/s7
	 MxPC/RjgMztyshhm2gq50qo9G9YX+x9IUFGBBXdlYmPfIg+3tRFEk7ee2SqUq2BbDuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=W4eqLZ3F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384E6606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=W4eqLZ3F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8E7B1F00936;
	Wed, 16 Dec 2026 00:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381529;
	bh=4YioFMLG1IAtqRjrr9Ozr0wyLETLVm1FDFrIhLA8v9Q=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=W4eqLZ3FmuMven4S7HnyU/N2/KWs4MWFMoEVTXWvJ3S+Gc+OwDPsFy3kmuoOJsOBX
	 UaS8wb1P73UWduVLNTQnZT58NXrWf8LrrE9tX5e/qZYwSVtjvFLIRJdu+TTbpAxxgG
	 yZS/EQu3DpMl1NMaOj3RR7wacjzo57chBidPxzQQ=
Date: Tue, 15 Dec 2026 16:38:48 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,zhaozhengzhuo@uniontech.com,
	yuzhao@google.com,yuanchu@google.com,youngjun.park@lge.com,
	ying.huang@linux.alibaba.com,willy@infradead.org,weixugc@google.com,
	wangzicheng@honor.com,vernon2gm@gmail.com,vbabka@kernel.org,
	usama.arif@linux.dev,tz2294@columbia.edu,surenb@google.com,sj@kernel.org,
	shakeel.butt@linux.dev,ryncsn@gmail.com,ryan.roberts@arm.com,
	roman.gushchin@linux.dev,rientjes@google.com,ridong.chen@linux.dev,
	qi.zheng@linux.dev,nphamcs@gmail.com,nico.pache@linux.dev,
	muchun.song@linux.dev,mhocko@kernel.org,maxmuzaf@gmail.com,ljs@kernel.org,
	liuxiang.277@bytedance.com,lianux.mm@gmail.com,liam@infradead.org,
	lance.yang@linux.dev,kunwu.chan@gmail.com,joannelkoong@gmail.com,
	jm5905938@gmail.com,hui.zhu@linux.dev,hughd@google.com,hi@tychen.cc,
	hannes@cmpxchg.org,gourry@gourry.net,ehab.ababneh@intel.com,dev.jain@arm.com,
	david@kernel.org,chrisl@kernel.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	kasong@tencent.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209-mglru-fg-v9-15-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-15-9a20fce0c70d@tencent.com>
Subject: [merged mm-stable] mm-factor-out-folio_mark_accessed_vma.patch removed from -mm tree
Message-Id: <20261216003848.E8E7B1F00936@smtp.kernel.org>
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

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kairui Song <kasong@tencent.com>
Subject: mm: factor out folio_mark_accessed_vma()
Date: Wed, 09 Dec 2026 04:24:45 +0800

The zap paths translate a young page table entry into folio hotness with
folio_mark_accessed(), but only for a VMA with recency: vma_has_recency()
is false for VM_SEQ_READ, VM_RAND_READ and FMODE_NOREUSE areas, where an
access carries no recency info by definition. [1]

Factor that rule out into folio_mark_accessed_vma(), so it lives in one
place instead of in every page table walk that feeds the LRU, and convert
the two zap paths. The huge mapping split paths will follow.

No functional change.

Link: https://patch.msgid.link/20261209-mglru-fg-v9-15-9a20fce0c70d@tencent.com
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
Cc: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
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
@@ -2527,9 +2527,8 @@ static void zap_huge_pmd_folio(struct mm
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


