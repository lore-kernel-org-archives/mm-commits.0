Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414774;
	b=rQ339HXr2Oh30PY7uFGll5NEM5qfFh6NWlBmSrHZJO7nuHstN1NNO16oXJiaZI5LDBpn
	 xLLtGPzGoGTufHxguR+DxCn4R9yeFHNzfum2zIiD5S5Y4Af/1KOe412675SP2X3BMyTaw
	 cGeCKqDRgpSBjQT0xy+BMhii1pQHSl55K9cwDcnjPlIox28IIg4UfM/piv1jHWJZHHoAs
	 DzwRC0QvxJB1ARP7ZSf38ux35YxKCfstNsX88VbNrKFC5SYUCbK2aDMqetu/xmdFQu2XW
	 CSKuQUJrmlfcDQeFUu57Gz1Q4/fpkKNzWcplHwExWPlRBblJq8lp0a9F2ftoq+ag91A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414774;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=vne5x4rS/Sy5JZ5bE24tGP0wnSSZUX9ylXf6fCi/lw4=;
	b=xPJKDeJV54TkCkexFQ1H8DXum8If1+PQZO6/ZAKVBQaaXBwNc3/+Hyr5F4jDLehUIcIK
	 GAfWT8YIu9h8oRfMhmVzVZn1KcOkBtUpLRaJ2rUKxkSy4xlcr/rD539NcFUI5AeSMI8Qn
	 XRdtwMy0RfVrNeiSmOxkDwmn3Ghf5EtC+ezq8P6dbVxT/Bn/aJrgeuFY3ryQHV0lUPfXN
	 GD8i37H38mP91BWLT5e1EV5Pz7Pzq3/n2+zLjdblc9W+nwF+oMXJpdHl9jzlIupU6OPCP
	 /wl51CuMRcpqrAkdFQ5Y5qbMIYkfn/LV/oabbdsG/2QidzUdDRiDY6r2EKxnpWe29gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCnSxxit;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C17606A31F;
	Wed, 16 Dec 2026 09:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCnSxxit
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88F721F00936;
	Wed, 16 Dec 2026 09:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797414773;
	bh=vne5x4rS/Sy5JZ5bE24tGP0wnSSZUX9ylXf6fCi/lw4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TCnSxxit0CsyJ7xR3ewPoe4Yen5gzfr42/bWimoHY/xNo85/WSa872iK8a/n4zgs6
	 7DeGm4KqRJgzkLop/ga81B8VqLoyefp/79AkEBQPgvhd8KcmgaDmb0DpOc3YpqEBoL
	 U/C+3YC9vRcaf14OngZG8kpjh+PzyNg1NbxCFn4rOFvi/3MdXDc9OCAAjbJ/QB52aX
	 MpIgKuhIptd9/qPbTKUHguLqabl6hxhmI8EqOmEriBhTSob5LzSOhvw/vnEFue9t3/
	 oRQRp5qDumntKY9vwl9v5Mgq7iRkolAHEJcVNS+VUL5xn9VoALGnApd9Xd0jUcAe9r
	 CY56xqP0PR3gg==
Message-ID: <e0b4b3e7-32cf-4b73-b2d8-c0da993c83a6@kernel.org>
Date: Wed, 16 Dec 2026 10:52:44 +0100
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [GIT PULL] mm.git MM updates for 7.5-rc1, second batch
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, mm-commits@vger.kernel.org,
 linux-kernel@vger.kernel.org, Tejun Heo <tj@kernel.org>,
 Kiryl Shutsemau <kas@kernel.org>, Ridong Chen <chenridong@xiaomi.com>,
 Kairui Song <kasong@tencent.com>, Yeoreum Yun <yeoreum.yun@arm.com>,
 "Abhishek Bapat," <abhishekbapat@google.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Tal Zussman <tz2294@columbia.edu>,
 Harry Yoo <harry@kernel.org>, Michal Hocko <mhocko@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>
References: <20261215211810.b9a46f1cc30610e419f33b1b@linux-foundation.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261215211810.b9a46f1cc30610e419f33b1b@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 06:18, Andrew Morton wrote:
> 
> David, please merge this followup batch of merge window material.

Thanks, pulled. Compiles are still running but looks good so far.

> 
> This is the messy bit.  Numerous rejects against other MM trees which
> you've already encountered and dealt with.  

Same conflict resolutions as I was carrying in mm-next -> next. I'll CC
relevant people just so they can chime in if anything in the final conflict
resolution looks odd.

Thanks to "git rerere" this was mostly automatic :)


$ git show --remerge-diff HEAD
[snip]
diff --git a/include/linux/alloc_tag.h b/include/linux/alloc_tag.h
remerge CONFLICT (content): Merge conflict in include/linux/alloc_tag.h
index 54e2d2d4d8da..f1849a4fc0ff 100644
--- a/include/linux/alloc_tag.h
+++ b/include/linux/alloc_tag.h
@@ -134,7 +134,8 @@ static inline bool mem_alloc_profiling_enabled(void)

 static inline void alloc_tag_set_inaccurate(struct alloc_tag *tag)
 {
-	atomic_or(CODETAG_FLAG_INACCURATE, &tag->ct.flags);
+	if (tag)
+		atomic_or(CODETAG_FLAG_INACCURATE, &tag->ct.flags);
 }

 static inline bool alloc_tag_is_inaccurate(struct alloc_tag *tag)
@@ -279,20 +280,6 @@ static inline void alloc_tag_sub(union codetag_ref *ref, size_t bytes, const voi
 	ref->ct = NULL;
 }

-<<<<<<< a570b512ff00 (Merge tag 'mm-core-7.5-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/mm/core into for-linus)
-static inline void alloc_tag_set_inaccurate(struct alloc_tag *tag)
-{
-	if (tag)
-		tag->ct.flags |= CODETAG_FLAG_INACCURATE;
-}
-
-static inline bool alloc_tag_is_inaccurate(struct alloc_tag *tag)
-{
-	return !!(tag->ct.flags & CODETAG_FLAG_INACCURATE);
-}
-
-=======
->>>>>>> 68d9de88d78d (selftests: cgroup: fix pipe fd leak in test_memcg_sock())
 #define alloc_tag_record(p)	((p) = current->alloc_tag)

 #else /* CONFIG_MEM_ALLOC_PROFILING */
diff --git a/include/linux/oom.h b/include/linux/oom.h
remerge CONFLICT (content): Merge conflict in include/linux/oom.h
index 6618bcb4fd35..0963319ab74f 100644
--- a/include/linux/oom.h
+++ b/include/linux/oom.h
@@ -76,12 +76,6 @@ static inline bool tsk_is_oom_victim(struct task_struct * tsk)
 	return tsk->signal->oom_mm;
 }

-<<<<<<< a570b512ff00 (Merge tag 'mm-core-7.5-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/mm/core into for-linus)
-/**
- * check_stable_address_space - check whether the address space of an mm is
- *				still stable
- * @mm: the mm to check
-=======
 /*
  * Use this helper if tsk->mm != mm and the victim mm needs a special
  * handling. This is guaranteed to stay true after once set.
@@ -91,14 +85,10 @@ static inline bool mm_is_oom_victim(struct mm_struct *mm)
 	return mm_flags_test(MMF_OOM_VICTIM, mm);
 }

-/*
- * Checks whether a page fault on the given mm is still reliable.
- * This is no longer true if the oom reaper started to reap the
- * address space which is reflected by MMF_UNSTABLE flag set in
- * the mm. At that moment any !shared mapping would lose the content
- * and could cause a memory corruption (zero pages instead of the
- * original content).
->>>>>>> 68d9de88d78d (selftests: cgroup: fix pipe fd leak in test_memcg_sock())
+/**
+ * check_stable_address_space - check whether the address space of an mm is
+ *				still stable
+ * @mm: the mm to check
  *
  * Checks whether a page fault on the given mm is still reliable. This is no
  * longer true once the OOM reaper or process_mrelease() started reaping the
diff --git a/include/linux/userfaultfd_k.h b/include/linux/userfaultfd_k.h
remerge CONFLICT (content): Merge conflict in include/linux/userfaultfd_k.h
index f8030c368f0d..5909c0f04407 100644
--- a/include/linux/userfaultfd_k.h
+++ b/include/linux/userfaultfd_k.h
@@ -249,7 +249,6 @@ static inline bool userfaultfd_huge_pmd_rwp(struct vm_area_struct *vma,
 	return userfaultfd_rwp(vma) && pmd_uffd(pmd);
 }

-<<<<<<< a570b512ff00 (Merge tag 'mm-core-7.5-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/mm/core into for-linus)
 static inline bool userfaultfd_pte_protected(struct vm_area_struct *vma,
 					     pte_t pte)
 {
@@ -262,10 +261,7 @@ static inline bool userfaultfd_huge_pmd_protected(struct vm_area_struct *vma,
 	return userfaultfd_protected(vma) && pmd_uffd(pmd);
 }

-static inline bool userfaultfd_armed(struct vm_area_struct *vma)
-=======
 static __always_inline bool userfaultfd_armed(struct vm_area_struct *vma)
->>>>>>> 68d9de88d78d (selftests: cgroup: fix pipe fd leak in test_memcg_sock())
 {
 	return vma_test_any_mask(vma, __VMA_UFFD_FLAGS);
 }
@@ -409,7 +405,6 @@ static inline bool userfaultfd_huge_pmd_rwp(struct vm_area_struct *vma,
 	return false;
 }

-<<<<<<< a570b512ff00 (Merge tag 'mm-core-7.5-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/mm/core into for-linus)
 static inline bool userfaultfd_pte_protected(struct vm_area_struct *vma,
 					     pte_t pte)
 {
@@ -422,10 +417,7 @@ static inline bool userfaultfd_huge_pmd_protected(struct vm_area_struct *vma,
 	return false;
 }

-static inline bool userfaultfd_armed(struct vm_area_struct *vma)
-=======
 static __always_inline bool userfaultfd_armed(struct vm_area_struct *vma)
->>>>>>> 68d9de88d78d (selftests: cgroup: fix pipe fd leak in test_memcg_sock())
 {
 	return false;
 }
diff --git a/mm/gup.c b/mm/gup.c
remerge CONFLICT (content): Merge conflict in mm/gup.c
index 6d826ec3096e..a5a4e95f8313 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3035,24 +3035,13 @@ static unsigned long gup_fast_pte_range(pmd_t pmd, pmd_t *pmdp,
 		 * see Documentation/core-api/pin_user_pages.rst for
 		 * details.
 		 */
-<<<<<<< a570b512ff00 (Merge tag 'mm-core-7.5-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/mm/core into for-linus)
 		if ((flags & FOLL_PIN) && arch_make_folio_accessible(folio))
 			goto out;
-=======
-		if ((flags & FOLL_PIN) && arch_make_folio_accessible(folio)) {
-			gup_put_folio(folio, 1, flags);
-			goto pte_unmap;
-		}
-		folio_inc_lru_refs_fast(folio);
-		pages[nr_pages] = page;
-		nr_pages++;
-	} while (ptep++, addr += PAGE_SIZE, addr != end);
->>>>>>> 68d9de88d78d (selftests: cgroup: fix pipe fd leak in test_memcg_sock())

 		if (nr_batch > 1 && try_grab_folio(folio, nr_batch - 1, flags))
 			nr_batch = 1;

-		folio_set_referenced(folio);
+		folio_inc_lru_refs_fast(folio);
 		for (i = 0; i < nr_batch; i++)
 			pages[nr_pages + i] = page + i;
 		nr_pages += nr_batch;
diff --git a/mm/khugepaged.c b/mm/khugepaged.c
remerge CONFLICT (content): Merge conflict in mm/khugepaged.c
index 25ecb8d6b581..d0a07f83b006 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -384,16 +384,11 @@ int hugepage_madvise(struct vm_area_struct *vma,
 {
 	switch (advice) {
 	case MADV_HUGEPAGE:
-<<<<<<< a570b512ff00 (Merge tag 'mm-core-7.5-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/mm/core into for-linus)
 		/* PTE batching doesn't work reliably. */
 		if (vma_test_single_mask(vma, VMA_SHADOW_STACK))
 			break;
-		*vm_flags &= ~VM_NOHUGEPAGE;
-		*vm_flags |= VM_HUGEPAGE;
-=======
 		vma_flags_clear(vma_flags, VMA_NOHUGEPAGE_BIT);
 		vma_flags_set(vma_flags, VMA_HUGEPAGE_BIT);
->>>>>>> 68d9de88d78d (selftests: cgroup: fix pipe fd leak in test_memcg_sock())
 		break;
 	case MADV_NOHUGEPAGE:
 		vma_flags_clear(vma_flags, VMA_HUGEPAGE_BIT);
diff --git a/mm/vmscan.c b/mm/vmscan.c
remerge CONFLICT (content): Merge conflict in mm/vmscan.c
index f8da9c52953c..bd966d911f04 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -72,122 +72,7 @@
 #include "swap.h"

 #define CREATE_TRACE_POINTS
-<<<<<<< a570b512ff00 (Merge tag 'mm-core-7.5-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/mm/core into for-linus)
-#include <trace/events/vmscan.h>
-
-struct scan_control {
-	/* How many pages shrink_list() should reclaim */
-	unsigned long nr_to_reclaim;
-
-	/*
-	 * Nodemask of nodes allowed by the caller. If NULL, all nodes
-	 * are scanned.
-	 */
-	const nodemask_t *nodemask;
-
-	/*
-	 * The memory cgroup that hit its limit and as a result is the
-	 * primary target of this reclaim invocation.
-	 */
-	struct mem_cgroup *target_mem_cgroup;
-
-	/*
-	 * Scan pressure balancing between anon and file LRUs
-	 */
-	unsigned long	anon_cost;
-	unsigned long	file_cost;
-
-	/* Swappiness value for proactive reclaim. Always use sc_swappiness()! */
-	int *proactive_swappiness;
-
-	/* Can active folios be deactivated as part of reclaim? */
-#define DEACTIVATE_ANON 1
-#define DEACTIVATE_FILE 2
-	unsigned int may_deactivate:2;
-	unsigned int force_deactivate:1;
-	unsigned int skipped_deactivate:1;
-
-	/* zone_reclaim_mode, boost reclaim */
-	unsigned int may_writepage:1;
-
-	/* zone_reclaim_mode */
-	unsigned int may_unmap:1;
-
-	/* zone_reclaim_mode, boost reclaim, cgroup restrictions */
-	unsigned int may_swap:1;
-
-	/* Not allow cache_trim_mode to be turned on as part of reclaim? */
-	unsigned int no_cache_trim_mode:1;
-
-	/* Has cache_trim_mode failed at least once? */
-	unsigned int cache_trim_mode_failed:1;
-
-	/* Proactive reclaim invoked by userspace */
-	unsigned int proactive:1;
-
-	/*
-	 * Cgroup memory below memory.low is protected as long as we
-	 * don't threaten to OOM. If any cgroup is reclaimed at
-	 * reduced force or passed over entirely due to its memory.low
-	 * setting (memcg_low_skipped), and nothing is reclaimed as a
-	 * result, then go back for one more cycle that reclaims the protected
-	 * memory (memcg_low_reclaim) to avert OOM.
-	 */
-	unsigned int memcg_low_reclaim:1;
-	unsigned int memcg_low_skipped:1;
-
-	/* Shared cgroup tree walk failed, rescan the whole tree */
-	unsigned int memcg_full_walk:1;
-
-	unsigned int hibernation_mode:1;
-
-	/* One of the zones is ready for compaction */
-	unsigned int compaction_ready:1;
-
-	/* The allocation may not steal from other migratetypes' blocks */
-	unsigned int nofragment:1;
-
-	/* There is easily reclaimable cold cache in the current node */
-	unsigned int cache_trim_mode:1;
-
-	/* The file folios on the current node are dangerously low */
-	unsigned int file_is_tiny:1;
-
-	/* Always discard instead of demoting to lower tier memory */
-	unsigned int no_demotion:1;
-
-	/* Allocation order */
-	s8 order;
-
-	/* Scan (total_size >> priority) pages at once */
-	s8 priority;
-
-	/* The highest zone to isolate folios for reclaim from */
-	s8 reclaim_idx;
-
-	/* This context's GFP mask */
-	gfp_t gfp_mask;
-
-	/* Incremented by the number of inactive pages that were scanned */
-	unsigned long nr_scanned;
-
-	/* Number of pages freed so far during a call to shrink_zones() */
-	unsigned long nr_reclaimed;
-
-	struct {
-		unsigned int dirty;
-		unsigned int congested;
-		unsigned int writeback;
-		unsigned int immediate;
-		unsigned int taken;
-	} nr;
-
-	/* for recording the reclaimed slab by now */
-	struct reclaim_state reclaim_state;
-};
-=======
 #include "trace_vmscan.h"
->>>>>>> 68d9de88d78d (selftests: cgroup: fix pipe fd leak in test_memcg_sock())

 #ifdef ARCH_HAS_PREFETCHW
 static inline void prefetchw_prev_lru_folio(struct folio *folio,
@@ -1416,7 +1301,6 @@ static bool may_enter_fs(struct folio *folio, gfp_t gfp_mask)
 }

 /*
-<<<<<<< a570b512ff00 (Merge tag 'mm-core-7.5-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/mm/core into for-linus)
  * Maximum number of staged folios that shrink_folio_list() collects before
  * it flushes the TLB.
  */
@@ -1513,7 +1397,9 @@ static int staged_folios_alloc_swap(struct staged_folios *staged,
 	staged_folios_flush(staged);
 	may_sync_discard = true;
 	return folio_alloc_swap(folio, may_sync_discard);
-=======
+}
+
+/*
  * Legacy memcg reclaim has no dirty throttling and waits for writeback in
  * shrink_folio_list() instead. That wait can deadlock against a filesystem
  * freeze:
@@ -1560,7 +1446,6 @@ static void memcg_wait_writeback(struct folio *folio)
 			return;
 		}
 	}
->>>>>>> 68d9de88d78d (selftests: cgroup: fix pipe fd leak in test_memcg_sock())
 }

 /*
@@ -1767,16 +1652,12 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 			/* Case 3 above */
 			} else {
 				folio_unlock(folio);
-<<<<<<< a570b512ff00 (Merge tag 'mm-core-7.5-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/mm/core into for-linus)
 				/*
 				 * Don't wait for writeback while keeping
 				 * staged folios locked.
 				 */
 				staged_folios_flush(&staged);
-				folio_wait_writeback(folio);
-=======
 				memcg_wait_writeback(folio);
->>>>>>> 68d9de88d78d (selftests: cgroup: fix pipe fd leak in test_memcg_sock())
 				/* then go back and try same folio again */
 				list_add_tail(&folio->lru, folio_list);
 				continue;
diff --git a/mm/vmscan.h b/mm/vmscan.h
index 6551f0a6691a..a2c7e5446f97 100644
--- a/mm/vmscan.h
+++ b/mm/vmscan.h
@@ -77,6 +77,9 @@ struct scan_control {
 	/* One of the zones is ready for compaction */
 	unsigned int compaction_ready:1;

+	/* The allocation may not steal from other migratetypes' blocks */
+	unsigned int nofragment:1;
+
 	/* There is easily reclaimable cold cache in the current node */
 	unsigned int cache_trim_mode:1;


> And I'm presently seeing
> five upcoming conflicts versus non-MM trees.  Those, along with Mark
> and Sasha's resolutions are:
> 
> fs/super.c, vs fs-next tree:
> https://lore.kernel.org/axAWVwYB_NkDYXFa@sirena.org.uk/
> 
> kernel/fork.c, vs fs-next tree:
> https://lore.kernel.org/ayAFeRxgM0RAyQjm@sirena.org.uk/
> 
> mm/alloc_tag.c, vs fs-next tree:
> https://lore.kernel.org/ayAFbiq0ReugLA_F@sirena.org.uk/
> 
> tools/testing/selftests/cgroup/test_memcontrol.c, vs cgroup tree:
> https://lore.kernel.org/ayAoMsUpNdgoESEg@sirena.org.uk/
> 
> mm/alloc_tag, vs fs-next tree:
> https://lore.kernel.org/20261213184407.1714862-1-sashal@kernel.org
> 

Ack, I'll point these out to Linus, thanks!

-- 
Cheers,

David
