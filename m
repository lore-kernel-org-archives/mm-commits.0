Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794991;
	b=ly374StA5VsCUqTfuaV33atRZWEzVBvauIQoYgcfl0bl05DjFT7k6ThTBGyJW7y7gUdg
	 nbERNza3gIagytSM3uJsRWX8hJ13pOngst7MNacj89ZML0r0m5P52WprCs7baI+gYOWog
	 1LN1Xi7aFou/tH6h8mPJ1Fl3uIFW/rU8A6+mE+Xkec3nvizSsmk2Z4k5cPEh7bL4HMkRY
	 aDhuYPJExqy+Th5AmwhXdi4OXn9b7ToATQQI4kSMm+aHaLeBPhORpnWfmxcMQ9X11Yx3/
	 UuoEcdv9MB+9SJjNSKyKOBu9SEHHynBih1hX4kDhaLSJB+OhmDTdNOxcnT5l1x1WSgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794991;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=OkGilOlJxC9LyLLcHxXsxXvHJfeku4+xwhlzBD/6tEw=;
	b=CERUE0Z1Z71F0guyY4+XZVQ/28DXk48y8cPvSEoNF31eLkkcftHvdKsgaY6o6/+4tsz9
	 gy/iwRHSB5kiiSkhRUyPoBQcbq+nEceIl1YZqvI4mMhzWDZ7+LRBUY7W2R3xN78IliJVx
	 kq3i42JVQzCH3ibfT237loED770oI52++H1ZWFPO6CkrkOCVf5VVIRGHjhEkoAykrpvfN
	 wGAnPNaQlSYBshivkD1cfZbZHBFXWG7gY5mwBYLZl5Bce13dgk2er3LHKq7wqjzq8i+Rp
	 f2mSwEyAQqqjlK0HywPCCS0aau6NSLTXcT7Rr4U5ZTlUzyNuHlnyjHVMQ5BCfvV99Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cwy1jiyy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D904A606A338
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cwy1jiyy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A340E1F0092B;
	Wed,  9 Dec 2026 05:43:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794991;
	bh=OkGilOlJxC9LyLLcHxXsxXvHJfeku4+xwhlzBD/6tEw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=cwy1jiyymW3fdvS+eqUHwne3jRE2deC0zTrT6+2lsoqlfK/Hel7degdi9UMaai7Re
	 fwOaDYeD8tdDlFumAe0xr5xIBWD3CZP+9QYGuolw2D9VmOlUjWKUQVPF557wVMXpD3
	 9jt8FeVWz8Z5aaFd+EUh1AM8GK3rWuuEYtj1RCh0=
Date: Tue, 08 Dec 2026 21:43:11 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,suhaas@s-joshi.in,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261102153753.97769-2-sj@kernel.org>
References: <20261102153753.97769-2-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-core-use-only-installed-probe-in-damon_merge_two_regions.patch removed from -mm tree
Message-Id: <20261209054311.A340E1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/core: use only installed probe in damon_merge_two_regions()
has been removed from the -mm tree.  Its filename was
     mm-damon-core-use-only-installed-probe-in-damon_merge_two_regions.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Suhaas Joshi <suhaas@s-joshi.in>
Subject: mm/damon/core: use only installed probe in damon_merge_two_regions()
Date: Mon, 02 Nov 2026 07:37:51 -0800

Patch series "mm/damon/core: iterate over installed probes instead of
DAMON_MAX_PROBES", v5.

There were two "todo: " items of the same nature in mm/damon/core.c.
Both of these suggested that we should iterate over only installed
probes while updating (last_)probe_hits[] during merging/splitting
regions, instead of iterating over the entire array, which may have
empty/unused indices.

So this patch series does exactly that. It replaces the for-loop over
[0, DAMON_MAX_PROBES) with a damon_for_each_probe() over the probe list
of the context.


This patch (of 2):

While merging 2 regions, we iterate over the entire probe_hits[] array,
whose size is determined by the DAMON_MAX_PROBES macro. However, it is
possible that we have fewer probes installed than DAMON_MAX_PROBES. In such
cases, we end up making redundant iterations. Therefore, to remedy this,
iterate over the list of installed probes instead of iterating over the
entire array. For doing this, start accepting a struct damon_ctx in
damon_merge_two_regions(), and update calling functions to pass this
argument.

Update the damon_test_merge_two() test to use this new signature for
damon_merge_two_regions() as well.

Link: https://lore.kernel.org/20261102153753.97769-1-sj@kernel.org
Link: https://patch.msgid.link/20261102153753.97769-2-sj@kernel.org
Signed-off-by: Suhaas Joshi <suhaas@s-joshi.in>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>

 mm/damon/core.c             |   15 ++++++++++-----
 mm/damon/tests/core-kunit.h |   20 ++++++++++++++++++--
 2 files changed, 28 insertions(+), 7 deletions(-)

--- a/mm/damon/core.c~mm-damon-core-use-only-installed-probe-in-damon_merge_two_regions
+++ a/mm/damon/core.c
@@ -3570,20 +3570,25 @@ static void damon_verify_merge_two_regio
 /*
  * Merge two adjacent regions into one region
  */
-static void damon_merge_two_regions(struct damon_target *t,
-		struct damon_region *l, struct damon_region *r)
+static void damon_merge_two_regions(struct damon_ctx *ctx,
+		struct damon_target *t, struct damon_region *l,
+		struct damon_region *r)
 {
 	unsigned long sz_l = damon_sz_region(l), sz_r = damon_sz_region(r);
 	int i;
+	struct damon_probe *p;
 
 	l->nr_accesses = (l->nr_accesses * sz_l + r->nr_accesses * sz_r) /
 			(sz_l + sz_r);
 	l->age = (l->age * sz_l + r->age * sz_r) / (sz_l + sz_r);
 	l->ar.end = r->ar.end;
-	/* todo: do this for only installed probes */
-	for (i = 0; i < DAMON_MAX_PROBES; i++)
+
+	i = 0;
+	damon_for_each_probe(p, ctx) {
 		l->probe_hits[i] = (l->probe_hits[i] * sz_l + r->probe_hits[i]
 				* sz_r) / (sz_l + sz_r);
+		++i;
+	}
 	damon_verify_merge_two_regions(l, r);
 	damon_destroy_region(r, t);
 }
@@ -3636,7 +3641,7 @@ static void damon_merge_regions_of(struc
 			goto set_prev_continue;
 		if (damon_sz_region(prev) + damon_sz_region(r) > sz_limit)
 			goto set_prev_continue;
-		damon_merge_two_regions(t, prev, r);
+		damon_merge_two_regions(ctx, t, prev, r);
 		continue;
 set_prev_continue:
 		prev = r;
--- a/mm/damon/tests/core-kunit.h~mm-damon-core-use-only-installed-probe-in-damon_merge_two_regions
+++ a/mm/damon/tests/core-kunit.h
@@ -182,6 +182,8 @@ static void damon_test_merge_two(struct
 {
 	struct damon_target *t;
 	struct damon_region *r, *r2, *r3;
+	struct damon_probe *p;
+	struct damon_ctx *ctx;
 	int i;
 
 	t = damon_new_target();
@@ -206,7 +208,21 @@ static void damon_test_merge_two(struct
 	r2->age = 21;
 	damon_add_region(r2, t);
 
-	damon_merge_two_regions(t, r, r2);
+	p = damon_new_probe();
+	if (!p) {
+		damon_free_target(t);
+		kunit_skip(test, "probe alloc fail");
+	}
+	ctx = damon_new_ctx();
+	if (!ctx) {
+		damon_destroy_probe(p);
+		damon_free_target(t);
+		kunit_skip(test, "context alloc fail");
+	}
+	damon_add_probe(ctx, p);
+	damon_add_target(ctx, t);
+
+	damon_merge_two_regions(ctx, t, r, r2);
 	KUNIT_EXPECT_EQ(test, r->ar.start, 0ul);
 	KUNIT_EXPECT_EQ(test, r->ar.end, 300ul);
 	KUNIT_EXPECT_EQ(test, r->nr_accesses, 16u);
@@ -220,7 +236,7 @@ static void damon_test_merge_two(struct
 	}
 	KUNIT_EXPECT_EQ(test, i, 1);
 
-	damon_free_target(t);
+	damon_destroy_ctx(ctx);
 }
 
 static struct damon_region *__nth_region_of(struct damon_target *t, int idx)
_

Patches currently in -mm which might be from suhaas@s-joshi.in are


