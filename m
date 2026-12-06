Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592344;
	b=o3SZmI2F81bgoh870CqD+1KxOHwWcSatkAdLvw8G5b3bIaY0vq8sUW13tyPBRD3KVO3f
	 smVpgmyzhYrle8Whj8wB03H05/8WYJZ0EoKTB1kgIjeXia86pSfIaFon1M+IjDrL6jx3a
	 4CbYj8wjdeYMpkhhwYPAAWChyySlB8zI6ncGo1o2uQvWK3ejGIbKZWqbRNyXzRms9Fi3l
	 gK1y0zW3VPjbNR2k+NiL5uO7rG05H/c6quv51Mc3yqG8NFwadY1TThdFvpN2VSu20TIc9
	 bQJ2SoYi6JJV1vZVWDww8h+CPfedIV8cnyXtKozvpE8d9K2I5sQMGLUQIRz3kYErg5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592344;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=jLnG7Oip9mLd6pEa/MgFJ0yZ92YtrwF8bVSS9Uwt0Ug=;
	b=3JSB3iEjQhS/jkITYqmq0DRCGony4x/H9Es/cUPk83jiDdieF6jFCYfQZiO6IX+DbFKr
	 Z0iVxv3Nho1U1I0TqSgiWrsUXEaNzM1nn4eHPTZolBR8z4nt8SVBh/hdgRjSdQWntVxIU
	 ZxfhH5e8fg5A4ISLmw7vdK/8zyO86a0IsPQJPg3uKIhfESBT10MQKMPMky/2fzxVn3h64
	 ij3OczLzSTph8IYWEBqfc+09v+efmXAa3bSwhSsgk5okKXr3EbJdSfY7Zuw0svMZXfSOl
	 7bGDTbNFhpgWRQmPZlCZp1RVCJWhRRSVxbkIOKq+FrIFDMxm3zy8gzEvv5VqL0swJew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gUR6JI15;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AA5606A332
	for <mm-commits@vger.kernel.org>; Sun,  6 Dec 2026 21:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gUR6JI15
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFC5F1F0092B;
	Sun,  6 Dec 2026 21:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796592343;
	bh=jLnG7Oip9mLd6pEa/MgFJ0yZ92YtrwF8bVSS9Uwt0Ug=;
	h=Date:To:From:Subject;
	b=gUR6JI15a8rYCm7dOXoBlQoJMeNxhzqo+GfQNd/QC+lKTqD/T1pHCzK0dmA9dsezd
	 +DZddzlahgNIirf2QJR1nT1FBCOb3fNay2kQNbiKl5zIEZOuxDBC+NYwJMtFygmXLX
	 HIy90cZhR4D1Q5XTxLK0jcm6CnVaDHHiN0HGxa/0=
Date: Sun, 06 Dec 2026 13:25:43 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,ts930@dgu.ac.kr,
	surenb@google.com,shuah@kernel.org,rppt@kernel.org,pfalcato@suse.de,
	mhocko@suse.com,ljs@kernel.org,liam@infradead.org,jannh@google.com,
	david@kernel.org,azpijr@gmail.com,alx@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: + selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch added to mm-unstable branch
Message-Id: <20261206212543.AFC5F1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests/mm/mlock2-tests: skip overflow tests in 32-on-64 compat mode
has been added to the -mm mm-unstable branch.  Its filename is
     selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch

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
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/mm/mlock2-tests: skip overflow tests in 32-on-64 compat mode
Date: Wed, 25 Nov 2026 13:05:16 -0800

The range overflow tests fail on a correct 64-bit kernel when mlock2-tests
is built as a 32-bit program.  The largest length which such a program can
pass is 0xffffffff, and that does not wrap in a 64-bit kernel.  The kernel
sees an ordinary 4GB request and returns -ENOMEM.  With CAP_IPC_LOCK,
mlock() first locks every mapping from the address up to the first hole,
so VmLck changes as well.

A 32-bit program cannot pass a 64-bit kernel a range which wraps, so there
is nothing to test.  Report the nine range overflow results as skipped.

/sys/kernel/address_bits has the kernel's address size in bits so use
that.

A 64-bit program, and a 32-bit program on a 32-bit kernel, must still get
-EINVAL and an unchanged VmLck.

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
---
This replaces the copy of this file which is in the queue.  The From:,
Date: and Signed-off-by: lines are the ones that copy has.

Not built with the selftests Makefile and not run.  There is no 32-bit
compiler here, so the skip has never been taken.  gcc -fsyntax-only passes
for mlock2-tests.c in a 64-bit build, with MAP_DROPPABLE defined by hand
because the headers here lack it.  /sys/kernel/address_bits reads "64" on
the x86_64 machine this was written on.

patch(1) applies it with no fuzz and no offsets to mm-new 6855c02e7 with
the queue's copy of this file reverted.

FOR THE TESTING CHAT

Wall time: about 15 minutes once the kernels are built.

Kernels: K64 is an x86_64 kernel and K32 is an i386 kernel, both built from
mm-new 6855c02e7.  The kernels are the same on both sides of the
comparison; only the test differs.

Test: T0 is tools/testing/selftests/mm/mlock2-tests from mm-new 6855c02e7
and is the control.  T1 is the same with the queue's copy of this patch
reverted and this copy applied.  Build each as a 64-bit program and as a
32-bit program (CFLAGS=-m32).  Run them as root.

1. 32-bit build on K64.  "cat /sys/kernel/address_bits" prints 64.  T0
   fails at least one "locked nothing" result of test_mlock_length_wrap or
   test_mlock_addr_overflow.  T1 fails nothing and prints nine "# SKIP
   ...: 32-bit program on a 64-bit kernel" lines: four which start with
   test_mlock_length_wrap, two with test_mlock_addr_overflow and three
   with test_munlock_range_overflow.

2. 64-bit build on K64.  T0 and T1 pass all nine results of
   test_mlock_length_wrap, test_mlock_addr_overflow and
   test_munlock_range_overflow.  T1 prints no "32-bit program" skip.

3. 32-bit build on K32.  "cat /sys/kernel/address_bits" prints 32.  T0 and
   T1 pass the same nine results and T1 prints no "32-bit program" skip.

Report any result which T1 fails, a skip in step 2 or 3, and no skip in
step 1.  If K32 cannot be booted, say that step 3 was not run.

 tools/testing/selftests/mm/mlock2-tests.c |   43 ++++++++++++++++++++
 1 file changed, 43 insertions(+)

--- a/tools/testing/selftests/mm/mlock2-tests.c~selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode
+++ a/tools/testing/selftests/mm/mlock2-tests.c
@@ -293,6 +293,40 @@ static bool overflow_rejected(int ret)
 		(sizeof(unsigned long) == 4 || errno == EINVAL);
 }
 
+/*
+ * Return true for a 32-bit program on a 64-bit kernel.
+ * /sys/kernel/address_bits is the size of a kernel pointer in bits.
+ */
+static bool is_compat_task(void)
+{
+	unsigned int bits = 0;
+	FILE *file;
+
+	file = fopen("/sys/kernel/address_bits", "r");
+	if (file) {
+		if (fscanf(file, "%u", &bits) != 1)
+			bits = 0;
+		fclose(file);
+	}
+
+	return bits > 8 * sizeof(long);
+}
+
+/*
+ * A 32-bit program cannot pass a 64-bit kernel a range which wraps.
+ * In that case report the test's results as skipped and return true.
+ */
+static bool skip_overflow_test(const char *test, int nr_results)
+{
+	if (!is_compat_task())
+		return false;
+
+	while (nr_results--)
+		ksft_test_result_skip("%s: 32-bit program on a 64-bit kernel\n", test);
+
+	return true;
+}
+
 static void test_mlock_length_wrap(void)
 {
 	unsigned long page_size = getpagesize();
@@ -300,6 +334,9 @@ static void test_mlock_length_wrap(void)
 	char *map;
 	int ret;
 
+	if (skip_overflow_test(__func__, 4))
+		return;
+
 	map = mmap(NULL, 2 * page_size, PROT_READ | PROT_WRITE,
 		   MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
 	if (map == MAP_FAILED)
@@ -340,6 +377,9 @@ static void test_mlock_addr_overflow(voi
 	char *map;
 	int ret;
 
+	if (skip_overflow_test(__func__, 2))
+		return;
+
 	map = mmap(NULL, 2 * page_size, PROT_READ | PROT_WRITE,
 		   MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
 	if (map == MAP_FAILED)
@@ -370,6 +410,9 @@ static void test_munlock_range_overflow(
 	size_t len;
 	char *map;
 
+	if (skip_overflow_test(__func__, 3))
+		return;
+
 	map = mmap(NULL, 2 * page_size, PROT_READ | PROT_WRITE,
 		   MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
 	if (map == MAP_FAILED)
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize-fix.patch
selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps-fix.patch
selftests-mm-retain-move-pmd-coverage-and-verify-huge-pmds.patch
lib-test_xarray-check-unused-spare-node-after-range-creation.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache.patch
selftests-mm-memory-failure-truncate-poisoned-fuse-page-cache-before-teardown.patch
selftests-mm-memory-failure-skip-poisoned-dirty-page-cache-on-nilfs2.patch
selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup.patch
selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup-fix.patch
selftests-mm-memory-failure-skip-hard-dirty-page-cache-test-on-cephfs.patch
selftests-mm-memory-failure-close-dirty-page-cache-files-before-unlinking-them.patch
selftests-mm-memory-failure-extend-page-cache-test-files-with-pwrite.patch
selftests-mm-memory-failure-write-the-whole-page-cache-test-file-for-omfs.patch
selftests-mm-memory-failure-accept-eio-from-close-after-poisoning-dirty-data.patch
selftests-mm-test-mlock-and-munlock-range-normalisation-fix.patch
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

