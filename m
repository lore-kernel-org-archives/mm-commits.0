Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342607;
	b=nkFiOcE5hAEfpkwN86JCufSKP7/1V+9G+VFV06BpiWUwmXfS+otUl7JP1+m8kQyYpCgc
	 T2JhDPG24gOs4gOSqpEyyi4R2rOi6qbCfD0LQD8k/MNOmuNQW/tUBbMIn/1uPCZn64mhs
	 4qSec4md0xNgCZZ/V6vQnao/cuZn2b1dbKU2yCAOiuGy5YZpwg00VGSzVAcFqbkammLDF
	 JkHf87pl8ckE3oVBdX8rKSxZbb54iOpWCznvAAbkBgsnO6st1WNi/aBfz8GLEwLsj2+jx
	 rSozR1a4iEbzYFSyAp+6ft4o7NG/AOZq578/cXWaWCAq2sM1Cqq4POV7vt2g3SzTNfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342607;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=nI32yzsylB/pVg5ZIPsm1TV0pXytblf7gDs+DM0d5UE=;
	b=5JTzMSQSdQXcfjrOmaYPhKrOwcaennbKorGlHqluyAS9vAQfFkBWoewiAEApyTjkY3ZO
	 TdLTDSmh1sF2lz7CLKpvqXrs4s8JSPRgzy7b5UgBOxYGA0w4nsV0Yw3YbYP8Oldm33iNP
	 gWzmWgJ1SbcYxv1O6V+MENghGRM9KQP4qsvUlCT9lD9yQ9c5mgYuR1IZtV36uRs+8ENgG
	 1sSk/N5anB2Sam3DpYa/dAqukw+muboDcYaT4yrsFIu+UPykrfICfqJkxQ4qnhL8Ir8uw
	 3ABxYnLAXWUxcGImbp186mBErMyrHkIxmiF3wQDYhxW4vMicozMKbZ8ZcSE/5L9oEPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wGYXlbrJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01461606A322
	for <mm-commits@vger.kernel.org>; Fri,  4 Dec 2026 00:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wGYXlbrJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A49B01F000CE;
	Fri,  4 Dec 2026 00:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796342606;
	bh=nI32yzsylB/pVg5ZIPsm1TV0pXytblf7gDs+DM0d5UE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=wGYXlbrJU6B7YpviY8aJXzN/cdFasU4Kb/oJx+TZquMGuWtbstlYJls+oxwM6k48v
	 ZPzUaxntMA4Wrikairy0wfngG+ETo4m1O0qWPMfgmeOcMm1Q9RcmJTwgtPJaEs45Vp
	 hO3QtNOZTSnP1ZYLZTfvuAU4kjtvfagyECYMKALg=
Date: Thu, 03 Dec 2026 16:03:26 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,rdunlap@infradead.org,
	ndesaulniers@google.com,nathan@kernel.org,morbo@google.com,lkp@intel.com,
	lienze@kylinos.cn,justinstitt@google.com,david@kernel.org,
	jm5905938@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261118-fix-damon-paddr-sparse-20261118-v1-1-3a0e943406d5@gmail.com>
References: <20261118-fix-damon-paddr-sparse-20261118-v1-1-3a0e943406d5@gmail.com>
Subject: [folded-merged] mm-damon-paddr-add-kunit-tests-for-addr_unit-conversion-fix.patch removed from -mm tree
Message-Id: <20261204000326.A49B01F000CE@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/paddr: avoid truncation warning in high-address KUnit test
has been removed from the -mm tree.  Its filename was
     mm-damon-paddr-add-kunit-tests-for-addr_unit-conversion-fix.patch

This patch was dropped because it was folded into mm-damon-paddr-add-kunit-tests-for-addr_unit-conversion.patch

------------------------------------------------------
From: Aveline Noir <jm5905938@gmail.com>
Subject: mm/damon/paddr: avoid truncation warning in high-address KUnit test
Date: Wed, 18 Nov 2026 04:04:33 +1100

When phys_addr_t is 32-bit, Sparse warns about truncating the u64 address
passed to damon_pa_core_addr() in damon_test_pa_addr_over_4g().  The
runtime kunit_skip() does not prevent Sparse from checking that
conversion.

Compile the high-address assertions only with CONFIG_PHYS_ADDR_T_64BIT,
and keep the test skipped otherwise.

Link: https://patch.msgid.link/20261118-fix-damon-paddr-sparse-20261118-v1-1-3a0e943406d5@gmail.com
Fixes: 7a983cc1b573 ("mm/damon/paddr: add KUnit tests for addr_unit conversion")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261117170155.fEdeuuhm-lkp@intel.com/
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Justin Stitt <justinstitt@google.com>
Cc: Bill Wendling <morbo@google.com>
Cc: Nathan Chancellor <nathan@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>
Cc: Randy Dunlap <rdunlap@infradead.org>

 mm/damon/tests/paddr-kunit.h |    7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

--- a/mm/damon/tests/paddr-kunit.h~mm-damon-paddr-add-kunit-tests-for-addr_unit-conversion-fix
+++ a/mm/damon/tests/paddr-kunit.h
@@ -26,15 +26,16 @@ static void damon_test_pa_core_addr(stru
 
 static void damon_test_pa_addr_over_4g(struct kunit *test)
 {
+#ifdef CONFIG_PHYS_ADDR_T_64BIT
 	unsigned long addr = 0xffffffffUL;
 	unsigned long addr_unit = 0x1000;
 	u64 pa = 0xffffffff000ULL;
 
-	if (!IS_ENABLED(CONFIG_PHYS_ADDR_T_64BIT))
-		kunit_skip(test, "phys_addr_t is 32-bit");
-
 	KUNIT_EXPECT_EQ(test, damon_pa_phys_addr(addr, addr_unit), pa);
 	KUNIT_EXPECT_EQ(test, damon_pa_core_addr(pa, addr_unit), addr);
+#else
+	kunit_skip(test, "phys_addr_t is 32-bit");
+#endif
 }
 
 static struct kunit_case damon_paddr_test_cases[] = {
_

Patches currently in -mm which might be from jm5905938@gmail.com are

mm-damon-sysfs-skip-registration-if-damon-core-init-fails.patch
mm-damon-ops-common-align-mmu-notifier-range-when-clearing-pmd-young-bit.patch
mm-damon-stat-avoid-32-bit-overflow-in-idle-percentiles.patch
mm-damon-pvaddr-skip-folios-already-on-the-migration-target-node.patch
docs-admin-guide-mm-damon-start-fix-grammar.patch
docs-admin-guide-mm-damon-stat-fix-pronoun-agreement.patch
docs-admin-guide-mm-damon-usage-fix-grammar.patch
docs-admin-guide-mm-damon-lru_sort-fix-remaining-grammar.patch
docs-mm-damon-design-fix-grammar-and-typos.patch
docs-mm-damon-api-fix-verb-form.patch
docs-mm-damon-maintainer-profile-fix-subject-verb-agreement.patch
docs-mm-damon-monitoring_intervals_tuning_example-fix-grammar-and-typos.patch
mm-damon-paddr-add-kunit-tests-for-addr_unit-conversion.patch
mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout.patch
mm-damon-core-skip-apply_probes-when-no-probes-are-installed.patch
selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds.patch
mm-hugetlb-serialize-subpool-release-with-folio-reserve-restoration.patch

