Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946226;
	b=wbP8026oNTx6ekars9NGWwLYO1qrsBE3FBd75M0Q9ri2UydkhvCh+t22BCT6k5qLLxkK
	 hsxsBfjjSzbsYq3xvfN8fE2RHDI4zinW+E3JATPJ3rnui7fGJpvMYYTfr6LzlEzsaVku8
	 C2gg/YGtlkFAS+hkRTi7WaaddUfGqFvPc4gWhqjF8eZkPFx0+AOIig5OfVCLUpVKOAapK
	 Qir/vIlgYiv1cRdgvPJ5qkJmFJX7Cnm+ifEZOTW6C548CqXnBwbKDb1ZQolhoJGanKZ1Q
	 x1GaMs4xGsy0JRTh7xDYidbZ5a50gqGKggdE0MFtNEr1t9nlLabmuX0ycSXsGYxyLEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946226;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=BqPXWkwdLvM1iyqHSVx1i1hr8T3RokQfZ2iJmXy5CwM=;
	b=k7OTSsjQfMHYXkrhuFM6p10eO6ItZPaHPJ6MBi/0wSgKFjuuEoLqY0tSd/spDKlkh5q6
	 iOLnMglZY1c0rLo7zCpIvpTranzU0tmywehP7qsQ5SxBlLgyBweYAU4kDeBAFw9dwME7V
	 6BU/qS9czApD6k1+47DMqRFCguKu1mzHzulyHpkLD2upUImxiZykx82XwJQ2win1cnNGN
	 vP57GtFp1oMRnB4FIuYlSXQGbzH/YEu8L5oF07RRBWg7V5p6hTzC7mhXgJWx2IiysywCc
	 2wX67F6AdUxX3uSeM1uo3tGE+OwTzfNP8aAB4ZOwCm9RDKitKKY25SxMoXqEpNASogg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Syu6U6BH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0418606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Syu6U6BH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60F1A1F0092B;
	Thu, 10 Dec 2026 23:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946226;
	bh=BqPXWkwdLvM1iyqHSVx1i1hr8T3RokQfZ2iJmXy5CwM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Syu6U6BHdhfy4J5mQe4jDAaZbR4p0LJT/0VbliX2PAVkY00dRyQa9+MAOg8QVYfrz
	 bKJF0IBI8d1IGMQuCgijM4SO4J1E/qGzk4OxxdCu1E5+7jUI7o4yHLyxatrNuRhiKI
	 InDEupC9p9bx1nfxCFGrI55vw2tDsPNJd3899F3k=
Date: Thu, 10 Dec 2026 15:43:45 -0800
To: mm-commits@vger.kernel.org,yury.norov@gmail.com,tamird@kernel.org,
	kees@kernel.org,david@davidgow.net,desobei@outlook.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <PH7PR19MB66581508E6F6733E0C36EF92AF792@PH7PR19MB6658.namprd19.prod.outlook.com>
References: <PH7PR19MB66581508E6F6733E0C36EF92AF792@PH7PR19MB6658.namprd19.prod.outlook.com>
Subject: [merged mm-nonmm-stable] lib-prime_numbers-dont-sleep-under-rcu_read_lock-in-with_primes.patch removed from -mm tree
Message-Id: <20261210234346.60F1A1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/prime_numbers: don't sleep under rcu_read_lock() in with_primes()
has been removed from the -mm tree.  Its filename was
     lib-prime_numbers-dont-sleep-under-rcu_read_lock-in-with_primes.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Ilyas N <desobei@outlook.com>
Subject: lib/prime_numbers: don't sleep under rcu_read_lock() in with_primes()
Date: Thu, 19 Nov 2026 17:42:36 -0500

The KUnit suite exit hook dumps the primes cache through with_primes(),
which calls its callback inside an RCU read-side critical section.  The
callback, dump_primes(), logs with kunit_info().  With
CONFIG_KUNIT_DEBUGFS=y that also appends to the suite log, which allocates
with GFP_KERNEL and may sleep.  With CONFIG_PREEMPT_RCU=y and
CONFIG_DEBUG_ATOMIC_SLEEP=y, every run of the suite reports:

  BUG: sleeping function called from invalid context at ./include/linux/sched/mm.h:322
  in_atomic(): 0, irqs_disabled(): 0, non_block: 0, pid: 1, name: swapper/0
  preempt_count: 0, expected: 0
  RCU nest depth: 1, expected: 0
  Call Trace:
  __might_resched
  __kmalloc_cache_noprof
  string_stream_vadd
  kunit_log_append
  dump_primes
  with_primes
  kunit_run_tests

All updates of the primes pointer are serialized by the mutex in
prime_numbers.c.  Hold that mutex in with_primes() instead of the RCU read
lock.  The pointer stays valid for the callback, and the callback is
allowed to sleep.  with_primes() is only built for the KUnit test, and the
suite exit hook is its only caller.

Allocating with GFP_KERNEL under the mutex adds no new constraint on the
callers of the library.  The only other place that takes the mutex outside
of module exit is expand_to_next_prime(), which does a GFP_KERNEL
allocation right before taking it.

Found by running the KUnit suites on next-20261117 with KASAN, lockdep and
CONFIG_DEBUG_ATOMIC_SLEEP enabled.  The problem was found and the patch
was written with the help of an AI coding assistant (Claude Opus 5.5 and
Claude Fable 5.2).  Tested in x86_64 QEMU/KVM guests with 1 and 8 vCPUs,
running only this suite.  The splat shows up on every boot before the
patch and is gone with it, lockdep stays quiet, and the dump is still
printed and still lands in the debugfs log of the suite.

Link: https://patch.msgid.link/PH7PR19MB66581508E6F6733E0C36EF92AF792@PH7PR19MB6658.namprd19.prod.outlook.com
Fixes: 313b38a6ecb4 ("lib/prime_numbers: convert self-test to KUnit")
Signed-off-by: Ilyas N <desobei@outlook.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Tamir Duberstein <tamird@kernel.org>
Cc: Yury Norov <yury.norov@gmail.com>
Cc: Kees Cook <kees@kernel.org>
Cc: David Gow <david@davidgow.net>

 lib/math/prime_numbers.c |   11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

--- a/lib/math/prime_numbers.c~lib-prime_numbers-dont-sleep-under-rcu_read_lock-in-with_primes
+++ a/lib/math/prime_numbers.c
@@ -59,14 +59,15 @@ static const struct primes __rcu *primes
 
 #if IS_ENABLED(CONFIG_PRIME_NUMBERS_KUNIT_TEST)
 /*
- * Calls the callback under RCU lock. The callback must not retain
- * the primes pointer.
+ * Calls the callback with the lock held, so that the primes cannot be
+ * replaced under it and the callback is allowed to sleep. The callback
+ * must not retain the primes pointer.
  */
 void with_primes(void *ctx, primes_fn fn)
 {
-	rcu_read_lock();
-	fn(ctx, rcu_dereference(primes));
-	rcu_read_unlock();
+	mutex_lock(&lock);
+	fn(ctx, rcu_dereference_protected(primes, lockdep_is_held(&lock)));
+	mutex_unlock(&lock);
 }
 EXPORT_SYMBOL(with_primes);
 
_

Patches currently in -mm which might be from desobei@outlook.com are


