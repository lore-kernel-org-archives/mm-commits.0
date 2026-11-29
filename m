Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983910;
	b=SxRK3rodVpXzZO06TJLrzJU8hhwUkxze3d/OU7HUB4P6sT1fuSYnLSASo8trWBlJFXZj
	 lKwBA+/bKuimxT7dguJtaf+JnZ8IVXJdFURFlYoikAGGZ3loH44EUpx6ir6FffdP41i0I
	 AqGTXbc+dPE7Sq2U3b5bl/QfXI4D1rqonxjzd2mQbP6d3FudJrXtZvaHGRPaxx1ldGRGF
	 JwiOvciIKq/CQXBSb1x5MFkVYGjE/TaQS4GNPMIQ4+J+N78XeJ+4eK8QVDDtN2eQ/UC1O
	 AXs7mfnGeqTdGEoSuckPdwRa8C0CcPszIuYIfUH6NCPH0G59twgV0nBigOZCI9w47kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983910;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mzP8LIpRIQrHqftYIBCue+VrD9wuTl+mUoHvOcEL/RU=;
	b=MY/UTPRb3uvhtQ3wjNiQqAUF4wlcwPHButIx+Zhkt49UkJynJHx1xb1xPjzZ4WgwScAq
	 00aCfEVabL+5XQ4KpHQ9fkPzEwiQVeQN7RV2wZf+oEjtb9FPQAGXIdbdIUqe5rfXoQdj1
	 J6j6I8XiU7a0d/aC7uhogiv3/hor5a4WmDFv8y4kjbarLoe54s9J60Xr/Y0rGheMy8N9+
	 OhKGhk8UcOKEzeBGtR93bEkVIcq7PvZqb8gI9XKTFJjPQ2bDD7TxIedqqVmY0oZMX//1I
	 UVJIZ35+yfM00yl5R7dzK2x1booqKl+7KreEaL7LoOhQcNeP3BJ6xftB6n+pUfK2ccg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yDuBxG+O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B869C606A31C
	for <mm-commits@vger.kernel.org>; Sun, 29 Nov 2026 20:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yDuBxG+O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 438001F00897;
	Sun, 29 Nov 2026 20:25:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795983910;
	bh=mzP8LIpRIQrHqftYIBCue+VrD9wuTl+mUoHvOcEL/RU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=yDuBxG+OKsjMY+Muxj35lVolsdxqItNGieg0R+RD9ITiqFBQCgb9GrqqZHQ+LKINi
	 HWDxk6lePwoxtuMJCxdCOSJt5PGocBfIc1g3G2yBptYEojIjq/bQCrHSSEBRR0k5lL
	 PLYY1ZgfDLFsjpkhrujoCl5S8sRCYfQ8ZKbWklks=
Date: Sun, 29 Nov 2026 12:25:09 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,jm5905938@gmail.com,
	enze.li@linux.dev,david@davidgow.net,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129190821.91390-2-sj@kernel.org>
References: <20261129190821.91390-2-sj@kernel.org>
Subject: + mm-damon-kconfig-update-for-features-other-than-access-monitoring.patch added to mm-unstable branch
Message-Id: <20261129202510.438001F00897@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/damon/Kconfig: update for features other than access monitoring
has been added to the -mm mm-unstable branch.  Its filename is
     mm-damon-kconfig-update-for-features-other-than-access-monitoring.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-damon-kconfig-update-for-features-other-than-access-monitoring.patch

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
Subject: mm/damon/Kconfig: update for features other than access monitoring
Date: Sun, 29 Nov 2026 11:08:15 -0800

Patch series "mm/damon/Kconfig: update documentation for features and kunit
scopes".

At the beginning, DAMON was doing only data access monitoring.  DAMON
evolved a lot to do many more works in addition to the access
monitoring.  Kconfig documentation is not updated for the fact.  It also
does not clearly explain the kunit test scopes.

Update the documentation for all features via patch 1.  Clarify the
kunit test scope via patch 2.


This patch (of 2):

DAMON was initially introduced as a data access monitoring tool.  It has
been extended for access-aware system operations with DAMOS.  Recently
it has further extended for general data attributes monitoring and
attributes aware operations.  The Kconfig documentation is still
introducing DAMON as a data access monitoring framework.  Update the
documentation.

Link: https://lore.kernel.org/20261129190821.91390-1-sj@kernel.org
Link: https://patch.msgid.link/20261129190821.91390-2-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: David Gow <david@davidgow.net>
Cc: Enze Li <enze.li@linux.dev>

 mm/damon/Kconfig |   23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

--- a/mm/damon/Kconfig~mm-damon-kconfig-update-for-features-other-than-access-monitoring
+++ a/mm/damon/Kconfig
@@ -1,13 +1,12 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
-menu "Data Access Monitoring"
+menu "Data access/attribute monitoring and operation"
 
 config DAMON
-	bool "DAMON: Data Access Monitoring Framework"
+	bool "Build DAMON core"
 	help
-	  This builds a framework that allows kernel subsystems to monitor
-	  access frequency of each memory region. The information can be useful
-	  for performance-centric DRAM level memory management.
+	  This builds the core of DAMON, which allows efficient data
+	  access/attribute monitoring and operations.
 
 	  See https://www.kernel.org/doc/html/latest/mm/damon/index.html for
 	  more information.
@@ -36,22 +35,22 @@ config DAMON_KUNIT_TEST
 	  If unsure, say N.
 
 config DAMON_VADDR
-	bool "Data access monitoring operations for virtual address spaces"
+	bool "DAMON operation set for virtual address spaces"
 	depends on DAMON && MMU
 	select PAGE_IDLE_FLAG
 	default DAMON
 	help
-	  This builds the default data access monitoring operations for DAMON
-	  that work for virtual address spaces.
+	  This builds the default DAMON operation set that works for virtual
+	  address spaces.
 
 config DAMON_PADDR
-	bool "Data access monitoring operations for the physical address space"
+	bool "DAMON operation set for the physical address space"
 	depends on DAMON && MMU
 	select PAGE_IDLE_FLAG
 	default DAMON
 	help
-	  This builds the default data access monitoring operations for DAMON
-	  that works for the physical address space.
+	  This builds the default DAMON operation set that works for the
+	  physical address space.
 
 config DAMON_VADDR_KUNIT_TEST
 	bool "Test for DAMON operations" if !KUNIT_ALL_TESTS
@@ -83,7 +82,7 @@ config DAMON_SYSFS
 	default DAMON
 	help
 	  This builds the sysfs interface for DAMON.  The user space can use
-	  the interface for arbitrary data access monitoring.
+	  the interface for data access/attribute monitoring and operations.
 
 config DAMON_SYSFS_KUNIT_TEST
 	bool "Test for damon sysfs interface" if !KUNIT_ALL_TESTS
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

