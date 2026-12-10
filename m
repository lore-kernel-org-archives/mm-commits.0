Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942496;
	b=eiCOEaABHDuoWX0voL+Y445/uLKv7e4VheUAcH2aqhuLRkmI2bYq6H5i1ue3ERtKQtRC
	 XST8a6nRQvL3bBp9gLrvZBaJl8rwTyhxiD3I3nk/gE41yCLV5pCl++obWGgn7lwZfO64X
	 IHPr6lF0EU99tFC1H9rJroQMHj8rm7hDma9GUqoejJaUzurSaIK4X8xfHh0wdDwe0n0Xg
	 kUXEkKtSouI1TR90PZBcXA7wv+E1j4UpNvFPt4CEzAiZkI3KFXvnRbxSiC2pUlV4WevVh
	 K9lB/Zzqj4s5XO8kkQHN1nsF0uh7GoRAFqZUOFQPKHobEL0o1si+MOW8H4663Wk5H5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942496;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=3whPNEyOM7Q6X0lVP3HXeSU0aRNd2bcl/DNd8Q2hTYY=;
	b=m7gN5s3NeDAkwwE4nZQvU0UBztKl/XsYQnt6VNC001ORAfLQMbdsjW+fWuc73oPvZZj2
	 JtQ5qdz23ZRu0+4vz0OonqLwzfv7lfazTiKEDI76PRoxxC7piVL1rWqn8qPFzfV4jy86S
	 wJ4lNpd7+FHah/1qa739qdWniYtddwoEZVySBE/NyhSOXD5XiWGf6AMThV4jVhDIrxrqb
	 ZLMdQmxirfIiCbAvvtMe0BItniu93lrBTQ+LgGaSa6owPxsdu/SoJqeBa3Q/H4OuU000X
	 LtkTVmJUvUuoZqav/dz35jzfWDTlJErOBWz8RQhUnrMpcyLJuLbzEBnOq9LubrhL7FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CqXmAaP8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1213A606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CqXmAaP8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BD781F0092B;
	Thu, 10 Dec 2026 22:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942495;
	bh=3whPNEyOM7Q6X0lVP3HXeSU0aRNd2bcl/DNd8Q2hTYY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=CqXmAaP8g0MgEcWpgWe23U5O3X+sKwjdmqgkPlZ5QxFRPpZwljZ+8eTisuIu8ZGHf
	 UTk5VH7HezV1kzbfD8cm/Nl5/974ZHPx4DS+qlDw7aFw2ZD9d7+Q//xebJTsEPSjou
	 PgzfpjGLLJ47mWC4ah3JU/DW5zEvRjIGpqa+rGgs=
Date: Thu, 10 Dec 2026 14:41:35 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,
	rdunlap@infradead.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,corbet@lwn.net,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-18-sj@kernel.org>
References: <20261124153636.91854-18-sj@kernel.org>
Subject: [merged mm-stable] docs-mm-damon-design-update-for-report_made-probe-filter-type.patch removed from -mm tree
Message-Id: <20261210224135.8BD781F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/mm/damon/design: update for report_made probe filter type
has been removed from the -mm tree.  Its filename was
     docs-mm-damon-design-update-for-report_made-probe-filter-type.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: Docs/mm/damon/design: update for report_made probe filter type
Date: Tue, 24 Nov 2026 07:36:23 -0800

Update DAMON design document for the newly added data attribute report
existence type probe filter.

Link: https://patch.msgid.link/20261124153636.91854-18-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Lian Wang <lianux.mm@gmail.com>

 Documentation/mm/damon/design.rst |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/Documentation/mm/damon/design.rst~docs-mm-damon-design-update-for-report_made-probe-filter-type
+++ a/Documentation/mm/damon/design.rst
@@ -303,6 +303,8 @@ supported filter types.  Currently below
 - ``hugepage_size``: Matches if the page for the memory is a part of a hugepage
   of a given size range.
 - ``active``: Same as that for DAMOS filters.
+- ``report_made``: Matches if a :ref:`report <damon_design_attr_reporting>` for
+  the memory is made in last sampling interval.
 
 If such probes are registered, DAMON executes the probes for each region's
 sampling memory when it does the access :ref:`sampling
@@ -382,6 +384,10 @@ depending on the type of the report.
 
 For now, no report type is supported.
 
+The data attribute probe supports the reports.  The probes can be configured to
+hit for a given memory region if a specific type of valid reports that are
+associated with the probing memory exist in the reports queue.
+
 Dynamic Target Space Updates Handling
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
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

