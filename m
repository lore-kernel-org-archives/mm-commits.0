Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795983997;
	b=emVpuJ+WqDyqVfihkqIo6K2nt4w+hAESydcrFFEE5LmO3oL6nkavv3Zw8jj+cF0tCaSa
	 dRjx5jAjVN9bNCwH0241tA+svs44Ic9DDK5tnAe5tRP/VJP41KUpH1xM6AKlTXU4c6kbX
	 emxAERSC4/UiCADpheVCEIDLfTlLdZu8cJnrvGLSKKmceAllfYL6IP7jZU7ghQ1POkQfy
	 IgHotV7oA38AcC+9GnvNWi9BP48IvQ7N2FmHByVdEZxkbCXgb3BWcUBnmOOx4QNUZiP+w
	 H3AjOGtO78jgF0NwXx6ORrux0UfTk9m23IUVW7b+YMO/zREI25aptcTJ99be1AkPCEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795983997;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=VbWuGxfpvgI+3FTB4lwsbSNWtwlaQdP8uTY8115srBg=;
	b=hEmgUu6VQvNwPbKu4X7FRXxxIiGsh6vaNJVIY6H3TRNRZclenx67Nh2HsFw7QIDte/cp
	 lOwcXZ6I7c/ciaYG60ZNsRwRjqIr+o7+z9+TajVSX4YIftNZK3iKNURpf7jhvWjDn/CUk
	 ZiVIBbPeWMXOi5mBp4B+VfgkN/uRgbzc7GImosy/87ZP9hk3/MLQ8c0/J8h70Jpq4V5qn
	 YIQ9skgWW4SwmwT1FFBfrwqk6xvdhbgQTr1GWx5C0ufYm6J6BYabKjAAvt0JOWGDt/ky2
	 t4SAJJxCeKn1rtfFFH6OXFSfs1vMZ9Do2h+tCBrhQxHemBlK7d3SsPfoZfUqFpmHTjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xeHHRy4T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9922C606A329
	for <mm-commits@vger.kernel.org>; Sun, 29 Nov 2026 20:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xeHHRy4T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D150C1F00896;
	Sun, 29 Nov 2026 20:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795983996;
	bh=VbWuGxfpvgI+3FTB4lwsbSNWtwlaQdP8uTY8115srBg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=xeHHRy4TQKm6uBW1X+okgq+r8PgEtV0DYj68+gt21NoHbM7p1/hDEfWjMp+84Syu4
	 qpkOMh09JzKShJc0bBB/pyDD2pzWAP4b4zSH4CKCRRfi6nPl51LeSG3UG3mqHMPEmG
	 tMQKH/sDRoEfVdcrBnqZ6aRG+ruEIYqdGsV/o5fk=
Date: Sun, 29 Nov 2026 12:26:36 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129191416.92575-4-sj@kernel.org>
References: <20261129191416.92575-4-sj@kernel.org>
Subject: + mm-damon-vaddr-implement-sz_filter_passed-for-migrate_hotcold-action.patch added to mm-unstable branch
Message-Id: <20261129202636.D150C1F00896@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/damon/vaddr: implement sz_filter_passed for migrate_{hot,cold} action
has been added to the -mm mm-unstable branch.  Its filename is
     mm-damon-vaddr-implement-sz_filter_passed-for-migrate_hotcold-action.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-damon-vaddr-implement-sz_filter_passed-for-migrate_hotcold-action.patch

This patch will later appear in the mm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/vaddr: implement sz_filter_passed for migrate_{hot,cold} action
Date: Sun, 29 Nov 2026 11:14:11 -0800

Support of DAMOS ops filter and sz_filter_passed support is up to each
operation set.  DAMON_VADDR supports both for only damos_stat action.
It intentionally does not support those for madvise-based actions
because applying filters could make it unnecessarily complicated and
expensive.  The vaddr implementation of migrate_{hot,cold} action does
support DAMOS ops filters but sz_filter_passed.  There is no real reason
to not support sz_filter_passed.  Add the support.

Pass the sz_filter_passed pointer to the filter applying logic and
accumulate the number.

Link: https://patch.msgid.link/20261129191416.92575-4-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-986e8b64-8e65-4e32-970f-4d3ebdf8206e

 mm/damon/vaddr.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/mm/damon/vaddr.c~mm-damon-vaddr-implement-sz_filter_passed-for-migrate_hotcold-action
+++ a/mm/damon/vaddr.c
@@ -776,6 +776,7 @@ static bool damos_va_filter_out(struct d
 struct damos_va_migrate_private {
 	struct list_head *migration_lists;
 	struct damos *scheme;
+	unsigned long *sz_filter_passed;
 };
 
 /*
@@ -849,6 +850,7 @@ static int damos_va_migrate_pmd_entry(pm
 	struct damos_va_migrate_private *priv = walk->private;
 	struct list_head *migration_lists = priv->migration_lists;
 	struct damos *s = priv->scheme;
+	unsigned long *sz_filter_passed = priv->sz_filter_passed;
 	struct folio *folio;
 	spinlock_t *ptl;
 	pte_t *start_pte, *pte, ptent;
@@ -867,6 +869,7 @@ static int damos_va_migrate_pmd_entry(pm
 		s->last_applied = folio;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, NULL, pmd))
 			goto huge_out;
+		*sz_filter_passed += folio_size(folio);
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
 				migration_lists);
 huge_out:
@@ -897,6 +900,7 @@ huge_out:
 		s->last_applied = folio;
 		if (damos_va_filter_out(s, folio, walk->vma, addr, pte, NULL))
 			continue;
+		*sz_filter_passed += folio_size(folio);
 		damos_va_migrate_dests_add(folio, walk->vma, addr, s,
 				migration_lists);
 	}
@@ -975,6 +979,7 @@ static unsigned long damos_va_migrate(st
 	priv.migration_lists = kmalloc_objs(*priv.migration_lists, nr_dests);
 	if (!priv.migration_lists)
 		return 0;
+	priv.sz_filter_passed = sz_filter_passed;
 
 	for (int i = 0; i < nr_dests; i++)
 		INIT_LIST_HEAD(&priv.migration_lists[i]);
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-let-kdamond-freezable.patch
mm-damon-core-cleanup-damos-walk_completed-in-damos_walk_cancel.patch
mm-damon-core-do-not-update-stat-for-core-filter-rejecting-region.patch
mm-damon-core-copy-only-installed-probe-in-damon_split_region_at.patch
mm-damon-core-add-damos_filter_type_age_ms.patch
mm-damon-sysfs-schemes-support-damos_filter_type_age_ms.patch
docs-mm-damon-design-update-for-age_ms-damos-core-filter-type.patch
docs-admin-guide-mm-damon-usage-update-for-age_ms-damos-core-filter.patch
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

