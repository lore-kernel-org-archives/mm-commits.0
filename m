Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942432;
	b=itir8N/NntC2XSCkRkW+AMTRHymvKcKo0VuQqedlhQSlnMKUoZXDPK8tChTEwUK07bLx
	 bjeFjfSnufNMgnrc32TEsMn+5sa3Urw7iPxbxNAz1oOYhqtikP1PEjf8Hd5y7f4KDHuCo
	 qu3iN7PI35I4q2hCe7J6Pg/n5UF63B2/vRJNFTuogmCL1iSo5x20j+8yzPWH2aftwlc0P
	 dtcCwQ95D5vBz2KKYKUZpUKwTkAyLK52jX0IklCSX0oOpkmNuCgQvJ6NVTI9NOcPmbux4
	 mUq0isrJZVt7ExXY71S49gSQ+FfhBgYyEhD/g9jOhaTyIoolqaJ007ob9n4MBuKnDrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942432;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=puY51uSd24xog+W1lx5PG8f24iVeL4py19eKzo6+xPE=;
	b=VNNZ+6XRBPMUe0pn4oZdg0djTiMxWSXbhvyAclCR2tMTkl/HGmUdd+Edgj+jBH9V26hc
	 kCH5I9ELI4xcwQ2Nf2K6F9Wcrfge4iHmsJ1u/42/9Cc8SWvIem5dVQRJof9lHn4STinIl
	 p//PIyUrajjbOzYQ0EE1t35QSXeh+G3Yr5K8rXlHVlrKIbRG6+eurOI7Dp4sJmzj60os6
	 84kBLOWoa+iOwATGMKECRFZ8REaWLAnzVcokIiUW11Gb9xjkUILbeSQ2BGOwrUSp4dfKW
	 lM4MyqGK9b3t8ouJxK5Li2E/YZZU8Xc9SSkqPO2KNRSEiVbCySEwchDnFFWGQN27ZaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=m868+9SA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F018606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=m868+9SA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38C651F0092B;
	Thu, 10 Dec 2026 22:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942432;
	bh=puY51uSd24xog+W1lx5PG8f24iVeL4py19eKzo6+xPE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=m868+9SAgz62zJL3ClCHAyifhnzRpKpDkfAP3YfRAhVyhsXeEaIf9KqT6L6nQN8Ez
	 PNYgxY3Wu4HAF6MZriqHZfAN4I9PJRBAFRPcogqEimhiVPmkOr3tV/aJlNUIRIcLEc
	 K3HlH2ED6EdEZZKYh87DUQRR6KSbb4fLjWMweg6w=
Date: Thu, 10 Dec 2026 14:40:31 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,jm5905938@gmail.com,
	davidgow@davidgow.net,brendan.higgins@linux.dev,jasonangelov@ucla.edu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123150929.81797-2-sj@kernel.org>
References: <20261123150929.81797-2-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-tests-core-kunit-test-damos_filter_type_age_ms-in-damos_test_commit_filter.patch removed from -mm tree
Message-Id: <20261210224032.38C651F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/tests/core-kunit: test DAMOS_FILTER_TYPE_AGE_MS in damos_test_commit_filter()
has been removed from the -mm tree.  Its filename was
     mm-damon-tests-core-kunit-test-damos_filter_type_age_ms-in-damos_test_commit_filter.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Jason Angelov <jasonangelov@ucla.edu>
Subject: mm/damon/tests/core-kunit: test DAMOS_FILTER_TYPE_AGE_MS in damos_test_commit_filter()
Date: Mon, 23 Nov 2026 07:09:25 -0800

Patch series "mm/damon/tests: add KUnit coverage for age_ms filters", v3.

The DAMON core tests do not cover DAMOS_FILTER_TYPE_AGE_MS. Add tests for
committing valid and invalid age ranges, identifying the filter as
core-handled, and matching ages at and outside the range boundaries.

Region age is counted in aggregation intervals, but age_ms filter bounds
are in milliseconds. The interval-change test checks filter matching
after both increasing and decreasing the aggregation interval.


This patch (of 3):

Add kunit tests that commit DAMOS core filter type
DAMOS_FILTER_TYPE_AGE_MS.

Link: https://lore.kernel.org/20261123150929.81797-1-sj@kernel.org
Link: https://patch.msgid.link/20261123150929.81797-2-sj@kernel.org
Signed-off-by: Jason Angelov <jasonangelov@ucla.edu>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Brendan Higgins <brendan.higgins@linux.dev>
Cc: David Gow <davidgow@davidgow.net>

 mm/damon/tests/core-kunit.h |   20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

--- a/mm/damon/tests/core-kunit.h~mm-damon-tests-core-kunit-test-damos_filter_type_age_ms-in-damos_test_commit_filter
+++ a/mm/damon/tests/core-kunit.h
@@ -1271,6 +1271,10 @@ static void damos_test_commit_filter_for
 	KUNIT_EXPECT_EQ(test, dst->matching, src->matching);
 	KUNIT_EXPECT_EQ(test, dst->allow, src->allow);
 	switch (src->type) {
+	case DAMOS_FILTER_TYPE_AGE_MS:
+		KUNIT_EXPECT_EQ(test, dst->range_min, src->range_min);
+		KUNIT_EXPECT_EQ(test, dst->range_max, src->range_max);
+		break;
 	case DAMOS_FILTER_TYPE_MEMCG:
 		KUNIT_EXPECT_EQ(test, dst->memcg_id, src->memcg_id);
 		break;
@@ -1306,6 +1310,22 @@ static void damos_test_commit_filter(str
 
 	damos_test_commit_filter_for(test, &dst,
 			&(struct damos_filter){
+			.type = DAMOS_FILTER_TYPE_AGE_MS,
+			.matching = true,
+			.allow = true,
+			.range_min = 36,
+			.range_max = 14
+			}, true);
+	damos_test_commit_filter_for(test, &dst,
+			&(struct damos_filter){
+			.type = DAMOS_FILTER_TYPE_AGE_MS,
+			.matching = true,
+			.allow = true,
+			.range_min = 14,
+			.range_max = 36
+			}, false);
+	damos_test_commit_filter_for(test, &dst,
+			&(struct damos_filter){
 			.type = DAMOS_FILTER_TYPE_ANON,
 			.matching = true,
 			.allow = true,
_

Patches currently in -mm which might be from jasonangelov@ucla.edu are


