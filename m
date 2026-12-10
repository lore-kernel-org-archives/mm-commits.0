Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942507;
	b=XslUEdKG20Ve+E4ePGxQ4OAfZctvw9p965iZ0kAx4Rsu9YeQiLthIvyVMJJ+gwfa8KC0
	 QcECoMpIvYs19pDW1fnrrfpybusUEDI1/vZqh18IT8lpYgnGgZ5tbblc7TIcqEGnlC00u
	 51C+IxxCtIrVAnX/Y5asFDb7FyBtGfWO++yRL6G5XnQnQO6QpicECyqYXFfqGLir//Uqt
	 7FexjJFxu5opLf/SV1MVoZEUK3DwT7OLXrVhi1dfzV01mal0COngYCp+KzVeZf7wMnRy8
	 VXneklIjnRFIluaHDJR8aepAp0DgmaToVrGDRBwcykO+gjgiEA3BrpbJZ91bceJpoWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942507;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=q/Nch4xqaoYsCQ2T0GPGEioWWRnqEmnYTdhJazwhUhs=;
	b=MPsq+CM18hDIQAE5J+tqwtRIwEv/5PevXdC43bLfHBv16bVTIjnKhePLVssv2Sbfcg/C
	 ThPd195tdhjNs2X5lV6+Hafw/PfejI8Zy69vP8abYoaM4oHY8svfRUgwn8JISnv4uYOIa
	 tm596DDQWLvJFziX5a+C6Ca0CCDTjwZ2hzNbbx+RHcx4X7u5CoL+9JWnaccat4CDwcshd
	 i4pU9vOPb6cb7rcueX9E/obpScppREXj2KtZSAcCp7YEW4u7ITGVD/yu+ykOa1u7DWzOS
	 pUxXWV0ngPGWkJj90AvG9yt0PDmBUAJMPJbHbBgaZw5fxEq5IpDEKUkdM9goZ6RIF5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TsORUwK5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DDC606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TsORUwK5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DB731F0092B;
	Thu, 10 Dec 2026 22:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942507;
	bh=q/Nch4xqaoYsCQ2T0GPGEioWWRnqEmnYTdhJazwhUhs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=TsORUwK5c5zdDAb3lo2l0iSHhz6krlrAX+LEhzqZho2cfEQWjcDCzBcLiTQy/Pv4f
	 g7Lw0G8DHps3UlbNtt1KHFOJnKNIL/j97eV2LoiEZ5E+ASaJGBnWYKmtsjsuJ2agKR
	 gr6d52wBPdLEehfEXNblOuobnTeIjansPIgMQN8s=
Date: Thu, 10 Dec 2026 14:41:46 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-28-sj@kernel.org>
References: <20261124153636.91854-28-sj@kernel.org>
Subject: [merged mm-stable] docs-abi-damon-update-for-user_report-report-support.patch removed from -mm tree
Message-Id: <20261210224147.5DB731F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/ABI/damon: update for user_report report support
has been removed from the -mm tree.  Its filename was
     docs-abi-damon-update-for-user_report-report-support.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: Docs/ABI/damon: update for user_report report support
Date: Tue, 24 Nov 2026 07:36:33 -0800

Update DAMON ABI document for the newly added user_report type data
attribute report support.

Link: https://patch.msgid.link/20261124153636.91854-28-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: Lian Wang <lianux.mm@gmail.com>

 Documentation/ABI/testing/sysfs-kernel-mm-damon |   16 ++++++++++++++
 1 file changed, 16 insertions(+)

--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon~docs-abi-damon-update-for-user_report-report-support
+++ a/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -729,3 +729,19 @@ Contact:	SJ Park <sj@kernel.org>
 Description:	A file for requesting actions including enablement and
 		disablement of the producer.  Refer to
 		Documentation/admin-guide/mm/damon/usage.rst for more details.
+
+What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/addr_start
+Date:		Nov 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Writing an integer to and reading from this file sets and gets
+		the start address of the report to manually generate and
+		submit, depending on the type of the report producer.  Note
+		that the start address is inclusive.
+
+What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/addr_end
+Date:		Nov 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	Writing an integer to and reading from this file sets and gets
+		the end address of the report to manually generate and submit,
+		depending on the type of the report producer.  Note that the
+		end address is exclusive.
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

