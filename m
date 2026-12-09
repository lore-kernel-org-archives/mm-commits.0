Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794551;
	b=5Flg5fz4KiCvjXVKMkh/hy+bTNRxGHOxUltZFn59uVOQ5MESt/hHnyaV2OX1bE2wXUJ2
	 u9KhzybGI/UGbhuyNMU6CJZhb1+c0Xx8yABWxHI1DnhSDq2u9G9LlK4rh4Pi0R/0wNWhf
	 Xjpe9FgLysByQKNDLs6DdS5e9vglIq7rFNQSF1V+F0ijCswftK+vcitNGvTvNGehgOEZ0
	 KqGtIv8CC2ZWQDqLJNRmf6h/Y0a+OTdh+hcLe4kWquJEAodtl45ruCWMCJMjgqN8LsBP7
	 tLZnKGXS7BkNq2FBNDhWzyz6+gNes6nOb4K0FwJV2Yh4kawl0rXGMvOg6KUeABwhkaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794551;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=nC2UviKVPUwtXpHUbnTBdkyJxGkH9glho7tM2zXen2A=;
	b=dmrMuHvpth3y19c+q76pHkzc1AhuxKAcPFCrPkDbrPxfHAj7mW78tq7ao236ELyKpUCe
	 7JtIbYKo6/q6Dk1VeOYqqmyj3VweWCPfvPTJX/Jzo1Vnkmrbk2S3GRyBSX3vXkFCcZbb4
	 KEp09KxhLIkvhYbMkja8oZfN4zt0aABYkqKczUoab6zIXd7ta9M7atmeiMFN57mlMB1uw
	 ckdvBezZ6ZBTzh0CWuIaP4neOhIG8eRvpAxD7ZiVR9loTuVBfUDNu5r8VyERe9Y1J/40B
	 MWeHjr7bPrU4B/OcAbDCaFUom6GTbC/JtrU8l74YVfHiwkwDQXq/QQnCer8e9ChOsQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=urpjKBVX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE90606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=urpjKBVX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F122B1F0092B;
	Wed,  9 Dec 2026 05:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794551;
	bh=nC2UviKVPUwtXpHUbnTBdkyJxGkH9glho7tM2zXen2A=;
	h=Date:To:From:Subject;
	b=urpjKBVXHo+f33aopgoB0zf46ZzFGU4/M5xhHeZXNL4Wy+8/EogA/PvoWWyX+hFcs
	 RD3mez3tr2JzHxFEXBatxKNyl9JBXtqxMRnwyL7vAn2L3tTJP8CjpeGIfuVC4vJBrV
	 3XKEGDe+93YAHDMk9LMaJpSVmCzqnkptS6G9IqXA=
Date: Tue, 08 Dec 2026 21:35:50 -0800
To: mm-commits@vger.kernel.org,wuqiang.matt@bytedance.com,mhiramat@kernel.org,
	jain.sm@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: + lib-tests-add-kunit-test-for-nested-objpool-pushes-fix.patch added to mm-nonmm-unstable branch
Message-Id: <20261209053550.F122B1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: lib-tests-add-kunit-test-for-nested-objpool-pushes-fix
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     lib-tests-add-kunit-test-for-nested-objpool-pushes-fix.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/lib-tests-add-kunit-test-for-nested-objpool-pushes-fix.patch

This patch will later appear in the mm-nonmm-unstable branch at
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
From: Andrew Morton <akpm@linux-foundation.org>
Subject: lib-tests-add-kunit-test-for-nested-objpool-pushes-fix
Date: Tue, 08 Dec 2026 21:19:19 -0800

pick the CPUs before checking that there are two of them

If a CPU goes offline while objpool_test_nested_push_remote_pop starts,
the popper thread can be bound to CPU number nr_cpu_ids, which is not a
CPU.

op_run() checks num_online_cpus() first and picks the two CPUs later,
after it has allocated the pool.  With one CPU left by then,
cpumask_next() returns nr_cpu_ids and op_run() passes that to
kthread_bind().  Sashiko pointed this out [1].

Pick the CPUs first, and skip the case when there is no second one.

Link: https://lore.kernel.org/sashiko-outbox-258055@kernel.org [1]
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shashank Mohan Jain <jain.sm@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Matt Wu <wuqiang.matt@bytedance.com>

 lib/tests/objpool_kunit.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/lib/tests/objpool_kunit.c~lib-tests-add-kunit-test-for-nested-objpool-pushes-fix
+++ a/lib/tests/objpool_kunit.c
@@ -223,7 +223,9 @@ static void op_run(struct kunit *test, b
 	int i, n = 0, cpu, pcpu, in_pool = 0, lost;
 	struct op_obj *obj;
 
-	if (remote_pop && num_online_cpus() < 2)
+	cpu = cpumask_first(cpu_online_mask);
+	pcpu = cpumask_next(cpu, cpu_online_mask);
+	if (remote_pop && pcpu >= nr_cpu_ids)
 		kunit_skip(test, "needs at least 2 CPUs");
 
 	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
@@ -256,8 +258,6 @@ static void op_run(struct kunit *test, b
 		ctx->stock[obj->owner][ctx->nstock[obj->owner]++] = obj;
 	}
 
-	cpu = cpumask_first(cpu_online_mask);
-	pcpu = cpumask_next(cpu, cpu_online_mask);
 	ctx->cpu = cpu;
 	slot = ctx->pool.cpu_slots[cpu];
 
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache.patch
selftests-mm-memory-failure-truncate-poisoned-fuse-page-cache-before-teardown.patch
selftests-mm-memory-failure-skip-poisoned-dirty-page-cache-on-nilfs2.patch
selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup.patch
selftests-mm-memory-failure-skip-hard-dirty-page-cache-test-on-cephfs.patch
selftests-mm-memory-failure-close-dirty-page-cache-files-before-unlinking-them.patch
selftests-mm-memory-failure-extend-page-cache-test-files-with-pwrite.patch
selftests-mm-memory-failure-write-the-whole-page-cache-test-file-for-omfs.patch
selftests-mm-memory-failure-accept-eio-from-close-after-poisoning-dirty-data.patch
selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch
lib-test_hmm-serialize-chunk-removal-with-migration.patch
mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix.patch
ipc-msg-clamp-negative-msg_info-usage-counts.patch
squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
lib-tests-add-kunit-test-for-nested-objpool-pushes-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

