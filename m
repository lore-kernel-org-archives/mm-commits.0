Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065525;
	b=GtJ6aHPrVAOCfk6vAgDGETcTEVG8hXO8y6g6YGM71CQZu6OV3bhiHGWT8jcSO4S6+RwD
	 wabl9IKPis6vALb1iMUZfql0aj2R4x5IzToCV34INnEgGyoTRGgvPdGHn6X1rKnjDJQo0
	 n9D8sfbqx5HVGIamFlyHom43IbkU768682TzVt7e18xDlYaXhwr3IfYs6wwHtHmILSwOy
	 eUTa7MK9bfeWFi68h3Cpiq+RT6yiKzJD4VRJDmj4DhybJKmb+Yd4Z07RyKDCgqbB4Cfbr
	 Vb43iWwMPAnHxvFbzDh4DgEpUOGEeL035RkMIv77Yve2e7S5SAUb6sLQuy7txsgmWTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065525;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=dAdnRrdJ9kCg7TOJhnF43iwg/gHfDyhiM7HTveFVu2M=;
	b=T0W3XNThmtK04qkKZuvjyohO7R7XmKWSPDgoLI1HCUGNTvX7pc3LVrSd9Eih5LKxBsYF
	 LFuDEc8z0bYEneLwLnMW6LXbM7+V8GEGvdWYp9ywDtNYzXBi1Cz/YgvrEhbWyz2ERzLu4
	 5cIhYsrTjNQfCWiBfLwo9A0RA82AC/LIUJLXqm8wcL4f4wJqHO00wo2Gn3urVHwhTujDM
	 KIa5UmcBsRjI+N7zkMj2wvz/OpXOKDmfMwOfaeEvwXK13Sw+iIrYniRJBd4sPd4kONyxi
	 hKu3WZ8ruvkGE1k70t8Fgs2OtBZxaGb/nzXFor5fcBV2ZAg/+0ko34JCk2Ewt0M8Kow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Ga+gg4Bk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019D5606A32E
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Ga+gg4Bk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A45A1F01562;
	Sat, 12 Dec 2026 08:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065524;
	bh=dAdnRrdJ9kCg7TOJhnF43iwg/gHfDyhiM7HTveFVu2M=;
	h=Date:To:From:Subject;
	b=Ga+gg4BkCWGo+J13YAzzEUsM4r+1bfKEq5iT5x4MTS9KHP2ULCV64K1fKvxqRr7Mx
	 zLB+8ZayVID0VaQZa7jFuOesjg3fG4UcLaGfGkRQyXLBS2pIpB22d+G425BhtdkxIs
	 cZZ5smui5Mm0EqSJEwIAiExiGF+fJ3NlTrBncZyE=
Date: Sat, 12 Dec 2026 00:52:04 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,ts930@dgu.ac.kr,
	surenb@google.com,shuah@kernel.org,rppt@kernel.org,pfalcato@suse.de,
	mhocko@suse.com,ljs@kernel.org,liam@infradead.org,jannh@google.com,
	david@kernel.org,azpijr@gmail.com,alx@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch removed from -mm tree
Message-Id: <20261212085204.9A45A1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm/mlock2-tests: skip overflow tests in 32-on-64 compat mode
has been removed from the -mm tree.  Its filename was
     selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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

alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

