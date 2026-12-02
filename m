Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239952;
	b=Im1ZS4OBeFlA5iyPj3QtVwNdb+6SFzVgEKc35bE3Rb/nBuThslaa6Azx+GUoQQofkfq/
	 ZqZoCdTiHK1ggVhZRubJ7yqMoZjD4f5gsEvoc6AQmT7VduXCwEwZ+Aek+wxPDDIQK1Yx9
	 mWM+xbQCUDjwtNDHikk/8Av37u8X002dWCogSD1xxaDcXhzm79n7mIJ3snxpmjVQYet0b
	 6LSkAXPetGCiJlvtU3XJGuRzyiL5iTX5Njmv5vr8Hp2gV94TirnA7i+uBDPKhBlOz68J/
	 JV+efKHtLCmk4afU9lESzZjMGGbdlUjqma6QMO3ksISsfnliAkRzGBttK+PVRt/s/aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239952;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ISwSaS7lJFiUyjUyOCX0GThJoxEwI7ek5+baRtivMtc=;
	b=HKEkFiJuDcrZ0IanvyCz6mHHilbuZQ4unwqpRDTsLaDXSlY7At+nvsNraO21AcudbJiq
	 HahJw3Q201Z+x8/RQUMlQeN9ziDj08sGuL0MBYqg/DNhrLuHQVvE6IFbRtISUeJIsqkWe
	 8vzlUM4lruuPL98OX0xW0uErxty0Whvufs2zRRwyfRG4ws12lseQYbrAbRklQy6MGnXW9
	 5DqtcrJVaI1clp4OxaBfvKIQ7H8Gz6P6vYtqECJ8qiaD7CGi7hSuAF0nhULAibfJHq/rk
	 gpzCgC8LtNJ1JDVrWlKBdDqrgJmp7VAVMYYIfCJzxlMaxSheOktK/bhK8WMGEjrN40Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gKum4iwg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7777C606A682
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 19:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gKum4iwg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17071F000C1;
	Wed,  2 Dec 2026 19:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796239952;
	bh=ISwSaS7lJFiUyjUyOCX0GThJoxEwI7ek5+baRtivMtc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=gKum4iwgg3XlhawqPQN9q/pQatOsguUTHFudWj4Sa8p9ZN6zOx6/Vnn5OMVsv697H
	 U3JGC538bdX2XYlc2jrioieAap0zHDms488o/xNDqpHkxInKT6OY4geK10P0qp8Tve
	 65ltYO7aIIAL25U//tomlE3/2avJDRvsmqnDyu2E=
Date: Wed, 02 Dec 2026 11:32:31 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261202151518.618069-3-sj@kernel.org>
References: <20261202151518.618069-3-sj@kernel.org>
Subject: + mm-damon-core-apply-damos-core-filter-in-__damos_valid_target.patch added to mm-unstable branch
Message-Id: <20261202193231.F17071F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/damon/core: apply damos core filter in __damos_valid_target()
has been added to the -mm mm-unstable branch.  Its filename is
     mm-damon-core-apply-damos-core-filter-in-__damos_valid_target.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-damon-core-apply-damos-core-filter-in-__damos_valid_target.patch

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
Subject: mm/damon/core: apply damos core filter in __damos_valid_target()
Date: Wed, 02 Dec 2026 07:15:16 -0800

DAMOS access pattern is the primary target region selection method.  It
uses DAMOS core filters as only secondary filters.  Hence DAMOS core
filters are applied in damos_apply_scheme() and damos_adjust_quota().

There is no real reason to keep filters as secondary class.  The
multiple places for core filters application only make it duplicated and
easy to make mistakes.  Also, users can distinguish target regions based
on probe_hits using only core filters.  In the attributes only
monitoring mode, core filters become the primary target region selection
method for this reason.

Treat DAMOS core filter as the primary method.  Handle it in a single
place, __damos_valid_target(), which is handling the DAMOS access
pattern.  Update __damos_valid_target() to receive damon_ctx, to allow
it access to core filters.

One consequence of this change is that DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP
will be aware of the core filters.  It is a sort of behavioral change.
But it is hard to imagine users who really depend on the old behavior.
The new behavior is rather more intuitive in my opinion.

Link: https://patch.msgid.link/20261202151518.618069-3-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 mm/damon/core.c |   26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

--- a/mm/damon/core.c~mm-damon-core-apply-damos-core-filter-in-__damos_valid_target
+++ a/mm/damon/core.c
@@ -2535,12 +2535,20 @@ static noinline_for_stack void kdamond_t
 	damon_set_attrs(c, &new_attrs);
 }
 
+static bool damos_core_filter_out(struct damon_ctx *ctx,
+		struct damon_target *t, struct damon_region *r,
+		struct damos *s);
+
 static bool __damos_valid_target(struct damon_region *r, struct damos *s,
-		struct damon_ctx *c)
+		struct damon_ctx *c, struct damon_target *t)
 {
 	unsigned long sz;
-	unsigned int nr_accesses = damon_nr_accesses_mvsum(r, c);
+	unsigned int nr_accesses;
+
+	if (damos_core_filter_out(c, t, r, s))
+		return false;
 
+	nr_accesses = damon_nr_accesses_mvsum(r, c);
 	sz = damon_sz_region(r);
 	return s->pattern.min_sz_region <= sz &&
 		sz <= s->pattern.max_sz_region &&
@@ -2563,9 +2571,9 @@ static bool damos_quota_is_set(struct da
 }
 
 static bool damos_valid_target(struct damon_ctx *c, struct damon_region *r,
-		struct damos *s)
+		struct damos *s, struct damon_target *t)
 {
-	bool ret = __damos_valid_target(r, s, c);
+	bool ret = __damos_valid_target(r, s, c, t);
 
 	if (!ret || !damos_quota_is_set(&s->quota) || !c->ops.get_scheme_score)
 		return ret;
@@ -2896,8 +2904,6 @@ static void damos_apply_scheme(struct da
 	}
 
 	if (c->ops.apply_scheme) {
-		if (damos_core_filter_out(c, t, r, s))
-			return;
 		sz = damon_sz_region(r);
 		if (damos_quota_is_set(quota) &&
 				quota->charged_sz + sz > quota->esz) {
@@ -2957,7 +2963,7 @@ static void damon_do_apply_schemes(struc
 				s->max_nr_snapshots <= s->stat.nr_snapshots)
 			continue;
 
-		if (damos_valid_target(c, r, s))
+		if (damos_valid_target(c, r, s, t))
 			damos_apply_scheme(c, t, r, s);
 
 		if (damon_is_last_region(r, t))
@@ -3218,7 +3224,7 @@ static phys_addr_t damos_calc_eligible_b
 		damon_for_each_region(r, t) {
 			phys_addr_t addr, end_addr;
 
-			if (!__damos_valid_target(r, s, c))
+			if (!__damos_valid_target(r, s, c, t))
 				continue;
 
 			/* Convert from core address units to physical bytes */
@@ -3565,9 +3571,7 @@ static void damos_adjust_quota(struct da
 			(DAMOS_MAX_SCORE + 1));
 	damon_for_each_target(t, c) {
 		damon_for_each_region(r, t) {
-			if (!__damos_valid_target(r, s, c))
-				continue;
-			if (damos_core_filter_out(c, t, r, s))
+			if (!__damos_valid_target(r, s, c, t))
 				continue;
 			score = c->ops.get_scheme_score(c, r, s);
 			c->regions_score_histogram[score] +=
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
mm-damon-tests-core-kunit-drop-apply_scheme-internal-filter-tests.patch
mm-damon-core-apply-damos-core-filter-in-__damos_valid_target.patch
docs-mm-damon-design-update-node_eligible_mem_bp-for-changed-behavior.patch

