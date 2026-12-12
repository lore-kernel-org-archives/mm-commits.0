Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065510;
	b=ohcPDzpw7DmoL2w12T9kI7VOfJyj2ADMp/QpRv28z3AdpBPiCghuTo+kTRCsY4ZuhreR
	 9Cr2sQh38zu/zhr66pfvkoOOs1cVJvqBHFgJA7vkex6UOJIKGBh++H67PG5icuZOhQNzq
	 lQ2MVPjTwjzHZy14J30EPZJsxIJoj4dfgO7y9tkDs5yqEwyxmx/zohjlQsoB/GdxzOShI
	 ZpltU/fyfZaxN4SGIR8uf1raMvMXKTq7Ed/4HiT36jttfKlECtYNUxptVV+F3JvEW+qMD
	 hleLHeDfixQP92SO11XdVxatK3w62NPn4stuv4uvwP5VamTQM9hfzK4n9iiIiglmRjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065510;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ReDknfRE6B38+q1HhN0602cy767LBqWi8AtOoiuefvo=;
	b=r+5pM4pPZHSalVRKsAy6k65OKC9sv3P20lmAnqTNnJJhjJiYuY8GZVTzqhu47Utnocld
	 uf1QM8gf7fLoYWQxYvxzq9z+I707DeDelU1Pe/C9LLMzToGcs4yP15PVRWWd90ZOxTcDw
	 /vTxFdpA0D/O9BuuZe4LZes31tbZFD9MnOz39KwV0DrcQ1VWkBrao9UN4rCb+xTDFMa7R
	 2qGae1O3/iMmA9FrvryUr12c2ITx0McSTyaLRMrUXLIE7NR6uGGRmb0o8V2zUK6Z8VTyb
	 aWyHxxKMvm3SRdFWcXuegENXiQvJPh/j5hTYhFfRhKTFhjcZbXKc79Ye7B0bEhdHlOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="F+8PyU/y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC36C606A331
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=F+8PyU/y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 644A51F00936;
	Sat, 12 Dec 2026 08:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065510;
	bh=ReDknfRE6B38+q1HhN0602cy767LBqWi8AtOoiuefvo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=F+8PyU/yV9bxmKwVjR+x6FQ/Ho0creiobsKDpH5MkQ/DuFE3VyiTQYLCe280YNHZV
	 Sb1UBM2KIAKHh50S46eXZU+1jPZS96fZK/CAC0yWh4RVWpFrectex3NfEq4tYdedHJ
	 aEIckG1P8Emg2PivFAmAHyBsTc1DwN8YvqgDI2N4=
Date: Sat, 12 Dec 2026 00:51:49 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,jm5905938@gmail.com,
	enze.li@linux.dev,davidgow@davidgow.net,david@davidgow.net,
	brendan.higgins@linux.dev,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129190821.91390-3-sj@kernel.org>
References: <20261129190821.91390-3-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-kconfig-clarify-kunit-scope-of-kunit-configs.patch removed from -mm tree
Message-Id: <20261212085150.644A51F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/Kconfig: clarify kunit scope of kunit configs
has been removed from the -mm tree.  Its filename was
     mm-damon-kconfig-clarify-kunit-scope-of-kunit-configs.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/Kconfig: clarify kunit scope of kunit configs
Date: Sun, 29 Nov 2026 11:08:16 -0800

The prompts for DAMON kunit configs are not clearly saying it is for
kunit tests.  DAMON_KUNIT_TEST is only for the core layer, but the help
message is not clarifying that.  Clarify those.

Link: https://patch.msgid.link/20261129190821.91390-3-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: David Gow <david@davidgow.net>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: Brendan Higgins <brendan.higgins@linux.dev>
Cc: David Gow <davidgow@davidgow.net>
Cc: Enze Li <enze.li@linux.dev>

 mm/damon/Kconfig |   10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

--- a/mm/damon/Kconfig~mm-damon-kconfig-clarify-kunit-scope-of-kunit-configs
+++ a/mm/damon/Kconfig
@@ -23,11 +23,11 @@ config DAMON_DEBUG_SANITY
 	  If unsure, say N.
 
 config DAMON_KUNIT_TEST
-	bool "Test for damon" if !KUNIT_ALL_TESTS
+	bool "KUnit tests for DAMON core" if !KUNIT_ALL_TESTS
 	depends on DAMON && KUNIT=y
 	default KUNIT_ALL_TESTS
 	help
-	  This builds the DAMON Kunit test suite.
+	  This builds the DAMON Kunit test suite for DAMON core.
 
 	  For more information on KUnit and unit tests in general, please refer
 	  to the KUnit documentation.
@@ -53,7 +53,7 @@ config DAMON_PADDR
 	  physical address space.
 
 config DAMON_VADDR_KUNIT_TEST
-	bool "Test for DAMON operations" if !KUNIT_ALL_TESTS
+	bool "KUnit tests for DAMON virtual address operations" if !KUNIT_ALL_TESTS
 	depends on DAMON_VADDR && KUNIT=y
 	default KUNIT_ALL_TESTS
 	help
@@ -65,7 +65,7 @@ config DAMON_VADDR_KUNIT_TEST
 	  If unsure, say N.
 
 config DAMON_PADDR_KUNIT_TEST
-	bool "Tets for DAMON physical address operations" if !KUNIT_ALL_TESTS
+	bool "KUnit tests for DAMON physical address operations" if !KUNIT_ALL_TESTS
 	depends on DAMON_PADDR && KUNIT=y
 	default KUNIT_ALL_TESTS
 	help
@@ -85,7 +85,7 @@ config DAMON_SYSFS
 	  the interface for data access/attribute monitoring and operations.
 
 config DAMON_SYSFS_KUNIT_TEST
-	bool "Test for damon sysfs interface" if !KUNIT_ALL_TESTS
+	bool "KUnit tests for DAMON sysfs interface" if !KUNIT_ALL_TESTS
 	depends on DAMON_SYSFS && KUNIT=y
 	default KUNIT_ALL_TESTS
 	help
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

