Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984007;
	b=x4pWmdiAL9VtyxRYgk5yOhOihlYODTuv2AVJ55TQ7rQWo+bVwdaX4+iiAkacFDatxtg1
	 u5k+SwnICiC5obLT5jUPKMij/dS7l7W0YFAj0TRttJ5/vdL3KlL2MVSx2QMB//YbRcclP
	 BdoTdzpYo/3N0CbbKE3Rv7srymHyiJV9ja9FIJckaWPxd7UO6tc5V9eJ38ViyirLFFcel
	 Dj5HJWD1lhwA6OmZhEYKRgwgYIVNOSrYvLd5+W/FglDZ2tdeOy6b0IvreInydVwVJD5ri
	 EIUlGFVACy+UVqjPTSmvbt2g5Sgw/ZehpYuH16lB7azLdLa9JMq0Se/O8K41Efq2HKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984007;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=i0bhV096pMlKH+7pIIrsWcDmfNmZuGihq8PMO9Kh7K4=;
	b=xhjyZPQr7nmqx992qjyUxPkD+85SKHilIHzYToTBuwo4tGmWdy80qifvse1NpElac6iL
	 h4PVeZC7aS6hppep0tFOaBj0ZrUMY/b+Rb+InXuNU72fz8IgzbQa4yXMwVVHHmUln/ok7
	 LjwyXsHT2eFlKKSlnIA6GvMYV8GzVB7CvAP6gFCewp0nPWOgDruSzq9TOZ+rec1kL7hN+
	 RaAgGiwiZtF9bUU2hglc6Q22Jd3zEC+pNERcE8q8ABzCRNh90LUyTSiFS33tnIF3HfFj/
	 qSBvxm6bcS1xclY8WCe7rZojiOoNnoKTuYP5Eb7Jlh8RJ2rpTbIV73KcGSQt/usf6QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oFdR2FcZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34316606A327
	for <mm-commits@vger.kernel.org>; Sun, 29 Nov 2026 20:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oFdR2FcZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F911F00924;
	Sun, 29 Nov 2026 20:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795984006;
	bh=i0bhV096pMlKH+7pIIrsWcDmfNmZuGihq8PMO9Kh7K4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=oFdR2FcZkQ9waMqvfQr9BZVnd4LYTvyyNbEocCaryV55DbkuSsBc/ZxmR27yDmVmb
	 JJe5eFoygJJo4FtJt2Wd1YTGhiHoA4QdeSFc9fjpfI0yERh6Nmx02reFU2lmHfFI+P
	 MFyxfKWLMFvifzakn/VpkaFXZbg+ru0qYYLBeccE=
Date: Sun, 29 Nov 2026 12:26:46 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129191416.92575-8-sj@kernel.org>
References: <20261129191416.92575-8-sj@kernel.org>
Subject: + mm-damon-update-file-intro-comments-to-call-damon-just-damon.patch added to mm-unstable branch
Message-Id: <20261129202646.D5F911F00924@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/damon: update file intro comments to call DAMON just DAMON
has been added to the -mm mm-unstable branch.  Its filename is
     mm-damon-update-file-intro-comments-to-call-damon-just-damon.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-damon-update-file-intro-comments-to-call-damon-just-damon.patch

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

mm-damon-core-let-kdamond-freezable.patch
mm-damon-core-cleanup-damos-walk_completed-in-damos_walk_cancel.patch
mm-damon-core-do-not-update-stat-for-core-filter-rejecting-region.patch
mm-damon-core-copy-only-installed-probe-in-damon_split_region_at.patch
mm-damon-core-add-damos_filter_type_age_ms.patch
mm-damon-sysfs-schemes-support-damos_filter_type_age_ms.patch
docs-mm-damon-design-update-for-age_ms-damos-core-filter-type.patch
docs-admin-guide-mm-damon-usage-update-for-age_ms-damos-core-filter.patch
mm-damon-api-define-damon_filter_type_active.patch
mm-damon-ops-common-implement-damon_filter_type_active-operation.patch
mm-damon-sysfs-support-lru-activeness-based-damon-filter-setup.patch
docs-mm-damon-design-update-for-damon_filter_type_active.patch
maintainers-change-damon-scm-tree-to-mm-damongit.patch
docs-mm-damon-maintainer-profile-use-damongit-for-patch-baselines.patch
docs-mm-damon-maintainer-profile-drop-scm-trees-section.patch
docs-mm-damon-maintainer-profile-update-key-cycle-dates-for-damongit.patch
mm-damon-api-introduce-struct-damon_report.patch
mm-damon-core-implement-data-attribute-report-queue.patch
mm-damon-core-introduce-damon_submit_report.patch
mm-damon-sysfs-add-admin-reports-directory.patch
mm-damon-sysfs-add-reports-producers-directory.patch
mm-damon-sysfs-add-producers-nr_producers-file.patch
mm-damon-sysfs-implement-report-producer-directory.patch
mm-damon-sysfs-implement-report-producer-type-and-state-files.patch
docs-mm-damon-design-update-for-report-system.patch
docs-admin-guide-mm-damon-usage-update-for-report-producer-sysfs.patch
docs-abi-damon-update-for-report-producer-sysfs-files.patch
mm-damon-core-introduce-damon_filter_type_report_made.patch
mm-damon-core-introduce-damon_report_exist.patch
mm-damon-paddr-support-report_made-type-probe-filter.patch
mm-damon-sysfs-add-filter_report_type-file-under-probe-filter-directory.patch
mm-damon-sysfs-support-report_made-type-probe-filter-setup.patch
docs-mm-damon-design-update-for-report_made-probe-filter-type.patch
docs-admin-guide-mm-damon-usage-update-for-report_made-probe-filter.patch
docs-abi-damon-update-for-report_made-probe-filter.patch
mm-damon-api-introduce-user_report-report-type.patch
mm-damon-sysfs-add-user_report-support-for-report-type-input.patch
mm-damon-sysfs-implement-report-producer-addr_startend-files.patch
mm-damon-sysfs-implement-submit-command-for-report-producer.patch
selftests-damon-sysfssh-add-basic-tests-for-admin-reports.patch
docs-mm-damon-design-update-for-user-report-support.patch
docs-admin-guide-mm-damon-usage-update-for-user_report-report-support.patch
docs-abi-damon-update-for-user_report-report-support.patch
mm-damon-sysfs-define-damon_sysfs_cmd_name-type-and-array.patch
mm-damon-sysfs-use-damon_sysfs_cmd_names-in-state_store.patch
mm-damon-sysfs-use-damon_sysfs_cmd_names-in-state_show.patch
mm-damon-sysfs-remove-damon_sysfs_cmd_strs-and-nr_damon_sysfs_cmds.patch
mm-damon-kconfig-update-for-features-other-than-access-monitoring.patch
mm-damon-kconfig-clarify-kunit-scope-of-kunit-configs.patch
mm-damon-vaddr-advance-migration-attempt-in-folio-level-for-filter-out.patch
mm-damon-vaddr-use-damos-last_applied-for-migrate-action.patch
mm-damon-vaddr-implement-sz_filter_passed-for-migrate_hotcold-action.patch
mm-damon-sysfs-schemes-drop-redundant-and-racy-zero-target_value-check.patch
selftests-damon-damos_apply_interval-remove-unused-variables.patch
selftests-damon-remove-unused-imports-of-sys-and-time-modules.patch
mm-damon-update-file-intro-comments-to-call-damon-just-damon.patch

