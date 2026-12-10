Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942497;
	b=WY43Ua06nS14+/T/m3lL+4d0YquXYx3hWY0+dUKU/dipYLzp/mBDgTLHQ0ZtFuLElNci
	 IWwvRkbVADstSrTSI6+gpJqzkIqicsJiAW+fRYNfn0/EPzjJoCllhQCYKF0G0FAwC863/
	 jrWKH1IDNYK2T3WK7wCfWHNB34YUPHhJGM0r+yh79ELEGpvQaNPA4tuklz7GaWEzUG1qm
	 PHKr24Dak4/HgKcW5JOVgYFtwQZmr8ftUA9Ew/oBb5V/0xqyttA3pcSy3WZEg2o1kjNGv
	 FCexvzPaD+ZZSR5iN6obHOZHoY1Zh19UXy7Bjc7P5oUv+yCL+tDNBu9FU75Y8sf9xEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942497;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=7Dy9tih6ObTkK9oxaEINEwxfJwKFTK1MC3xJMAH1TPM=;
	b=BNOUD/jKpmpsBc7rpNAsJ8Ct23SE7wXJJ5AOvVm7bQlO/f+yN+6sgtU0jMPWoYGpksfv
	 YHquIFX//vkrG/bu/iU8XeGv+7z/FsSNNm+qRCUTcrbjBZ2qeHsLGsdRXO2RrvpMuf7YX
	 8hdOymgsdyfkXaXbOOZoHx5yfkgNKnQACsZW2Og4QM/TOqYEUz4FMLjCmGQ3bCyGUk2f8
	 n9HTKvwo2Xd+e0AJimfqyGQePjQQURjeay6CXsDr9Hsik0mGH3dxkF8nTuGrmoFYv7lCN
	 IRNyDsFXrfEhrZc3hG2p3Bk+QIkT6vTMoeiL1TSO6q8DkFKW1MCBQy9gGYAgn1g2Anw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=x2SDZ5RB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE61A606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=x2SDZ5RB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B72FB1F0092B;
	Thu, 10 Dec 2026 22:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942496;
	bh=7Dy9tih6ObTkK9oxaEINEwxfJwKFTK1MC3xJMAH1TPM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=x2SDZ5RBpiTaATlMOoA6jTLfxE8/jt/FJroL2HFUBd/PFCbfEA20NrI71c9QlmhKw
	 0bmrCkrkzDI9QLsCgB7hFIbWF5W1fQNQALJ29V3ZaN0pQKEoJojK2VJfnybgz4Wk7f
	 dk6Y6plAh+Y8Eq04P3bQW4yl/QtJCJ+mkBAYU+OI=
Date: Thu, 10 Dec 2026 14:41:36 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,
	rdunlap@infradead.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,corbet@lwn.net,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-19-sj@kernel.org>
References: <20261124153636.91854-19-sj@kernel.org>
Subject: [merged mm-stable] docs-admin-guide-mm-damon-usage-update-for-report_made-probe-filter.patch removed from -mm tree
Message-Id: <20261210224136.B72FB1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/admin-guide/mm/damon/usage: update for REPORT_MADE probe filter
has been removed from the -mm tree.  Its filename was
     docs-admin-guide-mm-damon-usage-update-for-report_made-probe-filter.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: Docs/admin-guide/mm/damon/usage: update for REPORT_MADE probe filter
Date: Tue, 24 Nov 2026 07:36:24 -0800

Update DAMON usage document for the newly added REPORT_MADE type probe
filter support.

Link: https://patch.msgid.link/20261124153636.91854-19-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>

 Documentation/admin-guide/mm/damon/usage.rst |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/Documentation/admin-guide/mm/damon/usage.rst~docs-admin-guide-mm-damon-usage-update-for-report_made-probe-filter
+++ a/Documentation/admin-guide/mm/damon/usage.rst
@@ -78,7 +78,7 @@ comma (",").
     │ │ │ │ │ │ │ │ │ 0/prep_action
     │ │ │ │ │ │ │ │ │ ...
     │ │ │ │ │ │ │ │ filters/nr_filters
-    │ │ │ │ │ │ │ │ │ 0/type,matching,allow,path,min,max
+    │ │ │ │ │ │ │ │ │ 0/type,matching,allow,path,min,max,filter_report_type
     │ │ │ │ │ │ │ │ │ ...
     │ │ │ │ │ │ │ ...
     │ │ │ │ │ :ref:`targets <sysfs_targets>`/nr_targets
@@ -320,6 +320,10 @@ filter <sysfs_filters>`.  When the filte
 ``min`` and ``max`` files act as files of the same names for :ref:`DAMOS
 filter <sysfs_filters>`.
 
+When the filter ``type`` is ``report_made``, the :ref:`report
+<damon_design_attr_reporting>` type for the filtering should also be specified
+by writing the type name to ``filter_report_type`` file.
+
 .. _sysfs_targets:
 
 contexts/<N>/targets/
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

