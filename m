Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942488;
	b=1NNXQQPUJlfZ+0dMinYGqjEeAxjugueGR07UjIvjz+I/n/eVMT2Snrre7u6h4yTXSNiZ
	 QdSjceUdIRXXnR9Iofo6O6Yt9tii6p9YjTE3MLpRHdESwtzHDBluK+wL4z9ztau1dygMH
	 krrfH8zNgGddN83qW/LS4ZSrPCacpkTS4R6P7fujUULl6KImZZOAE6SmeXTdtxFA9nTzF
	 dYwfVlb2htOhAAPV6t9Y2mZ/CNFAczfdAuCoKyNoLDlkP+0qUMQunP6a9BOilJetjXwev
	 LDfr7tGiSOMGxbKSSt6m1XjDGtOlwWqIFeom5jzN4IoF+fbEy1b3KqwG1Yz9+mAf+nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942488;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=y5i0bV2Z1ujwJ+GkRo+JUNq+Kv3nHpdRUXyRAik+3Ho=;
	b=OIkFES/tX1ez3fRBf7QxJBBqEBa7c+PzXOBUex84i8RsHznXb/uM/594zSoyrW8gC0kQ
	 3mBzUe+2XxaSjSql2lcOV489OHzZ8Tr81E5zzPuuUk7BJ13AUtUZ/7FeFOJ/cpNK49uxe
	 Yuf4ncnKyNmzohcz47B4n0SF37s1GVz8kbG7TZ70Ae3bUgz3MaaYxn2guKcfetzeEP+CA
	 92bsBO6eA5vpDFmwG0UTY5d6vaHKcUiPoDtazKCmOuo/Yi1KMlz5B5c78kPkv9J5nO2p7
	 suViUKNUIwAtAWbQ2Gikr0cxhD5e6xD1XWmEfYWSi72Vl3dB+cfoGPhNftwSaNhnAFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TqFtSKgH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A98606A329
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TqFtSKgH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D04A1F0092B;
	Thu, 10 Dec 2026 22:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942488;
	bh=y5i0bV2Z1ujwJ+GkRo+JUNq+Kv3nHpdRUXyRAik+3Ho=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=TqFtSKgHdHRvv9Jl5T//yIxl339RpHC+gs3z1ASZHRqmKzTZMAjMigzNeDlh5ulyC
	 +/jfBAunxEuQDEZuuJfP3UQHDbm0Inf4TFncTyHmVCmzc9erPrPsXGz1hrcXHrvUiN
	 e2Cl+xpy2K/qxlFRU3SNCtDPbpgYU4lP0U8iy86E=
Date: Thu, 10 Dec 2026 14:41:28 -0800
To: mm-commits@vger.kernel.org,lianux.mm@gmail.com,jm5905938@gmail.com,
	sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-12-sj@kernel.org>
References: <20261124153636.91854-12-sj@kernel.org>
Subject: [merged mm-stable] docs-abi-damon-update-for-report-producer-sysfs-files.patch removed from -mm tree
Message-Id: <20261210224128.7D04A1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/ABI/damon: update for report producer sysfs files
has been removed from the -mm tree.  Its filename was
     docs-abi-damon-update-for-report-producer-sysfs-files.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: Docs/ABI/damon: update for report producer sysfs files
Date: Tue, 24 Nov 2026 07:36:17 -0800

Update DAMON ABI document for the newly added data attribute report
producer control sysfs files.

Link: https://patch.msgid.link/20261124153636.91854-12-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>

 Documentation/ABI/testing/sysfs-kernel-mm-damon |   20 ++++++++++++++
 1 file changed, 20 insertions(+)

--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon~docs-abi-damon-update-for-report-producer-sysfs-files
+++ a/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -702,3 +702,23 @@ Date:		May 2026
 Contact:	SJ Park <sj@kernel.org>
 Description:	Reading this file returns the number of data-attribute
 		monitoring probe-hit positive samples of the region.
+
+What:		/sys/kernel/mm/damon/admin/reports/producers/nr_producers
+Date:		Nov 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Writing a number 'N' to this file creates the number of
+		directories for controlling each DAMON report producers
+		named '0' to 'N-1' under the 'producers/' directory.
+
+What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/report_type
+Date:		Nov 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Writing to and reading from this file sets and gets the type of
+		the reports the producer will generate and submit.
+
+What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/producer_state
+Date:		Nov 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	A file for requesting actions including enablement and
+		disablement of the producer.  Refer to
+		Documentation/admin-guide/mm/damon/usage.rst for more details.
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

