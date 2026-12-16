Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381520;
	b=QdxxVitS9efPyJbNKLvygl0xh70nEMWIWshfJX6VxIuFFDffr13Hpv4Fc/SkIV03+uzK
	 0zuC0Ya5p6U/+FIh3iJZ+7rFDvnVlw/mhWtXGai/12mqon0VokkapDcvVhJt1dnkaLFMz
	 Iw3K1CseYV63A+jjBDURBv/BG7dCcBuaTKzj5wF6OeIZYqknUCX/GFb60JTdQzWXFAhMj
	 /RWie9hQUf25iv3zpK74flej+5LedQMhijbL8YdMdoU4iA6xq22344zePLl/PlccHqotm
	 udMUcIPQu15I/Emm8KoO1tjKHTjsLdp1B83vGXy0jd370eGKC0/LR45+EmsE0FkYufA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381520;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=JiHsVGopC9AiCRu6P0CXCcT5c91+RccbvXZQ+Aww0rI=;
	b=abEOwdNqYiQYb6B88o/JjY5JSTSAV7p3UEDZd66W77JynAwb5TYf+yvEqL364Gvlk+oB
	 GC9EWYDPtfrtbzH1j5Se+BotvfCnuXygJFwxxKOVu8z5gSz1lW5zaePvvHEsh+fyH9a07
	 +15z4Aqeko8+pl9Mu6uVi/hNkc+7wY6XICz597Z8pNbEckcfWy5RivTgS8H91HsEwwYq6
	 5KbDRZ2ppOz8mm7GRLN9wrLHCZdKHjbkxiQT4pjfy7mSZIUSaqcgiH2E3G0k3aGZmg4Wx
	 RoLzqpLPYJJo7Y5qGsbdpjbekZvt1Ma0fCYjqt856lu7Ri8bNmGoIJ+VFSkz99hd2Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=e2xsToAK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D500E606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=e2xsToAK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9236B1F00936;
	Wed, 16 Dec 2026 00:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381520;
	bh=JiHsVGopC9AiCRu6P0CXCcT5c91+RccbvXZQ+Aww0rI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=e2xsToAKsA956tytVBurYPdtPHjkK5jY9m7/UihtarabpPNl9w53NX6Vabk7Nlve6
	 UptDH5BtVOG9dKc5zqac0sn97zPwMRx79sFd5tYF/RlgxlA7IGOkJJiC0Ym1xccvzo
	 uQioIRx5dSH4INbkfbILfTdtfLEH0WRUBy+3IjVw=
Date: Tue, 15 Dec 2026 16:38:40 -0800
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
	akpm@linux-foundation.org,kasong@tencent.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209-mglru-fg-v9-11-9a20fce0c70d@tencent.com>
References: <20261209-mglru-fg-v9-11-9a20fce0c70d@tencent.com>
Subject: [merged mm-stable] mm-mglru-smaps-convert-to-lru-refs-based-operations-for-mglru.patch removed from -mm tree
Message-Id: <20261216003840.9236B1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru, smaps: convert to LRU refs based operations for MGLRU
has been removed from the -mm tree.  Its filename was
     mm-mglru-smaps-convert-to-lru-refs-based-operations-for-mglru.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kairui Song <kasong@tencent.com>
Subject: mm/mglru, smaps: convert to LRU refs based operations for MGLRU
Date: Wed, 09 Dec 2026 04:24:41 +0800

PG_referenced is only the lowest bit of the folio LRU refs count
(LRU_REFS_FLAGS) now, and MGLRU never kept it stable: promotion used to
clear it, and now it toggles as the count grows. But with the LRU
referenced count as a stable API now, we can use two helpers to provide
in-kernel users a stable and sane reading of the referenced status of
an LRU managed folio.

Add folio_test_lru_refs() and folio_clear_lru_refs(), which cover the
PG_young page-idle hint and use the refs count when MGLRU is enabled and
PG_referenced otherwise, and switch the smaps paths over to them.

Convert smaps as the first user of them. MGLRU now reports every folio
with a nonzero count, so the reading no longer flickers and clearing no
longer results in an ambiguous status.

The classical LRU case is unchanged, and its internals keep using the
raw PG_referenced helpers.

Link: https://patch.msgid.link/20261209-mglru-fg-v9-11-9a20fce0c70d@tencent.com
Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Zi Yan <ziy@nvidia.com>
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
Cc: Hui Zhu <hui.zhu@linux.dev>
Cc: Maxim Muzafarov <maxmuzaf@gmail.com>
Cc: Tianyi Chen <hi@tychen.cc>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: Ridong Chen <ridong.chen@linux.dev>

 fs/proc/task_mmu.c        |    8 +++-----
 include/linux/mm_inline.h |   35 +++++++++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+), 5 deletions(-)

--- a/fs/proc/task_mmu.c~mm-mglru-smaps-convert-to-lru-refs-based-operations-for-mglru
+++ a/fs/proc/task_mmu.c
@@ -890,7 +890,7 @@ static void smaps_account(struct mem_siz
 
 	mss->resident += size;
 	/* Accumulate the size in pages that have been accessed. */
-	if (young || folio_test_young(folio) || folio_test_referenced(folio))
+	if (young || folio_test_lru_refs(folio))
 		mss->referenced += size;
 
 	/*
@@ -1693,8 +1693,7 @@ static int clear_refs_pte_range(pmd_t *p
 
 		/* Clear accessed and referenced bits. */
 		pmdp_test_and_clear_young(vma, addr, pmd);
-		folio_test_clear_young(folio);
-		folio_clear_referenced(folio);
+		folio_clear_lru_refs(folio);
 out:
 		spin_unlock(ptl);
 		return 0;
@@ -1722,8 +1721,7 @@ out:
 
 		/* Clear accessed and referenced bits. */
 		ptep_test_and_clear_young(vma, addr, pte);
-		folio_test_clear_young(folio);
-		folio_clear_referenced(folio);
+		folio_clear_lru_refs(folio);
 	}
 	pte_unmap_unlock(pte - 1, ptl);
 	cond_resched();
--- a/include/linux/mm_inline.h~mm-mglru-smaps-convert-to-lru-refs-based-operations-for-mglru
+++ a/include/linux/mm_inline.h
@@ -9,6 +9,7 @@
 #include <linux/string.h>
 #include <linux/userfaultfd_k.h>
 #include <linux/leafops.h>
+#include <linux/page_idle.h>
 
 /**
  * folio_is_file_lru - Should the folio be on a file LRU or anon LRU?
@@ -519,6 +520,40 @@ static inline void folio_inc_lru_refs_fa
 	} while (!try_cmpxchg(folio_flags(folio, 0), &old_flags, new_flags));
 }
 
+/**
+ * folio_test_lru_refs - Test if an LRU managed folio has been referenced.
+ * @folio: The folio to test.
+ *
+ * Returns true if the MGLRU refs count is nonzero, or PG_referenced is set,
+ * which is also correct for the non-MGLRU case, or if PG_young is set. Kept
+ * as a separate helper, to avoid splattering the lru_gen_enabled() static key.
+ */
+static inline bool folio_test_lru_refs(const struct folio *folio)
+{
+	if (folio_test_young(folio))
+		return true;
+	if (lru_gen_enabled())
+		return folio_lru_refs(folio) > 0;
+	return folio_test_referenced(folio);
+}
+
+/**
+ * folio_clear_lru_refs - Clear the referenced state of an LRU managed folio.
+ * @folio: The folio to clear.
+ *
+ * Reset the MGLRU refs count to zero, or clear PG_referenced, leaving
+ * PG_workingset alone for the non-MGLRU case, and clear PG_young. Kept as a
+ * separate helper just like folio_test_lru_refs().
+ */
+static inline void folio_clear_lru_refs(struct folio *folio)
+{
+	folio_test_clear_young(folio);
+	if (lru_gen_enabled())
+		folio_set_lru_refs(folio, 0);
+	else
+		folio_clear_referenced(folio);
+}
+
 static __always_inline
 void lruvec_add_folio(struct lruvec *lruvec, struct folio *folio)
 {
_

Patches currently in -mm which might be from kasong@tencent.com are


