Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975909;
	b=jXxbBt69D9MNhHAXFmeOeDuCR3jK81D+rRTEKzPFLwUL/+Brrknw6/utGevkpJFd+hgr
	 oZWm6DFCIHvPZEOBHDk5lUZxD819PXVAH70DNQOD/6AJxWYza4h2cbb2/+NqzbKahN6ox
	 UIJcG9JWhGLb66uZy9QNt6OIrv/SFX1jUQQliyEwHSXEYzwuH3WlUFHJvUWU7KFq9W/9w
	 cSChTrErG+iEHdlIGE5QdCHztc8AhJQ2cP63Gu0aSM93eKM5oGE8JLQLlwM6B6pC5rjMg
	 viYbUw9GHFR/AcNLZUXo+KySNcy+6MrFHPo83HUy+7KXVTdjJq/YdPctRz9+Di1U4zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975909;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=jX8HK4gaXZgQR5VKITvy7iPIwAW/yQ4324zA6qj0cKQ=;
	b=Zx1VLaEnDsjl4a5KoyrzJCGBdEjjCjbIYksw80ByySC/iMAuRPqsHy1XUk0Lm3f4lh9f
	 0w+TNYmXU4z0QLplg1i4wBSvDFDJInY5aKXYL6oDVZFIs41PJ8aiEQBhkaR8939r8vXcX
	 5HAVekyz3TxC5QzbZYrxCZdhDQs3fOw4ZW/0nEMc61zp2EyhpWw4QhBqg+eSsqYP3XuDu
	 1msvPTdSCtrBCqYtGHqzzoJ7ACAKfXLW1ihrGLnrkzB4gjpH3XhY5JdiAOee3bw2djjcQ
	 o+N/oZs9bMsSBi1fZ7JsQwsYx0kESJVQf6oweg1bCJg+KLEfsTtEIydzJ0/R9dso2uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=O9okdhd1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0A2606A31D;
	Fri, 11 Dec 2026 07:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=O9okdhd1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 220621F0092B;
	Fri, 11 Dec 2026 07:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796975909;
	bh=jX8HK4gaXZgQR5VKITvy7iPIwAW/yQ4324zA6qj0cKQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=O9okdhd18FIZ3DvJh24e5OXwWsI2kYbX5ffgeWivCzWTVAQebQ9sPigNe+UiaiUYS
	 8gU+1Ht5OVcMyEfTldOlmNVDi3E69MZiRiFHMX0xYmRPHcQZqW3/pw0qpRol150xm+
	 mGqwNReDLK9hpIWfmtCTjZr7kbO1egjxL8EGlhlg=
Date: Thu, 10 Dec 2026 23:58:28 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	usamaarif642@gmail.com,stable@vger.kernel.org,rostedt@goodmis.org,
	pyyjason@gmail.com,pasha.tatashin@soleen.com,liam@infradead.org,
	hao.ge@linux.dev,hannes@cmpxchg.org,david@kernel.org,clrkwllms@kernel.org,
	brendan.jackman@linux.dev,bigeasy@linutronix.de,surenb@google.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211030041.2301648-4-surenb@google.com>
References: <20261211030041.2301648-4-surenb@google.com>
Subject: + mm-show_mem-avoid-unsafe-locking-when-reporting-allocation-profiling.patch added to mm-unstable branch
Message-Id: <20261211075829.220621F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/show_mem: avoid unsafe locking when reporting allocation profiling
has been added to the -mm mm-unstable branch.  Its filename is
     mm-show_mem-avoid-unsafe-locking-when-reporting-allocation-profiling.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-show_mem-avoid-unsafe-locking-when-reporting-allocation-profiling.patch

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
From: Suren Baghdasaryan <surenb@google.com>
Subject: mm/show_mem: avoid unsafe locking when reporting allocation profiling
Date: Thu, 10 Dec 2026 19:00:41 -0800

With CONFIG_MEM_ALLOC_PROFILING=y, __show_mem() reports the top memory
allocation tags.  __show_mem() can be reached from any context, including
hardirq, NMI and panic, and the locking used for the report is not safe in
all of them:

1. __show_mem() takes mem_alloc_profiling_spinlock with spin_trylock().
   On PREEMPT_RT spinlock_t is based on rtmutex and must not be acquired,
   even with a trylock, from hardirq or NMI context.

2. alloc_tag_top_users() takes alloc_tag_cttype->mod_lock with
   down_read_trylock() and drops it with up_read(). The trylock never
   blocks, but if a writer (module load/unload) queues up in the
   meantime, up_read() has to take the rwsem's wait_lock and wake the
   writer, which takes scheduler locks. From NMI this can deadlock if
   the NMI interrupted a holder of one of those locks, and during panic
   such a holder might have been stopped on another CPU. On PREEMPT_RT,
   __rwbase_read_unlock() additionally uses raw_spin_lock_irq() and
   raw_spin_unlock_irq(), enabling interrupts for a caller which had
   them disabled.

3. alloc_tag_top_users() drops alloc_tag_cttype->mod_lock before
   returning raw struct codetag pointers to __show_mem(). Once the lock
   is dropped, a concurrent module unload can free and NULL tag->counters
   (and reuse the vm_module_tags slot) before __show_mem() calls
   alloc_tag_read().

Replace alloc_tag_top_users() and the printing loop in __show_mem() with
alloc_tag_show_top_users(), keeping alloc_tag_cttype->mod_lock held across
both tag collection and printing.  This prevents concurrent module unloads
until reporting completes.

Replace mem_alloc_profiling_spinlock with an atomic flag, which is safe in
every context.

Skip the report instead of trylocking the alloc_tag_cttype->mod_lock when
dropping the lock would not be safe: in NMI, during panic, and on
PREEMPT_RT in hardirq context or with interrupts disabled.

As a result the "Memory allocations" section is no longer printed by
__show_mem() calls made from those contexts.  Reports printed on OOM are
not affected, including with panic_on_oom, since dump_header() runs before
panic().

Link: https://patch.msgid.link/20261211030041.2301648-4-surenb@google.com
Fixes: 8147bc15b409 ("mm/show_mem: add trylock while printing alloc info")
Fixes: 1438d349d16b ("lib: add memory allocations report in show_mem()")
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-852c758c-0935-4ef7-b76a-6a9c8cd55b2a
Cc: David Hildenbrand <david@kernel.org>
Cc: Hao Ge <hao.ge@linux.dev>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Brendan Jackman <brendan.jackman@linux.dev>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: <clrkwllms@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: Yueyang Pan <pyyjason@gmail.com>
Cc: Usama Arif <usamaarif642@gmail.com>
Cc: <stable@vger.kernel.org>

 include/linux/alloc_tag.h |    8 --
 mm/alloc_tag.c            |   98 +++++++++++++++++++++++++++++++-----
 mm/show_mem.c             |   35 ------------
 3 files changed, 91 insertions(+), 50 deletions(-)

--- a/include/linux/alloc_tag.h~mm-show_mem-avoid-unsafe-locking-when-reporting-allocation-profiling
+++ a/include/linux/alloc_tag.h
@@ -77,12 +77,7 @@ static inline void set_codetag_empty(uni
 
 #ifdef CONFIG_MEM_ALLOC_PROFILING
 
-struct codetag_bytes {
-	struct codetag *ct;
-	s64 bytes;
-};
-
-size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sleep);
+void alloc_tag_show_top_users(void);
 
 static inline struct alloc_tag *ct_to_alloc_tag(struct codetag *ct)
 {
@@ -289,6 +284,7 @@ static inline void alloc_tag_sub(union c
 #else /* CONFIG_MEM_ALLOC_PROFILING */
 
 #define DEFINE_ALLOC_TAG(_alloc_tag)
+static inline void alloc_tag_show_top_users(void) {}
 static inline bool mem_alloc_profiling_enabled(void) { return false; }
 static inline bool mem_alloc_profiling_permanently_disabled(void) { return true; }
 static inline void alloc_tag_add(union codetag_ref *ref, struct alloc_tag *tag,
--- a/mm/alloc_tag.c~mm-show_mem-avoid-unsafe-locking-when-reporting-allocation-profiling
+++ a/mm/alloc_tag.c
@@ -6,6 +6,8 @@
 #include <linux/kallsyms.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/panic.h>
+#include <linux/preempt.h>
 #include <linux/compat.h>
 #include <linux/page_ext.h>
 #include <linux/pgalloc_tag.h>
@@ -14,6 +16,7 @@
 #include <linux/seq_buf.h>
 #include <linux/seq_file.h>
 #include <linux/string_choices.h>
+#include <linux/string_helpers.h>
 #include <linux/vmalloc.h>
 #include <linux/kmemleak.h>
 #include <uapi/linux/alloc_tag.h>
@@ -610,27 +613,51 @@ void alloc_tag_trace_mem_free(const void
 }
 EXPORT_SYMBOL(alloc_tag_trace_mem_free);
 
-size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sleep)
+/*
+ * Trylocking the module list never blocks, but unlocking it can: if a writer
+ * queued up after a successful trylock, up_read() has to take the rwsem's
+ * wait_lock to wake the writer.
+ */
+static bool alloc_tag_can_trylock_module_list(void)
+{
+	/*
+	 * Not safe from NMI (might have interrupted the lock holder).
+	 * Not safe during panic (the lock holder might have been stopped
+	 * on another CPU).
+	 */
+	if (in_nmi() || panic_in_progress())
+		return false;
+
+	/*
+	 * On PREEMPT_RT the unlock slow path uses raw_spin_lock_irq() and
+	 * raw_spin_unlock_irq() which would enable interrupts unconditionally.
+	 */
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && (in_hardirq() || irqs_disabled()))
+		return false;
+
+	return true;
+}
+
+struct codetag_bytes {
+	struct codetag *ct;
+	s64 bytes;
+	u64 calls;
+};
+
+static size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count)
 {
 	struct codetag_iterator iter;
 	struct codetag *ct;
 	struct codetag_bytes n;
 	unsigned int i, nr = 0;
 
-	if (IS_ERR_OR_NULL(alloc_tag_cttype))
-		return 0;
-
-	if (can_sleep)
-		codetag_lock_module_list(alloc_tag_cttype);
-	else if (!codetag_trylock_module_list(alloc_tag_cttype))
-		return 0;
-
 	iter = codetag_get_ct_iter(alloc_tag_cttype);
 	while ((ct = codetag_next_ct(&iter))) {
 		struct alloc_tag_counters counter = alloc_tag_read(ct_to_alloc_tag(ct));
 
 		n.ct	= ct;
 		n.bytes = counter.bytes;
+		n.calls = counter.calls;
 
 		for (i = 0; i < nr; i++)
 			if (n.bytes > tags[i].bytes)
@@ -646,11 +673,60 @@ size_t alloc_tag_top_users(struct codeta
 		}
 	}
 
-	codetag_unlock_module_list(alloc_tag_cttype);
-
 	return nr;
 }
 
+void alloc_tag_show_top_users(void)
+{
+	/*
+	 * Prevents concurrent reports from interleaving. Use an atomic instead
+	 * of a lock to keep it valid in any context, including hardirq, NMI,
+	 * and on PREEMPT_RT.
+	 */
+	static atomic_t mem_alloc_profiling_busy;
+	struct codetag_bytes tags[10];
+	size_t i, nr;
+
+	if (IS_ERR_OR_NULL(alloc_tag_cttype))
+		return;
+
+	if (!alloc_tag_can_trylock_module_list())
+		return;
+
+	if (atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1))
+		return;
+
+	if (!codetag_trylock_module_list(alloc_tag_cttype))
+		goto out;
+
+	nr = alloc_tag_top_users(tags, ARRAY_SIZE(tags));
+	if (nr) {
+		pr_notice("Memory allocations (profiling is currently turned %s):\n",
+			  mem_alloc_profiling_enabled() ? "on" : "off");
+		for (i = 0; i < nr; i++) {
+			struct codetag *ct = tags[i].ct;
+			char bytes[10];
+
+			string_get_size(tags[i].bytes, 1, STRING_UNITS_2,
+					bytes, sizeof(bytes));
+
+			/* Same as alloc_tag_to_text() but w/o intermediate buffer */
+			if (ct->modname)
+				pr_notice("%12s %8llu %s:%u [%s] func:%s\n",
+					  bytes, tags[i].calls, ct->filename,
+					  ct->lineno, ct->modname, ct->function);
+			else
+				pr_notice("%12s %8llu %s:%u func:%s\n",
+					  bytes, tags[i].calls, ct->filename,
+					  ct->lineno, ct->function);
+		}
+	}
+
+	codetag_unlock_module_list(alloc_tag_cttype);
+out:
+	atomic_set_release(&mem_alloc_profiling_busy, 0);
+}
+
 void pgalloc_tag_split(struct folio *folio, int old_order, int new_order)
 {
 	int i;
--- a/mm/show_mem.c~mm-show_mem-avoid-unsafe-locking-when-reporting-allocation-profiling
+++ a/mm/show_mem.c
@@ -5,6 +5,7 @@
  * Copyright (C) 2008 Johannes Weiner <hannes@saeurebad.de>
  */
 
+#include <linux/alloc_tag.h>
 #include <linux/blkdev.h>
 #include <linux/cma.h>
 #include <linux/cpuset.h>
@@ -432,37 +433,5 @@ void __show_mem(unsigned int filter, con
 #ifdef CONFIG_MEMORY_FAILURE
 	printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned_pages));
 #endif
-#ifdef CONFIG_MEM_ALLOC_PROFILING
-	static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
-
-	if (spin_trylock(&mem_alloc_profiling_spinlock)) {
-		struct codetag_bytes tags[10];
-		size_t i, nr;
-
-		nr = alloc_tag_top_users(tags, ARRAY_SIZE(tags), false);
-		if (nr) {
-			pr_notice("Memory allocations (profiling is currently turned %s):\n",
-				mem_alloc_profiling_enabled() ? "on" : "off");
-			for (i = 0; i < nr; i++) {
-				struct codetag *ct = tags[i].ct;
-				struct alloc_tag *tag = ct_to_alloc_tag(ct);
-				struct alloc_tag_counters counter = alloc_tag_read(tag);
-				char bytes[10];
-
-				string_get_size(counter.bytes, 1, STRING_UNITS_2, bytes, sizeof(bytes));
-
-				/* Same as alloc_tag_to_text() but w/o intermediate buffer */
-				if (ct->modname)
-					pr_notice("%12s %8llu %s:%u [%s] func:%s\n",
-						  bytes, counter.calls, ct->filename,
-						  ct->lineno, ct->modname, ct->function);
-				else
-					pr_notice("%12s %8llu %s:%u func:%s\n",
-						  bytes, counter.calls, ct->filename,
-						  ct->lineno, ct->function);
-			}
-		}
-		spin_unlock(&mem_alloc_profiling_spinlock);
-	}
-#endif
+	alloc_tag_show_top_users();
 }
_

Patches currently in -mm which might be from surenb@google.com are

alloc_tag-preserve-the-error-when-reserving-a-module-tag-area-fails.patch
alloc_tag-do-not-leak-module-tag-areas-when-removing-them-fails.patch
mm-show_mem-avoid-unsafe-locking-when-reporting-allocation-profiling.patch

