Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790659;
	b=k7hc1kvbt7coSQg+fl1lpvQlIayVpfvBpW2b1r4WeUtcsjW0eyVZzyBHZA5TAhEI/S+q
	 g0rZiy1T5J+oLrcMl3NruU85NtNgu2AWemp75LtILX9QlFnz85U3pto70Bp9Wz5gVlfl/
	 K11e/qiZBXmqiqdTO44gbS6M2FFU5PpTNommZOnjibwlr/Ts3/20e7CHoeS9mb3EqRNyQ
	 qazoihdAGcCLaTlXz595C/8sIrapw8nNJitze/aeuSVHpglxbo/TfPsrOUQNbZgUtFvZR
	 MIJ/VSchqRdgqXul18CHOB+YqULI9dKPGjr0LZquPKZuYHRvUMQWeGMN3SVM7WT/SQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790659;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=ccPhxMToIVMx+Zj7BEKFTiPuTXtNkVKNckiiRlhM/Jg=;
	b=X3JbyAVSI/1n+c97rCl5V1M2WVrfV/Bnf5wONqnLvPMMmnk1P3cK62/VE8rp+U/RJHFu
	 2fDcFAwE6WgnrgOf+rhPWYIylztXIpe0DXzsq64UWwC8U0KmnV7aANwam1QDnJjVScP6w
	 5pV01BY6vH5mFKTUMyLEXxibGQAObrgwVuWGKUnli6mEAFNZyBN+pYNB93wEIYPXuoC6x
	 U5oZ4M4aJvZzrQCvCpFFY/zgF49GZvWD0t9KRphzy7FDCW+E4cmtGjkxCohNHT0prTfH2
	 /80yilSc82BaQe5PmZ5bGDxSQ5X35TgRnhBCVFxO9m+JRI+FgNwbm/Hft199ZU9GGzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=f+Caqj20;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A32606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 04:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=f+Caqj20
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 037211F0092B;
	Wed,  9 Dec 2026 04:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796790659;
	bh=ccPhxMToIVMx+Zj7BEKFTiPuTXtNkVKNckiiRlhM/Jg=;
	h=Date:To:From:Subject;
	b=f+Caqj20JvsspJncfqE13wUxN8Zafs61cCWQEuWxIiuyG7oRQCUcbdzV3VNG0z+1l
	 EBNv+oJAbOTTUhe9PTpjgQ+ErjzZnyI+5ynWaNocmV5vlkMGqCVu5lUoE22lCyOU2Y
	 +HrUywEl6fITJVk9ww1R6hx5yoCSbxdbe+1bdfy4=
Date: Tue, 08 Dec 2026 20:30:58 -0800
To: mm-commits@vger.kernel.org,wuqiang.matt@bytedance.com,mhiramat@kernel.org,
	jain.sm@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: + lib-tests-add-kunit-test-for-nested-objpool-pushes-fix.patch added to mm-nonmm-unstable branch
Message-Id: <20261209043059.037211F0092B@smtp.kernel.org>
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
Date: Tue, 08 Dec 2026 17:21:03 -0800

use kthread_complete_and_exit(), free the pool in a cleanup action

Sashiko found three problems in this test [1]:

- An assertion which fails after objpool_init() skips objpool_fini().  If
  it is the one after the popper's kthread_create(), the pusher thread is
  left behind as well.

- The threads say that they are done and then return, so the module can
  be unloaded while a thread is still running its code.

- The popper sets its done flag with WRITE_ONCE(), so the counters can be
  read before the popper's last updates to them are visible.

Drop the objects and the pool in a KUnit cleanup action, which also runs
when an assertion fails.  Stop the pusher thread if the popper cannot be
created.  Make popper_done a completion, and leave both threads with
kthread_complete_and_exit() so that they run no module code after they
have said that they are done.

Link: https://lore.kernel.org/20260928085435.6D9E61F00893@smtp.kernel.org [1]
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shashank Mohan Jain <jain.sm@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Matt Wu <wuqiang.matt@bytedance.com>

 lib/tests/objpool_kunit.c |   31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)

--- a/lib/tests/objpool_kunit.c~lib-tests-add-kunit-test-for-nested-objpool-pushes-fix
+++ a/lib/tests/objpool_kunit.c
@@ -49,7 +49,6 @@ struct op_ctx {
 	int cpu;
 	bool remote_pop;
 	bool stop;
-	bool popper_done;
 
 	bool in_push;		/* the task is inside __objpool_try_add_slot() */
 
@@ -57,7 +56,7 @@ struct op_ctx {
 	unsigned long nested;	/* timer pushes that interrupted a task push */
 	unsigned long hidden;	/* last != tail after the task's push returned */
 	unsigned long doubles;	/* pop returned an object that is not in the pool */
-	struct completion done;
+	struct completion done, popper_done;
 };
 
 static struct op_obj *op_take(struct op_ctx *ctx, int stock)
@@ -169,7 +168,7 @@ static int op_task_fn(void *data)
 	 * A remote pop may be spinning because 'last' went backwards; any
 	 * later push to the slot releases it.  Use the reserve for that.
 	 */
-	while (ctx->remote_pop && !READ_ONCE(ctx->popper_done)) {
+	while (ctx->remote_pop && !completion_done(&ctx->popper_done)) {
 		/* keep one reserve object for the teardown */
 		if (ctx->nreserve > 1) {
 			obj = ctx->reserve[--ctx->nreserve];
@@ -181,8 +180,7 @@ static int op_task_fn(void *data)
 		schedule_timeout_uninterruptible(1);
 	}
 
-	complete(&ctx->done);
-	return 0;
+	kthread_complete_and_exit(&ctx->done, 0);
 }
 
 static int op_popper_fn(void *data)
@@ -196,8 +194,7 @@ static int op_popper_fn(void *data)
 			op_popped(ctx, obj);
 		cond_resched();
 	}
-	WRITE_ONCE(ctx->popper_done, true);
-	return 0;
+	kthread_complete_and_exit(&ctx->popper_done, 0);
 }
 
 static int op_objinit(void *obj, void *context)
@@ -206,6 +203,17 @@ static int op_objinit(void *obj, void *c
 	return 0;
 }
 
+/* Runs when the case ends, also when an assertion aborted it. */
+static void op_fini(void *data)
+{
+	struct op_ctx *ctx = data;
+	int i;
+
+	for (i = 0; i < OP_NR_OBJS; i++)
+		objpool_drop(ctx->objs[i], &ctx->pool);
+	objpool_fini(&ctx->pool);
+}
+
 static void op_run(struct kunit *test, bool remote_pop)
 {
 	struct task_struct *task, *popper = NULL;
@@ -223,12 +231,14 @@ static void op_run(struct kunit *test, b
 	ctx->remote_pop = remote_pop;
 	raw_spin_lock_init(&ctx->lock);
 	init_completion(&ctx->done);
+	init_completion(&ctx->popper_done);
 	hrtimer_setup(&ctx->timer, op_timer_fn, CLOCK_MONOTONIC,
 		      HRTIMER_MODE_REL_PINNED_HARD);
 
 	KUNIT_ASSERT_EQ(test, 0, objpool_init(&ctx->pool, OP_NR_OBJS,
 					      sizeof(struct op_obj), GFP_KERNEL,
 					      NULL, op_objinit, NULL));
+	KUNIT_ASSERT_EQ(test, 0, kunit_add_action_or_reset(test, op_fini, ctx));
 
 	/* take every object out of the pool; hand them to the stocks */
 	while (n < OP_NR_OBJS && (obj = objpool_pop(&ctx->pool)))
@@ -256,6 +266,8 @@ static void op_run(struct kunit *test, b
 	kthread_bind(task, cpu);
 	if (remote_pop) {
 		popper = kthread_create(op_popper_fn, ctx, "objpool_kunit_pop");
+		if (IS_ERR(popper))
+			kthread_stop(task);
 		KUNIT_ASSERT_FALSE(test, IS_ERR(popper));
 		kthread_bind(popper, pcpu);
 		wake_up_process(popper);
@@ -284,7 +296,7 @@ static void op_run(struct kunit *test, b
 
 	/*
 	 * Tear down: republish the slot (a push sets 'last' past 'head'),
-	 * drain it, then drop every object and the pool.
+	 * and drain it.  op_fini() then drops every object and the pool.
 	 */
 	if (ctx->nreserve) {
 		obj = ctx->reserve[--ctx->nreserve];
@@ -297,9 +309,6 @@ static void op_run(struct kunit *test, b
 		while (objpool_pop(&ctx->pool))
 			;
 	}
-	for (i = 0; i < OP_NR_OBJS; i++)
-		objpool_drop(ctx->objs[i], &ctx->pool);
-	objpool_fini(&ctx->pool);
 }
 
 static void objpool_test_nested_push(struct kunit *test)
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

