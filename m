Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798774656;
	b=dgAzcByZ5DsX4Zy6xPkCWoitJ11a+5QW6j19YrqoL4HZwbsW4ldtOnAiC1/qcFv/VI+f
	 Cf537ZulLJxb0WxgKcpz/5HIai7JqqkRggFdj3RWTMweslWbC+MjoR+JE8dQ7zHeXia/c
	 wI3BzxIB3pcx36lfLRi4zmmEm/OBhPJGXVE6NZRZGoiy8U2BpMzq2MkH8I80hGJDHrhZc
	 bQ0Qfs1VXSpkcQbNb3xxO/4RFgX4qR6A4/X76i0WO7t8FUMHTf+E6jV8GJtV718Z/JXLd
	 i6WisXRxtYeTRf+PTVdBnTrQGpBQNC1F9qfYpKczUb8aAuAhqPYDtcBsI/rdxfzvYTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798774656;
	h=Received:DKIM-Signature:To:From:Date:In-Reply-To:References:Subject:
	 Message-Id;
	bh=bOulUuUmJLia4ly7fhleb8w8t8K8Zw0syzU6tPgUsh8=;
	b=r+uoG8CRQI1eNC9bMqVM+YV2SbuulrmER1v+4fO9FqhRr8i7PdAd2xXWf/CJonm+LgNA
	 TqQ3ydR1BfcpPWI9KUkMbhYwVd3Nle2ONvgsq/eOzMelGbk/zNzUmJFlflTR80NWsi46O
	 FAXajsOp559jKYaps1WQaZq4c4JbKXL0XVZ99heETkqmZ1qihTWsyzlzX1QsGoycDRPCt
	 0PGuAjCMxRiEXX6frYAGIJ4cRYlBWwAujSlj1+GQZtTHWgB4oxGW7Wo1S8NNXyQKTcVNX
	 otV3tFFxxQuFjit5s4NLmRI/GgoAa2ZEgZi36Ueg87WCFS1BljVMk5o4EjnjDhKGfVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RaDj4PyS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1620B606A683
	for <mm-commits@vger.kernel.org>; Fri,  1 Jan 2027 03:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RaDj4PyS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 642DA1F000C4;
	Fri,  1 Jan 2027 03:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798774655;
	bh=bOulUuUmJLia4ly7fhleb8w8t8K8Zw0syzU6tPgUsh8=;
	h=To:From:Date:In-Reply-To:References:Subject;
	b=RaDj4PySN6NbYeu/Ldb2EyQqtlsN/sseciIAGLZPvh/lvjlFoR9yykD7pycRrG/98
	 UwnbmkVeK08igI1wHrnnbdCENZGZgkq+ZRwfaHLlhxvYioClg4zHRvLCbti0C4Wpb2
	 ppY8A6hUBgwaqg4P05E+W88oN3SZPJm47pbq4mJ0=
To: mm-commits@vger.kernel.org,w@1wt.eu,vbabka@kernel.org,surenb@google.com,
	rppt@kernel.org,paul@paul-moore.com,mhocko@suse.com,mason@kernel.org,
	ljs@kernel.org,liam@infradead.org,kees@kernel.org,david@kernel.org,
	chris@chrisdown.name,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Date: Thu, 31 Dec 2026 19:37:34 -0800
In-Reply-To: <20261227184836.e804fc7981be007bb8cecd78@linux-foundation.org>
References: <20261227184836.e804fc7981be007bb8cecd78@linux-foundation.org>
Subject: + mm-unify-get_cmdline-and-proc-pid-cmdline-fix.patch added to mm-new branch
Message-Id: <20270101033735.642DA1F000C4@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm-unify-get_cmdline-and-proc-pid-cmdline-fix
has been added to the -mm mm-new branch.  Its filename is
     mm-unify-get_cmdline-and-proc-pid-cmdline-fix.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-unify-get_cmdline-and-proc-pid-cmdline-fix.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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
From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm-unify-get_cmdline-and-proc-pid-cmdline-fix
Date: Sun, 27 Dec 2026 18:48:36 -0800

fetch less data via get_mm_proctitle()

Link: https://patch.msgid.link/20261227184836.e804fc7981be007bb8cecd78@linux-foundation.org
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Chris Down <chris@chrisdown.name>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: Kees Cook <kees@kernel.org>
Cc: Chris Mason <mason@kernel.org>
Cc: Willy Tarreau <w@1wt.eu>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>

 mm/util.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/util.c~mm-unify-get_cmdline-and-proc-pid-cmdline-fix
+++ a/mm/util.c
@@ -1031,7 +1031,8 @@ static ssize_t get_mm_proctitle(struct m
 		return -ENOMEM;
 
 	ret = 0;
-	got = access_remote_vm(mm, arg_start, page, PAGE_SIZE, FOLL_ANON);
+	got = access_remote_vm(mm, arg_start, page,
+			pos + min_t(size_t, count, PAGE_SIZE - pos), FOLL_ANON);
 	if (got > 0) {
 		int len = strnlen(page, got);
 
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch
lib-test_xarray-fix-lockdep-splat-in-check_xa_root_offset.patch
mm-unify-get_cmdline-and-proc-pid-cmdline-fix.patch
radix-tree-test-suite-check-that-xarray-nodes-are-unlinked-before-they-are-freed.patch
mm-memcontrol-scale-the-memoryhigh-delay-cap-with-the-charge-size.patch
mm-memcontrol-fix-dirty-throttling-stalls-caused-by-stale-page-counts.patch
mm-page-writeback-fix-the-global-and-memcg-domains-blocking-each-others-rate-updates.patch
mm-backing-dev-fix-use-after-free-in-cgwb_debug_stats_show.patch
mm-page-writeback-fix-use-after-free-in-bdi_split_work_to_wbs.patch
mm-page-writeback-fix-a-wrapped-elapsed-time-in-__wb_update_bandwidth.patch
mm-page-writeback-fix-wasted-cpu-in-balance_dirty_pages-after-a-zero-rate-pause.patch
mm-memcontrol-wait-for-writeback-before-invoking-oom-on-a-memorymax-write.patch
mm-memcontrol-dont-give-up-early-when-memoryhigh-is-lowered-below-dirty-memory.patch
mm-backing-dev-fix-cgwb-release-stalls-when-flushers-are-blocked-on-i-o.patch
mm-memcontrol-fix-memcg-freeing-stalls-behind-slow-foreign-writeback.patch
mm-memcontrol-split-memcg_charge_batch-by-use.patch
mm-kasan-dont-ignore-allocation-failures-when-adding-the-zero-shadow.patch
mm-huge_memory-dont-try-order-1-splits-of-anonymous-folios-from-debugfs.patch
mm-huge_memory-dont-try-unsupported-splits-of-swap-cache-folios-from-debugfs.patch
mm-ksm-keep-a-full-migrated-ksm-folios-rmap_items-on-its-stable-node.patch
mm-ksm-keep-a-migrated-ksm-folios-rmap_items-when-the-chain-allocation-fails.patch
lib-test_hmm-dont-call-memremap_pages-under-mmap_lock.patch
lib-test_hmm-take-migration_lock-when-evicting-device-pages-on-close.patch
lib-test_hmm-fix-null-dereference-when-a-thp-migration-runs-out-of-device-pages.patch
selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix.patch
selftests-mm-dont-hardcode-mnt-huge-in-hugetlb-cgroup-tests-fix-2.patch
ipc-sem-prevent-speculative-out-of-bounds-access-in-freeary-and-exit_sem.patch
ipc-sem-scan-a-raised-semaphores-waiters-once-per-semop.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
loongarch-avoid-elf32-relocation-overflow-in-debug-builds.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

