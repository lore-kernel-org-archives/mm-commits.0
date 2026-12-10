Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942479;
	b=zs0WrFEGQ/JoyLaIsIDYJI7dZS0FtNMHJITALtPDYNwVo6WZnSRGVtzMF5QfvqaNIHJD
	 B//zHw/Js3NiHHX0Q9LETR/5ASFZ0norV4SUXUW1BkKpS63s9f9N4PHAPAu+IrfFpQDOb
	 0hXeV/ZnoEMwTeX6c4Mb2Et0NADKKcaUzVj66rTq8VuvfjjmnDQUJesSmkvMpOYE8rAeR
	 FNb0A8fNyR4fv1Eq/sY4GaJ653w/0kfzEFe3OEJcnLhol+BkHiv57JRf/v8a5TbhuJDdw
	 piJebpX95+obfJc2XejJT9GEs53o4w8kv6Lt7XFCqJgWO1/KamcFjyeNWwTlrT0FYfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942479;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=XgMoJqIJ5BWK433Tvm5bOwNVubc8dAA2oez0xwcB2N8=;
	b=j5UhAj2xmfNghbG8xtpZSGtzsLm9vEubWUjd+E+Gf5nXNTmba4JEL0iNV6CSGD74hLtg
	 AbFM9v4H/I/j528ppDKnY7WLUrtTdocz7IUv8X5WcONxUB+oT5WGv8DPP58Iw1ICbRU4k
	 5ROIGg1QxN7xSknk18JqSYqLlpawMmUB6y92mx6L9xgmhrhLHIKUp09X+0/jE1bmRrjck
	 NludvQdMBjn2BZXquTGKf4bcvKTgEAJ0p/cX5FqWYJA808+FTx/1QU0qY7Q9879UdFZWm
	 t27uXeNYmh1ACVV2KeYlpl0lPNd5iMuBgIhdASMPzzfaJ6XaHyUiMNGP1sZk75MeLTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=w79YcWvU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53EB2606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=w79YcWvU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EE201F0092B;
	Thu, 10 Dec 2026 22:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942479;
	bh=XgMoJqIJ5BWK433Tvm5bOwNVubc8dAA2oez0xwcB2N8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=w79YcWvUi8QZXqrPg7H72nztVTqt9USIZe4vc+WAV301P75YE2Sdp35V5PMQBBXW4
	 iSvt4BDvAwnbNv75R42t/F2qq0MBKo7rIeVW5oKO/z0Q/iG8M9SQ6DKXt79zXxPYKa
	 628Thp0cp6ptgRlq8bLqkLsXThuLlVEcDezIEdUc=
Date: Thu, 10 Dec 2026 14:41:18 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-4-sj@kernel.org>
References: <20261124153636.91854-4-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-core-introduce-damon_submit_report.patch removed from -mm tree
Message-Id: <20261210224119.1EE201F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/core: introduce damon_submit_report()
has been removed from the -mm tree.  Its filename was
     mm-damon-core-introduce-damon_submit_report.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/core: introduce damon_submit_report()
Date: Tue, 24 Nov 2026 07:36:09 -0800

Implement and expose a new DAMON API function for submitting a data
attribute report.  Any kernel component in any context including NMI
context can use it to report their finding of data attribute information
for a given memory.

The function copies the content of the report into the DAMON-internal
report queue.  The copy is done in a ring buffer-like manner, without
being blocked for consumption.  As a result, the queue keeps the latest
reports up to its capacity.

Use simple CAS-based try-locking.  If any parallel submission is
detected, simply forgive the submission.

Link: https://patch.msgid.link/20261124153636.91854-4-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: Lian Wang <lianux.mm@gmail.com>

 include/linux/damon.h |    2 ++
 mm/damon/core.c       |   30 ++++++++++++++++++++++++++++++
 2 files changed, 32 insertions(+)

--- a/include/linux/damon.h~mm-damon-core-introduce-damon_submit_report
+++ a/include/linux/damon.h
@@ -1193,6 +1193,8 @@ int damon_kdamond_pid(struct damon_ctx *
 int damon_call(struct damon_ctx *ctx, struct damon_call_control *control);
 int damos_walk(struct damon_ctx *ctx, struct damos_walk_control *control);
 
+int damon_submit_report(struct damon_report *report);
+
 int damon_set_region_system_rams_default(struct damon_target *t,
 				unsigned long *start, unsigned long *end,
 				unsigned long addr_unit,
--- a/mm/damon/core.c~mm-damon-core-introduce-damon_submit_report
+++ a/mm/damon/core.c
@@ -2357,6 +2357,36 @@ struct damon_report_queue {
 
 static struct damon_report_queue damon_report_queue;
 
+/**
+ * damon_submit_report() - Enqueue a given report to DAMON internal buffer.
+ * @report:	The report to enqueue.
+ *
+ * This function can be called from any context including the NMI context.
+ *
+ * Return: 0 on success, negative error code otherwise.
+ */
+int damon_submit_report(struct damon_report *report)
+{
+	struct damon_report_queue *queue;
+	int lock_old_val;
+
+	queue = &damon_report_queue;
+	report->jiffies = jiffies;
+	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
+	if (lock_old_val)
+		return -EBUSY;
+
+	if (queue->tail == queue->size)
+		queue->tail = 0;
+	queue->reports[queue->tail] = *report;
+	queue->tail++;
+	if (queue->nr_reports < queue->size)
+		queue->nr_reports++;
+	/* cmpxchg is known to be faster than xchg */
+	atomic_cmpxchg(&queue->lock, 1, 0);
+	return 0;
+}
+
 /*
  * Reset the aggregated monitoring results ('nr_accesses' of each region).
  */
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch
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
mm-damon-tests-core-kunit-drop-apply_scheme-internal-filter-tests.patch
mm-damon-core-apply-damos-core-filter-in-__damos_valid_target.patch
mm-damon-api-clarify-node_eligible_mem_bp-is-access-pattern-eligible.patch

