Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381320;
	b=G8o/k30j+6FqeXEHZHcDvy+SC/6sfXXQGNBiaOmLZTYmuBkJUszgSbp3w1suZn3f4NjZ
	 DCbYiZkh8dmZVG/jJV0pnpB+KAU4bN/sqkw6Yz7m4yghFmJBBvD6qdAdeYNdQ/diqGd0/
	 SYXm+kv2ITdE7mh9qZxADWUWi5feF2IbC0NCQE32E5Tfp1XD5Vam0Xu0/2q5DssCJrw+B
	 EVytjCQf2QFKU0AW1y4iXmkaiwwl2DBTR14K4tz7iynOQPCWhin22UWNxQj1K7lc7X4UK
	 6XqS3RAXCIWqZ60CpH+7aIHXT8Eu2qGOPEPCUaH84CdlpXt85M/bYPnB05zICSwpGfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381320;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=BQPnIp16WfOvwshtt9nrF5P9BODPK9wiYSIxMbMnXVs=;
	b=ZW3ZoR8B72dWVS5t7DFNWpJLhRr/cxPzmZ1Jm04trOE8dCNVkW07ck9NWQJ4WeKbbyFr
	 2Rjfp1se1DaoOSWDRWQv95gyKxFf5tmgSkixDLDru4qMKiiSsSRcgoL0PTsDdeDcvexrM
	 xoQVqD62RoHBJyWwoPosBsOMZ/f4YaHV3MeSS23zscSMQyfgL8gYXNPcPgV5m2gvkpm8/
	 dBZ5supKgYotxrQMi55KfIKw6ZOsdtZbWXr/WjlIZ7Cad0U+XrMkig9Aqttm1S4zcNR/6
	 CaiqhKkgGKguHxKrRSNWt9/3Z7l1v4ncy/Ex8F4QKRE+ASSUBXU0HT0yBUMjDWDKMnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mqqoeKTf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80113606A338;
	Wed, 16 Dec 2026 00:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mqqoeKTf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4097E1F01566;
	Wed, 16 Dec 2026 00:35:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381320;
	bh=BQPnIp16WfOvwshtt9nrF5P9BODPK9wiYSIxMbMnXVs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mqqoeKTfxTFVohxCEzz+qrsn6u2qfpZEUYFx0YMYSyBWj8zmCw/LBMqjq/lNNj82u
	 Uo4iR8pRSqvupvC5gtLoNDTsGwhx0WTAZmi2Q18oYVMwxfJsmlrOvXqwkfD+urqegA
	 PvKvS5766Mrpdh9/v5sBJzQqFVPs5rY53/T/NJws=
Date: Tue, 15 Dec 2026 16:35:19 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,yu-cheng.yu@intel.com,
	ying.huang@linux.alibaba.com,willy@infradead.org,vbabka@kernel.org,
	usama.arif@linux.dev,tj@kernel.org,surenb@google.com,stable@vger.kernel.org,
	shakeel.butt@linux.dev,rppt@kernel.org,rientjes@google.com,
	rick.p.edgecombe@intel.com,pfalcato@suse.de,peng.fan@nxp.com,
	nphamcs@gmail.com,mhocko@suse.com,matthew.brost@intel.com,mason@kernel.org,
	liam@infradead.org,kasong@tencent.com,kas@kernel.org,joshua.hahnjy@gmail.com,
	jglisse@redhat.com,jbacik@fb.com,jannh@google.com,jack@suse.cz,
	hannes@cmpxchg.org,gourry@gourry.net,dennis@kernel.org,david@kernel.org,
	dave.hansen@linux.intel.com,cl@gentwo.org,chris@chrisdown.name,
	byungchul@sk.com,broonie@kernel.org,bp@alien8.de,balbirs@nvidia.com,
	apopple@nvidia.com,ljs@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261113-mason-migrate-et-al-fixes-v2-1-50a2ed382b61@kernel.org>
References: <20261113-mason-migrate-et-al-fixes-v2-1-50a2ed382b61@kernel.org>
Subject: [merged mm-stable] mm-mmap-free-gathered-pages-before-mmf_oom_skip.patch removed from -mm tree
Message-Id: <20261216003520.4097E1F01566@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mmap: free gathered pages before MMF_OOM_SKIP
has been removed from the -mm tree.  Its filename was
     mm-mmap-free-gathered-pages-before-mmf_oom_skip.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: mm/mmap: free gathered pages before MMF_OOM_SKIP
Date: Fri, 13 Nov 2026 21:45:19 +0000

Patch series "mm: batch of (urgentish?) fixes in oomk, cachestat,
dev-migrate, percpu", v2.

A bunch of fixes for oomk, cachestat, device migration and the per-CPU
allocator.

These patches were originally AI-generated, tamed into upstreamable state.

Some are more reworked than others. Those which needed a significant
rethink are submitted as mine and marked as Reported-by the relevant
original author, others are smaller edits which are annotated as such in
the usual fashion.


This patch (of 6):

The OOM killer can quickly trigger again after having selected a
victim. That victim might not have freed its memory yet, but its mm will
be marked MMF_OOM_SKIP by this point, so the OOM killer will ignore it.

This can cause the OOM killer to kill an innocent process when the first
might have freed enough memory to relieve the memory pressure.

exit_mmap() marks the mm MMF_OOM_SKIP once unmap_vmas() returns.
However unmap_vmas() does not free the last batch of pages it
gathered. That is left to tlb_finish_mmu(), which runs after
MMF_OOM_SKIP is set, and the batch can be large.

Fix the issue by freeing the gathered pages of an OOM victim before
marking the mm MMF_OOM_SKIP.

Note that the task which calls mmput() might not be the victim - if it
took a reference on the mm (e.g. ptrace), it may hold the last reference
and release it when it calls mmput().

Therefore we cannot rely on current to tell whether the mm belongs to an
OOM victim. Instead, partially revert commit b3541d912a84 ("mm: delete
unused MMF_OOM_VICTIM flag") to reinstate MMF_OOM_VICTIM, which
mark_oom_victim() sets on the victim's mm, and check that.

Link: https://lore.kernel.org/20261113-mason-migrate-et-al-fixes-v2-0-50a2ed382b61@kernel.org
Link: https://patch.msgid.link/20261113-mason-migrate-et-al-fixes-v2-1-50a2ed382b61@kernel.org
Fixes: bf3980c85212 ("mm: drop oom code from exit_mmap")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Acked-by: Michal Hocko <mhocko@suse.com>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Acked-by: Usama Arif <usama.arif@linux.dev>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
  Link: https://lore.kernel.org/20261114115630.0b75d0b49869d4fa@chrisdown.name
Acked-by: Balbir Singh <balbirs@nvidia.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: David Rientjes <rientjes@google.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Jann Horn <jannh@google.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Jan Kara <jack@suse.cz>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: Jérôme Glisse <jglisse@redhat.com>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Yu, Yu-cheng <yu-cheng.yu@intel.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: Dennis Zhou <dennis@kernel.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>
Cc: Peng Fan <peng.fan@nxp.com>
Cc: Josef Bacik <jbacik@fb.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: Mark Brown <broonie@kernel.org>
Cc: Rick Edgecombe <rick.p.edgecombe@intel.com>
Cc: <stable@vger.kernel.org>

 include/linux/mm_types.h |    2 ++
 include/linux/oom.h      |    9 +++++++++
 mm/mmap.c                |    9 ++++++++-
 mm/oom_kill.c            |    4 +++-
 4 files changed, 22 insertions(+), 2 deletions(-)

--- a/include/linux/mm_types.h~mm-mmap-free-gathered-pages-before-mmf_oom_skip
+++ a/include/linux/mm_types.h
@@ -2029,6 +2029,8 @@ enum {
 #define MMF_TOPDOWN		31	/* mm searches top down by default */
 #define MMF_TOPDOWN_MASK	BIT(MMF_TOPDOWN)
 
+#define MMF_OOM_VICTIM		32	/* mm is the oom victim */
+
 #define MMF_INIT_LEGACY_MASK	(MMF_DUMP_FILTER_MASK |\
 				 MMF_DISABLE_THP_MASK | MMF_HAS_MDWE_MASK |\
 				 MMF_VM_MERGE_ANY_MASK | MMF_TOPDOWN_MASK)
--- a/include/linux/oom.h~mm-mmap-free-gathered-pages-before-mmf_oom_skip
+++ a/include/linux/oom.h
@@ -77,6 +77,15 @@ static inline bool tsk_is_oom_victim(str
 }
 
 /*
+ * Use this helper if tsk->mm != mm and the victim mm needs a special
+ * handling. This is guaranteed to stay true after once set.
+ */
+static inline bool mm_is_oom_victim(struct mm_struct *mm)
+{
+	return mm_flags_test(MMF_OOM_VICTIM, mm);
+}
+
+/*
  * Checks whether a page fault on the given mm is still reliable.
  * This is no longer true if the oom reaper started to reap the
  * address space which is reflected by MMF_UNSTABLE flag set in
--- a/mm/mmap.c~mm-mmap-free-gathered-pages-before-mmf_oom_skip
+++ a/mm/mmap.c
@@ -1313,11 +1313,18 @@ void exit_mmap(struct mm_struct *mm)
 	/* update_hiwater_rss(mm) here? but nobody should be looking */
 	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
 	unmap_vmas(&tlb, &unmap);
+
+	/*
+	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
+	 * killer will only skip this mm if it's already freed all it can.
+	 */
+	if (mm_is_oom_victim(mm))
+		tlb_flush_mmu(&tlb);
 	mmap_read_unlock(mm);
 
 	/*
 	 * Set MMF_OOM_SKIP to hide this task from the oom killer/reaper
-	 * because the memory has been already freed.
+	 * because the memory has been already unmapped.
 	 */
 	mm_flags_set(MMF_OOM_SKIP, mm);
 	mmap_write_lock(mm);
--- a/mm/oom_kill.c~mm-mmap-free-gathered-pages-before-mmf_oom_skip
+++ a/mm/oom_kill.c
@@ -752,8 +752,10 @@ static void mark_oom_victim(struct task_
 		return;
 
 	/* oom_mm is bound to the signal struct life time. */
-	if (!cmpxchg(&tsk->signal->oom_mm, NULL, mm))
+	if (!cmpxchg(&tsk->signal->oom_mm, NULL, mm)) {
 		mmgrab(tsk->signal->oom_mm);
+		mm_flags_set(MMF_OOM_VICTIM, mm);
+	}
 
 	/*
 	 * Make sure that the process is woken up from uninterruptible sleep
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-mlock-cap-mlock_count-at-1-for-batched-mlocks.patch
mm-madvise-dont-hold-zapped-pages-over-a-uffd-wait.patch
mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch

