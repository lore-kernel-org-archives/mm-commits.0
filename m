Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943365;
	b=32qOgrVBlmix7fBaQOY104GHW/UNq6WIFR5sQnGkFetrvvVKYOznhlJpbtezSE0ZXB5H
	 LB9FHZzZOjr4WpAKmavJz8DXizWv4ATKOOdEs7VuTQ77suMe8+XBDdiGqX6mY5QB6TQM3
	 /CA2YVLI+Yn+Q01n0s+7cRIJnQTT/IrykUXcHy9W1ODA+vbcomOVqRbypsf4WxKtIoP/M
	 1Mm4EcUirgsczpqYUfNtIDGyt9itaQqQOc8VIX5/ynJh4soeDEGxBrCxF108GlBe0BzGJ
	 ZcbyFld+UxoogUqSl1nn+Yv7N/+voQJLFCS+jNJgntL86i/0YFzY4lh8yVuCAHF/kUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943365;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=tjySsyCPQ1h6S5azJBzNk5yLy99XhsxPGHtES+oKcHQ=;
	b=QAeroEKLT+aJgJFmEgO7So9sRKSzALM3Bf/I4AsVZIb5NX1UKqF4heANbGZfDWCPi8tn
	 chn7D4tNeDUPB5R/3O2otl7hBWnzfMbeEfIpkaNXdYRUfCyKiDvdGFhmk+UfzoY+3IBP+
	 gZVaTj9exkIfEVWdDZcSDWKKK3ubW0IA+5E8dJJTjmZS9nLGgHvturO+dP5gxJ8FewR1r
	 MjfiLdyRcg+L/u2YN1qDzNojsyv7SQKkAC9WV3qM0c0dQ4nBUukH6fas2hBtgeWvlp3QX
	 Z2ttH2MvelaouVYWGn4aaWp8vtWnCzpWNmAUCO3MzL/QwJE81I7RcdqNIO5FfqQ/jBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cxA6oksJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7740606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cxA6oksJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B4C01F00936;
	Thu, 10 Dec 2026 22:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796943365;
	bh=tjySsyCPQ1h6S5azJBzNk5yLy99XhsxPGHtES+oKcHQ=;
	h=Date:To:From:Subject;
	b=cxA6oksJAlTkiy6vqEh9GqdF1PY1F20myIzJuELXf4ICsHPe+NSavOx+OaSjRCx2v
	 Kam97s8+nNtWT7xLycCQ6+U9AjsQhjBbzTze+d4eSigtA7sPc6rYfr1rEqX0HRsK8K
	 tA2JH7Q0SzEzOgG0s/Tq38mv1FAN9hmqH4urT9rg=
Date: Thu, 10 Dec 2026 14:56:04 -0800
To: mm-commits@vger.kernel.org,wuqiang.matt@bytedance.com,mhiramat@kernel.org,
	jain.sm@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] lib-tests-add-kunit-test-for-nested-objpool-pushes-fix.patch removed from -mm tree
Message-Id: <20261210225605.4B4C01F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib-tests-add-kunit-test-for-nested-objpool-pushes-fix
has been removed from the -mm tree.  Its filename was
     lib-tests-add-kunit-test-for-nested-objpool-pushes-fix.patch

This patch was dropped because it was folded into lib-tests-add-kunit-test-for-nested-objpool-pushes.patch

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

selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch
lib-test_hmm-serialize-chunk-removal-with-migration.patch
mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
lib-tests-add-kunit-test-for-nested-objpool-pushes.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

