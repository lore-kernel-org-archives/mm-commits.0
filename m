Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690419;
	b=mh+oAa4l7InFIYPfUfaTTfbYc0KMRptkMyxOqTweikPbflUsUeN3SQ0T2apaKAvg65g2
	 S6TGiyvQNlRwnIFKcPErPuuhxJxZrZi68YCbuuRn3RbJYpDS5DLubnc8o2bacQ5/uv3L4
	 CQzxbdrhG3TR/cavytw9f4kGI9C01vEmuCqxvOG1Ub6hr1BojPRNDxjIgFHBHZCEWVkGM
	 QgQGm0LIVq13g6NFEActonHtm7FOQ8pP0VWNjIh9/4XDFoikwOryxCCitWxKe2aEyUY82
	 lMHCEdsnu/vQ+5mDXsZQdNu1UzZSlBShCBXlTAPYKY1/IOJgGCUjhQyeUdcLJlDZ1LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690419;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=yVmNwL62261tDb7hCF2WLU0u7GyReReCXUuUCGQMb18=;
	b=LF6MRmefhbs1viQk+oSQYw9YwIgQUlWPyfMKv85zjfnFh6DstPHtJoolvE+bYu23EIOT
	 O0t/SfgVt03EzV6d1+JHtoN1jERBTzX7TdPkaPlfmsR9E8EggGA3bywo0VUrK2JL578ni
	 XmLqtPQyvVc028hGn9e44chWbsCRf03cdQ5rwBbtteYKduj+TOcCPYhvt05IsVZ/WwW7M
	 b+kZs7BSpfpdAKuajnRHImERgKtgr9RHzRb+RVXyDIwFwHBQbss6Lki5oopFNZ7tlkCaM
	 EwQJ4nZb4pRQNakHZn1N7qkug6416iiK2uhPZZ3Q1nqccMlT3ZnY7XVUDhAfeX0xEJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yclaiUoV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1B7606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 00:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yclaiUoV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0011F0092B;
	Tue,  8 Dec 2026 00:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796690419;
	bh=yVmNwL62261tDb7hCF2WLU0u7GyReReCXUuUCGQMb18=;
	h=Date:To:From:Subject;
	b=yclaiUoVKgsc4UT3ODsVujHqcJ8OFwaDp2uBPUxLTwZzPnr+F1igOR+s7/HVGPH0e
	 63fy3bKu8uQhvracOa260rLi2XZoVaf89uzq53lP5YLHGhZ+PaH7oHqt+UCE0LAVr8
	 9c1aqavMLZZjY72IXIS18K40dYIYcbEh7xH9m1xQ=
Date: Mon, 07 Dec 2026 16:40:18 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,ts930@dgu.ac.kr,
	surenb@google.com,shuah@kernel.org,rppt@kernel.org,pfalcato@suse.de,
	mhocko@suse.com,ljs@kernel.org,liam@infradead.org,jannh@google.com,
	david@kernel.org,azpijr@gmail.com,alx@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] selftests-mm-test-mlock-and-munlock-range-normalisation-fix.patch removed from -mm tree
Message-Id: <20261208004018.EF0011F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests-mm-test-mlock-and-munlock-range-normalisation-fix
has been removed from the -mm tree.  Its filename was
     selftests-mm-test-mlock-and-munlock-range-normalisation-fix.patch

This patch was dropped because it was folded into selftests-mm-test-mlock-and-munlock-range-normalisation.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests-mm-test-mlock-and-munlock-range-normalisation-fix
Date: Wed, 25 Nov 2026 13:05:16 -0800

ULONG_MAX has the test binary's width. A 32-bit
binary on a 64-bit kernel passes 0xffffffff, which does not overflow
the kernel's arithmetic. Requiring EINVAL can therefore fail on a
correct kernel.

Require the calls to fail on a 32-bit binary, while retaining the EINVAL
check on a 64-bit binary.  The mlock tests continue to check that the
failed calls did not change VmLck.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Alejandro Colomar <alx@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Park Tae-sun <ts930@dgu.ac.kr>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>

 tools/testing/selftests/mm/mlock2-tests.c |   19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

--- a/tools/testing/selftests/mm/mlock2-tests.c~selftests-mm-test-mlock-and-munlock-range-normalisation-fix
+++ a/tools/testing/selftests/mm/mlock2-tests.c
@@ -286,6 +286,13 @@ static void test_munlock_zero_length(voi
 	munmap(map, 2 * page_size);
 }
 
+/* A 32-bit request may not wrap in a 64-bit kernel. */
+static bool overflow_rejected(int ret)
+{
+	return ret == -1 &&
+		(sizeof(unsigned long) == 4 || errno == EINVAL);
+}
+
 static void test_mlock_length_wrap(void)
 {
 	unsigned long page_size = getpagesize();
@@ -301,7 +308,7 @@ static void test_mlock_length_wrap(void)
 	vmlck_before = get_vmlck();
 	errno = 0;
 	ret = mlock(map, ULONG_MAX);
-	ksft_test_result(ret == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(ret),
 			 "%s: mlock() with a wrapping length is rejected\n",
 			 __func__);
 
@@ -313,7 +320,7 @@ static void test_mlock_length_wrap(void)
 	vmlck_before = get_vmlck();
 	errno = 0;
 	ret = mlock(map + 5, ULONG_MAX);
-	ksft_test_result(ret == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(ret),
 			 "%s: unaligned mlock() with a wrapping length is rejected\n",
 			 __func__);
 
@@ -345,7 +352,7 @@ static void test_mlock_addr_overflow(voi
 	vmlck_before = get_vmlck();
 	errno = 0;
 	ret = mlock(map, len);
-	ksft_test_result(ret == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(ret),
 			 "%s: mlock() with an overflowing addr + len is rejected\n",
 			 __func__);
 
@@ -369,18 +376,18 @@ static void test_munlock_range_overflow(
 		ksft_exit_fail_msg("mmap error: %s\n", strerror(errno));
 
 	errno = 0;
-	ksft_test_result(munlock(map, ULONG_MAX) == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(munlock(map, ULONG_MAX)),
 			 "%s: munlock() with a wrapping length is rejected\n",
 			 __func__);
 
 	errno = 0;
-	ksft_test_result(munlock(map + 5, ULONG_MAX) == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(munlock(map + 5, ULONG_MAX)),
 			 "%s: unaligned munlock() with a wrapping length is rejected\n",
 			 __func__);
 
 	len = (size_t)(0UL - (unsigned long)map);
 	errno = 0;
-	ksft_test_result(munlock(map, len) == -1 && errno == EINVAL,
+	ksft_test_result(overflow_rejected(munlock(map, len)),
 			 "%s: munlock() with an overflowing addr + len is rejected\n",
 			 __func__);
 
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
selftests-mm-test-mlock-and-munlock-range-normalisation.patch
selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch
selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix.patch
lib-test_hmm-serialize-chunk-removal-with-migration.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit-fix.patch
mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch
ipc-msg-clamp-negative-msg_info-usage-counts.patch
squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

