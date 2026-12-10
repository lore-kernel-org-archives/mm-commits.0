Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942491;
	b=gTEyh7vXPwSIrtRO1EX3KmGkHfvKf1uYuvLZgUvP77oqydlR/oSWH4NtEbnpIfjTvDMQ
	 E5S56Io+YyRMEtTy6aTwdk3QhN4Rl+G9mp4BXy7UTtrerq7PPCan9bTtifKQ8j0QxIyM3
	 Jvq+p2gEgWEYDz+k8y3h3/O3xfhi6OXC6frEPY/vgOhR9lzbcAirH5SS1pK1iwFXLAVNx
	 njSWYCaHYFS+UAhjpcNanKMZS5uLP/FHBuj7kFKX3HZ+kMKchkaAyHdtJfbL/J29BirzS
	 NiLY3GbeEEDpO0q5IcgqxeDuB/4T8DOEfbd8PvYt8Q5CWVUAJikEPsJnqXApg0yEhsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942491;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=1tHYAIqxizVq2A9lLrd4v10WzBG3Yan3LDC9VdGjrD4=;
	b=Nkd+bYqk/nAH5qdghkDesaVv449U6phjCBwOa1OsoyZb0iZJuUPDEmO9Xjk1qH8Vatwt
	 SAbGJuTh7EdpfLkUy17ecYANRW55ueCW/r0QMi/4uk6MTYDiQf/3RS1mjMmXHDcp0LBc4
	 W/TXkwHN739tlaMrMEmHrVB2sbTl3U8ithPIiAPzAhOhm6csNpzQthSC6tzaDA/BRqffX
	 MD+3NEEhrpO2QA/J1yQPv6POWblaS/f7ld7v58hh/VvtZKB1EyhqitX9w/cbrwMnX3aDD
	 f2lhG/eRBOhZSuxtUibBoU97AzPtTKmJ53b+wDtmGbs2DrJgNHkpG0ywoWOydGWQo3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=b8FqJtsH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10559606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=b8FqJtsH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEA2A1F0092B;
	Thu, 10 Dec 2026 22:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942490;
	bh=1tHYAIqxizVq2A9lLrd4v10WzBG3Yan3LDC9VdGjrD4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=b8FqJtsHOu4D0SI0Anh33innZJioufswo55VjRmB8Bj2b5qthtPOcXhnelf+dNjgC
	 /JI/qWYW10KD8jBFEXUgI3MFQ91v6f4CzkRN0JvIsCiQHI6nEKBTw4uhTdx02dIgOS
	 t6nfTb+05GBUOOgELMo1uruqTLESgVwuCYvRTnWY=
Date: Thu, 10 Dec 2026 14:41:30 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-14-sj@kernel.org>
References: <20261124153636.91854-14-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-core-introduce-damon_report_exist.patch removed from -mm tree
Message-Id: <20261210224130.CEA2A1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/core: introduce damon_report_exist()
has been removed from the -mm tree.  Its filename was
     mm-damon-core-introduce-damon_report_exist.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/core: introduce damon_report_exist()
Date: Tue, 24 Nov 2026 07:36:19 -0800

Implement and expose a new DAMON API function for searching data
attribute reports from the report queue.  The purpose is to let
operation sets use it for supporting the REPORT_MADE type probe filters.

The caller can specify the type, associated memory address range, and
the creation time range of reports to search.

The function uses CAS-based try-locking for the mutual-exclusive
synchronization.  If any parallel access to the queue is detected, it
forgives searching.

Link: https://patch.msgid.link/20261124153636.91854-14-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: Lian Wang <lianux.mm@gmail.com>

 include/linux/damon.h |    3 ++
 mm/damon/core.c       |   46 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 49 insertions(+)

--- a/include/linux/damon.h~mm-damon-core-introduce-damon_report_exist
+++ a/include/linux/damon.h
@@ -1199,6 +1199,9 @@ int damon_call(struct damon_ctx *ctx, st
 int damos_walk(struct damon_ctx *ctx, struct damos_walk_control *control);
 
 int damon_submit_report(struct damon_report *report);
+bool damon_report_exist(enum damon_report_type report_type,
+		struct damon_addr_range *addr_range,
+		unsigned long jiffies_old);
 
 int damon_set_region_system_rams_default(struct damon_target *t,
 				unsigned long *start, unsigned long *end,
--- a/mm/damon/core.c~mm-damon-core-introduce-damon_report_exist
+++ a/mm/damon/core.c
@@ -2393,6 +2393,52 @@ int damon_submit_report(struct damon_rep
 	return 0;
 }
 
+/**
+ * damon_report_exist() - Find if a report of a given condition exists.
+ *
+ * @report_type:	Type of the report.
+ * @addr_range:		Address range of the report.
+ * @jiffies_old:	Oldest jiffies to find the report for.
+ *
+ * Returns true if the report is found, false otherwise.
+ */
+bool damon_report_exist(enum damon_report_type report_type,
+		struct damon_addr_range *addr_range, unsigned long jiffies_old)
+{
+	struct damon_report_queue *queue;
+	int lock_old_val;
+	unsigned int idx, nr_read;
+	struct damon_report *report;
+	bool found = false;
+
+	queue = &damon_report_queue;
+	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
+
+	if (lock_old_val)
+		return false;
+	idx = queue->tail;
+	for (nr_read = 0; nr_read < queue->nr_reports; nr_read++) {
+		if (idx)
+			idx--;
+		else
+			idx = queue->size - 1;
+		report = &queue->reports[idx];
+
+		if (time_before(report->jiffies, jiffies_old))
+			break;
+		if (report->type != report_type)
+			continue;
+		if (addr_range->end <= report->addr_range.start ||
+				report->addr_range.end <= addr_range->start)
+			continue;
+		found = true;
+		break;
+	}
+
+	atomic_cmpxchg(&queue->lock, 1, 0);
+	return found;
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

