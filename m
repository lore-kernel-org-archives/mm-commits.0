Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795984000;
	b=j2a+oj7CoHLrUnqmcP6M49i7ZGSszLdPixHuobxU2OW+CeOu4E3j20gG/kqWQyE5Yxwg
	 9GKk+u1npeQ4xh+YA5vpJofsolQYjY2s861ohwAsWuSmun2uD32imRWzuhazLFn18/VD/
	 yBUIx2ez7h2GvkE+ww15gLrQEKaDThul8SBlRpv3tZet5KgDJs+rDlDRMKb5ZUULx+6Fe
	 /lgB0x/rLexb4ssEwCXdzOuHnZDfOPDSRq/+DovPbKI10Tdk5smV75n8jympv9847kZsf
	 yDISIOLg2fImQ9k6r8CrSnltfSm2vuRTa5dwfRqqzfRlzDYyFuW6dWa83MTTGfDcOpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984000;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=c/0kuxpUlBzPvUHs9OCk4NqUPeisJKIdMDhK7qp51uo=;
	b=oxIzT/N26BBXH+KQfuu2vZHWHAyneMpL1hGOoF5bqDKmcEil//d6TVAXBPn9QvAO03hP
	 DFM5Vt0bDb09fQw2JbLD+bF/yIGPFjrx0MXXbKyNG9dUf4Wp+PqH3HipLstNaaoO03n2k
	 Fs27kd48OLaK/8cJqSAmLOo9zetUeksmCSO/xRLZuNMunbita/xOo/pbLN4xTPCuvJhrW
	 AdeLBpwWGqo6E5L5gQASC3ZYL1Zqyb5nRA1sj4+7ur6kreVacFrvfpzfzUUQ1MzkmOe+4
	 a1Wyd4EDqDrhyRAEwY4A834UOrefFSPn6POuwKggemxogQHRlKQYgvYjJZNnufRyfxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SlzI0MoI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE0D606A329
	for <mm-commits@vger.kernel.org>; Sun, 29 Nov 2026 20:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SlzI0MoI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92C2E1F008A0;
	Sun, 29 Nov 2026 20:26:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795983999;
	bh=c/0kuxpUlBzPvUHs9OCk4NqUPeisJKIdMDhK7qp51uo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=SlzI0MoIZjqYZyfzPvleOagxUk81R+rNpMGCGGQanspoAVo6UcZ2G5nqpk8PK16Hp
	 3MfO4K2Ym49S/VUayRnRJgAIn3JA1Kql3XxFUnveP10OubELUnCw9aiIaP39IOfBz4
	 o2tO2BHFdiRcv2atmft5dBAwgM1Xjk6SFWorgctY=
Date: Sun, 29 Nov 2026 12:26:39 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129191416.92575-5-sj@kernel.org>
References: <20261129191416.92575-5-sj@kernel.org>
Subject: + mm-damon-sysfs-schemes-drop-redundant-and-racy-zero-target_value-check.patch added to mm-unstable branch
Message-Id: <20261129202639.92C2E1F008A0@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/damon/sysfs-schemes: drop redundant and racy zero target_value check
has been added to the -mm mm-unstable branch.  Its filename is
     mm-damon-sysfs-schemes-drop-redundant-and-racy-zero-target_value-check.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-damon-sysfs-schemes-drop-redundant-and-racy-zero-target_value-check.patch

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
Subject: mm/damon/sysfs-schemes: drop redundant and racy zero target_value check
Date: Sun, 29 Nov 2026 11:14:12 -0800

DAMON sysfs interface disallowed zero target_value because it could
result in divide-by-zero in damos_quota_store().  Because similar checks
were duplicated to other DAMON API callers, a patch series that starts
with commit 610c4438fb66 ("mm/damon/core: error
damos_commit_quota_goal() for zero target_value") added a same check in
the core layer central parameters, and dropped redundant checks in
DAMON_LRU_SORT and DAMON_SAMPLIE_MTIER.  It forgot to drop that in the
DAMON sysfs interface.

Now the zero target_value check in DAMON sysfs interface is only
redundant.  Further, it has a time-of-check to time-of-use (toctou) race
with target_value_store().  It can confuse readers to believe [1] the
division-by-zero can still happen.  Drop the redundant and racy check.

Link: https://patch.msgid.link/20261129191416.92575-5-sj@kernel.org
Link: https://lore.kernel.org/20261021005234.94107-1-sj@kernel.org [1]
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 mm/damon/sysfs-schemes.c |    3 ---
 1 file changed, 3 deletions(-)

--- a/mm/damon/sysfs-schemes.c~mm-damon-sysfs-schemes-drop-redundant-and-racy-zero-target_value-check
+++ a/mm/damon/sysfs-schemes.c
@@ -2917,9 +2917,6 @@ static int damos_sysfs_add_quota_score(
 		struct damos_sysfs_quota_goal *sysfs_goal =
 			sysfs_goals->goals_arr[i];
 
-		if (!sysfs_goal->target_value)
-			continue;
-
 		goal = damos_new_quota_goal(sysfs_goal->metric,
 				sysfs_goal->complement,
 				sysfs_goal->target_value);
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

