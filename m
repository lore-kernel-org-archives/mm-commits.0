Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065503;
	b=roP4pnVCop1fbpr2YJAqlRcJPwkPmuAuLcfM4qmfk5LYP9zbTY3D8j1Ecd72jZe9k7B9
	 LUQJ32TBqXYO9eGXK+x5rB6NeFB3AYqp/j+aSGjbCxYe/J+WwLNQ6TLJb++rnd7ielMNk
	 q36do2D6kVjj+W/s6BaBdAxRtSYmKHO+1/ipsAfGgVqKGHkFTyokkxtbk1r4rCcq4WZyZ
	 1PmswwhZgjWaIJEMvyAOAaCg4Y5gOlcO/VGe0EWw1sXIaz2HTOBC1FHhsH3DoTPz09WTt
	 V/0yovfebtXBlwDYexcuhWeXKC6S/kvv4xTT3IYwWAPJy/0nAYHFgOFzl/9axM9lTPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065503;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=/Q6HmmH2rqHn10FRt6vmRYS+R9UgQEXBDq+HrcRuiPY=;
	b=SwCLDvYoTieDKtWcHnzwIIcGs9t01q397uP3ZczIyQl4l2FA7bWUlF35938zQaz1DOkj
	 aSaJNIwKdwsVROGPRB4bZnCnBtROKu3c8pz6xWe6uFxnv3o+4CwOr9M5btxZzir89zj9A
	 oo8cIu6mDYQHuLkMl1oyK/U/LmRRHyxWNqrC3NsfF0jp3eAub4WyzQFFoY+sAn/W5u7Mh
	 8HeQu8YEXRcZpotU/fMt+M+Q6GCBsCFQ+KAcd830vjM5i/5pceffcv6I95QVfWB1EmUaA
	 GUkxkZgc5sSW/9EFg2aUpIOU7OLXraLDobwcfkB4fkiudCx5xwH3b2Xq8FkbDXbwjxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UKmckbBD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23900606A329
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UKmckbBD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99B991F00936;
	Sat, 12 Dec 2026 08:51:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065502;
	bh=/Q6HmmH2rqHn10FRt6vmRYS+R9UgQEXBDq+HrcRuiPY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=UKmckbBDcySAHF5Kt9jhAp/4P9vEztNU0KsMLMl3RBmoggOTf/yIf9ahAH8NMYLa5
	 hvR3cjh95e0vzj8jU7tZR/zY0dUMVJ//B/Vqz4qv8ihDE/MRaCuaFFqhnlpS5f0mOD
	 3wAlIV4eBNOS8Quu8q6VQEKuRriyvtOsrftOdgCA=
Date: Sat, 12 Dec 2026 00:51:42 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,usama.anjum@arm.com,
	surenb@google.com,shuah@kernel.org,rppt@kernel.org,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,david@kernel.org,chris@chrisdown.name,
	akpm@linux-foundation.org,matthewsalsamendi@gmail.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261118-pagemap-walk-end-v2-2-94cd92d838b3@gmail.com>
References: <20261118-pagemap-walk-end-v2-2-94cd92d838b3@gmail.com>
Subject: [merged mm-stable] selftests-mm-cover-pagemap_scan-refill-and-hugetlb-retry.patch removed from -mm tree
Message-Id: <20261212085142.99B991F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: cover PAGEMAP_SCAN refill and HugeTLB retry
has been removed from the -mm tree.  Its filename was
     selftests-mm-cover-pagemap_scan-refill-and-hugetlb-retry.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Matthew Salsamendi <matthewsalsamendi@gmail.com>
Subject: selftests/mm: cover PAGEMAP_SCAN refill and HugeTLB retry
Date: Tue, 17 Nov 2026 16:26:17 -0800

Check that scanning 513 disjoint dirty pages returns every range and sets
walk_end to the end of the scan.  For a written HugeTLB page, limit the
scan to one base page, then retry from walk_end and check that the whole
page is returned and write-protected.

Codex assisted with the selftests, validation and this message.

Link: https://patch.msgid.link/20261118-pagemap-walk-end-v2-2-94cd92d838b3@gmail.com
Signed-off-by: Matthew Salsamendi <matthewsalsamendi@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Chris Down <chris@chrisdown.name>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>

 tools/testing/selftests/mm/pagemap_ioctl.c |   61 ++++++++++++++++++-
 1 file changed, 60 insertions(+), 1 deletion(-)

--- a/tools/testing/selftests/mm/pagemap_ioctl.c~selftests-mm-cover-pagemap_scan-refill-and-hugetlb-retry
+++ a/tools/testing/selftests/mm/pagemap_ioctl.c
@@ -682,6 +682,62 @@ static int sanity_tests_sd(void)
 	return 0;
 }
 
+static void test_walk_end_after_refill(void)
+{
+	/* One more range than the internal buffer holds on x86-64. */
+	struct page_region vec[513];
+	size_t len = 2 * ARRAY_SIZE(vec) * page_size;
+	long ret, walk_end;
+	char *mem;
+	bool ok;
+	size_t i;
+
+	mem = mmap(NULL, len, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (mem == MAP_FAILED)
+		ksft_exit_fail_msg("mmap: %s\n", strerror(errno));
+	if (madvise(mem, len, MADV_NOHUGEPAGE) && errno != EINVAL)
+		ksft_exit_fail_msg("MADV_NOHUGEPAGE: %s\n", strerror(errno));
+
+	wp_init(mem, len);
+	for (i = 0; i < ARRAY_SIZE(vec); i++)
+		mem[2 * i * page_size] = 1;
+
+	ret = pagemap_ioc(mem, len, vec, ARRAY_SIZE(vec), 0, 0,
+			  PAGE_IS_WRITTEN, 0, 0, PAGE_IS_WRITTEN, &walk_end);
+	ok = ret == ARRAY_SIZE(vec) && walk_end == (long)(mem + len);
+	for (i = 0; ok && i < ARRAY_SIZE(vec); i++) {
+		uintptr_t addr = (uintptr_t)(mem + 2 * i * page_size);
+
+		ok = vec[i].start == addr && vec[i].end == addr + page_size;
+	}
+	ksft_test_result(ok, "PAGEMAP_SCAN walk_end after buffer refill\n");
+
+	wp_free(mem, len);
+	munmap(mem, len);
+}
+
+static void test_hugetlb_walk_end(char *mem, size_t len)
+{
+	const int flags = PM_SCAN_WP_MATCHING | PM_SCAN_CHECK_WPASYNC;
+	struct page_region range;
+	long ret, walk_end;
+	bool ok;
+
+	mem[0] = 1;
+	ret = pagemap_ioc(mem, len, &range, 1, flags, 1, PAGE_IS_WRITTEN,
+			  0, 0, PAGE_IS_WRITTEN, &walk_end);
+	ok = ret == 0 && walk_end == (long)mem &&
+	     !(pagemap_get_entry(pagemap_fd, mem) & PM_UFFD_WP);
+	if (ok) {
+		ret = pagemap_ioc((void *)walk_end, len, &range, 1, flags, len / page_size,
+				  PAGE_IS_WRITTEN, 0, 0, PAGE_IS_WRITTEN, &walk_end);
+		ok = ret == 1 && walk_end == (long)(mem + len) &&
+		     range.start == (uintptr_t)mem && range.end == (uintptr_t)(mem + len) &&
+		     (pagemap_get_entry(pagemap_fd, mem) & PM_UFFD_WP);
+	}
+	ksft_test_result(ok, "PAGEMAP_SCAN HugeTLB write-protect retry\n");
+}
+
 static int base_tests(char *prefix, char *mem, size_t mem_size, int skip)
 {
 	size_t vec_size;
@@ -1661,7 +1717,7 @@ int main(int __attribute__((unused)) arg
 	if (!hugetlb_setup_default(4))
 		ksft_print_msg("HugeTLB test will be skipped\n");
 
-	ksft_set_plan(119);
+	ksft_set_plan(121);
 
 	pagemap_fd = open(PAGEMAP, O_RDONLY);
 	if (pagemap_fd < 0)
@@ -1669,6 +1725,7 @@ int main(int __attribute__((unused)) arg
 
 	/* 1. Sanity testing */
 	sanity_tests_sd();
+	test_walk_end_after_refill();
 
 	/* 2. Normal page testing */
 	mem_size = 10 * page_size;
@@ -1730,10 +1787,12 @@ int main(int __attribute__((unused)) arg
 		wp_addr_range(mem, mem_size);
 
 		base_tests("Hugetlb mem testing:", mem, mem_size, 0);
+		test_hugetlb_walk_end(mem, mem_size);
 
 		wp_free(mem, mem_size);
 	} else {
 		base_tests("Hugetlb mem testing:", NULL, 0, 1);
+		ksft_test_result_skip("PAGEMAP_SCAN HugeTLB write-protect retry: no huge page\n");
 	}
 
 	/* 7. File Hugetlb testing */
_

Patches currently in -mm which might be from matthewsalsamendi@gmail.com are


