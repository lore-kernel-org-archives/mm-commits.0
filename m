Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795092;
	b=YaqAFElyfmFVGYzF4rCkQq7egnFnHZyv/XSmrkpFnquVCV+uXu1ejjGmjB/09Flt0CJk
	 vn8vRMVQl70QEq2ZickUU8sO9Ds+6jQnLfa4kSBcwi3lM3S3w/Uf8GXCABEgo7QF5RDao
	 lmrtcd8qBzcSWOb89K0yE12j/ISi1aKvXTiN3sQym4/iuExdvlFUI7lK4UErKKBd7XSan
	 +rPwjpU7P16yujza8ZGcMRVqTrGgIURz/FJmis+BenlxJPvgo9hNcK42y2CwOIIfv9vqE
	 JpviTQn9rObPS6DX5ggjbZdguZ9Pd0bFaYyIt/PyINMOA06JJ6QPyL2HbsZQe0LBVSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795092;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=/fNWBEirlHHvIEwhfOi5NUHgJZpddJFHwm5ZsP2o32w=;
	b=Lju9wINCtJRvnB7fZkGW+P2Zeh3G30qqWga0ahhsQCtLpZAj4Ixi5CgoCtWSF7TUCOae
	 0Pw5XDauVOG33SuFKTt134KmDr2TCXsyLoJ9EBEUOkk3pJpoOiWuLauZ/Oo0Z639SwOLG
	 Nk8ssGuXD2Y8w7bOH0wAbkAuOFTRQborQe/hnUk/fxkB7rJDSiLM7VcDOhvYcsjeG8cT2
	 33eqcLXt13cyxy4pnz/nfkRN8R8VfYNyuqyz5vMHgxYw0UxhzSxt6Cq7nYTArECtCySQ4
	 p5s5zvtVngg0oEYnh7Po6zjdDESS2YyBQ48Kb7oOxq+mbaSFAuwm+hrehZYxSMMrUOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=r8y3ATWd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C26606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=r8y3ATWd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E8291F00A06;
	Wed,  9 Dec 2026 05:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795092;
	bh=/fNWBEirlHHvIEwhfOi5NUHgJZpddJFHwm5ZsP2o32w=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=r8y3ATWdifsHr3TBaAaiA82SZdLDFRwVjCQ3T72Xnw3Bh9tjlLwKyYFkCLRDV7QoP
	 l9vVHo3xbc/+sg+gJMa25mM3vZOU2MyzHMnVpXpKOmQ1V0aTlb50esGQcIYPwq0W86
	 0nVg97J09DoWo7l6zR48YiUpdXrb/BydqIvkii2Y=
Date: Tue, 08 Dec 2026 21:44:51 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,
	rdunlap@infradead.org,jm5905938@gmail.com,corbet@lwn.net,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261106020559.98352-5-sj@kernel.org>
References: <20261106020559.98352-5-sj@kernel.org>
Subject: [merged mm-stable] docs-admin-guide-mm-damon-usage-update-for-age_ms-damos-core-filter.patch removed from -mm tree
Message-Id: <20261209054452.4E8291F00A06@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/admin-guide/mm/damon/usage: update for age_ms damos core filter
has been removed from the -mm tree.  Its filename was
     docs-admin-guide-mm-damon-usage-update-for-age_ms-damos-core-filter.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: Docs/admin-guide/mm/damon/usage: update for age_ms damos core filter
Date: Thu, 05 Nov 2026 18:05:58 -0800

Update DAMON usage document for the newly added age_ms DAMOS core filter
type.  Add an explanation of how the age range for the filter can be
specified by the user.

Link: https://patch.msgid.link/20261106020559.98352-5-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>

 Documentation/admin-guide/mm/damon/usage.rst |    3 +++
 1 file changed, 3 insertions(+)

--- a/Documentation/admin-guide/mm/damon/usage.rst~docs-admin-guide-mm-damon-usage-update-for-age_ms-damos-core-filter
+++ a/Documentation/admin-guide/mm/damon/usage.rst
@@ -559,6 +559,9 @@ For ``probe_hits_wsum`` type, you can sp
 hits weighted sum value for the filter to ``min`` and ``max`` files,
 respectively.
 
+For ``age_ms`` type, you can specify the minimum and maximum age in
+milliseconds for the filter to ``min`` and ``max`` files, respectively.
+
 For ``memcg`` type, you can specify the memory cgroup of the interest by
 writing the path of the memory cgroup from the cgroups mount point to
 ``memcg_path`` file.  For ``addr`` type, you can specify the start and end
_

Patches currently in -mm which might be from sj@kernel.org are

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
mm-damon-tests-core-kunit-drop-apply_scheme-internal-filter-tests.patch
mm-damon-core-apply-damos-core-filter-in-__damos_valid_target.patch
mm-damon-api-clarify-node_eligible_mem_bp-is-access-pattern-eligible.patch

