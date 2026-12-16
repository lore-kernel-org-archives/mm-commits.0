Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381571;
	b=RRL1Ss/jCWZd6ADbeUUDvT43rODmcWzOgAlxQEsA0ZbccyhRewk3QmPxAQgT939hqRSo
	 BRExvEIsdF5YzEBwY+uiLfWHE/eSEeZDFgV4wasak+RSQ8pyq1XCj2zRA378hGm4cBG62
	 JLxn+Stany7YkZ4R5ej4er+2mSxYzosYye/nI77ffsXoxcrCvjKPWsRSk/RrgxN8e38oI
	 sNaAuy198ZHp43VJWTym4f+mnWDdINLUBszH5mqAtlDZBlEEvO1afKsk4fS809sFCnogg
	 qix6e2vIGKwmCl28bp2Uu/jvLkRSbbofZ1Wqcg4sephD4benw+vAr0Rxg+MbHuYYDpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381571;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=DPSHoTVjYu8CB9dSsQUqlXJexnfxXjO+ZobSyC3EbFE=;
	b=FfOGjGtymtAQ5LL+Mi+Yov2rR85Dn9MtoO50ryqKFvYrJA6IShSVQMmRt2fX3ShIp2+3
	 vaGJi20fS64J/Y26w5eNeUqZfFboTqb9UKG3Ch+7cAPAuqDLaxJ2Xwcu96nPDkwjh/neK
	 cn5q59x+Hd/pe+WlQ3zyWDazb6kqughE+g+exO8aDvVBZTVPQP+DXJw4UfaKYwMzjT2ic
	 AndPMfCijeYkhn41ncXpovANFhRAitW5Sn/d73VLP/7KimKK+AHGiclCAHhQBimR8U4GK
	 1SMFU4cNS/VRI8xRfIHy6VEXKyLeiy/m/8buNlvCkQRL3cHin4WqrKAgBbJeKFCx1XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aTtoai7I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0DD606A329
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aTtoai7I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77BA41F01562;
	Wed, 16 Dec 2026 00:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381571;
	bh=DPSHoTVjYu8CB9dSsQUqlXJexnfxXjO+ZobSyC3EbFE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=aTtoai7IItjCxPjWY0FaCONTkJJxMM6gedNaMPDThuWvd4bFSqJCeU5HmFE7D+Zi3
	 GOAo/GNYujfWnhviwF0tLtL6xG7Q1gl0WjX+TJcAGl1S+YmV0mJVZl4mLDahYIXKuv
	 ZYKhxtFsA1vC7DCjk1UnlK3uRy9zs5MJukSnyQpU=
Date: Tue, 15 Dec 2026 16:39:31 -0800
To: mm-commits@vger.kernel.org,urezki@gmail.com,wangxuewen@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261128063608.3434982-1-wangxuewen_ky@163.com>
References: <20261128063608.3434982-1-wangxuewen_ky@163.com>
Subject: [merged mm-stable] lib-test_vmalloc-check-vrealloc-page-counts-and-data-ranges.patch removed from -mm tree
Message-Id: <20261216003931.77BA41F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/test_vmalloc: check vrealloc page counts and data ranges
has been removed from the -mm tree.  Its filename was
     lib-test_vmalloc-check-vrealloc-page-counts-and-data-ranges.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Xuewen Wang <wangxuewen@kylinos.cn>
Subject: lib/test_vmalloc: check vrealloc page counts and data ranges
Date: Sat, 28 Nov 2026 14:36:08 +0800

The vrealloc test currently checks only the first byte after each resize. 
It can pass even if shrinking retains all tail pages or a later byte in
the preserved prefix is corrupted.

Check the backing page count for the ordinary order-0 allocation path and
validate the entire preserved prefix with an offset-dependent pattern. 
Add a non-page-aligned shrink and a grow beyond the pages retained after
shrink.

Run the sequence both with GFP_KERNEL and with __GFP_ZERO used
consistently from the initial allocation.  In the latter case, also check
that each newly exposed range is zero, including when growing within a
retained page.

Export find_vm_area() under the existing CONFIG_TEST_VMALLOC_MODULE guard
so the test can inspect backing page counts in modular builds as well.

The additional resize operations and full-range data checks increase the
work per iteration, so timings are not directly comparable with those from
the original test.  When running vrealloc_test alone, use a smaller
test_loop_count, such as 32, to keep correctness runs short instead of
using the default million iterations.

Link: https://patch.msgid.link/20261128063608.3434982-1-wangxuewen_ky@163.com
Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Uladzislau Rezki (Sony) <urezki@gmail.com>

 lib/test_vmalloc.c |  106 +++++++++++++++++++++++++++----------------
 mm/vmalloc.c       |    1 
 2 files changed, 68 insertions(+), 39 deletions(-)

--- a/lib/test_vmalloc.c~lib-test_vmalloc-check-vrealloc-page-counts-and-data-ranges
+++ a/lib/test_vmalloc.c
@@ -17,6 +17,7 @@
 #include <linux/rcupdate.h>
 #include <linux/srcu.h>
 #include <linux/slab.h>
+#include <linux/string.h>
 
 #define __param(type, name, init, msg)		\
 	static type name = init;				\
@@ -422,55 +423,71 @@ cleanup:
 	return nr_allocated != map_nr_pages;
 }
 
-static int vrealloc_test(void)
+static void vrealloc_fill(u8 *ptr, size_t size)
 {
-	void *ptr, *tmp;
-	int i;
-
-	for (i = 0; i < test_loop_count; i++) {
-		int err = -1;
-
-		ptr = vrealloc(NULL, PAGE_SIZE, GFP_KERNEL);
-		if (!ptr)
-			return -1;
+	for (size_t i = 0; i < size; i++)
+		ptr[i] = i % 251 + 1;
+}
 
-		*((__u8 *)ptr) = 'a';
+static int vrealloc_check(const u8 *ptr, size_t size, size_t preserved,
+			  gfp_t flags)
+{
+	struct vm_struct *vm = find_vm_area(ptr);
 
-		/* Grow: beyond allocated pages, triggers full realloc. */
-		tmp = vrealloc(ptr, 4 * PAGE_SIZE, GFP_KERNEL);
-		if (!tmp)
-			goto error;
-		ptr = tmp;
+	/* vrealloc() allocates order-0 pages, allowing tail pages to be freed. */
+	if (!vm || vm->nr_pages != DIV_ROUND_UP(size, PAGE_SIZE)) {
+		pr_err("vrealloc: unexpected page count for size %zu\n", size);
+		return -1;
+	}
 
-		if (*((__u8 *)ptr) != 'a')
-			goto error;
+	for (size_t i = 0; i < preserved; i++) {
+		if (ptr[i] != i % 251 + 1) {
+			pr_err("vrealloc: data mismatch at offset %zu\n", i);
+			return -1;
+		}
+	}
 
-		/* Shrink: crosses page boundary, frees tail pages. */
-		tmp = vrealloc(ptr, PAGE_SIZE, GFP_KERNEL);
-		if (!tmp)
-			goto error;
-		ptr = tmp;
+	if ((flags & __GFP_ZERO) &&
+	    memchr_inv(ptr + preserved, 0, size - preserved)) {
+		pr_err("vrealloc: nonzero bytes in newly exposed range\n");
+		return -1;
+	}
 
-		if (*((__u8 *)ptr) != 'a')
-			goto error;
+	return 0;
+}
 
-		/* Shrink: within same page, no page freeing. */
-		tmp = vrealloc(ptr, PAGE_SIZE / 2, GFP_KERNEL);
-		if (!tmp)
-			goto error;
-		ptr = tmp;
+static int vrealloc_test_flags(gfp_t flags)
+{
+	static const size_t sizes[] = {
+		PAGE_SIZE,
+		4 * PAGE_SIZE, /* Grow beyond allocated pages. */
+		PAGE_SIZE + 17, /* Shrink to a partial final page. */
+		PAGE_SIZE, /* Free the remaining tail page. */
+		PAGE_SIZE / 2, /* Shrink within the same page. */
+		PAGE_SIZE, /* Grow within the allocated page. */
+		4 * PAGE_SIZE, /* Grow beyond pages retained after shrink. */
+	};
+	int i;
 
-		if (*((__u8 *)ptr) != 'a')
-			goto error;
+	for (i = 0; i < test_loop_count; i++) {
+		void *ptr = NULL, *tmp;
+		size_t old_size = 0;
+		int err = -1;
 
-		/* Grow: within allocated page, in-place, no realloc. */
-		tmp = vrealloc(ptr, PAGE_SIZE, GFP_KERNEL);
-		if (!tmp)
-			goto error;
-		ptr = tmp;
+		for (size_t j = 0; j < ARRAY_SIZE(sizes); j++) {
+			/* __GFP_ZERO must be used consistently, including at allocation. */
+			tmp = vrealloc(ptr, sizes[j], flags);
+			if (!tmp)
+				goto error;
+			ptr = tmp;
+
+			if (vrealloc_check(ptr, sizes[j], min(old_size, sizes[j]),
+					   flags))
+				goto error;
 
-		if (*((__u8 *)ptr) != 'a')
-			goto error;
+			vrealloc_fill(ptr, sizes[j]);
+			old_size = sizes[j];
+		}
 
 		err = 0;
 error:
@@ -482,6 +499,17 @@ error:
 	return 0;
 }
 
+static int vrealloc_test(void)
+{
+	int ret;
+
+	ret = vrealloc_test_flags(GFP_KERNEL);
+	if (ret)
+		return ret;
+
+	return vrealloc_test_flags(GFP_KERNEL | __GFP_ZERO);
+}
+
 struct test_case_desc {
 	const char *test_name;
 	int (*test_func)(void);
--- a/mm/vmalloc.c~lib-test_vmalloc-check-vrealloc-page-counts-and-data-ranges
+++ a/mm/vmalloc.c
@@ -4385,6 +4385,7 @@ void *__vmalloc_node_noprof(unsigned lon
  */
 #ifdef CONFIG_TEST_VMALLOC_MODULE
 EXPORT_SYMBOL_GPL(__vmalloc_node_noprof);
+EXPORT_SYMBOL_GPL(find_vm_area);
 #endif
 
 void *__vmalloc_noprof(unsigned long size, gfp_t gfp_mask)
_

Patches currently in -mm which might be from wangxuewen@kylinos.cn are


