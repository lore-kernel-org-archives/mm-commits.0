Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942478;
	b=R5V3X2R9Q7NBUdz70CiG8lgUlQCWMY/ZFQwkZIcZ4Qi/nJanZG2K8rjQAB09CxJd6Yku
	 6y7OX1oRHwDhNMh2htnvcD2xCoxZ/Ao/qoqJ3v/wlHSvySiUeUGASP6gtYt96h9wjUTOX
	 zICvvbEb7vJ8IXCOsmUsmcFcPsOSdLjQHAlhS9joQWoXbnUQs30w63KmDtlfsr4PTxxUO
	 SunFn660Q0pdxhZqG4JuFDgZNHgYS+i2tmmmNyYfUe57f2EXPrj+sfOT99GfyTutdXGNO
	 0O+hAvNliXlcn00WTqVQ2oiFeW86aQ4dvADvvtoLz2DSRTyIbm5mlc6RuhaP4sZdojA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942478;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=+kErAahu2pz3JKEjeCc7vE1UHzPRZ2bG53JhhLgqIXM=;
	b=1Qp60YMb4x/+2J+8ULZ/Kf3kJRfTLNYb4ZpWOnD6NzIR3BWSvfk/7xa2kTG/G37X6OEv
	 xtsmRDUKCpBfu9ZOdppPar/rDkEmO/1XAEDt4RjQaTmTeNeQ2SjMMvdfmpqELq90ZX37Y
	 K8HVQXrAmfCqo5fyAq1+0TRUHheaS1keUWjIlULVBvDFBPPQp4iAki81uIQk/IN3bDxPM
	 xFKt5RudWHGDJxNM9RY3p25TVwI5HDijVag5qmvm/p2Vgp5OMyBCsAxYCBWjDmIUJIV9a
	 qwjXqUSPMy0B8r//K27qovxgMfqJ9uEk46GXgNuZWIMW8QN9sBOxts7Gsd3HPGIgbUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NBgqbeNg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F589606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NBgqbeNg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED9251F0092B;
	Thu, 10 Dec 2026 22:41:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942478;
	bh=+kErAahu2pz3JKEjeCc7vE1UHzPRZ2bG53JhhLgqIXM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=NBgqbeNg6h5tIsrULChfaM4tDcZzTJRrmUuv3x6bAdur8loz7FuHYDdqXampqdiiu
	 3mUL78Mbip6wxu8h+s8671gWCZeMZ3saA29rCfy5hN6128dByV980fiYulCLV3siFu
	 vOoAAxBhoxVSz+M5xiylMGnjVKkqfKCb11qqHngM=
Date: Thu, 10 Dec 2026 14:41:17 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-3-sj@kernel.org>
References: <20261124153636.91854-3-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-core-implement-data-attribute-report-queue.patch removed from -mm tree
Message-Id: <20261210224117.ED9251F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/core: implement data attribute report queue
has been removed from the -mm tree.  Its filename was
     mm-damon-core-implement-data-attribute-report-queue.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/core: implement data attribute report queue
Date: Tue, 24 Nov 2026 07:36:08 -0800

Implement DAMON core internal data structure for queuing received
data attribute reports.  Initialize the queue for up to 1,000 reports,
inside the DAMON init routine.  Destroy damon_region_cache and reset the
pointer for the queue setup failures.

Link: https://patch.msgid.link/20261124153636.91854-3-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>

 mm/damon/core.c |   31 ++++++++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

--- a/mm/damon/core.c~mm-damon-core-implement-data-attribute-report-queue
+++ a/mm/damon/core.c
@@ -2339,6 +2339,25 @@ int damos_walk(struct damon_ctx *ctx, st
 }
 
 /*
+ * struct damon_report_queue - &struct damon_report queue.
+ *
+ * @lock:	Represent if this queue is being used by someone.
+ * @tail:	Tail of the queue.
+ * @size:	Size of the queue.
+ * @nr_reports:	Number of reports stored in the queue.
+ * @reports:	Array of &struct damon_report.
+ */
+struct damon_report_queue {
+	atomic_t lock;
+	unsigned int tail;
+	unsigned int size;
+	unsigned int nr_reports;
+	struct damon_report *reports;
+};
+
+static struct damon_report_queue damon_report_queue;
+
+/*
  * Reset the aggregated monitoring results ('nr_accesses' of each region).
  */
 static void kdamond_reset_aggregated(struct damon_ctx *c)
@@ -4330,7 +4349,7 @@ void damon_update_region_access_rate(str
  */
 bool damon_initialized(void)
 {
-	return damon_region_cache != NULL;
+	return damon_region_cache;
 }
 
 static int __init damon_init(void)
@@ -4341,6 +4360,16 @@ static int __init damon_init(void)
 		return -ENOMEM;
 	}
 
+	damon_report_queue.size = 1000;
+	damon_report_queue.reports = kmalloc_objs(*damon_report_queue.reports,
+			1000, GFP_KERNEL);
+	if (!damon_report_queue.reports) {
+		pr_err("report queue alloc fail\n");
+		kmem_cache_destroy(damon_region_cache);
+		damon_region_cache = NULL;
+		return -ENOMEM;
+	}
+
 	return 0;
 }
 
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

