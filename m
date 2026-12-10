Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942500;
	b=P32NXGp2cmPp12N8uvO3KH4XZX9I7PeNJFvC42N0tYNXQBdMjX7vk2iOpbhAU+zUbS4K
	 HRZjWFrWea5W+qVO+Ab4Ty4EwG2hd02ZWbESihRp6OPR55zPbxVEeC/5zIsCKOEtnDG07
	 G5AC6XH9Spla6mrV9PZpIjqjvg1j631wBQr7iTYYR66WMgEsINyud412hlWe34t85rLH9
	 j8mshyonsUiuUTFdZMrniDsm8gFShE5W5oBVQgW4qW7bpOAFQn8tUIqc1CrhC8Y0cpd00
	 tEjSMtZQQoHZY2e3OGrp9j2RjlO1cnhyiCdBFMyPgVYUFDXPTUFg+TAcocgiZU+1Q2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942500;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=bRxPvO+7olAxl4zob3/5yNKWlisZ0tEBTyJUrINyGY0=;
	b=0W9j6b/aN8apabclTgnfwYN/ib5FPolpStxGLPh7NT1f/mFTOaDCaUfOEjPrhT1BmwGX
	 HUHtNxYZ4Ot3mH9wzioQrsP3W/MdB97tsSgdo2mZdHv1yJYPZr1ge/r9w5Rvoeg8LuimQ
	 gaj02AakJ9comN2uIzzgWfYk+0rtU+Q1fuWanYfpliuB49yj1FtwV+cfZp1DoodhKTSKt
	 oglqml7vs4NPNG0kDsUFbsRi+kQDFqNsMEDJE5OPHtEk/BgdjHkOJ/GF8Ok8FiYr5ZY7+
	 h1HHuVGwCuCDgI6KgVQdH0jkU6KTRc7naqa2fL+xs24PwgDGZ71yc9wonOP+xpSBz1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ukyr8oHT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8424E606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ukyr8oHT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D6441F0092B;
	Thu, 10 Dec 2026 22:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942500;
	bh=bRxPvO+7olAxl4zob3/5yNKWlisZ0tEBTyJUrINyGY0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ukyr8oHTr7niMwICX/LcNVN6k+99H2VyW4xnjQ2ZF3PxM9ehExspZOBjxCLXe+kZH
	 8vYcHmAT1LUJ36qQft58WyNCxdnmZD1s1hAvfWgysDlcj/F5lKLSacCldR9EKzlWPp
	 NXy9nb3vKoZMPzy3DsmO+bCBogAdT8r9uqaRdkgA=
Date: Thu, 10 Dec 2026 14:41:39 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-22-sj@kernel.org>
References: <20261124153636.91854-22-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-sysfs-add-user_report-support-for-report-type-input.patch removed from -mm tree
Message-Id: <20261210224140.4D6441F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/sysfs: add user_report support for report type input
has been removed from the -mm tree.  Its filename was
     mm-damon-sysfs-add-user_report-support-for-report-type-input.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/sysfs: add user_report support for report type input
Date: Tue, 24 Nov 2026 07:36:27 -0800

Extend the mapping list for data attribute report types and user
keywords, for the USER_REPORT report type.  Use "user_report" as the
matching user keyword.

Link: https://patch.msgid.link/20261124153636.91854-22-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>

 mm/damon/sysfs.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/mm/damon/sysfs.c~mm-damon-sysfs-add-user_report-support-for-report-type-input
+++ a/mm/damon/sysfs.c
@@ -1187,6 +1187,10 @@ struct damon_sysfs_report_type_name {
 
 static const struct damon_sysfs_report_type_name
 damon_sysfs_report_type_names[] = {
+	{
+		.type = DAMON_REPORT_TYPE_USER_REPORT,
+		.name = "user_report",
+	},
 };
 
 static ssize_t filter_report_type_show(struct kobject *kobj,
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

