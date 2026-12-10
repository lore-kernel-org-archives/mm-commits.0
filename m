Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942480;
	b=1Dm4IOWO4K0GWMVDjBeULaflSkaQdQ7WPbBNI5yFFfvNJOhPmyRt+CLocOTfXebt1EEh
	 7ozeYhrhytu+u+H7rSpaqSDW/lAlO5u0M0NkHlQ5Qv25rywkvh77d/hKVTt6oVBXMwbid
	 Gn/7uI7m7ByXYe2PMALFFRs/ImeSpQFp3Y/Ak6ooel3/6sG4BQ7+mq0EQg28rdJq7mPZp
	 c08gtqrbReABx7zpaDeDbPsLLlh6DYZm/ZNneaQSZim62F3QYXLzgna2aeGOPMpuQJ7aC
	 ByaMdlEGZMVBkKDJXkzgIMvObcAJ4YfccjhJJ95auG81bJZab01vD+mm7/nz4GIZ4WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942480;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=HSp4CN+4G8734EyhLWasgCUWhDzWe9Idsr6STFZWhBA=;
	b=p+87neWjdqeRUw03Hgw7wzZffyDOGuezQ/FWb6laJiEjvudw8sS+JSCiB2PT/wP72s6J
	 G43hW0HGXn7tGJWdVJcfuBTRIU2KwM4mwroHON1pPM9mA/YGW5EvEbTYcqRyg/6iRlF+3
	 Yqnos4ZuSog+CNWXnb1a2K6AoOIPpnnNWF1JVfvrfCwXQHwmccXQYsCzHB1VCWBpHxbEj
	 lbinQWETo4ECg5BsetSpKNvOs0G8JsjpeEnBJ9eos9cen4qLojhQUE6kGB6eZPO6TT4Qf
	 NIHPWcJ3EYpQTI/XfI55AvqPOuebat/XBkfAsXJoIFGlgn7QQOy2AXiYJ/OxlreM0Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=l4UP6Ov4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811D6606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=l4UP6Ov4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A6B01F0092B;
	Thu, 10 Dec 2026 22:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942480;
	bh=HSp4CN+4G8734EyhLWasgCUWhDzWe9Idsr6STFZWhBA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=l4UP6Ov4bUQfn93amqIpaJEivB/gcW22IvJK2fbG/gAEz7pgXxE5YGRVvTBW9XrzS
	 AF1XP89p37WTuKc6S96a1X8k2UL1d0zpB1J63CL8pYQR+BtgK0Dxzc+u3oLdQJ+Dsk
	 vVKMsaPk8eK190Zj25mnprqQryUdVvrD17/immRw=
Date: Thu, 10 Dec 2026 14:41:19 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-5-sj@kernel.org>
References: <20261124153636.91854-5-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-sysfs-add-admin-reports-directory.patch removed from -mm tree
Message-Id: <20261210224120.4A6B01F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/sysfs: add admin/reports/ directory
has been removed from the -mm tree.  Its filename was
     mm-damon-sysfs-add-admin-reports-directory.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/sysfs: add admin/reports/ directory
Date: Tue, 24 Nov 2026 07:36:10 -0800

Add a new sysfs directory, reports/, as a place holder for sysfs files
that will be used for controlling the data attribute report system.  Put
the directory under the admin/ directory, next to kdamonds/ directory.

Link: https://patch.msgid.link/20261124153636.91854-5-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>

 mm/damon/sysfs.c |   63 ++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 59 insertions(+), 4 deletions(-)

--- a/mm/damon/sysfs.c~mm-damon-sysfs-add-admin-reports-directory
+++ a/mm/damon/sysfs.c
@@ -2979,6 +2979,38 @@ static const struct kobj_type damon_sysf
 	.default_groups = damon_sysfs_kdamonds_groups,
 };
 
+/* reports dir */
+
+struct damon_sysfs_reports {
+	struct kobject kobj;
+};
+
+static struct damon_sysfs_reports *damon_sysfs_reports_alloc(void)
+{
+	return kzalloc_obj(struct damon_sysfs_reports);
+}
+
+static int damon_sysfs_reports_add_dirs(struct damon_sysfs_reports *reports)
+{
+	return 0;
+}
+
+static void damon_sysfs_reports_release(struct kobject *kobj)
+{
+	kfree(container_of(kobj, struct damon_sysfs_reports, kobj));
+}
+
+static struct attribute *damon_sysfs_reports_attrs[] = {
+	NULL,
+};
+ATTRIBUTE_GROUPS(damon_sysfs_reports);
+
+static const struct kobj_type damon_sysfs_reports_ktype = {
+	.release = damon_sysfs_reports_release,
+	.sysfs_ops = &kobj_sysfs_ops,
+	.default_groups = damon_sysfs_reports_groups,
+};
+
 /*
  * damon user interface directory
  */
@@ -2986,6 +3018,7 @@ static const struct kobj_type damon_sysf
 struct damon_sysfs_ui_dir {
 	struct kobject kobj;
 	struct damon_sysfs_kdamonds *kdamonds;
+	struct damon_sysfs_reports *reports;
 };
 
 static struct damon_sysfs_ui_dir *damon_sysfs_ui_dir_alloc(void)
@@ -2996,6 +3029,7 @@ static struct damon_sysfs_ui_dir *damon_
 static int damon_sysfs_ui_dir_add_dirs(struct damon_sysfs_ui_dir *ui_dir)
 {
 	struct damon_sysfs_kdamonds *kdamonds;
+	struct damon_sysfs_reports *reports;
 	int err;
 
 	kdamonds = damon_sysfs_kdamonds_alloc();
@@ -3005,11 +3039,32 @@ static int damon_sysfs_ui_dir_add_dirs(s
 	err = kobject_init_and_add(&kdamonds->kobj,
 			&damon_sysfs_kdamonds_ktype, &ui_dir->kobj,
 			"kdamonds");
-	if (err) {
-		kobject_put(&kdamonds->kobj);
-		return err;
-	}
+	if (err)
+		goto put_kdamonds_out;
 	ui_dir->kdamonds = kdamonds;
+
+	reports = damon_sysfs_reports_alloc();
+	if (!reports) {
+		err = -ENOMEM;
+		goto put_kdamonds_out;
+	}
+	ui_dir->reports = reports;
+
+	err = kobject_init_and_add(&reports->kobj, &damon_sysfs_reports_ktype,
+			&ui_dir->kobj, "reports");
+	if (err)
+		goto put_reports_out;
+	err = damon_sysfs_reports_add_dirs(reports);
+	if (err)
+		goto put_reports_out;
+	return err;
+
+put_reports_out:
+	kobject_put(&reports->kobj);
+	ui_dir->reports = NULL;
+put_kdamonds_out:
+	kobject_put(&kdamonds->kobj);
+	ui_dir->kdamonds = NULL;
 	return err;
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

