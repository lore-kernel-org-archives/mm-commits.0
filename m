Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942504;
	b=NHR0PTuwXuwf02CFdL5J+/XaXJtCfabPMlaan3BcdsoI0oxJRNX/KLVi1ARg6uHA+XRl
	 XTPGO2Hv8FV7GxIarwJ5gi3uU06LnjR8Dpl178fWgcsXBBIodJrsnKnwrV1pZwbS5646u
	 SmMLI9M3svlTua7gNLW6knRotnOzHDmYy9o7yWMIH+NKhRnJ8noLJ5G5WuBHiU1YdxnOR
	 q8LgEvaOBsaNprIuIhQZXXps11F3X3P9gJHM9ntg6Y6RrZRL1JC7FWUFqviJcMCtNUj1u
	 jp8mKK45ToCVMWXWQJRVab+cfVUg75QvcMvijwnLlnDCr5IaWPgsFGkrOY7lL0ADQAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942504;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=n2ihcWcBN9B7+RYoeZb918ma4QFbBT0bQ/7Ep58VFfw=;
	b=x1yxmabP99W2fbPJL5nfBP0B8ZKvy2IKqETpJAyY873SkraepLa5kzNQcuE6kB1lwArB
	 t4lgog6jzacWoH+GtwNQaVXGUu8aj1RpFKN5xHit2TSw3F1hed0KZ9+cUEJN87pKDokJ/
	 VKl2wSQDaCv1DOBqEifKwjbNWi+y0TF0QBmG3ioMwOy6iP+II0GU2ZeYssSex5FbvekNS
	 ZLNyK8nzmpofckOQzGvdRNbqvM3Sk17pL77WbcVrbX/fqdPUb5PwzYWpsGAEWW7Qn8AGR
	 L/TPhAccdsjced3eZn9gnOUoC3yywlL62LCtJ3w2WK+1kaVjs22tzR3sNCKQH+NraGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MemH9h7R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E22606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MemH9h7R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBA051F0092B;
	Thu, 10 Dec 2026 22:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942503;
	bh=n2ihcWcBN9B7+RYoeZb918ma4QFbBT0bQ/7Ep58VFfw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=MemH9h7RzelIea4EW7L9ClSfiGvdRtK9DnCIOSraB2XzuqoX5j3k8TLjpM1r4/w/j
	 FWEpYKrUiQPCvA5TLsMBWh+2gJ2HsdAAeAhHj32ZLjlCFDLPIkUXxz9j4M3FFOgxUM
	 Yq+3at7At4afv9UPrnyduxiZoV/k6JNhMM6iyXms=
Date: Thu, 10 Dec 2026 14:41:43 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,lienze@kylinos.cn,
	lianux.mm@gmail.com,jm5905938@gmail.com,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-25-sj@kernel.org>
References: <20261124153636.91854-25-sj@kernel.org>
Subject: [merged mm-stable] selftests-damon-sysfssh-add-basic-tests-for-admin-reports.patch removed from -mm tree
Message-Id: <20261210224143.CBA051F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/damon/sysfs.sh: add basic tests for admin/reports/
has been removed from the -mm tree.  Its filename was
     selftests-damon-sysfssh-add-basic-tests-for-admin-reports.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: selftests/damon/sysfs.sh: add basic tests for admin/reports/
Date: Tue, 24 Nov 2026 07:36:30 -0800

Update sysfs.sh DAMON selftest to cover basic file operations for the
sysfs files under the admin/reports/ directory.

Link: https://patch.msgid.link/20261124153636.91854-25-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Tested-by: Enze Li <lienze@kylinos.cn>
  Link: https://lore.kernel.org/2913d329-5c12-4643-9463-aea18aa44722@linux.dev
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/damon/sysfs.sh |   52 +++++++++++++++++++++++
 1 file changed, 52 insertions(+)

--- a/tools/testing/selftests/damon/sysfs.sh~selftests-damon-sysfssh-add-basic-tests-for-admin-reports
+++ a/tools/testing/selftests/damon/sysfs.sh
@@ -510,6 +510,57 @@ test_kdamonds()
 	ensure_dir "$kdamonds_dir/1" "not_exist"
 }
 
+test_producer()
+{
+	producer_dir=$1
+	ensure_file "$producer_dir/report_type" "exist" "600"
+	ensure_write_succ "$producer_dir/report_type" "user_report" \
+		"valid input"
+	ensure_write_fail "$producer_dir/report_type" "foo" "invlid input"
+
+	ensure_file "$producer_dir/producer_state" "exist" "600"
+	ensure_write_succ "$producer_dir/producer_state" "on" "valid input"
+	ensure_write_succ "$producer_dir/producer_state" "submit" "valid input"
+	ensure_write_succ "$producer_dir/producer_state" "off" "valid input"
+	ensure_write_fail "$producer_dir/producer_state" "foo" "invalid input"
+
+	ensure_file "$producer_dir/addr_start" "exist" "600"
+	ensure_write_succ "$producer_dir/addr_start" 123 "valid input"
+	ensure_write_fail "$producer_dir/addr_start" foo "uinvalid input"
+	ensure_write_fail "$producer_dir/addr_start" "1.23" "uinvalid input"
+
+	ensure_file "$producer_dir/addr_end" "exist" "600"
+	ensure_write_succ "$producer_dir/addr_end" 123 "valid input"
+	ensure_write_fail "$producer_dir/addr_end" foo "uinvalid input"
+	ensure_write_fail "$producer_dir/addr_end" "1.23" "uinvalid input"
+}
+
+test_producers()
+{
+	producers_dir=$1
+	ensure_dir "$producers_dir" "exist"
+
+	ensure_file "$producers_dir/nr_producers" "exist" "600"
+
+	ensure_write_succ "$producers_dir/nr_producers" "1" "valid input"
+	test_producer "$producers_dir/0"
+
+	ensure_write_succ "$producers_dir/nr_producers" "2" "valid input"
+	test_producer "$producers_dir/0"
+	test_producer "$producers_dir/1"
+
+	ensure_write_succ "$producers_dir/nr_producers" "0" "valid input"
+	ensure_dir "$producers_dir/0" "not_exist"
+	ensure_dir "$producers_dir/1" "not_exist"
+}
+
+test_reports()
+{
+	reports_dir=$1
+	ensure_dir "$reports_dir" "exist"
+	test_producers "$reports_dir/producers"
+}
+
 test_damon_sysfs()
 {
 	damon_sysfs=$1
@@ -520,6 +571,7 @@ test_damon_sysfs()
 	fi
 
 	test_kdamonds "$damon_sysfs/kdamonds"
+	test_reports "$damon_sysfs/reports"
 }
 
 check_dependencies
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

