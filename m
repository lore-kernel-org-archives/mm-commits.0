Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795070;
	b=NqU1dQ1UGdF28oDxJZxuqH7tcR5GcSNSbbQedOcQ3kUyaGTpGMSNVyH/1d/9k9KZrWHU
	 NSZXEAclBzCSnAi3GcQlZSCWnC+M7U3utTxIBEXUoKPRlF88nt8Su5Me1L9pRY89Xud6r
	 FZPDZsBYkE6zB2sg1aNlpNsLmHKSEzH/vwKTWSxSnF51ZEFBvMuOPNU8fPteudDptXeeg
	 gDE+HO1AsP2Xz1SZFuEnQSAEz9n1MXQkcC1mqH1P5h3fyp+ptcrleV0CwRVpr088m1h5c
	 odbn0UtYfvz3KbLQe5KJ/7tByvnacBvb4P2d0GffFEysHmNAIhu0PWTgdA1ppUDspzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795070;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=l9go/4aQ3gi8BOA9PaTuLt6DlCdQPMyhRsYfMbHsxFQ=;
	b=aSFrRM98LNLztA0sESUAZ0CDPfOlnBYqsDUrtdQrjimrgpS6rpV4AS/fVVwuG62hNnJ6
	 qbMlXkPGElk8MW9RcoEPCnjTLW10TB+ZWd8GeNtSM1LTKHT9U7uYFqG352XDBlunYAoRl
	 8EAzwXiUJ0NZr3BkB6gZIdMC+9k4CD2dgmMDFGX6eV7YIczJdz+1SINyJYVtChweHK9FZ
	 cT4T66k7d/hC/f45Q2b8GxtVUmuNC9dwUHGx20MbS9XJH5rcw+CV8PwpzxYvjGSHKtPPV
	 WEDuFPcOhEVrsIzEYJYNKA04+YLSSk/APSHCheBgVcOLsCqXxl+eBW58lViZWj0eOkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1oXaUumC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0118A606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1oXaUumC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8EC41F00936;
	Wed,  9 Dec 2026 05:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795069;
	bh=l9go/4aQ3gi8BOA9PaTuLt6DlCdQPMyhRsYfMbHsxFQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=1oXaUumClsPZE6oRM+OTZdFvqdHS/9enRVaeUoPc1Qi+aerBiqWLS7Ex2nZms3tKh
	 UQzGMDmWQGRknp9WhkufIIpMhuYRju+eNbNcvwYOqR5fOXvbo7wxPR/VhZ83vrkDqZ
	 u/yAsqazsuywSy2xSee7Ehv4acWtayiT3va2RxAA=
Date: Tue, 08 Dec 2026 21:44:29 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,yuanchu@google.com,
	xu.xin@linux.dev,weixugc@google.com,vbabka@kernel.org,surenb@google.com,
	shakeel.butt@linux.dev,rppt@kernel.org,riel@surriel.com,qi.zheng@linux.dev,
	osalvador@suse.de,nao.horiguchi@gmail.com,mhocko@suse.com,ljs@kernel.org,
	linmiaohe@huawei.com,liam@infradead.org,lance.yang@linux.dev,
	kasong@tencent.com,jannh@google.com,harry@kernel.org,hannes@cmpxchg.org,
	david@kernel.org,chengming.zhou@linux.dev,brendan.jackman@linux.dev,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	azpijr@gmail.com,axelrasmussen@google.com,leitao@debian.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261104-memory-failure-split-v1-1-3b0a85f0b7e7@debian.org>
References: <20261104-memory-failure-split-v1-1-3b0a85f0b7e7@debian.org>
Subject: [merged mm-stable] mm-split-out-memory-failure-declarations-from-internalh.patch removed from -mm tree
Message-Id: <20261209054429.B8EC41F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: split out memory-failure declarations from internal.h
has been removed from the -mm tree.  Its filename was
     mm-split-out-memory-failure-declarations-from-internalh.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Breno Leitao <leitao@debian.org>
Subject: mm: split out memory-failure declarations from internal.h
Date: Wed, 04 Nov 2026 08:45:34 -0800

mm/internal.h carries the memory failure declarations, but only seven of
the 81 .c files that include it use them.

Move memory failure declarations to a new mm/memory-failure.h and include
that from those seven files that need them.

Move the block as is, including take_page_off_buddy(),
put_page_back_buddy() and page_mapped_in_vma(): they live in page_alloc.c
and page_vma_mapped.c, but are built only for CONFIG_MEMORY_FAILURE and
called only from memory-failure.c.

Keep the declarations private to mm/.

No functional change.

Link: https://patch.msgid.link/20261104-memory-failure-split-v1-1-3b0a85f0b7e7@debian.org
Signed-off-by: Breno Leitao <leitao@debian.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Mike Rapoport <rppt@kernel.org>
Link: https://lore.kernel.org/all/aumt-4kfGGtoXuh-@kernel.org/
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Acked-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Acked-by: Miaohe Lin <linmiaohe@huawei.com>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Xu Xin <xu.xin@linux.dev>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Brendan Jackman <brendan.jackman@linux.dev>
Cc: Rik van Riel <riel@surriel.com>
Cc: Harry Yoo <harry@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Kairui Song <kasong@tencent.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>

 MAINTAINERS          |    1 +
 mm/hwpoison-inject.c |    1 +
 mm/internal.h        |   29 -----------------------------
 mm/ksm.c             |    1 +
 mm/memory-failure.c  |    1 +
 mm/memory-failure.h  |   36 ++++++++++++++++++++++++++++++++++++
 mm/memory_hotplug.c  |    1 +
 mm/page_alloc.c      |    1 +
 mm/page_vma_mapped.c |    1 +
 mm/vmscan.c          |    1 +
 10 files changed, 44 insertions(+), 29 deletions(-)

--- a/MAINTAINERS~mm-split-out-memory-failure-declarations-from-internalh
+++ a/MAINTAINERS
@@ -12415,6 +12415,7 @@ F:	include/linux/memory-failure.h
 F:	include/trace/events/memory-failure.h
 F:	mm/hwpoison-inject.c
 F:	mm/memory-failure.c
+F:	mm/memory-failure.h
 F:	tools/mm/memory-failure/
 F:	tools/testing/selftests/mm/memory-failure.c
 
--- a/mm/hwpoison-inject.c~mm-split-out-memory-failure-declarations-from-internalh
+++ a/mm/hwpoison-inject.c
@@ -10,6 +10,7 @@
 #include <linux/page-flags.h>
 #include <linux/memcontrol.h>
 #include "internal.h"
+#include "memory-failure.h"
 
 static u32 hwpoison_filter_enable;
 static u32 hwpoison_filter_dev_major = ~0U;
--- a/mm/internal.h~mm-split-out-memory-failure-declarations-from-internalh
+++ a/mm/internal.h
@@ -1196,35 +1196,6 @@ static inline bool node_reclaim_enabled(
 	return node_reclaim_mode & (RECLAIM_ZONE|RECLAIM_WRITE|RECLAIM_UNMAP);
 }
 
-/*
- * mm/memory-failure.c
- */
-#ifdef CONFIG_MEMORY_FAILURE
-int unmap_poisoned_folio(struct folio *folio, unsigned long pfn, bool must_kill);
-void shake_folio(struct folio *folio);
-typedef int hwpoison_filter_func_t(struct page *p);
-void hwpoison_filter_register(hwpoison_filter_func_t *filter);
-void hwpoison_filter_unregister(void);
-
-#define MAGIC_HWPOISON	0x48575053U	/* HWPS */
-void SetPageHWPoisonTakenOff(struct page *page);
-void ClearPageHWPoisonTakenOff(struct page *page);
-bool take_page_off_buddy(struct page *page);
-bool put_page_back_buddy(struct page *page);
-struct task_struct *task_early_kill(struct task_struct *tsk, int force_early);
-void add_to_kill_ksm(struct task_struct *tsk, const struct page *p,
-		     struct vm_area_struct *vma, struct list_head *to_kill,
-		     unsigned long ksm_addr);
-unsigned long page_mapped_in_vma(const struct page *page,
-		struct vm_area_struct *vma);
-
-#else
-static inline int unmap_poisoned_folio(struct folio *folio, unsigned long pfn, bool must_kill)
-{
-	return -EBUSY;
-}
-#endif
-
 extern unsigned long  __must_check vm_mmap_pgoff(struct file *, unsigned long,
         unsigned long, unsigned long,
         unsigned long, unsigned long);
--- a/mm/ksm.c~mm-split-out-memory-failure-declarations-from-internalh
+++ a/mm/ksm.c
@@ -44,6 +44,7 @@
 
 #include <asm/tlbflush.h>
 #include "internal.h"
+#include "memory-failure.h"
 #include "mm_slot.h"
 
 #define CREATE_TRACE_POINTS
--- a/mm/memory-failure.c~mm-split-out-memory-failure-declarations-from-internalh
+++ a/mm/memory-failure.c
@@ -68,6 +68,7 @@
 #include "swap.h"
 #include "page_alloc.h"
 #include "internal.h"
+#include "memory-failure.h"
 
 static int sysctl_memory_failure_early_kill __read_mostly;
 
diff --git a/mm/memory-failure.h a/mm/memory-failure.h
new file mode 100644
--- /dev/null
+++ a/mm/memory-failure.h
@@ -0,0 +1,36 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * mm/ internal memory failure declarations
+ */
+#ifndef __MM_MEMORY_FAILURE_H
+#define __MM_MEMORY_FAILURE_H
+
+#include <linux/mm.h>
+
+#ifdef CONFIG_MEMORY_FAILURE
+int unmap_poisoned_folio(struct folio *folio, unsigned long pfn, bool must_kill);
+void shake_folio(struct folio *folio);
+typedef int hwpoison_filter_func_t(struct page *p);
+void hwpoison_filter_register(hwpoison_filter_func_t *filter);
+void hwpoison_filter_unregister(void);
+
+#define MAGIC_HWPOISON	0x48575053U	/* HWPS */
+void SetPageHWPoisonTakenOff(struct page *page);
+void ClearPageHWPoisonTakenOff(struct page *page);
+bool take_page_off_buddy(struct page *page);
+bool put_page_back_buddy(struct page *page);
+struct task_struct *task_early_kill(struct task_struct *tsk, int force_early);
+void add_to_kill_ksm(struct task_struct *tsk, const struct page *p,
+		     struct vm_area_struct *vma, struct list_head *to_kill,
+		     unsigned long ksm_addr);
+unsigned long page_mapped_in_vma(const struct page *page,
+		struct vm_area_struct *vma);
+
+#else
+static inline int unmap_poisoned_folio(struct folio *folio, unsigned long pfn, bool must_kill)
+{
+	return -EBUSY;
+}
+#endif
+
+#endif /* __MM_MEMORY_FAILURE_H */
--- a/mm/memory_hotplug.c~mm-split-out-memory-failure-declarations-from-internalh
+++ a/mm/memory_hotplug.c
@@ -40,6 +40,7 @@
 #include <asm/tlbflush.h>
 
 #include "internal.h"
+#include "memory-failure.h"
 #include "mm_init.h"
 #include "page_alloc.h"
 #include "shuffle.h"
--- a/mm/page_alloc.c~mm-split-out-memory-failure-declarations-from-internalh
+++ a/mm/page_alloc.c
@@ -57,6 +57,7 @@
 #include <linux/pgalloc_tag.h>
 #include <asm/div64.h>
 #include "internal.h"
+#include "memory-failure.h"
 #include "mm_init.h"
 #include "page_alloc.h"
 #include "shuffle.h"
--- a/mm/page_vma_mapped.c~mm-split-out-memory-failure-declarations-from-internalh
+++ a/mm/page_vma_mapped.c
@@ -6,6 +6,7 @@
 #include <linux/leafops.h>
 
 #include "internal.h"
+#include "memory-failure.h"
 
 static inline bool not_found(struct page_vma_mapped_walk *pvmw)
 {
--- a/mm/vmscan.c~mm-split-out-memory-failure-declarations-from-internalh
+++ a/mm/vmscan.c
@@ -67,6 +67,7 @@
 #include <linux/sched/sysctl.h>
 
 #include "internal.h"
+#include "memory-failure.h"
 #include "page_alloc.h"
 #include "swap.h"
 
_

Patches currently in -mm which might be from leitao@debian.org are

mm-kmemleak-drop-kmemleak_lock-in-scan_block-when-it-is-contended.patch
ratelimit-fix-data-race-on-burst-in-___ratelimit.patch
stackdepot-dont-warn-when-the-depot-runs-out-of-pools.patch
reboot-halt-when-power-off-fails.patch

