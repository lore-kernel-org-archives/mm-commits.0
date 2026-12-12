Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065519;
	b=IduKmuBZJCTA1DbkDnFE+JS/5yNFz4OiJkJ2XGxI1SFNjV8U0wb0j0bCXjEP5XzwM0On
	 EZwtg3QjrS5Mal6GmmfM8CTuwYi+VodWqp3cWjsfaIj8VmaURqZOpun0sbhuYKi1fUNBI
	 +0ETVspbGrQeRCUlYkUWjOrgGkj2bBoUO6i2TCB8mcqmiwPety5VUjvIO///k48UMtq+S
	 Iufn8iQm7nzUk0PWL0dQ8C/f86DGCfCcP/708oLyxiu2MBV4dWGQglff1oqCDzEbDUPj0
	 0IYXxp3+ZHmWU4THd5+cNf0KOSs0iituKrY+98Pu6KA14zmrN4undUIaR22QBJ8MByA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065519;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Py9tAwOpz6tfd748hIgcwiCgdT5Xu4qf0u00OxbppmI=;
	b=JX8ZyICFh8hynAEmSf9iUYnsC90m02CsNhtbBh/kWVuEhMI38seAROIS/xT8CphPFX9C
	 tyUHRaxXJ7jIca09a3NI3qHEJThkQ9qRM37S7XJzaUEFZ4xsCIge6BLalBi9SEPGtH0UK
	 EQp5v5MdMxTbT1xknrRjNXL3HITrngSpigfU4RiIJjwo+Jhtmd8ML/CrOeb0mJXdVAWUS
	 7lSIiWRg2X1PxLqpPkrMLtHR09KFEkzClNJECnl2TjlLQcKFeY5uIss4muPb3Ar1fVBO1
	 Kfmhg4h39mxZ6DxOcxIXElBOsukbOXEJJq3AgrFl59ZQfAeDXl75bmbeeLmjbHS+hKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=d01baYNG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A817E606A329
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=d01baYNG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ABCF1F01567;
	Sat, 12 Dec 2026 08:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065519;
	bh=Py9tAwOpz6tfd748hIgcwiCgdT5Xu4qf0u00OxbppmI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=d01baYNGnMdTjvNn173al2+7WP9WtrK6Ps1CJEjN60XloHT/t9RmIUXrgn1IdVdEI
	 QNiF5Zfjlk+yBlGfDViMj3uoUtVt0fnshlz69oqyjnLReiVnsNrs97QsU2hjbb5Q2P
	 bw9zYnfsxQGqU1YQk4EGH5nH76gaCQB7w0baXTgA=
Date: Sat, 12 Dec 2026 00:51:58 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129191416.92575-8-sj@kernel.org>
References: <20261129191416.92575-8-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-update-file-intro-comments-to-call-damon-just-damon.patch removed from -mm tree
Message-Id: <20261212085159.5ABCF1F01567@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon: update file intro comments to call DAMON just DAMON
has been removed from the -mm tree.  Its filename was
     mm-damon-update-file-intro-comments-to-call-damon-just-damon.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon: update file intro comments to call DAMON just DAMON
Date: Sun, 29 Nov 2026 11:14:15 -0800

DAMON source file intro comments call DAMON as Data Access Monitor.
Since the introduction of DAMOS, DAMON has been somewhat more than a
Data Access Monitor.  Update the comments to call it just DAMON.  Also
some of the comments are not appropriate.  Update those together.

Link: https://patch.msgid.link/20261129191416.92575-8-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Enze Li <lienze@kylinos.cn>

 mm/damon/core.c              |    2 +-
 mm/damon/ops-common.c        |    2 +-
 mm/damon/ops-common.h        |    2 +-
 mm/damon/tests/core-kunit.h  |    2 +-
 mm/damon/tests/paddr-kunit.h |    2 +-
 mm/damon/tests/sysfs-kunit.h |    2 +-
 mm/damon/tests/vaddr-kunit.h |    2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

--- a/mm/damon/core.c~mm-damon-update-file-intro-comments-to-call-damon-just-damon
+++ a/mm/damon/core.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * Data Access Monitor
+ * DAMON Core
  */
 
 #define pr_fmt(fmt) "damon: " fmt
--- a/mm/damon/ops-common.c~mm-damon-update-file-intro-comments-to-call-damon-just-damon
+++ a/mm/damon/ops-common.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * Common Code for Data Access Monitoring
+ * Common Code for DAMON Operation Set
  */
 
 #include <linux/hugetlb.h>
--- a/mm/damon/ops-common.h~mm-damon-update-file-intro-comments-to-call-damon-just-damon
+++ a/mm/damon/ops-common.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Common Code for Data Access Monitoring
+ * Common Code for DAMON Operation Set
  */
 
 #include <linux/damon.h>
--- a/mm/damon/tests/core-kunit.h~mm-damon-update-file-intro-comments-to-call-damon-just-damon
+++ a/mm/damon/tests/core-kunit.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Data Access Monitor Unit Tests
+ * DAMON Core Unit Tests
  */
 
 #ifdef CONFIG_DAMON_KUNIT_TEST
--- a/mm/damon/tests/paddr-kunit.h~mm-damon-update-file-intro-comments-to-call-damon-just-damon
+++ a/mm/damon/tests/paddr-kunit.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Data Access Monitor Unit Tests
+ * DAMON Physical Address Space Operation Set Unit Tests
  */
 
 #ifdef CONFIG_DAMON_PADDR_KUNIT_TEST
--- a/mm/damon/tests/sysfs-kunit.h~mm-damon-update-file-intro-comments-to-call-damon-just-damon
+++ a/mm/damon/tests/sysfs-kunit.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Data Access Monitor Unit Tests
+ * DAMON sysfs Interface Unit Tests
  */
 
 #ifdef CONFIG_DAMON_SYSFS_KUNIT_TEST
--- a/mm/damon/tests/vaddr-kunit.h~mm-damon-update-file-intro-comments-to-call-damon-just-damon
+++ a/mm/damon/tests/vaddr-kunit.h
@@ -1,6 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 /*
- * Data Access Monitor Unit Tests
+ * DAMON Virtual Address Space Operation Set Unit Tests
  */
 
 #ifdef CONFIG_DAMON_VADDR_KUNIT_TEST
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

