Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942438;
	b=bQVlBL2m73lQyp9hW5IV/yiO510jOipeurZLoVRzCEIgv87vyvnirpvN0kEzkQ+UMint
	 LjpPcwA/0NIqPVjFGKb2V8TfnDsQ+htCQ0mmWpp30ZCiMEwM/oZmg/fI0BzGwB/YSeJK6
	 sfeyzE25Ck+0GR178RXOr7nod78FbB0PnmgW08Hy/vQ6whL2XQi6Kuv2i3lNkUDcQrg5w
	 1DuRFbHqzslPlD1qcc/ipe1Kq0NbcOZMU3UcqdBH8t/kXhzBjLf/Qnd2jHm9tNk61UYb1
	 ZXZV9qXD0DkaPSrFjjLI0DiAXbzXM3CN/ctt+RGZZjA/m70NnGnNjBrHlvOuQi/rS4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942438;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=UIA0yu/JLtCV13bprZ7xU2SCoXtcuhNkZY1PyClnZdk=;
	b=NdnoYdzhSE9gHRV/qODboUzqTHNggZKMbHi4VE/l3+HAYHaVUdThVl4f0oyYg+9PECGD
	 7CjJ49u1xkgqYHhp8tjGXHr81iXZF2cvNlFbqKyN9Y+Q7ELgXnnO5bmtzLNIXfqQIjbya
	 nzeFuq+IGxe8JEWallRyEWn6GXnjA+L2k0AfsqBv52TTlfP8OOjvzBKSqZQ6QOYssIw3e
	 K1YZZX+b8Uab3hVjKzPKSWWG0hg3v0YtPNL5xgaRLVi26/4gxo6O6hLFc8eiUssyxXXcM
	 +NXZJCaYHCMzDeLrjj4wAFf+2NF0UE0WCUWWMU9e8Zn4dGpVCRhZkoJ1lKrBKjEVYvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xCH5paUD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CED1606A327
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xCH5paUD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17FCD1F00936;
	Thu, 10 Dec 2026 22:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942438;
	bh=UIA0yu/JLtCV13bprZ7xU2SCoXtcuhNkZY1PyClnZdk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=xCH5paUDLQcVbY5y6m4qPUk4VdkCPBj5UKYNfzjSezvOYP8xymd1378/8V026DNzi
	 1ej1pvWDVFv1tHMG+1h2x66G1197XrSsCplWQOnuyrqWJJXs5B7/7jqwN2fNioHIYu
	 JqeWRKhISBFBgbn5wf0PXTVeSU/6Gbo1T78FZxHA=
Date: Thu, 10 Dec 2026 14:40:37 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,davidgow@davidgow.net,
	brendan.higgins@linux.dev,mattathias.pinchover@uber.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123151309.82675-4-sj@kernel.org>
References: <20261123151309.82675-4-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-tests-core-kunit-test-sz_ops_filter_passed_last.patch removed from -mm tree
Message-Id: <20261210224038.17FCD1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/tests/core-kunit: test sz_ops_filter_passed_last
has been removed from the -mm tree.  Its filename was
     mm-damon-tests-core-kunit-test-sz_ops_filter_passed_last.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Mattathias Pinchover <mattathias.pinchover@uber.com>
Subject: mm/damon/tests/core-kunit: test sz_ops_filter_passed_last
Date: Mon, 23 Nov 2026 07:13:04 -0800

Add a kunit test for the sz_ops_filter_passed_last DAMOS
stat.  The test runs kdamond_apply_schemes() for multiple apply intervals
with a stub apply_scheme() operation that reports a given ops
filter-passed size, and checks that the stat is set to the value of the
last apply interval rather than the accumulated value, and that it is
kept unchanged until the next apply interval is completed.

Link: https://patch.msgid.link/20261123151309.82675-4-sj@kernel.org
Signed-off-by: Mattathias Pinchover <mattathias.pinchover@uber.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Brendan Higgins <brendan.higgins@linux.dev>
Cc: David Gow <davidgow@davidgow.net>

 mm/damon/tests/core-kunit.h |   93 ++++++++++++++++++++++++++++++++++
 1 file changed, 93 insertions(+)

--- a/mm/damon/tests/core-kunit.h~mm-damon-tests-core-kunit-test-sz_ops_filter_passed_last
+++ a/mm/damon/tests/core-kunit.h
@@ -2632,6 +2632,98 @@ static void damon_test_last_region_quota
 	damon_destroy_ctx(ctx);
 }
 
+/* bytes that damos_test_apply_scheme_passed_stub() reports per region */
+static unsigned long damos_test_sz_passed;
+
+static unsigned long damos_test_apply_scheme_passed_stub(struct damon_ctx *c,
+		struct damon_target *t, struct damon_region *r,
+		struct damos *s, unsigned long *sz_filter_passed)
+{
+	*sz_filter_passed = damos_test_sz_passed;
+	return 0;
+}
+
+/* run one apply interval and return the last apply interval's passed bytes */
+static unsigned long damos_test_apply_interval(struct damon_ctx *c,
+		struct damos *s)
+{
+	c->passed_sample_intervals = s->next_apply_sis;
+	kdamond_apply_schemes(c);
+	return s->stat.sz_ops_filter_passed_last;
+}
+
+static void damos_test_sz_ops_filter_passed_last(struct kunit *test)
+{
+	struct damos_access_pattern pattern = {
+		.min_sz_region = 0,
+		.max_sz_region = ULONG_MAX,
+		.min_nr_accesses = 0,
+		.max_nr_accesses = UINT_MAX,
+		.min_age_region = 0,
+		.max_age_region = UINT_MAX,
+	};
+	struct damos_watermarks wmarks = {};
+	struct damos_quota quota = {};
+	struct damon_ctx *c;
+	struct damon_target *t;
+	struct damon_region *r;
+	struct damos *s;
+
+	c = damon_new_ctx();
+	if (!c)
+		kunit_skip(test, "ctx alloc fail");
+	c->ops.apply_scheme = damos_test_apply_scheme_passed_stub;
+
+	s = damon_new_scheme(&pattern, DAMOS_STAT, 0, &quota, &wmarks,
+			NUMA_NO_NODE);
+	if (!s) {
+		damon_destroy_ctx(c);
+		kunit_skip(test, "scheme alloc fail");
+	}
+	damos_set_filters_default_reject(s);
+	damon_add_scheme(c, s);
+
+	t = damon_new_target();
+	if (!t) {
+		damon_destroy_ctx(c);
+		kunit_skip(test, "target alloc fail");
+	}
+	damon_add_target(c, t);
+
+	r = damon_new_region(0, DAMON_MIN_REGION_SZ);
+	if (!r) {
+		damon_destroy_ctx(c);
+		kunit_skip(test, "region alloc fail");
+	}
+	damon_add_region(r, t);
+
+	KUNIT_EXPECT_EQ(test, s->stat.sz_ops_filter_passed_last, 0);
+
+	/* each value is for the last apply interval only, not cumulative */
+	damos_test_sz_passed = 1000;
+	KUNIT_EXPECT_EQ(test, damos_test_apply_interval(c, s), 1000);
+	KUNIT_EXPECT_EQ(test, damos_test_apply_interval(c, s), 1000);
+	KUNIT_EXPECT_EQ(test, s->stat.sz_ops_filter_passed, 2000);
+
+	damos_test_sz_passed = 300;
+	KUNIT_EXPECT_EQ(test, damos_test_apply_interval(c, s), 300);
+	KUNIT_EXPECT_EQ(test, s->stat.sz_ops_filter_passed, 2300);
+
+	damos_test_sz_passed = 0;
+	KUNIT_EXPECT_EQ(test, damos_test_apply_interval(c, s), 0);
+	KUNIT_EXPECT_EQ(test, s->stat.sz_ops_filter_passed, 2300);
+
+	/* not yet the time to apply, so the last value should be kept */
+	damos_test_sz_passed = 500;
+	damos_test_apply_interval(c, s);
+	c->passed_sample_intervals = s->next_apply_sis - 1;
+	kdamond_apply_schemes(c);
+	KUNIT_EXPECT_EQ(test, s->stat.sz_ops_filter_passed_last,
+			500);
+
+	damon_destroy_ctx(c);
+}
+
 static struct kunit_case damon_test_cases[] = {
 	KUNIT_CASE(damon_test_target),
 	KUNIT_CASE(damon_test_regions),
@@ -2678,6 +2770,7 @@ static struct kunit_case damon_test_case
 	KUNIT_CASE(damon_test_rand),
 	KUNIT_CASE(damos_test_esz_goal_temporal),
 	KUNIT_CASE(damon_test_last_region_quota_reset),
+	KUNIT_CASE(damos_test_sz_ops_filter_passed_last),
 	{},
 };
 
_

Patches currently in -mm which might be from mattathias.pinchover@uber.com are


