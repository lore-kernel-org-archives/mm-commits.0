Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776792;
	b=I+6lVj5YH+uVMuRTIWs4UJ+tsf77wAt2GYUwOGlStz+Um3PpoAq33tABAMd/PldKZy7c
	 89YMDn34WjlMtPTtx6Qa7+SEAJUBFG3ZChbODP7RAkC1EylykHtfR6z3Awt5EVTKA6tvO
	 v2vJWzaBsSi2xmmBfnczhMXNsBCA8ihphueQ7oIBc4KweHGdlaZCoSgBvTN4AoPVOV+ef
	 8whUhkYm4OWnfdu0oyISJkGiYK33K5oIAvoHU1E6g0Gn8AmS9dQOmIu93nbd/vLWJyawT
	 TI0LvsOJ20eTMduCyuwz6XBskl6e87XivJT2nURf+l+eJrwJCtS1AVgTF8NipQFMPyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776792;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=9ZEgBcOpC9MRn6D5WypzCvAOHRgS18TTE3O9lcZTRUY=;
	b=H9BjJ2X1CBHcVnj/uGwWaKeUNU/z6ylyrmh6E8apEyMsHxdnB8IR82SOX9HYDfPJz3W3
	 pUaYY+qFloYWFcGNi4oUiQorx97HuSbWT6nZEOTfDXln/QBI4ekVWRqEIKiQJEGwhcklb
	 sUt3Lrujho+O/R3lXNl95b+NmYR4DCovAxg3M1xOoZKIZOCLAznM+xTBuDVJcvDPOkPSa
	 eiQN5SeP9ywLwc7l4oDlBE8Y560TDdAdLh7qSNNEkU+gwuYCHbH8JhvrnPACzLHLJupVU
	 ifR8jZtJ3y57ox8enlDJFissSJT97dhfA1FRk1dsKffTXv2zJwGilZpG8Tg2Se5aZsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vuzuv4BT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A36F606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 00:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vuzuv4BT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE8A11F0092B;
	Wed,  9 Dec 2026 00:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796776791;
	bh=9ZEgBcOpC9MRn6D5WypzCvAOHRgS18TTE3O9lcZTRUY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=vuzuv4BT3ZS1OjbUgRXtmiv7IIvOtQF47Xac1qgrk9VDTE27Dhgo/y/mhA5OOn2e9
	 LJAQMwMjgg9dLpDa21/z8DapYD0DNVkUXDX/q/zRVhEKU9Y4gTx3+wRzOahP741PkI
	 u06H7BAtl9xYwFEE5XvtZSsYmCVP7qRVroPzhwPc=
Date: Tue, 08 Dec 2026 16:39:51 -0800
To: mm-commits@vger.kernel.org,urezki@gmail.com,wangxuewen@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261128063608.3434982-1-wangxuewen_ky@163.com>
References: <20261128063608.3434982-1-wangxuewen_ky@163.com>
Subject: + lib-test_vmalloc-check-vrealloc-page-counts-and-data-ranges.patch added to mm-unstable branch
Message-Id: <20261209003951.AE8A11F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: lib/test_vmalloc: check vrealloc page counts and data ranges
has been added to the -mm mm-unstable branch.  Its filename is
     lib-test_vmalloc-check-vrealloc-page-counts-and-data-ranges.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/lib-test_vmalloc-check-vrealloc-page-counts-and-data-ranges.patch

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
@@ -4390,6 +4390,7 @@ void *__vmalloc_node_noprof(unsigned lon
  */
 #ifdef CONFIG_TEST_VMALLOC_MODULE
 EXPORT_SYMBOL_GPL(__vmalloc_node_noprof);
+EXPORT_SYMBOL_GPL(find_vm_area);
 #endif
 
 void *__vmalloc_noprof(unsigned long size, gfp_t gfp_mask)
_

Patches currently in -mm which might be from wangxuewen@kylinos.cn are

mm-shrinker-stop-counting-when-the-seq-buffer-overflows.patch
tools-mm-page-types-flush-pending-idle-bitmap-bits-after-walking.patch
lib-test_vmalloc-check-vrealloc-page-counts-and-data-ranges.patch

