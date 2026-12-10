Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946252;
	b=TZTbT+hBXW+x0bS6MSGTQlN8ar5Hs7cd3JffN10Y62c/jLsXUFoo/4BXze9hiOZWbMEk
	 k3BjZ3BMyglCZCzJIk7XjaXAcVWvndguihBbP517+1feZib4dnAzNTYwYzmEdp69FU41T
	 Vjb7/ULpBH3FnRLInYxM4lHTqz1nyNCESXokA/P75x+DvsfYtrurobJiuFDT0WTETf4JW
	 R8tYMeu+I+yzIR9SpX/yMClr9OghMSihPB5H5Nrwa1RUL9YK3h43jVWybVN7K4+GVW/JS
	 jxRj7V+FRefXKiqy40jVIYAb6O+dxg+FH7kSV3okD7I2RZHOeBqj18QIt2UcfNdrTFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946252;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=UEY3krKAviy6UbptJI31r4jFUM/wrLtWiIwq7GU5Q00=;
	b=V5k56PhRH7L9AUauytDb/iMLnugGz+y92bQACyXutpM5+Rbo68KbOgrTfifKCMnHmhNj
	 fHL9+zHbz9U818oTzSP1W4grNj+AUHgCG8wykp9/0nOcha1vwBu7RJz0xVf5qko2weurL
	 k00weIafvXIyIfTurJkTXiRZOzGk78is0PnsRUSk1mnUUAKaXseYAWt6ZwvEZ/KDUMoPp
	 sOOd1yEAOfVB2PAod+CutCjCETR7UfhgIryMojMHaEuMLbv4UkAxTg4XXgCseouj23/yV
	 RUqxl1LFMoerm+NhtlEioYlkt8J8RnnMW1ci/x3hoSlGqYf0D1tG6ctTJujhaJ0YW5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="08ULh/Tq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4CB606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=08ULh/Tq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97D601F00936;
	Thu, 10 Dec 2026 23:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946252;
	bh=UEY3krKAviy6UbptJI31r4jFUM/wrLtWiIwq7GU5Q00=;
	h=Date:To:From:Subject;
	b=08ULh/Tqb+UUJnlRuLhjKqmIxKwXfUQ1mNdcHjVFZVXYcrHq6E/0PbSY0aaTwfLqi
	 UpVH6Dltq3kcEsF+XD9/tf4HaetIv7w9d8Pdu+fK6PSHbk89+bb9npLtXj7JyUXETf
	 ClaVT4GwayYMYE3aWfwOzDojP+rc0Xx19hhvZHq0=
Date: Thu, 10 Dec 2026 15:44:12 -0800
To: mm-commits@vger.kernel.org,mark.rutland@arm.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-nonmm-stable] lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch removed from -mm tree
Message-Id: <20261210234412.97D601F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/atomic64: separate hashed locks by SMP cache line
has been removed from the -mm tree.  Its filename was
     lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: lib/atomic64: separate hashed locks by SMP cache line
Date: Sun, 29 Nov 2026 14:15:31 -0800

On machines where SMP_CACHE_BYTES exceeds L1_CACHE_BYTES, two hashed
atomic64 locks can occupy the same shared cache line.  Concurrent atomic64
operations on unrelated values then cause avoidable cache-line transfers
between CPUs.  This affects performance, not the correctness of the locks.

The array is aligned to SMP_CACHE_BYTES, but each union is only
L1_CACHE_BYTES long.  Align the element type to SMP_CACHE_BYTES and remove
the redundant padding.  On affected ARC configurations using generic
atomic64 operations, this separates the locks.  On !SMP, the type needs no
cache-line padding, so the 16-element array also consumes less memory.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Rutland <mark.rutland@arm.com>

 lib/atomic64.c |    5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

--- a/lib/atomic64.c~lib-atomic64-separate-hashed-locks-by-smp-cache-line
+++ a/lib/atomic64.c
@@ -24,10 +24,9 @@
 /*
  * Ensure each lock is in a separate cacheline.
  */
-static union {
+static struct {
 	arch_spinlock_t lock;
-	char pad[L1_CACHE_BYTES];
-} atomic64_lock[NR_LOCKS] __cacheline_aligned_in_smp = {
+} ____cacheline_aligned_in_smp atomic64_lock[NR_LOCKS] __cacheline_aligned_in_smp = {
 	[0 ... (NR_LOCKS - 1)] = {
 		.lock =  __ARCH_SPIN_LOCK_UNLOCKED,
 	},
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
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

