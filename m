Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661856;
	b=cylbs+KLJ0BVKjYR3lamfGYpd0Q4NwUn3GQASVCvLUYvak7MvZ90CSrEjvJ2zELig8bC
	 AVLtOR/EJIUNU3u+QFvJ3idLypP5ic+ngfabAAaGa9gVTQXocstibI/tcqwYrK/gBWhkV
	 W0xGqjdd+Ktx8FE2njcVUAA8f2EZXykinokTL9Qnx4IKeMfUUMSgwdjVPPjzKtFBHUkfV
	 f+q0HOKcmPl0UD9+y4je8smxW0PPgplpKwqZV7nGMv1eHzze9pvPs3OIwEMGrEMYu471s
	 5aiwlMYelqmldQSgaPR6jjN4A55rvlndSG/wQ11BsVvam98YA3CWvSEKYAcJfkbKxOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661856;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=WnCp1InrddG5VUxk+G32XqXt2Q/WberMbY9mXaCGORg=;
	b=HI8tGeNfe9MCpfMGwmNr0a8FwYsr7casxjZjvgNbd/XEDzCq2wQCgWSAMv0SK6RLGwlw
	 /fXeC4qq285OkGibyvMNRNTk0bnN+jk2763+cyvdxACdkoFyUtSXBn+yDqMgZtFvoCF3D
	 wjRvc/z8zI57uZ3XS85YffScIsMFeHUdyCw9i/dKC9Sxjib8diBaFhbeOw+upxVH151AA
	 24p4azDAEAIwnkfgpC+oN5xK11tfOXSJVABACG8EAeeoPGEFXSwy9L/00XYJiXuV9HRWj
	 w7m2EHamQHEV782F7YSD+OYnysfqdpq9Mhenc4Wk6HIoiLOm+zECTrRoxn5xUAd+4pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FrUZ9rDw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1DD606A683
	for <mm-commits@vger.kernel.org>; Wed, 30 Dec 2026 20:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FrUZ9rDw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D7B1F000DB;
	Wed, 30 Dec 2026 20:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798661856;
	bh=WnCp1InrddG5VUxk+G32XqXt2Q/WberMbY9mXaCGORg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=FrUZ9rDweMgzYwISn/lRfVgmP9ZJSrdwhoa1HJHWhrqxZElgIy9rWA5Y0ibVyitfK
	 U3xMXEw1NBtTj/rxyiRW6cS0pGYwNH44PJETmByJKd9D3WTjladWXtW5nzXrATLxBa
	 qfOXOUImqUUoYPTtB6alei55OqkK6dkwByRUjqbU=
Date: Wed, 30 Dec 2026 12:17:36 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,lienze@kylinos.cn,
	jm5905938@gmail.com,davidgow@davidgow.net,brendan.higgins@linux.dev,
	saileshnandanavanam@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153021.90142-5-sj@kernel.org>
References: <20261124153021.90142-5-sj@kernel.org>
Subject: [merged damon.git] mm-damon-tests-core-kunit-add-test-for-damon_call.patch removed from -mm tree
Message-Id: <20261230201736.83D7B1F000DB@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/tests/core-kunit: add test for damon_call()
has been removed from the -mm tree.  Its filename was
     mm-damon-tests-core-kunit-add-test-for-damon_call.patch

This patch was dropped because it was merged into damon.git

------------------------------------------------------
From: Sailesh Nandanavanam <saileshnandanavanam@gmail.com>
Subject: mm/damon/tests/core-kunit: add test for damon_call()
Date: Tue, 24 Nov 2026 07:30:20 -0800

A newly allocated damon_ctx has call_controls_obsolete set, meaning no
kdamond is available to handle call requests.  damon_call() should
return -ECANCELED in that case instead of queueing the request and
waiting forever.  When call_controls_obsolete is unset and
damon_call_control->repeat is set, damon_call() should return 0
without waiting for kdamond.  Add a kunit test for the two cases.

Link: https://patch.msgid.link/20261124153021.90142-5-sj@kernel.org
Signed-off-by: Sailesh Nandanavanam <saileshnandanavanam@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Brendan Higgins <brendan.higgins@linux.dev>
Cc: David Gow <davidgow@davidgow.net>
Cc: Enze Li <lienze@kylinos.cn>

 mm/damon/tests/core-kunit.h |   22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

--- a/mm/damon/tests/core-kunit.h~mm-damon-tests-core-kunit-add-test-for-damon_call
+++ a/mm/damon/tests/core-kunit.h
@@ -2516,6 +2516,27 @@ static void damos_test_sz_ops_filter_pas
 	damon_destroy_ctx(c);
 }
 
+static void damon_test_call(struct kunit *test)
+{
+	struct damon_ctx *ctx;
+	struct damon_call_control control = {};
+	int ret;
+
+	ctx = damon_new_ctx();
+	if (!ctx)
+		kunit_skip(test, "ctx alloc fail");
+
+	ret = damon_call(ctx, &control);
+	KUNIT_EXPECT_EQ(test, ret, -ECANCELED);
+
+	ctx->call_controls_obsolete = false;
+	control.repeat = true;
+	ret = damon_call(ctx, &control);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+
+	damon_destroy_ctx(ctx);
+}
+
 static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damon_test_target),
 	KUNIT_CASE(damon_test_regions),
@@ -2561,6 +2582,7 @@ static struct kunit_case damon_test_case
 	KUNIT_CASE(damos_test_esz_goal_temporal),
 	KUNIT_CASE(damon_test_last_region_quota_reset),
 	KUNIT_CASE(damos_test_sz_ops_filter_passed_last),
+	KUNIT_CASE(damon_test_call),
 	{},
 };
 
_

Patches currently in -mm which might be from saileshnandanavanam@gmail.com are


