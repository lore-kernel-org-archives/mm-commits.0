Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984002;
	b=K2sVQchD78LlT9/PDwgDzSaHu0o6UDLHyTtAG/AcroFvlVNyioTAWbuA9119s11z4fX0
	 y8pS51L7C31OVCkWtT6P3QXpQrSXnfRF0kycqCMOp22XC1nV6Bm0EcgoN4YPAXgdSysQY
	 TL0O2QlxADgpjlQEj50IcUoD9Mc8HM1V3/dUjjzngaX1USf9igkhinCwYEJ3WmaHYXUuM
	 Lj/rvG4wDIwOjWMy8vUqu2BIoNWmiN9b+OQICSTf+CrtAAWiwpwTvjf3c0THWzG/FSw6i
	 a5uKSkPIsb5tC/a1Qk/AV7M7ZbT7CMy7T0rsuWco0lNqzjtS0KgHqG+CTxsSA9okORA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984002;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=bdWzYdflyUoT9XCxWqGsQJTUjNvp19IAaXQ3Tkho1Yk=;
	b=Wzf461QbzX6M8TnsLzQPppgrlN6biK9SbRigStOvFa6SRcowpVxldS3fP+r6ulzPnHCP
	 YDGwph+X6iM2S2B5AIj8rj7XNr/pIP7R2gLYOwxhGmPIr3BW93WF1sUr7wO/5QlGPhM+w
	 /vN3SL4bRn7EhKsPSRgURDPYI5K3+c/2f95200LWbCVRMEMHM9XWUUP+d4hm81869kzz0
	 VQa4EYIyEkjkesOnS5N8B1tMElwOMBmL8Na1R0m+IkWeO4HppTG6nZd/Ha34BUDgPiTsZ
	 7o6zhH1WbOUwXJbmGatw2CIoDO9clTSc/L1Lrjq9P3vD78JwlVEy1nzst66T//EGbhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Zyc4082G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28728606A33B
	for <mm-commits@vger.kernel.org>; Sun, 29 Nov 2026 20:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Zyc4082G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3EFA1F00898;
	Sun, 29 Nov 2026 20:26:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795984001;
	bh=bdWzYdflyUoT9XCxWqGsQJTUjNvp19IAaXQ3Tkho1Yk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Zyc4082GqDWjd4WTzUY3xUYGEzj2mtYtSTBldDfvGYnFcMyIeOTNhPE+XwJqRNuUu
	 llVD9zvhAhxEws2EKdvu7bGsOglfGHelyHxqcKWOfKuHJm4HzqQal9DS5YIa2xbCR1
	 hmNhnl6pRc53vI2APqioj/sxULwCpiaZUQW4rOZc=
Date: Sun, 29 Nov 2026 12:26:41 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129191416.92575-6-sj@kernel.org>
References: <20261129191416.92575-6-sj@kernel.org>
Subject: + selftests-damon-damos_apply_interval-remove-unused-variables.patch added to mm-unstable branch
Message-Id: <20261129202641.B3EFA1F00898@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests/damon/damos_apply_interval: remove unused variables
has been added to the -mm mm-unstable branch.  Its filename is
     selftests-damon-damos_apply_interval-remove-unused-variables.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-damon-damos_apply_interval-remove-unused-variables.patch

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
Subject: selftests/damon/damos_apply_interval: remove unused variables
Date: Sun, 29 Nov 2026 11:14:13 -0800

wss_collected and nr_quota_exceeds in damos_apply_interval.py are
assigned to but never used.  Remove.

The issue is found using flake8.

Link: https://patch.msgid.link/20261129191416.92575-6-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/damon/damos_apply_interval.py |    2 --
 1 file changed, 2 deletions(-)

--- a/tools/testing/selftests/damon/damos_apply_interval.py~selftests-damon-damos_apply_interval-remove-unused-variables
+++ a/tools/testing/selftests/damon/damos_apply_interval.py
@@ -42,8 +42,6 @@ def main():
         print('kdamond start failed: %s' % err)
         exit(1)
 
-    wss_collected = []
-    nr_quota_exceeds = 0
     while proc.poll() == None:
         time.sleep(0.1)
         err = kdamonds.kdamonds[0].update_schemes_stats()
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

