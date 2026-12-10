Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942481;
	b=R0jpAviH8mIttuMSXSVEcfcP9jGUbHHozjm6PB52mFbttvmZT205oWZWqaxMSyDlVaWw
	 CoWBpTbikGfILh2Sunod8NFVSRN63pF1+QVpzEPrQ6mjEC5fm7+Am262NHR4wN1Ll2AfG
	 VAn1Ol57vvYarLuQoDDFvfVKoL44f97zJJ2sLsYbGziYWHUj26oYvhIkDh20DOfCJDjTF
	 IF8x49hpJ92iW0KnbRRX19APUp91YLSk3UYIP/JUWHUWV9iQj3D+0AFDe3xs9//sCuxf+
	 fcQu0CTzo7x1U89MHThjKsXLHUZWd5NjYIflH3KTHD40Jp3LHc9WZu8oErZ0LzxDJoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942481;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mtycmQ54BTwFjq71AHO3s7v8svP5FGCXXVRGRHBl6gY=;
	b=YRyNZI+D2XTQ2W+9Q67B7zC5iOWWDDihFiQ+I1E9XF8zVhoXLjEEMm7Tdg/Pw1czdTYt
	 E5Eg3DyGlImSO4E0RN7nLIZOkq1DSfy00YonzW4rU9LlX62p1GYWuMwUKD0x/fJQyvmbk
	 woQtTkcKqlUfp/NtRbwYB47uKeOyO+eK6wBytajv0ULmQJSQ6Jh6CC8e9r17ox9F5Kv+n
	 58BZ1fUx8u/amUUY+3Y4Gy1S9ITUMY7Ph1oO5RlOkwam5TKvJRPwpmet45NFhTBfajbat
	 qd3g54W1Osz5V2GA8lmI3HUTiaCqvX1eGQYe3TkxqXxSTZQWLkSdqfof9yKl0Zc4cXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zkridCvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CE0606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zkridCvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733181F0092B;
	Thu, 10 Dec 2026 22:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942481;
	bh=mtycmQ54BTwFjq71AHO3s7v8svP5FGCXXVRGRHBl6gY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=zkridCvDZpEhHl28dutwrQqXGsWHdX2hBmzzO+qvM78QS7YvdvKxRI462qzWelSi7
	 qfSDD6wSxbg2COSA4sYyAKps+qpF5xkUi/hxvLl4cUIQ45F8wEm8YxvrGelYhIbZYV
	 A83u4OxnMnWcJeW8Go9VuudlVuyunzGcaNedFlsw=
Date: Thu, 10 Dec 2026 14:41:21 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-6-sj@kernel.org>
References: <20261124153636.91854-6-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-sysfs-add-reports-producers-directory.patch removed from -mm tree
Message-Id: <20261210224121.733181F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/sysfs: add reports/producers/ directory
has been removed from the -mm tree.  Its filename was
     mm-damon-sysfs-add-reports-producers-directory.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/sysfs: add reports/producers/ directory
Date: Tue, 24 Nov 2026 07:36:11 -0800

Add a new sysfs directory, producers/, under reports/ directory.  It is
a placeholder for files that will be used for controlling DAMON report
producers.

Link: https://patch.msgid.link/20261124153636.91854-6-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>

 mm/damon/sysfs.c |   48 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 47 insertions(+), 1 deletion(-)

--- a/mm/damon/sysfs.c~mm-damon-sysfs-add-reports-producers-directory
+++ a/mm/damon/sysfs.c
@@ -2979,10 +2979,38 @@ static const struct kobj_type damon_sysf
 	.default_groups = damon_sysfs_kdamonds_groups,
 };
 
+/* producers dir */
+
+struct damon_sysfs_producers {
+	struct kobject kobj;
+};
+
+static struct damon_sysfs_producers *damon_sysfs_producers_alloc(void)
+{
+	return kzalloc_obj(struct damon_sysfs_producers);
+}
+
+static void damon_sysfs_producers_release(struct kobject *kobj)
+{
+	kfree(container_of(kobj, struct damon_sysfs_producers, kobj));
+}
+
+static struct attribute *damon_sysfs_producers_attrs[] = {
+	NULL,
+};
+ATTRIBUTE_GROUPS(damon_sysfs_producers);
+
+static const struct kobj_type damon_sysfs_producers_ktype = {
+	.release = damon_sysfs_producers_release,
+	.sysfs_ops = &kobj_sysfs_ops,
+	.default_groups = damon_sysfs_producers_groups,
+};
+
 /* reports dir */
 
 struct damon_sysfs_reports {
 	struct kobject kobj;
+	struct damon_sysfs_producers *producers;
 };
 
 static struct damon_sysfs_reports *damon_sysfs_reports_alloc(void)
@@ -2992,7 +3020,25 @@ static struct damon_sysfs_reports *damon
 
 static int damon_sysfs_reports_add_dirs(struct damon_sysfs_reports *reports)
 {
-	return 0;
+	struct damon_sysfs_producers *producers;
+	int err;
+
+	producers = damon_sysfs_producers_alloc();
+	if (!producers)
+		return -ENOMEM;
+	reports->producers = producers;
+
+	err = kobject_init_and_add(&producers->kobj,
+			&damon_sysfs_producers_ktype, &reports->kobj,
+			"producers");
+	if (err)
+		goto put_producers_out;
+	return err;
+
+put_producers_out:
+	kobject_put(&producers->kobj);
+	reports->producers = NULL;
+	return err;
 }
 
 static void damon_sysfs_reports_release(struct kobject *kobj)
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

