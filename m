Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323484;
	b=hTbGQ70iU26kPAdRZVDnwW5ST2mb6eVF7IEqLRbIEQA6hwaYFh+wFvi9Frv0EhnROKPR
	 pmlJMPQjaa75wQXuzvJRHlh4xI1MCC1ouy7CRlt+LPmVpVjnG5mW0OAZ/Zgl+SoHkszkp
	 kXPKlw67WjA+8qRfKBXjWuHhFWgxDI1+oW/Y/a12DWDSHtU2+ncawWDf/zRHobnzVNfT6
	 jSUIVmMpa+wSeUzpgfH1NDUrSZLFfCoyCv4gGfJM68erm53cy3+j+yaLQEYbNmOOeY35c
	 UJIkoU9+Rtr0L3BhWBUpk4ZdOwhzlx54t7fZaz7TZbaIDGr3xb9ofFpMblP2V3D4nrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323484;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=EWH1XiI+O3ToIjg5k0+a5Ucs7G1HmCjFsFWtg668zTA=;
	b=Tei/C5DRIhEQJLW+QpPRPMKwEfnIPF7AZBfHoC4/Gmq7rJe/z8EUMWYtoeXWcNXbrb6p
	 i5AVVjb/LDIi4gQHhET9O6ZXfGj2AEM3RZCLDSGQPVDtXHhe8WAstetBhd9zPe5Thu/gD
	 f1evfHivF/aG+LEJS+JvfNH4HQdNWbicYFPdDQkDlnnZqOWquN3nJFBYi7nMa+tHjW4u3
	 Pn0Qroqf3BHzG+cUTuyyI8m/y8eL38MpiHCgcKnuGfRSm34pKYbj+WRNYw6d3Vpl6jP6b
	 NwEnWlxn2F+geSPOI51B++t2esBWDTBCxlpES83rivVfzxg/hhkledVhbu2Imila10g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ON1tOeLU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AA7606A322
	for <mm-commits@vger.kernel.org>; Thu,  3 Dec 2026 18:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ON1tOeLU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F5EF1F00896;
	Thu,  3 Dec 2026 18:44:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796323484;
	bh=EWH1XiI+O3ToIjg5k0+a5Ucs7G1HmCjFsFWtg668zTA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ON1tOeLUBnSHznD8eoaWQ2VW6m5C9rEI/s7jQuhhdiGqpX3T9irMVS6IJzlZvSbzy
	 mgCKyNspB573gO6TsmKou8q570QTH9ebAv9KFBVSEFrSmRKul7KHnkY+Nb9nq0HaYI
	 G24oqELoGmGXXXTLiVQgMmRgtPKXW0Zcwuvqouwc=
Date: Thu, 03 Dec 2026 10:44:43 -0800
To: mm-commits@vger.kernel.org,jm5905938@gmail.com,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203151352.731319-2-sj@kernel.org>
References: <20261203151352.731319-2-sj@kernel.org>
Subject: + mm-damon-core-expose-damon_has_probe_weights.patch added to mm-new branch
Message-Id: <20261203184444.4F5EF1F00896@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/damon/core: expose damon_has_probe_weights()
has been added to the -mm mm-new branch.  Its filename is
     mm-damon-core-expose-damon_has_probe_weights.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-damon-core-expose-damon_has_probe_weights.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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
Subject: mm/damon/core: expose damon_has_probe_weights()
Date: Thu, 03 Dec 2026 07:13:50 -0800

Patch series "mm/damon: aware attr-only mode in DAMOS quota region
selection".

DAMOS quota's region prioritization/selection is not aware of the data
attributes only monitoring mode.  It uses wrong information for the
decision and therefore becomes useless in this mode.  Make it be aware of
and properly work in the mode.

Introduce a core API function for determining if it is in the mode, via
patch 1.  Update the prioritization score calculation to use the
attributes monitoring results in the mode, via patch 2.


This patch (of 2):

When a DAMON context is configured with data attribute probe weights, it
runs in attributes only monitoring mode.  In the mode, the traditional
page idleness based access monitoring is turned off.

Users could manually do effectively the same thing in more flexible
ways.  They can use a set_pgidle probe prep and a pgidle_unset probe
filter, with flexible setup of additional probes.  In this case, hence,
the API callers should use the probe_hits instead of the traditional
access frequency counter (nr_acceses).  Some callers such as DAMOS quota
region prioritization score logic would need to be aware of the mode.
There is, however, no core API for determining the mode status.  Expose
damon_has_probe_weights(), which is effectively working for the purpose,
to DAMON core API callers.

Link: https://lore.kernel.org/20261203151352.731319-1-sj@kernel.org
Link: https://patch.msgid.link/20261203151352.731319-2-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>

 include/linux/damon.h |    1 +
 mm/damon/core.c       |    2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

--- a/include/linux/damon.h~mm-damon-core-expose-damon_has_probe_weights
+++ a/include/linux/damon.h
@@ -1195,6 +1195,7 @@ bool damon_initialized(void);
 int damon_start(struct damon_ctx **ctxs, int nr_ctxs, bool exclusive);
 void damon_stop(struct damon_ctx **ctxs, int nr_ctxs);
 bool damon_is_running(struct damon_ctx *ctx);
+bool damon_has_probe_weights(struct damon_ctx *ctx);
 int damon_kdamond_pid(struct damon_ctx *ctx);
 
 int damon_call(struct damon_ctx *ctx, struct damon_call_control *control);
--- a/mm/damon/core.c~mm-damon-core-expose-damon_has_probe_weights
+++ a/mm/damon/core.c
@@ -271,7 +271,7 @@ static struct damon_probe *damon_nth_pro
 	return NULL;
 }
 
-static bool damon_has_probe_weights(struct damon_ctx *c)
+bool damon_has_probe_weights(struct damon_ctx *c)
 {
 	struct damon_probe *p;
 
_

Patches currently in -mm which might be from sj@kernel.org are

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
mm-damon-core-expose-damon_has_probe_weights.patch
mm-damon-ops-common-use-probe-hits-weighted-sum-in-damon_hot_score.patch

