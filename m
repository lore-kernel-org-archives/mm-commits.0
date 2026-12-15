Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313638;
	b=2A3FDndPbR9SL78O/hjLTdaf5JLQhVqfX/qx0PlN7UmtNIjT+/2tHyc61eeYUTufrTq1
	 bshqBc8PBtgdcAF7ZYoYX4c3guTzYKzxvj7UpNZkN59cCiPN9OPKueeX2o0LKcclVi9Ow
	 ukHQfIWK/6VWDF0m3BtSPnjqGiHKHtxQv7G7griXpVYmhBLcMkYsHEc0gm2vqo3Ym+N6v
	 /mMk8b3wC0zdApazwu79XMY6IlHnACUblx8pb5rwzUrRmva7s01dlwtPbXWn89RNwvrxC
	 mLQENxfdmrMziPIb3/jNZ/rCNyJmzyn694Phk2yf1ORYH/7p0syxOPCkLPeIs2gil0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313638;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=R4v2qcpMJ6bQL5FWdn/5qVj5winqI+hdIBFLqgwi7Zg=;
	b=5I4HRtkkN60vlt8+smKM5keZ/HCm+4AC+mvUwYbO4KK/LyMD9MtqKV+uAqHTn6pZdLxL
	 bgZ5tITsvagXylrfDKvpcyg5M+GmBRsFrRzlWUmzdliNY97U9OU51D+5XbD1HNToqf5ix
	 MVVMn4JZVlzaNNKoiLZSLiWsnlAmAGh3C71bpYg0eodgL16f5bTha9scmcZL0nUpuz+/x
	 nATWUvl8ZJBSnvdxg1FR6Q8bJ2qcglrPXpKWGQR/7oPTkcWqG6eUycZuNwdwuFuzUth9X
	 4Pjn2VljcQuiqBBSwltI4xMKLW7NxLUv/UModcOFFymKCQrdHtRykzccbvLROveysHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fYg2WSpk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C0F606A31F
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 05:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fYg2WSpk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AF431F01564;
	Tue, 15 Dec 2026 05:47:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313638;
	bh=R4v2qcpMJ6bQL5FWdn/5qVj5winqI+hdIBFLqgwi7Zg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=fYg2WSpkJnUGoBwgSrOGpfO1GscfWZzM3jc7xjTe6hWcDxzC0R+eN7fUqFMlTCMZl
	 VFwLv0gUXmpaLvovtQ6dBFT0IpTsTQ04QAwMqtJWuJjpM6RyueDu6uS/ySNbNRKojK
	 X0GW+0XWLTrtimrccJrvQrJtqGt66ifhHLil8wok=
Date: Mon, 14 Dec 2026 21:47:17 -0800
To: mm-commits@vger.kernel.org,wuqiang.matt@bytedance.com,mhiramat@kernel.org,
	jain.sm@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <11c3ffcb95c54bd7a67b19d3f0ae678e.2@linux-foundation.org>
References: <11c3ffcb95c54bd7a67b19d3f0ae678e.2@linux-foundation.org>
Subject: [merged mm-nonmm-stable] lib-tests-add-kunit-test-for-nested-objpool-pushes.patch removed from -mm tree
Message-Id: <20261215054718.0AF431F01564@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/tests: add KUnit test for nested objpool pushes
has been removed from the -mm tree.  Its filename was
     lib-tests-add-kunit-test-for-nested-objpool-pushes.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Shashank Mohan Jain <jain.sm@gmail.com>
Subject: lib/tests: add KUnit test for nested objpool pushes
Date: Tue, 08 Dec 2026 20:36:51 -0800

objpool_push() only pushes to the slot of the local CPU, but a push from
NMI context (a kretprobe'd function returning in NMI) can interrupt it
and push to the same slot.

UML has no NMIs. So the test pushes from task context with interrupts
enabled, through __objpool_try_add_slot(). A pinned hard hrtimer on the
same CPU pushes with objpool_push() every 10 us. That nests the same way
an NMI would. HRTIMER_MODE_REL_PINNED_HARD keeps the timer in hardirq
context on PREEMPT_RT as well.

- objpool_test_nested_push checks that no entry is left unpublished
  once the task push returns (slot->last == slot->tail).
- objpool_test_nested_push_remote_pop pops from another CPU with
  objpool_pop(). It checks that every popped object was in the pool,
  and that no object is lost from the pool. It is skipped when only one
  CPU is online.

Only a few timer pushes land inside a task push. The test counts those
and fails if there were none, as it would then have tested nothing.

Each case runs for 5 seconds.

[akpm@linux-foundation.org: use kthread_complete_and_exit(), free the pool in a cleanup action]
Link: https://patch.msgid.link/11c3ffcb95c54bd7a67b19d3f0ae678e.2@linux-foundation.org
Link: https://lore.kernel.org/20260928085435.6D9E61F00893@smtp.kernel.org [1]
Link: https://lore.kernel.org/20260928084125.67104-3-jain.sm@gmail.com
Signed-off-by: Shashank Mohan Jain <jain.sm@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Matt Wu <wuqiang.matt@bytedance.com>

 MAINTAINERS               |    1 
 lib/Kconfig.debug         |   13 +
 lib/tests/Makefile        |    1 
 lib/tests/objpool_kunit.c |  338 ++++++++++++++++++++++++++++++++++++
 4 files changed, 353 insertions(+)

--- a/lib/Kconfig.debug~lib-tests-add-kunit-test-for-nested-objpool-pushes
+++ a/lib/Kconfig.debug
@@ -3474,6 +3474,19 @@ config TEST_OBJPOOL
 
 	  If unsure, say N.
 
+config OBJPOOL_KUNIT_TEST
+	tristate "KUnit test for nested objpool pushes" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	default KUNIT_ALL_TESTS
+	help
+	  Stress test for an objpool push that is interrupted by another
+	  push to the same per-CPU slot, as happens when a kretprobe'd
+	  function returns in NMI context.  An hrtimer stands in for the
+	  NMI.  The test runs for about ten seconds.  The case that pops
+	  from another CPU is skipped when only one CPU is online.
+
+	  If unsure, say N.
+
 config TEST_KEXEC_HANDOVER
 	bool "Test for Kexec HandOver"
 	default n
--- a/lib/tests/Makefile~lib-tests-add-kunit-test-for-nested-objpool-pushes
+++ a/lib/tests/Makefile
@@ -33,6 +33,7 @@ obj-$(CONFIG_IS_SIGNED_TYPE_KUNIT_TEST)
 obj-$(CONFIG_KPROBES_SANITY_TEST) += test_kprobes.o
 obj-$(CONFIG_LIST_KUNIT_TEST) += list-test.o
 obj-$(CONFIG_LIST_PRIVATE_KUNIT_TEST) += list-private-test.o
+obj-$(CONFIG_OBJPOOL_KUNIT_TEST) += objpool_kunit.o
 obj-$(CONFIG_KFIFO_KUNIT_TEST) += kfifo_kunit.o
 obj-$(CONFIG_TEST_LIST_SORT) += test_list_sort.o
 obj-$(CONFIG_LINEAR_RANGES_TEST) += test_linear_ranges.o
diff --git a/lib/tests/objpool_kunit.c a/lib/tests/objpool_kunit.c
new file mode 100644
--- /dev/null
+++ a/lib/tests/objpool_kunit.c
@@ -0,0 +1,338 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KUnit tests for objpool pushes that nest on the same per-CPU slot.
+ *
+ * objpool_push() only pushes to the slot of the local CPU and runs with
+ * interrupts disabled, but it can still be interrupted by an NMI that
+ * pushes to the same slot: kretprobes are allowed in NMI context, and a
+ * probed function that returns in NMI context recycles its instance with
+ * objpool_push().  UML has no NMIs, so these tests push from task context
+ * with interrupts enabled, and a pinned hrtimer pushes to the same slot
+ * from hardirq context in between.  Nesting is the same as with an NMI.
+ */
+
+#include <kunit/test.h>
+#include <linux/atomic.h>
+#include <linux/completion.h>
+#include <linux/cpumask.h>
+#include <linux/hrtimer.h>
+#include <linux/jiffies.h>
+#include <linux/kthread.h>
+#include <linux/objpool.h>
+#include <linux/sched.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+
+#define OP_NR_OBJS	64
+#define OP_RESERVE	4
+#define OP_TIMER_NS	(10 * NSEC_PER_USEC)
+#define OP_RUN_MS	5000
+
+enum { OP_TASK, OP_IRQ, OP_NR_STOCKS };
+
+struct op_obj {
+	atomic_t held;		/* 0 while the object is in the pool */
+	int owner;		/* stock the object goes back to */
+};
+
+struct op_ctx {
+	struct objpool_head pool;
+	struct op_obj *objs[OP_NR_OBJS];
+	struct op_obj *reserve[OP_RESERVE];
+	int nreserve;
+
+	raw_spinlock_t lock;	/* protects the stocks */
+	struct op_obj *stock[OP_NR_STOCKS][OP_NR_OBJS];
+	int nstock[OP_NR_STOCKS];
+
+	struct hrtimer timer;
+	int cpu;
+	bool remote_pop;
+	bool stop;
+
+	bool in_push;		/* the task is inside __objpool_try_add_slot() */
+
+	unsigned long pushes, irq_pushes, pops;
+	unsigned long nested;	/* timer pushes that interrupted a task push */
+	unsigned long hidden;	/* last != tail after the task's push returned */
+	unsigned long doubles;	/* pop returned an object that is not in the pool */
+	struct completion done, popper_done;
+};
+
+static struct op_obj *op_take(struct op_ctx *ctx, int stock)
+{
+	struct op_obj *obj = NULL;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&ctx->lock, flags);
+	if (ctx->nstock[stock])
+		obj = ctx->stock[stock][--ctx->nstock[stock]];
+	raw_spin_unlock_irqrestore(&ctx->lock, flags);
+	return obj;
+}
+
+static void op_give(struct op_ctx *ctx, struct op_obj *obj)
+{
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&ctx->lock, flags);
+	ctx->stock[obj->owner][ctx->nstock[obj->owner]++] = obj;
+	raw_spin_unlock_irqrestore(&ctx->lock, flags);
+}
+
+/* an object popped from the pool: it must have been in the pool */
+static void op_popped(struct op_ctx *ctx, struct op_obj *obj)
+{
+	ctx->pops++;
+	if (atomic_xchg(&obj->held, 1)) {
+		/* someone else holds it: don't put it in a stock twice */
+		ctx->doubles++;
+		return;
+	}
+	op_give(ctx, obj);
+}
+
+static enum hrtimer_restart op_timer_fn(struct hrtimer *timer)
+{
+	struct op_ctx *ctx = container_of(timer, struct op_ctx, timer);
+	struct op_obj *obj;
+
+	if (READ_ONCE(ctx->stop))
+		return HRTIMER_NORESTART;
+
+	/* the "NMI": push to the slot of the CPU it interrupted */
+	obj = op_take(ctx, OP_IRQ);
+	if (obj) {
+		if (READ_ONCE(ctx->in_push))
+			ctx->nested++;
+		atomic_set(&obj->held, 0);
+		objpool_push(obj, &ctx->pool);
+		ctx->irq_pushes++;
+	}
+
+	hrtimer_forward_now(timer, ns_to_ktime(OP_TIMER_NS));
+	return HRTIMER_RESTART;
+}
+
+/* push from task context, with interrupts enabled so that the timer can nest */
+static void op_task_push(struct op_ctx *ctx, struct op_obj *obj)
+{
+	struct objpool_slot *slot = ctx->pool.cpu_slots[ctx->cpu];
+	unsigned long flags;
+
+	atomic_set(&obj->held, 0);
+	WRITE_ONCE(ctx->in_push, true);
+	__objpool_try_add_slot(obj, &ctx->pool, ctx->cpu);
+	WRITE_ONCE(ctx->in_push, false);
+	ctx->pushes++;
+
+	/*
+	 * No push to this slot is in flight now: the timer only interrupts
+	 * us, and other CPUs never push to it.  Every entry must be visible.
+	 */
+	local_irq_save(flags);
+	if (READ_ONCE(slot->last) != READ_ONCE(slot->tail))
+		ctx->hidden++;
+	local_irq_restore(flags);
+}
+
+static int op_task_fn(void *data)
+{
+	struct op_ctx *ctx = data;
+	unsigned long end = jiffies + msecs_to_jiffies(OP_RUN_MS);
+	struct op_obj *obj;
+	unsigned long flags;
+
+	hrtimer_start(&ctx->timer, ns_to_ktime(OP_TIMER_NS),
+		      HRTIMER_MODE_REL_PINNED_HARD);
+
+	while (time_before(jiffies, end)) {
+		obj = op_take(ctx, OP_TASK);
+		if (obj)
+			op_task_push(ctx, obj);
+
+		if (!ctx->remote_pop) {
+			/* consume what is visible, like kretprobe entries would */
+			local_irq_save(flags);
+			while ((obj = __objpool_try_get_slot(&ctx->pool, ctx->cpu)))
+				op_popped(ctx, obj);
+			local_irq_restore(flags);
+		}
+		cond_resched();
+	}
+
+	WRITE_ONCE(ctx->stop, true);
+	hrtimer_cancel(&ctx->timer);
+
+	/*
+	 * A remote pop may be spinning because 'last' went backwards; any
+	 * later push to the slot releases it.  Use the reserve for that.
+	 */
+	while (ctx->remote_pop && !completion_done(&ctx->popper_done)) {
+		/* keep one reserve object for the teardown */
+		if (ctx->nreserve > 1) {
+			obj = ctx->reserve[--ctx->nreserve];
+			atomic_set(&obj->held, 0);
+			local_irq_save(flags);
+			__objpool_try_add_slot(obj, &ctx->pool, ctx->cpu);
+			local_irq_restore(flags);
+		}
+		schedule_timeout_uninterruptible(1);
+	}
+
+	kthread_complete_and_exit(&ctx->done, 0);
+}
+
+static int op_popper_fn(void *data)
+{
+	struct op_ctx *ctx = data;
+	struct op_obj *obj;
+
+	while (!READ_ONCE(ctx->stop)) {
+		obj = objpool_pop(&ctx->pool);
+		if (obj)
+			op_popped(ctx, obj);
+		cond_resched();
+	}
+	kthread_complete_and_exit(&ctx->popper_done, 0);
+}
+
+static int op_objinit(void *obj, void *context)
+{
+	atomic_set(&((struct op_obj *)obj)->held, 0);
+	return 0;
+}
+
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
+static void op_run(struct kunit *test, bool remote_pop)
+{
+	struct task_struct *task, *popper = NULL;
+	struct objpool_slot *slot;
+	struct op_ctx *ctx;
+	unsigned long flags;
+	int i, n = 0, cpu, pcpu, in_pool = 0, lost;
+	struct op_obj *obj;
+
+	if (remote_pop && num_online_cpus() < 2)
+		kunit_skip(test, "needs at least 2 CPUs");
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+	ctx->remote_pop = remote_pop;
+	raw_spin_lock_init(&ctx->lock);
+	init_completion(&ctx->done);
+	init_completion(&ctx->popper_done);
+	hrtimer_setup(&ctx->timer, op_timer_fn, CLOCK_MONOTONIC,
+		      HRTIMER_MODE_REL_PINNED_HARD);
+
+	KUNIT_ASSERT_EQ(test, 0, objpool_init(&ctx->pool, OP_NR_OBJS,
+					      sizeof(struct op_obj), GFP_KERNEL,
+					      NULL, op_objinit, NULL));
+	KUNIT_ASSERT_EQ(test, 0, kunit_add_action_or_reset(test, op_fini, ctx));
+
+	/* take every object out of the pool; hand them to the stocks */
+	while (n < OP_NR_OBJS && (obj = objpool_pop(&ctx->pool)))
+		ctx->objs[n++] = obj;
+	KUNIT_ASSERT_EQ(test, n, OP_NR_OBJS);
+	for (i = 0; i < OP_NR_OBJS; i++) {
+		obj = ctx->objs[i];
+		atomic_set(&obj->held, 1);
+		if (i < OP_RESERVE) {
+			ctx->reserve[ctx->nreserve++] = obj;
+			obj->owner = OP_TASK;
+			continue;
+		}
+		obj->owner = i & 1 ? OP_IRQ : OP_TASK;
+		ctx->stock[obj->owner][ctx->nstock[obj->owner]++] = obj;
+	}
+
+	cpu = cpumask_first(cpu_online_mask);
+	pcpu = cpumask_next(cpu, cpu_online_mask);
+	ctx->cpu = cpu;
+	slot = ctx->pool.cpu_slots[cpu];
+
+	task = kthread_create(op_task_fn, ctx, "objpool_kunit_push");
+	KUNIT_ASSERT_FALSE(test, IS_ERR(task));
+	kthread_bind(task, cpu);
+	if (remote_pop) {
+		popper = kthread_create(op_popper_fn, ctx, "objpool_kunit_pop");
+		if (IS_ERR(popper))
+			kthread_stop(task);
+		KUNIT_ASSERT_FALSE(test, IS_ERR(popper));
+		kthread_bind(popper, pcpu);
+		wake_up_process(popper);
+	}
+	wake_up_process(task);
+	wait_for_completion(&ctx->done);
+
+	/*
+	 * Quiescent now.  Objects that are in the pool but outside
+	 * [head, tail) can never be popped again: they are lost.
+	 */
+	for (i = 0; i < OP_NR_OBJS; i++)
+		if (!atomic_read(&ctx->objs[i]->held))
+			in_pool++;
+	lost = in_pool - (int)(READ_ONCE(slot->tail) - READ_ONCE(slot->head));
+
+	kunit_info(test, "%lu task pushes, %lu timer pushes (%lu nested), %lu pops: %lu hidden, %lu double handouts, %d lost\n",
+		   ctx->pushes, ctx->irq_pushes, ctx->nested, ctx->pops,
+		   ctx->hidden, ctx->doubles, lost);
+
+	/* no nesting means the test proved nothing */
+	KUNIT_EXPECT_GT(test, ctx->nested, 0UL);
+	KUNIT_EXPECT_EQ(test, ctx->hidden, 0UL);
+	KUNIT_EXPECT_EQ(test, ctx->doubles, 0UL);
+	KUNIT_EXPECT_EQ(test, lost, 0);
+
+	/*
+	 * Tear down: republish the slot (a push sets 'last' past 'head'),
+	 * and drain it.  op_fini() then drops every object and the pool.
+	 */
+	if (ctx->nreserve) {
+		obj = ctx->reserve[--ctx->nreserve];
+		atomic_set(&obj->held, 0);
+		local_irq_save(flags);
+		__objpool_try_add_slot(obj, &ctx->pool, cpu);
+		local_irq_restore(flags);
+	}
+	if ((int)(READ_ONCE(slot->last) - READ_ONCE(slot->head)) >= 0) {
+		while (objpool_pop(&ctx->pool))
+			;
+	}
+}
+
+static void objpool_test_nested_push(struct kunit *test)
+{
+	op_run(test, false);
+}
+
+static void objpool_test_nested_push_remote_pop(struct kunit *test)
+{
+	op_run(test, true);
+}
+
+static struct kunit_case objpool_test_cases[] = {
+	KUNIT_CASE_SLOW(objpool_test_nested_push),
+	KUNIT_CASE_SLOW(objpool_test_nested_push_remote_pop),
+	{}
+};
+
+static struct kunit_suite objpool_test_suite = {
+	.name = "objpool",
+	.test_cases = objpool_test_cases,
+};
+
+kunit_test_suite(objpool_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for objpool");
+MODULE_LICENSE("GPL");
--- a/MAINTAINERS~lib-tests-add-kunit-test-for-nested-objpool-pushes
+++ a/MAINTAINERS
@@ -20438,6 +20438,7 @@ S:	Supported
 F:	include/linux/objpool.h
 F:	lib/objpool.c
 F:	lib/test_objpool.c
+F:	lib/tests/objpool_kunit.c
 
 OBJTOOL
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
_

Patches currently in -mm which might be from jain.sm@gmail.com are


