Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422057;
	b=gP+iluW1udQ59t/nz2muDCvHio6piw/yw0MZMMq2qzzaCvNBntByXoqvJ3FP9QcacJR8
	 111bcUCcOlCtMcCe0e2hduHW73OnGkvAWId6Zjt/yLQUYICmArFFNklWoPb9uBhgUx5ni
	 UpLZdi9CM5R/LXEVQ9xVxT0YJhtR20dBOdGZRvNpjTa2C/QdtgxVH15Uu5VYP09QTV5yT
	 bLQ5uy0frUItqj+CS3tuR80TABf5HTaoBx10jwNz+/2NXIiOTFMj6DfEJJBKk3wYUJR/j
	 rVcIzfl1SsAoYS9biaYMfyEp9fNpSa8TaJghCpxIBJrSWvZV4ow6csvOQqc4vMMfdKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422057;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=gl3YRsDHMD2rCvdh9u4JcsYsfm64chF+LSS4+wHiWDo=;
	b=Nyzz6AX9Xs0Qn10tAmA3Tu/m2PlTTIs2H5k2AmZXAk5NXmajmWzLDA1RgI/UYZ0M30Rr
	 kEPZouIk9CEniKfQA2Xg7aDKlB6JTFH20OIONNvjjW0jWWF7aTj9VFN9BsVtnFz/5hDT1
	 9OGTYS3F2Mdj08oFqeOn25XoPXSECTUDSWmG0HNIoS5TMeu/g+0ftMeyly9g/CAi/tD1G
	 Bf/UAvY81GmY6RrI/tqjJYol1l3OHJWxyJzxqpVQyfh1yYRHONWktuhfNhXpQAjXoiND3
	 an4Hyx+7bYRrAxdQmK5DznOsYuMHHOLZef8ItlVo3m4CEL+jSnSwHPu19hGnIeAy1gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nPjx4sE6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEDB606A31F
	for <mm-commits@vger.kernel.org>; Mon, 28 Dec 2026 01:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nPjx4sE6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 252171F000DA;
	Mon, 28 Dec 2026 01:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798422057;
	bh=gl3YRsDHMD2rCvdh9u4JcsYsfm64chF+LSS4+wHiWDo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=nPjx4sE6t2kQbaEW7nqXP2uHXG2Bo/bOTJp+bn02dw4QS6XqLT0aGg1VKnpzzPla3
	 Drma0EM/oU3uFDzwViaKSq2d08oRcoLw7KjWLy1vCopwMmAiAUs66hPQB9VrcD9YX3
	 yTa34W0Vg99L3eNXp+7r65iZad7bMBXtfv1MURW8=
Date: Sun, 27 Dec 2026 17:40:56 -0800
To: mm-commits@vger.kernel.org,raemoar63@gmail.com,kees@kernel.org,
	david@davidgow.net,brendan.higgins@linux.dev,andy@kernel.org,
	akafelixab@gmail.com,yinshibai114@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <179829001994.15208.2866272516152050934@gmail.com>
References: <179829001994.15208.2866272516152050934@gmail.com>
Subject: + lib-tests-string_helpers-test-sysfs-string-matching-boundaries.patch added to mm-nonmm-unstable branch
Message-Id: <20261228014057.252171F000DA@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: lib/tests: string_helpers: test sysfs string matching boundaries
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     lib-tests-string_helpers-test-sysfs-string-matching-boundaries.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/lib-tests-string_helpers-test-sysfs-string-matching-boundaries.patch

This patch will later appear in the mm-nonmm-unstable branch at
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
From: Taiqi Ding <yinshibai114@gmail.com>
Subject: lib/tests: string_helpers: test sysfs string matching boundaries
Date: Sat, 26 Dec 2026 21:00:19 +0800

Exercise the sysfs comparison through sysfs_match_string() with one and
two trailing newlines.  Check both sides of the explicit count boundary
with __sysfs_match_string().

Place a valid entry after a NULL in the same array so an implementation
that skips the terminator can be distinguished from one that stops there.

Link: https://patch.msgid.link/179829001994.15208.2866272516152050934@gmail.com
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Felix Huang <akafelixab@gmail.com>
  Link: https://lore.kernel.org/azBvzn3c8qHeF8is@fe-arch-pc.localdomain
Cc: Kees Cook <kees@kernel.org>
Cc: Andy Shevchenko <andy@kernel.org>
Cc: Brendan Higgins <brendan.higgins@linux.dev>
Cc: David Gow <david@davidgow.net>
Cc: Rae Moar <raemoar63@gmail.com>

 lib/tests/string_helpers_kunit.c |   16 ++++++++++++++++
 1 file changed, 16 insertions(+)

--- a/lib/tests/string_helpers_kunit.c~lib-tests-string_helpers-test-sysfs-string-matching-boundaries
+++ a/lib/tests/string_helpers_kunit.c
@@ -8,11 +8,13 @@
 
 #include <linux/array_size.h>
 #include <linux/bug.h>
+#include <linux/errno.h>
 #include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/random.h>
 #include <linux/slab.h>
 #include <linux/sprintf.h>
+#include <linux/string.h>
 #include <linux/string_helpers.h>
 #include <linux/types.h>
 
@@ -621,11 +623,25 @@ static void test_escape(struct kunit *te
 		test_string_escape(test, "escape 1", escape1, i, TEST_STRING_2_DICT_1);
 }
 
+static void test_sysfs_match_string(struct kunit *test)
+{
+	static const char * const names[] = { "red", "blue", NULL, "green" };
+
+	KUNIT_EXPECT_EQ(test, sysfs_match_string(names, "blue\n"), 1);
+	KUNIT_EXPECT_EQ(test, sysfs_match_string(names, "blue\n\n"), -EINVAL);
+
+	/* Neither the explicit count nor the first NULL may be crossed. */
+	KUNIT_EXPECT_EQ(test, __sysfs_match_string(names, 1, "blue"), -EINVAL);
+	KUNIT_EXPECT_EQ(test, __sysfs_match_string(names, 2, "blue"), 1);
+	KUNIT_EXPECT_EQ(test, sysfs_match_string(names, "green"), -EINVAL);
+}
+
 static struct kunit_case string_helpers_test_cases[] = {
 	KUNIT_CASE(test_get_size),
 	KUNIT_CASE(test_upper_lower),
 	KUNIT_CASE(test_unescape),
 	KUNIT_CASE(test_escape),
+	KUNIT_CASE(test_sysfs_match_string),
 	{}
 };
 
_

Patches currently in -mm which might be from yinshibai114@gmail.com are

lib-tests-string_helpers-test-sysfs-string-matching-boundaries.patch

