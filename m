Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065556;
	b=SNmp/3o0Qn8NNjHPmQos2PRdJ1qQmey3PXHJNrnmkQemGEx+Mzg2v1fezrf4ObO0UdAK
	 CcEo+BkaqsxaAJc+m9VQEOWkMNnNl7RT+M2cGCewTJmOOh1jH0mOCKewTalTkAx/2kA2G
	 EmLD60Slhqa46+FRGGYkLbtcPceDLf48tfwQ+2XdAC/elEMENRR3sy7uEpmk5E+vLrrrK
	 JlBAzpjHGZXJWPs8+BHpjmo+8cEhAmht55CWbMU4WEQUXh2+TJ7kK8X/WSOCFLh5+s+mD
	 fw+rqW6aCtJ6ulKP+XtHnfyrAS0264fbPTvWbEz8o55o/sEBPG1Lhb4YvyxR/ApYFtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065556;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=K3jVMbEvoHic3cbJmJcnmSWs41YdlKYlS0D6EQDK9Q4=;
	b=tlOziPYrq9IyzItmEK6LasMbw7CQF+O2PSosVGSDPpHRn/R5bLcVYV8SCAbDMVYe5fU+
	 O9F/GDWzPTXSQ0CnA/5otKlXwOGSRFjMucgnwO3+/Bf/mmZomFFvJn8CFwUa9DdIZ3Jgc
	 K67vAjbr3U98ZERmgcbskjJ63kwleN8E3q/KIoTdIeYabsIkKgF5Q1TLbxs+NWiaGI7G3
	 Y5VUBnlDGh5/+Qw5Pf/+QVaTvOAYoZzgLlI/J5Q2ta1F80p6Q27Zv/z9FNuUV2vdCXXkm
	 jNUPQ/45bLEbNKMU4EzT/cL9v6i79kGPPxdOT6xtIc49rrT9Kr//ITrUzRG3h0ZUdIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="kJTD/dhN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 326F9606A31D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kJTD/dhN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFB301F00936;
	Sat, 12 Dec 2026 08:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065555;
	bh=K3jVMbEvoHic3cbJmJcnmSWs41YdlKYlS0D6EQDK9Q4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=kJTD/dhN+6FZJ5Jw3I5Q6bS+cp+q8V/gvGuuc2H578OX19YDoMbcGsOkpCIPxozPN
	 h/QA7XbKegGMVs/GQdmADQRdOeZfpP2RvsiW2LoW8/XrbfpycdF0gFVk1wUohN5UaO
	 aE7OjYGThjtKKYu7iBGPgHPN2pcIBLnrfSXIn8Gg=
Date: Sat, 12 Dec 2026 00:52:35 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,usama.anjum@arm.com,
	surenb@google.com,skhan@linuxfoundation.org,sfr@canb.auug.org.au,
	rppt@kernel.org,rientjes@google.com,riel@redhat.com,rdunlap@infradead.org,
	pfalcato@suse.de,mirq-linux@rere.qmqm.pl,mhocko@suse.com,mason@kernel.org,
	liam@infradead.org,jannh@google.com,jaharkes@cs.cmu.edu,hughd@google.com,
	hannes@cmpxchg.org,david@readahead.eu,david@kernel.org,corbet@lwn.net,
	avagin@gmail.com,arnd@arndb.de,alexs@kernel.org,ljs@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261127-mlock-madvise-mprotect-ai-fixes-v1-4-e46b2b1eb435@kernel.org>
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-4-e46b2b1eb435@kernel.org>
Subject: [merged mm-stable] fs-proc-task_mmu-write-protect-only-with-ptrace-attach.patch removed from -mm tree
Message-Id: <20261212085235.BFB301F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fs/proc/task_mmu: write-protect only with ptrace attach
has been removed from the -mm tree.  Its filename was
     fs-proc-task_mmu-write-protect-only-with-ptrace-attach.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: fs/proc/task_mmu: write-protect only with ptrace attach
Date: Fri, 27 Nov 2026 19:45:43 +0000

The abomination known as PM_SCAN_WP_MATCHING, which makes PAGEMAP_SCAN not
scan but mutate for eldritch uffd-wp purposes, also lacks a permission
check when scanning the mm of another process.

It defaults to PTRACE_MODE_READ, which is insufficient for this accursed
operation.

Therefore actually check for permissions correctly, and also make sure the
mm is as expected when doing so.

As it stands, a task may currently manipulate page tables of the remote
process, write-protecting uffd-wp marked pages, allocating page tables and
splitting THP, and invoking MMU notifiers as needed.

The check is made at the time of the ioctl against its caller, as
lock_trace() does for other /proc files, rather than at open.

A tracker which passes READ but not ATTACH on another process now gets
EACCES for PM_SCAN_WP_MATCHING, whether it opened the pagemap file itself
or was handed the descriptor.

Also update the pagemap documentation to reflect the change.

Link: https://patch.msgid.link/20261127-mlock-madvise-mprotect-ai-fixes-v1-4-e46b2b1eb435@kernel.org
Fixes: 52526ca7fdb9 ("fs/proc/task_mmu: implement IOCTL to get and optionally clear info about PTEs")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Jan Harkes <jaharkes@cs.cmu.edu>
Cc: David Rheinsberg <david@readahead.eu>
Cc: Hugh Dickins <hughd@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Jann Horn <jannh@google.com>
Cc: Alex Shi <alexs@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: David Rientjes <rientjes@google.com>
Cc: Rik van Riel <riel@redhat.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Michał Mirosław <mirq-linux@rere.qmqm.pl>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Stephen Rothwell <sfr@canb.auug.org.au>
Cc: Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Andrei Vagin <avagin@gmail.com>

 Documentation/admin-guide/mm/pagemap.rst |    4 +
 fs/proc/task_mmu.c                       |   47 ++++++++++++++++++---
 2 files changed, 44 insertions(+), 7 deletions(-)

--- a/Documentation/admin-guide/mm/pagemap.rst~fs-proc-task_mmu-write-protect-only-with-ptrace-attach
+++ a/Documentation/admin-guide/mm/pagemap.rst
@@ -240,7 +240,9 @@ in this IOCTL:
 - Write-protect the pages. The ``PM_SCAN_WP_MATCHING`` is used to write-protect
   the pages of interest. The ``PM_SCAN_CHECK_WPASYNC`` aborts the operation if
   non-Async Write Protected pages are found. The ``PM_SCAN_WP_MATCHING`` can be
-  used with or without ``PM_SCAN_CHECK_WPASYNC``.
+  used with or without ``PM_SCAN_CHECK_WPASYNC``. On the pagemap file of another
+  process, ``PM_SCAN_WP_MATCHING`` requires that the caller is allowed to attach
+  to that process with ptrace. Otherwise the IOCTL fails with ``EACCES``.
 - Both of those operations can be combined into one atomic operation where we can
   get and write protect the pages as well.
 
--- a/fs/proc/task_mmu.c~fs-proc-task_mmu-write-protect-only-with-ptrace-attach
+++ a/fs/proc/task_mmu.c
@@ -3162,11 +3162,41 @@ static long pagemap_scan_flush_buffer(st
 	return n;
 }
 
-static long do_pagemap_scan(struct mm_struct *mm, unsigned long uarg)
+/*
+ * Ensure the caller has PTRACE_MODE_ATTACH_FSCREDS permission for wp scan, and
+ * that the file's mm still matches the process's.
+ */
+static int pagemap_scan_check_wp(struct file *file, struct mm_struct *mm)
+{
+	struct task_struct *task;
+	struct mm_struct *task_mm;
+	bool same_mm;
+
+	if (mm == current->mm)
+		return 0;
+
+	task = get_proc_task(file_inode(file));
+	if (!task)
+		return -ESRCH;
+
+	task_mm = mm_access(task, PTRACE_MODE_ATTACH_FSCREDS);
+	put_task_struct(task);
+	if (IS_ERR(task_mm))
+		return PTR_ERR(task_mm);
+
+	same_mm = task_mm == mm;
+	mmput(task_mm);
+
+	return same_mm ? 0 : -EACCES;
+}
+
+static long do_pagemap_scan(struct file *file, unsigned long uarg)
 {
 	struct pagemap_scan_private p = {0};
+	struct mm_struct *mm = file->private_data;
 	unsigned long walk_start;
 	size_t n_ranges_out = 0;
+	bool scan_wp;
 	int ret;
 
 	if (!mmget_not_zero(mm))
@@ -3176,6 +3206,13 @@ static long do_pagemap_scan(struct mm_st
 	if (ret)
 		goto out_mmput;
 
+	scan_wp = p.arg.flags & PM_SCAN_WP_MATCHING;
+	if (scan_wp) {
+		ret = pagemap_scan_check_wp(file, mm);
+		if (ret)
+			goto out_mmput;
+	}
+
 	p.masks_of_interest = p.arg.category_mask | p.arg.category_anyof_mask |
 			      p.arg.return_mask;
 	ret = pagemap_scan_init_bounce_buffer(&p);
@@ -3197,7 +3234,7 @@ static long do_pagemap_scan(struct mm_st
 			break;
 
 		/* Protection change for the range is going to happen. */
-		if (p.arg.flags & PM_SCAN_WP_MATCHING) {
+		if (scan_wp) {
 			mmu_notifier_range_init(&range, MMU_NOTIFY_PROTECTION_VMA, 0,
 						mm, walk_start, p.arg.end);
 			mmu_notifier_invalidate_range_start(&range);
@@ -3207,7 +3244,7 @@ static long do_pagemap_scan(struct mm_st
 		ret = walk_page_range(mm, walk_start, p.arg.end,
 				      &pagemap_scan_ops, &p);
 
-		if (p.arg.flags & PM_SCAN_WP_MATCHING)
+		if (scan_wp)
 			mmu_notifier_invalidate_range_end(&range);
 
 		mmap_read_unlock(mm);
@@ -3244,11 +3281,9 @@ out_mmput:
 static long do_pagemap_cmd(struct file *file, unsigned int cmd,
 			   unsigned long arg)
 {
-	struct mm_struct *mm = file->private_data;
-
 	switch (cmd) {
 	case PAGEMAP_SCAN:
-		return do_pagemap_scan(mm, arg);
+		return do_pagemap_scan(file, arg);
 
 	default:
 		return -ENOIOCTLCMD;
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-vma-fix-mk_vma_flags-failing-to-constant-fold.patch
mm-vma-ensure-constant-folding-of-vma-flag-operations.patch
mm-mmap-free-gathered-pages-before-mmf_oom_skip.patch
percpu-fix-contig-hints-that-are-too-low.patch
percpu-search-the-whole-reserved-chunk.patch
mm-filemap-convert-fault-and-readahead-logic-to-use-vma_flags_t.patch
mm-madvise-convert-madvise_vma_behavior-to-use-vma_flags_t.patch
mm-convert-miscellaneous-vma-flag-tests-to-use-vma_flags_t.patch
fs-proc-task_mmu-convert-vma-flag-tests-to-use-vma_flags_t.patch
fs-coredump-convert-vma_dump_size-to-use-vma_flags_t.patch
uprobes-convert-vma-flag-tests-to-use-vma_flags_t.patch
perf-convert-vma-flag-tests-to-use-vma_flags_t.patch
apparmor-convert-vma-flag-tests-to-use-vma_flags_t.patch
ima-convert-vma-flag-tests-to-use-vma_flags_t.patch
ipe-convert-vma-flag-tests-to-use-vma_flags_t.patch

