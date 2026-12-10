Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906716;
	b=4CbCOUCeh44sZgSGRVx14zPpZlOKI9WMhaWoKd4Bv0CD+gJw8wVsQTIqT9ry8EuIFtQt
	 o0KMCk+E8iuC1Q41u1t6Z79Ckv4AFogxsE2Gy0FGIFi32FQftiWKLMUOyinXUoZCzEj0Y
	 QPbXfSbD70bYGBk4DP+SF4AvB1Rtg+FNIDZ0bCu0/ivUDkFFJxdrkF+B8EOaYVWyaCqnT
	 VOhCoGIUhVshP05+Arsl/WkDXOazln88121VjUTd+ux45n9aLy//7eYdaiZxtNjp9LA0H
	 PzHEUrKAUGAqta5/C4KcrG/6WIGaElCnkSYsOVprhuh/T2zO3zaAANUTPdKogS1aYUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906716;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2/Cq+epc0kJF4sfhjHX/nD1RkY3u1UmpRf2C4s7MdQw=;
	b=XcdgfyM4I4JsWOVNZfwhyOBylA9uzL0VqmKWy+5oanv5YsNvZDRSyP03C2++PQ0M6wCH
	 6DP3U3XBSKaP6y+K9vvWu8o/dD8VwdK8eIGYGZC6viDyM/tN5yh/ZZiDU4sT6XsZfilh/
	 +Jb2MFLHGs1FTxdAv4ixZFeBwPrUXRBOy5Lk5eblgFjkwa0boN2oQ0mo2tfwPzVsLT2qg
	 0mb0A0JEFdMo1BAln2dVw0/juGkwnmpxIhAbc9Er8sTo+1C4UVDDoA0aIJgC2YN5SLpt1
	 XSJ3FlQq7GZ51werJRVAzkKD+ViB/HPDlXNTY82eEIM5pf/eoaQddkl15Y7gHhTZdMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dXDNg/lM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864A4606A327
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 12:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXDNg/lM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34BE81F0092B;
	Thu, 10 Dec 2026 12:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906716;
	bh=2/Cq+epc0kJF4sfhjHX/nD1RkY3u1UmpRf2C4s7MdQw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=dXDNg/lMJDJwZ/04avHN7abjvdJ6xP88g3fTraiQ230688N1qKZgLLFfqS7u4Y3bY
	 xrNRbtJLZ/oBcR1GSolzz7Kvo4eYDoeQ/8SlySTN0TZ2FIAsnA6g0dZ3R7yrrG2aUK
	 0LsJFpFhVdhBY53tw4wcjJcMk/ILNI5sqJ5gBoTJ0c2ESkqLNIQmqlMHwsEn7Pdq0B
	 89079I43FZO510e/F3/veJmRw+NLuCVvvpdCQkvY0HFFPH+kV7IAr1SNZtzp6HBi9F
	 WSNEuiFtsQKgPjqWphZZ3tpY/s4RaaL6V3STmWe0bMfc5IhzxEIBc+VDRLkApbVH2a
	 hv4mcmWaaKB4A==
Message-ID: <9c2842f3-9954-4b7b-a78c-641176ec57f6@kernel.org>
Date: Thu, 10 Dec 2026 13:45:06 +0100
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
Subject: Re: + mm-vma-ensure-constant-folding-of-vma-flag-operations.patch
 added to mm-new branch
To: Andrew Morton <akpm@linux-foundation.org>
Cc: mm-commits@vger.kernel.org, vbabka@kernel.org, surenb@google.com,
 shakeel.butt@linux.dev, rppt@kernel.org, pjw@kernel.org, pfalcato@suse.de,
 peterx@redhat.com, palmer@dabbelt.com, ndesaulniers@google.com,
 nathan@kernel.org, morbo@google.com, mhocko@suse.com, liam@infradead.org,
 justinstitt@google.com, jannh@google.com, aou@eecs.berkeley.edu,
 andrii.nakryiko@gmail.com, alex@ghiti.fr, ljs@kernel.org
References: <20261207-fix-gcc-vma-flags-folding-v1-2-fe21254695c2@kernel.org>
 <20261208072956.6ABDA1F00936@smtp.kernel.org>
 <28150b2e-f6fa-42aa-9a83-093f5138eb40@kernel.org>
 <20261209100654.e4a47f321330b7669132cc2c@linux-foundation.org>
 <10073b06-cc89-4e07-aec4-7b8073f31aaa@kernel.org>
 <20261209110919.cd9509a2f82b6ec6dbf478bf@linux-foundation.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261209110919.cd9509a2f82b6ec6dbf478bf@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 20:09, Andrew Morton wrote:
> On Wed, 9 Dec 2026 19:37:40 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:
> 
>>
>> I also hit a small contextual conflict I didn't report yet:
>>
>> ...
>>
>> Due to 
>>
>> Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>> Date:   Fri Nov 13 21:45:19 2026 +0000
>>
>>     mm/mmap: free gathered pages before MMF_OOM_SKIP
> 
> np, that's in the week 2 pile also.
> 
> It's officially Against Linus Rules to do what I'm going to do here -
> fix up conflicts at the last minute.  He wants to see the inter-tree
> conflicts and fix them himself. 

Yeah, otoh, we have these conflict resolutions in -next.

> I used to do this *all the time* for
> many years but one time I messed it up and got shouted at.
> 
> But this is short-term intra-MM sausage making and we shouldn't expose
> him to it, IMO.
> 
> Also, it'll be fine.

Yeah, once all MM stuff goes through mm-next, we'll just fix it up there when merging.

> 
>> I'll send out an email before the merge window opens where I summarize all conflict
>> resolutions I applied so we know we're good.
> 
> OK.  I'd be interested in seeing such a summary now if it's quick to do.

This is the overall (resolution) diff from yesterday's for-next merge:


diff --git a/include/linux/alloc_tag.h b/include/linux/alloc_tag.h
index 21ecfd0238d9..94a62dd55fff 100644
--- a/include/linux/alloc_tag.h
+++ b/include/linux/alloc_tag.h
@@ -139,7 +139,8 @@ static inline bool mem_alloc_profiling_enabled(void)

 static inline void alloc_tag_set_inaccurate(struct alloc_tag *tag)
 {
-     atomic_or(CODETAG_FLAG_INACCURATE, &tag->ct.flags);
+     if (tag)
+             atomic_or(CODETAG_FLAG_INACCURATE, &tag->ct.flags);
 }

 static inline bool alloc_tag_is_inaccurate(struct alloc_tag *tag)
@@ -284,20 +285,6 @@ static inline void alloc_tag_sub(union codetag_ref *ref, size_t bytes, const voi
      ref->ct = NULL;
 }

-<<<<<<< HEAD
-static inline void alloc_tag_set_inaccurate(struct alloc_tag *tag)
-{
-     if (tag)
-             tag->ct.flags |= CODETAG_FLAG_INACCURATE;
-}
-
-static inline bool alloc_tag_is_inaccurate(struct alloc_tag *tag)
-{
-     return !!(tag->ct.flags & CODETAG_FLAG_INACCURATE);
-}
-
-=======
->>>>>>> akpm/mm-unstable
 #define alloc_tag_record(p)  ((p) = current->alloc_tag)

 #else /* CONFIG_MEM_ALLOC_PROFILING */
diff --git a/include/linux/oom.h b/include/linux/oom.h
index ce077092c110..0963319ab74f 100644
--- a/include/linux/oom.h
+++ b/include/linux/oom.h
@@ -76,12 +76,6 @@ static inline bool tsk_is_oom_victim(struct task_struct * tsk)
      return tsk->signal->oom_mm;
 }

-<<<<<<< HEAD
-/**
- * check_stable_address_space - check whether the address space of an mm is
- *                           still stable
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
->>>>>>> akpm/mm-unstable
+/**
+ * check_stable_address_space - check whether the address space of an mm is
+ *                           still stable
+ * @mm: the mm to check
  *
  * Checks whether a page fault on the given mm is still reliable. This is no
  * longer true once the OOM reaper or process_mrelease() started reaping the
diff --git a/include/linux/userfaultfd_k.h b/include/linux/userfaultfd_k.h
index 24c20611e88d..5909c0f04407 100644
--- a/include/linux/userfaultfd_k.h
+++ b/include/linux/userfaultfd_k.h
@@ -249,7 +249,6 @@ static inline bool userfaultfd_huge_pmd_rwp(struct vm_area_struct *vma,
      return userfaultfd_rwp(vma) && pmd_uffd(pmd);
 }

-<<<<<<< HEAD
 static inline bool userfaultfd_pte_protected(struct vm_area_struct *vma,
                                           pte_t pte)
 {
@@ -262,10 +261,7 @@ static inline bool userfaultfd_huge_pmd_protected(struct vm_area_struct *vma,
      return userfaultfd_protected(vma) && pmd_uffd(pmd);
 }

-static inline bool userfaultfd_armed(struct vm_area_struct *vma)
-=======
 static __always_inline bool userfaultfd_armed(struct vm_area_struct *vma)
->>>>>>> akpm/mm-unstable
 {
      return vma_test_any_mask(vma, __VMA_UFFD_FLAGS);
 }
@@ -409,7 +405,6 @@ static inline bool userfaultfd_huge_pmd_rwp(struct vm_area_struct *vma,
      return false;
 }

-<<<<<<< HEAD
 static inline bool userfaultfd_pte_protected(struct vm_area_struct *vma,
                                           pte_t pte)
 {
@@ -422,10 +417,7 @@ static inline bool userfaultfd_huge_pmd_protected(struct vm_area_struct *vma,
      return false;
 }

-static inline bool userfaultfd_armed(struct vm_area_struct *vma)
-=======
 static __always_inline bool userfaultfd_armed(struct vm_area_struct *vma)
->>>>>>> akpm/mm-unstable
 {
      return false;
 }
diff --git a/mm/gup.c b/mm/gup.c
index 204f0b5d7eea..a5a4e95f8313 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3035,24 +3035,13 @@ static unsigned long gup_fast_pte_range(pmd_t pmd, pmd_t *pmdp,
               * see Documentation/core-api/pin_user_pages.rst for
               * details.
               */
-<<<<<<< HEAD
              if ((flags & FOLL_PIN) && arch_make_folio_accessible(folio))
                      goto out;
-=======
-             if ((flags & FOLL_PIN) && arch_make_folio_accessible(folio)) {
-                     gup_put_folio(folio, 1, flags);
-                     goto pte_unmap;
-             }
-             folio_inc_lru_refs_fast(folio);
-             pages[nr_pages] = page;
-             nr_pages++;
-     } while (ptep++, addr += PAGE_SIZE, addr != end);
->>>>>>> akpm/mm-unstable

              if (nr_batch > 1 && try_grab_folio(folio, nr_batch - 1, flags))
                      nr_batch = 1;

-             folio_set_referenced(folio);
+             folio_inc_lru_refs_fast(folio);
              for (i = 0; i < nr_batch; i++)
                      pages[nr_pages + i] = page + i;
              nr_pages += nr_batch;
diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index da33a22dc84d..d0a07f83b006 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -384,16 +384,11 @@ int hugepage_madvise(struct vm_area_struct *vma,
 {
      switch (advice) {
      case MADV_HUGEPAGE:
-<<<<<<< HEAD
              /* PTE batching doesn't work reliably. */
              if (vma_test_single_mask(vma, VMA_SHADOW_STACK))
                      break;
-             *vm_flags &= ~VM_NOHUGEPAGE;
-             *vm_flags |= VM_HUGEPAGE;
-=======
              vma_flags_clear(vma_flags, VMA_NOHUGEPAGE_BIT);
              vma_flags_set(vma_flags, VMA_HUGEPAGE_BIT);
->>>>>>> akpm/mm-unstable
              break;
      case MADV_NOHUGEPAGE:
              vma_flags_clear(vma_flags, VMA_HUGEPAGE_BIT);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 6c292e95eeee..71b74291ff1d 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -72,122 +72,7 @@
 #include "swap.h"

 #define CREATE_TRACE_POINTS
-<<<<<<< HEAD
-#include <trace/events/vmscan.h>
-
-struct scan_control {
-     /* How many pages shrink_list() should reclaim */
-     unsigned long nr_to_reclaim;
-
-     /*
-      * Nodemask of nodes allowed by the caller. If NULL, all nodes
-      * are scanned.
-      */
-     const nodemask_t *nodemask;
-
-     /*
-      * The memory cgroup that hit its limit and as a result is the
-      * primary target of this reclaim invocation.
-      */
-     struct mem_cgroup *target_mem_cgroup;
-
-     /*
-      * Scan pressure balancing between anon and file LRUs
-      */
-     unsigned long   anon_cost;
-     unsigned long   file_cost;
-
-     /* Swappiness value for proactive reclaim. Always use sc_swappiness()! */
-     int *proactive_swappiness;
-
-     /* Can active folios be deactivated as part of reclaim? */
-#define DEACTIVATE_ANON 1
-#define DEACTIVATE_FILE 2
-     unsigned int may_deactivate:2;
-     unsigned int force_deactivate:1;
-     unsigned int skipped_deactivate:1;
-
-     /* zone_reclaim_mode, boost reclaim */
-     unsigned int may_writepage:1;
-
-     /* zone_reclaim_mode */
-     unsigned int may_unmap:1;
-
-     /* zone_reclaim_mode, boost reclaim, cgroup restrictions */
-     unsigned int may_swap:1;
-
-     /* Not allow cache_trim_mode to be turned on as part of reclaim? */
-     unsigned int no_cache_trim_mode:1;
-
-     /* Has cache_trim_mode failed at least once? */
-     unsigned int cache_trim_mode_failed:1;
-
-     /* Proactive reclaim invoked by userspace */
-     unsigned int proactive:1;
-
-     /*
-      * Cgroup memory below memory.low is protected as long as we
-      * don't threaten to OOM. If any cgroup is reclaimed at
-      * reduced force or passed over entirely due to its memory.low
-      * setting (memcg_low_skipped), and nothing is reclaimed as a
-      * result, then go back for one more cycle that reclaims the protected
-      * memory (memcg_low_reclaim) to avert OOM.
-      */
-     unsigned int memcg_low_reclaim:1;
-     unsigned int memcg_low_skipped:1;
-
-     /* Shared cgroup tree walk failed, rescan the whole tree */
-     unsigned int memcg_full_walk:1;
-
-     unsigned int hibernation_mode:1;
-
-     /* One of the zones is ready for compaction */
-     unsigned int compaction_ready:1;
-
-     /* The allocation may not steal from other migratetypes' blocks */
-     unsigned int nofragment:1;
-
-     /* There is easily reclaimable cold cache in the current node */
-     unsigned int cache_trim_mode:1;
-
-     /* The file folios on the current node are dangerously low */
-     unsigned int file_is_tiny:1;
-
-     /* Always discard instead of demoting to lower tier memory */
-     unsigned int no_demotion:1;
-
-     /* Allocation order */
-     s8 order;
-
-     /* Scan (total_size >> priority) pages at once */
-     s8 priority;
-
-     /* The highest zone to isolate folios for reclaim from */
-     s8 reclaim_idx;
-
-     /* This context's GFP mask */
-     gfp_t gfp_mask;
-
-     /* Incremented by the number of inactive pages that were scanned */
-     unsigned long nr_scanned;
-
-     /* Number of pages freed so far during a call to shrink_zones() */
-     unsigned long nr_reclaimed;
-
-     struct {
-             unsigned int dirty;
-             unsigned int congested;
-             unsigned int writeback;
-             unsigned int immediate;
-             unsigned int taken;
-     } nr;
-
-     /* for recording the reclaimed slab by now */
-     struct reclaim_state reclaim_state;
-};
-=======
 #include "trace_vmscan.h"
->>>>>>> akpm/mm-unstable

 #ifdef ARCH_HAS_PREFETCHW
 static inline void prefetchw_prev_lru_folio(struct folio *folio,
@@ -1416,7 +1301,6 @@ static bool may_enter_fs(struct folio *folio, gfp_t gfp_mask)
 }

 /*
-<<<<<<< HEAD
  * Maximum number of staged folios that shrink_folio_list() collects before
  * it flushes the TLB.
  */
@@ -1514,7 +1398,8 @@ static int staged_folios_alloc_swap(struct staged_folios *staged,
      may_sync_discard = true;
      return folio_alloc_swap(folio, may_sync_discard);
 }
-=======
+
+/*
  * Legacy memcg reclaim has no dirty throttling and waits for writeback in
  * shrink_folio_list() instead. That wait can deadlock against a filesystem
  * freeze:
@@ -1572,7 +1457,6 @@ static void memcg_wait_writeback(struct folio *folio, struct scan_control *sc)
      folio_wait_writeback(folio);
 }
 #endif
->>>>>>> akpm/mm-unstable

 /*
  * shrink_folio_list() returns the number of reclaimed pages
@@ -1778,16 +1662,12 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
                      /* Case 3 above */
                      } else {
                              folio_unlock(folio);
-<<<<<<< HEAD
                              /*
                               * Don't wait for writeback while keeping
                               * staged folios locked.
                               */
                              staged_folios_flush(&staged);
-                             folio_wait_writeback(folio);
-=======
                              memcg_wait_writeback(folio, sc);
->>>>>>> akpm/mm-unstable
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

+       /* The allocation may not steal from other migratetypes' blocks */
+       unsigned int nofragment:1;
+
        /* There is easily reclaimable cold cache in the current node */
        unsigned int cache_trim_mode:1;

-- 
Cheers,

David
