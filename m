Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983859;
	b=Hxmj3k2tS4zP37Csq5c8OcaIrC7tW0b0dstYVKbM3fjOYPMoPRDgvTwrZDcxuH5+dujF
	 9TfYaAqpAsZ5gJXjyK2v3+oACD1j4uaQkRrR6HbmUyIQkkPK1++SghpR04Svu7ZOgH8YL
	 ysRXEWXAtuZOvfYXtAcU4OgiFsbhXGE38JdjB3W1XiiZT9VMQ+RTc098t91arUqgRTKLf
	 lEr5oTQ+DRf/DAleyH5VIHTZMRCBrsEqGeQDSP5bqnTJlnhwQ532dUhnAZAvxfu3bl9Fr
	 0zy3jB5k+eel+rM3n16QEV/Sp+RR/anAZwStgyiKd+n1AiycMbpbE9QxgXM+zMn+yfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983859;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=I6uA4jdhksLH9w5Qi+/3v3FLnZWtkBu9D83Qjv3pUmo=;
	b=MTwoEaTCXphpNpagCOv+DPB3hiivV0UU50rOithoMdtAzwmBjPTy0erocl72KOrzNwJy
	 6sJcY1ydYX4M1qyJkErCUEBaW0+kNDiI2vcJEIx/oWNVcLkSIczFwBPnT4LoajeMlsPkn
	 IhMELsn+VdG7xGwpTjur/x8bmNnLeBdeNl/aj+2rVwnylO15NdX2a3vvs4j43NOlXtpEi
	 kqESXREW4swn8341n8XA/0wNVHvLL5oKwQ4bqwq9ocuTEUpxbNJG4tSOvT/MFnxLpOAwB
	 nrpFsA5BjBxyZ0exWPfFjjGwytdhSMjvA6fyrQplRB3pHzK3kNOaV1n+gIDcHDl5XCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=b+Vb+9EK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E280606A31C
	for <mm-commits@vger.kernel.org>; Sun, 29 Nov 2026 20:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=b+Vb+9EK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D63151F000C1;
	Sun, 29 Nov 2026 20:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795983859;
	bh=I6uA4jdhksLH9w5Qi+/3v3FLnZWtkBu9D83Qjv3pUmo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=b+Vb+9EKcSMkyapuFh3oHz3uqgXvJbeABuoIxW1KOuwIFTC/hWgb02imyv6LSsLEu
	 o5c15ZsTEKb0aLXaXaWP+vaHIC5BAtxFh/PT9hzEXoLuKGluppZTocEdFn2SQU6Gxw
	 YeAgkozpXD7M+q6vpHgUtwKPyU14s3xEtLkxCpPw=
Date: Sun, 29 Nov 2026 12:24:18 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,enze.li@linux.dev,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129190152.89889-4-sj@kernel.org>
References: <20261129190152.89889-4-sj@kernel.org>
Subject: + mm-damon-sysfs-use-damon_sysfs_cmd_names-in-state_show.patch added to mm-unstable branch
Message-Id: <20261129202418.D63151F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/damon/sysfs: use damon_sysfs_cmd_names in state_show()
has been added to the -mm mm-unstable branch.  Its filename is
     mm-damon-sysfs-use-damon_sysfs_cmd_names-in-state_show.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-damon-sysfs-use-damon_sysfs_cmd_names-in-state_show.patch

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
Subject: mm/damon/sysfs: use damon_sysfs_cmd_names in state_show()
Date: Sun, 29 Nov 2026 11:01:50 -0800

Update kdamond state file read handling function to use
damon_sysfs_cmd_names instead of damon_sysfs_cmd_strs.

Link: https://patch.msgid.link/20261129190152.89889-4-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: Enze Li <enze.li@linux.dev>

 mm/damon/sysfs.c |   14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

--- a/mm/damon/sysfs.c~mm-damon-sysfs-use-damon_sysfs_cmd_names-in-state_show
+++ a/mm/damon/sysfs.c
@@ -2309,6 +2309,8 @@ static ssize_t state_show(struct kobject
 			struct damon_sysfs_kdamond, kobj);
 	struct damon_ctx *ctx;
 	bool running = false;
+	enum damon_sysfs_cmd cmd;
+	int i;
 
 	if (!mutex_trylock(&damon_sysfs_lock))
 		return -EBUSY;
@@ -2319,9 +2321,15 @@ static ssize_t state_show(struct kobject
 
 	mutex_unlock(&damon_sysfs_lock);
 
-	return sysfs_emit(buf, "%s\n", running ?
-			damon_sysfs_cmd_strs[DAMON_SYSFS_CMD_ON] :
-			damon_sysfs_cmd_strs[DAMON_SYSFS_CMD_OFF]);
+	cmd = running ? DAMON_SYSFS_CMD_ON : DAMON_SYSFS_CMD_OFF;
+	for (i = 0; i < ARRAY_SIZE(damon_sysfs_cmd_names); i++) {
+		const struct damon_sysfs_cmd_name *cmd_name;
+
+		cmd_name = &damon_sysfs_cmd_names[i];
+		if (cmd_name->cmd == cmd)
+			return sysfs_emit(buf, "%s\n", cmd_name->name);
+	}
+	return -EINVAL;
 }
 
 static int damon_sysfs_set_attrs(struct damon_ctx *ctx,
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

