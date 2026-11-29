Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795922170;
	b=33MBCikIAdsZiNRKMbBl+mJCwtCYjW7HgTaHxKJyNKpq6u0/UwOHbWmlrr7u2CJltqSb
	 5VPyW5551NxhQ7dSB842Tgqc2RE2d2U1m30O6ws6hGfhD86foU/kAiTippmgrJstvL4dc
	 bBJxa8jH52BKuaZ9bbwRyKT+v+Ipy3gQUaH0UTcuau6jd9btHPUTwo0v2dzS9jZ//BGe1
	 MkuJTxMbR0pBQVeQq0JzAx5fSvY2SN4HBEQxRtc87ZPJleCh4LlWRAfDlwJFwvR+yKotp
	 cgbqNB+eAFxtvOIqBFeAGReOkX2yZhZIF3Lh16NNL58fPs4OdHPuiOrGBwyF3W3cKBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795922170;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=RHjHuj3K9kL8FNejrB3H6OnDF+qb+tjQhQFUfl4N6JE=;
	b=p/eioouqBYwshCgIAkOGQFJ6LunLXnznZaJQZnOghFQTKZLXaAoLxCNTp6PtiFlKa2Xy
	 86lJ7d6IunwUS64V4ULZYYMLnrTY5lgZFGXcFX3zhSJjUcc+jrh4Xw34NTEvXnLLyz/GM
	 PVCgzvcjoqcc06YXBnVedMm43rKi5wQLqM+hNDeEq/7D3LRQiJ2CzGY9Krxj7Fuw25/L6
	 tn/LWUB7vqPyHmKbBMs0+Ybmhzi/65r31eIlA1htlloXjb0gsSvxDzRSloFJarH0/cuF/
	 0JJeDxvcqw8EJv3K1DQsEPBrd6JEmWC1z3DDzkvk6Q6rLXTf8G22Q2DjT2ISH/Gs55Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=es4wkLrF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4F2606A31C;
	Sun, 29 Nov 2026 03:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=es4wkLrF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB8F31F00896;
	Sun, 29 Nov 2026 03:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795922170;
	bh=RHjHuj3K9kL8FNejrB3H6OnDF+qb+tjQhQFUfl4N6JE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=es4wkLrFslNL6PJZcKxhRsiWtp1PDfQEbfrTV/hefcqeigKV5KbFAPN5IIRUA8709
	 3gnZdbm6Bn+RfoqMSl9wu5k8rXNfVsIgcb/USptc8YmK7JaEK7P93+l6jhA3AGKLu6
	 t/CkC/YIwdPIklmObd/FAUEVxMG5uY9296jHTN2o=
Date: Sat, 28 Nov 2026 19:16:09 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261127203116.92895-1-sj@kernel.org>
References: <20261127203116.92895-1-sj@kernel.org>
Subject: + mm-damon-core-cleanup-damos-walk_completed-in-damos_walk_cancel.patch added to mm-hotfixes-unstable branch
Message-Id: <20261129031609.EB8F31F00896@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/damon/core: cleanup damos->walk_completed in damos_walk_cancel()
has been added to the -mm mm-hotfixes-unstable branch.  Its filename is
     mm-damon-core-cleanup-damos-walk_completed-in-damos_walk_cancel.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-damon-core-cleanup-damos-walk_completed-in-damos_walk_cancel.patch

This patch will later appear in the mm-hotfixes-unstable branch at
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
Subject: mm/damon/core: cleanup damos->walk_completed in damos_walk_cancel()
Date: Fri, 27 Nov 2026 12:31:15 -0800

DAMOS walk could be unexpectedly only partially performed.  It can happen
when there are multiple schemes and the walk is requested after the
previous walk is canceled.

The expectation of DAMOS walk for a setup that has multiple schemes is
that it will walk for one snapshot for all schemes.  To know if the walk
for the one snapshot of a given scheme is done, each damos struct has the
walk_completed field.  It is set when the walk for the given scheme is
completed.  The walk skips schemes having the field set.  It is reset for
all schemes when all the schemes get it set.

damos_walk_cancel() cancels all existing walks.  But it does not reset the
walk_completed field.  damos_walk_cancel() can be called at any kdamond
loop iteration.  For example, due to DAMON context pause or DAMOS
watermarks-caused deactivation.  It means that the function can be called
while only some of the schemes completed their walks.  And users could
request another walk after the canceled walk.  In the case, because some
of the schemes still have walk_completed fields set, the walk for them is
skipped.  As a result, DAMOS walk based user operations such as
update_schemes_tried_bytes kdamond command could show incomplete output.

Fix by unsetting the fields of all schemes in damos_walk_cancel().

The user impact is not critical.  No crash or leak happens.  Only DAMOS
based monitoring results retrieval could work unexpectedly, under the
certain setup and the race.  Given the best effort nature of DAMON, such
occasional monitoring quality degradation would be not critical.

The issue has found from the Sashiko bug database.

Link: https://patch.msgid.link/20261127203116.92895-1-sj@kernel.org
Fixes: bf0eaba0ff9c ("mm/damon/core: implement damos_walk()")
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-228a4c52-0545-4c1f-90ce-41114d8272e9
Cc: <stable@vger.kernel.org> # 6.14.x

 mm/damon/core.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/mm/damon/core.c~mm-damon-core-cleanup-damos-walk_completed-in-damos_walk_cancel
+++ a/mm/damon/core.c
@@ -2703,6 +2703,7 @@ static void damos_walk_complete(struct d
 static void damos_walk_cancel(struct damon_ctx *ctx)
 {
 	struct damos_walk_control *control;
+	struct damos *s;
 
 	mutex_lock(&ctx->walk_control_lock);
 	control = ctx->walk_control;
@@ -2710,6 +2711,9 @@ static void damos_walk_cancel(struct dam
 
 	if (!control)
 		return;
+
+	damon_for_each_scheme(s, ctx)
+		s->walk_completed = false;
 	control->canceled = true;
 	complete(&control->completion);
 	mutex_lock(&ctx->walk_control_lock);
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-let-kdamond-freezable.patch
mm-damon-core-cleanup-damos-walk_completed-in-damos_walk_cancel.patch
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

