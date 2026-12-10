Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942433;
	b=nYH1CzV1+mJGrIPTGkaQ73n5ktvqMQQoogMXM9HCb/+HFuHcaGAoJeR7Z0Bba9iBRwkH
	 SSSjZsaZpfatT+kDwXjDYufXoU7QUhvo4AF7OGKRwIupLx087m87isamTfBHMMBGBgn3z
	 Va6OvYFWMwWr0bbNvfcgVudAnUb1rEl0BU0W59BVqCuA4cAeTXbi2pgPW9CttHt9X2OMa
	 Jndq/D3XKf6dFdWmIeTcqbheH3j2CfE312DPyI3sdR5HlFmXbQR+rC64NORyj8zm9QQ1N
	 bxK3mRrFi/aq+bpNCQUg6FHjQV8nLub8DzOE7qnPpz2J35+E8xCUtCBtQwh4j6hDwxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942433;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=tDfgZQUWOxN3QlaurPOYwo4xZwjpIxq7IsK0Te5LJRs=;
	b=eqAhy33YebiC7uPvKq6ClGtxN0K330t6iVb9vrxyDjyYYyxELX/bsferz6XtDddNFpWd
	 sXxYBRc0pJdMi/KLbpDr+uHOZNCuoXDeSp2hEtnFdb7jtQhhyzd69GofGun991ZIipzMX
	 ajsigjf+O9XlbdyWcTERaMKmeXnhnxOOaQu8W3x2YdOnidpRqNOpyRGi6sPQarB0AtlZR
	 NGKYTCvR2d669tsG22TPvwCJRGwNfzdNO8WascsXP/BaSZE8qBZnIhRwTib/6eh8/ADdW
	 5/Gr1B3dP2LkhS1r2I6w6jJzXiPtfXqJF/V8X/+Y2SRxNorVXvu5NUQGOa754oADiyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=D77pCS2m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E10606A32D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=D77pCS2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 625651F0092B;
	Thu, 10 Dec 2026 22:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942433;
	bh=tDfgZQUWOxN3QlaurPOYwo4xZwjpIxq7IsK0Te5LJRs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=D77pCS2mc0hbbgOjQDrelCUkXLY7VTgp878bfrQVg34qjfq01tfyc9ahgORkZD33j
	 swO8SMrdbh3IWrZ71RP2PpocmUyx2yo8aPfvdZDCu16VIwYwxwjHyYSI/7E02l2+ES
	 8zPJlpRoEwXrRHOTCys0Py2C0MH/6O6Qieb/xlQI=
Date: Thu, 10 Dec 2026 14:40:32 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,jm5905938@gmail.com,
	davidgow@davidgow.net,brendan.higgins@linux.dev,jasonangelov@ucla.edu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123150929.81797-3-sj@kernel.org>
References: <20261123150929.81797-3-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-tests-core-kunit-test-damos_filter_type_age_ms-in-damos_filter_for_ops.patch removed from -mm tree
Message-Id: <20261210224033.625651F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/tests/core-kunit: test DAMOS_FILTER_TYPE_AGE_MS in damos_filter_for_ops()
has been removed from the -mm tree.  Its filename was
     mm-damon-tests-core-kunit-test-damos_filter_type_age_ms-in-damos_filter_for_ops.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Jason Angelov <jasonangelov@ucla.edu>
Subject: mm/damon/tests/core-kunit: test DAMOS_FILTER_TYPE_AGE_MS in damos_filter_for_ops()
Date: Mon, 23 Nov 2026 07:09:26 -0800

DAMOS_FILTER_TYPE_AGE_MS is core filter, not ops filter.
Add kunit test covering this rejection.

Link: https://patch.msgid.link/20261123150929.81797-3-sj@kernel.org
Signed-off-by: Jason Angelov <jasonangelov@ucla.edu>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Brendan Higgins <brendan.higgins@linux.dev>
Cc: David Gow <davidgow@davidgow.net>

 mm/damon/tests/core-kunit.h |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/mm/damon/tests/core-kunit.h~mm-damon-tests-core-kunit-test-damos_filter_type_age_ms-in-damos_filter_for_ops
+++ a/mm/damon/tests/core-kunit.h
@@ -1832,6 +1832,12 @@ static void damon_test_valid_probe_param
 	damon_destroy_ctx(ctx);
 }
 
+static void damos_test_age_ms_filter_is_core(struct kunit *test)
+{
+	KUNIT_EXPECT_FALSE(test,
+			damos_filter_for_ops(DAMOS_FILTER_TYPE_AGE_MS));
+}
+
 static void damos_test_filter_out(struct kunit *test)
 {
 	struct damon_target *t;
@@ -2593,6 +2599,7 @@ static struct kunit_case damon_test_case
 	KUNIT_CASE(damon_test_commit_ctx),
 	KUNIT_CASE(damon_test_commit_ctx_keeps_quota),
 	KUNIT_CASE(damon_test_valid_probe_params),
+	KUNIT_CASE(damos_test_age_ms_filter_is_core),
 	KUNIT_CASE(damos_test_filter_out),
 	KUNIT_CASE(damos_test_apply_scheme_filtered_sz),
 	KUNIT_CASE(damos_test_apply_scheme_filter_sz_unchanged),
_

Patches currently in -mm which might be from jasonangelov@ucla.edu are


