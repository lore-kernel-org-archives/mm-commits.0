Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942446;
	b=c4/LNFdCKUPYgtP/mXW5sIxYJ39CZlLhsXcn4StXKuU0nH15DGCxGdLxsPvW/N2wszxp
	 prgeXgZIn2bXoeyo0VNGVfZDVOPJAWY27N526Ymm2m745CWgF9g67SHwmc3zsYU1SnLi+
	 7wvoLzytijwqXA4sCxVrUsHB5FqfgjL6MV69alQSEQ069JFmey7qeSpPDclNw4IF+2BK6
	 8UkV6mwfFqw/xkMU7aGN/I5Eq3YlFL6bIWzBmByhbPvfaBdCN4j1DAMgMV5noWKY4Ky5B
	 I/zRSC7gcOG+sTcUOJtIB1AXWGQ/mOUOG6oAefyR744UijlEH8m1JZNA5+W4+WTNRCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942446;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ftLm75NdWfGb3LA7UX4CBPeOVjCmSptbdZzDQCN2m+g=;
	b=D7hFTVCd6ydMNAZ7yWMF/3r21X3P32SXFL2vtTvlR5ULSXToksT76jtpSVeWcHu+xtTU
	 VyvIfVS4J16+pKU7/28g8UaHJcyg4VCzEjhUf8igAYBgqo0HMQZ381xyXAWdKi7z7hx6y
	 x+O6g5q4AWDD4v3YQOIHhsyP5W9te/g+QG4Ruk7T/OmY9KddojQ6U6NgPRrkui0+eZm0Z
	 CwTmVXw12CYXuksN4/Bec5Bfo6ME4PPtxAWiCXv1iFDw4LHySWWkZO6FLEZ1wZIndWpXG
	 WB1DgCb+61likzQD10Z5f16zwJPW2vO6AnWul2pkaO3HwobngwxWnKye2niGyVPMuBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ctyHWitU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB0E606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ctyHWitU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97881F0092B;
	Thu, 10 Dec 2026 22:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942445;
	bh=ftLm75NdWfGb3LA7UX4CBPeOVjCmSptbdZzDQCN2m+g=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ctyHWitUkskDr4saqYTExbVHt8ojzcSWpNV9NVb4FvoiteYlgLnXAJBjXzHUPXWKp
	 rFDAiNw908phnQidIQGRSlH3DQKU2WHC+Sx8oP1fRpwniugPn2KbMHjoXJawLr1djr
	 zj7nAKKE/I19JAJRyx5yrzXZCMUIhuvO1hVgUK0E=
Date: Thu, 10 Dec 2026 14:40:45 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,
	rdunlap@infradead.org,david@kernel.org,corbet@lwn.net,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124160124.93482-3-sj@kernel.org>
References: <20261124160124.93482-3-sj@kernel.org>
Subject: [merged mm-stable] docs-mm-damon-maintainer-profile-use-damongit-for-patch-baselines.patch removed from -mm tree
Message-Id: <20261210224045.B97881F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/mm/damon/maintainer-profile: use damon.git for patch baselines
has been removed from the -mm tree.  Its filename was
     docs-mm-damon-maintainer-profile-use-damongit-for-patch-baselines.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: Docs/mm/damon/maintainer-profile: use damon.git for patch baselines
Date: Tue, 24 Nov 2026 08:01:20 -0800

Right after 7.5-rc1, DAMON will onboard the mm-next transition [1].
Update DAMON maintainer-profile document to suggest using damon.git [2]
for-next and for-next-fixes trees as baselines, following the mm-next
process guideline.  Together, update the DAMON section name to match
that on the MAINTAINERS file.

Link: https://patch.msgid.link/20261124160124.93482-3-sj@kernel.org
Link: https://lore.kernel.org/bed81e01-7303-4957-bd7d-38e3a094e96f@kernel.org/ [1]
Link: https://git.kernel.org/pub/scm/linux/kernel/git/mm/damon.git/ [2]
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: David Hildenbrand <david@kernel.org>

 Documentation/mm/damon/maintainer-profile.rst |   17 +++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

--- a/Documentation/mm/damon/maintainer-profile.rst~docs-mm-damon-maintainer-profile-use-damongit-for-patch-baselines
+++ a/Documentation/mm/damon/maintainer-profile.rst
@@ -3,13 +3,20 @@
 DAMON Maintainer Entry Profile
 ==============================
 
-The DAMON subsystem covers the files that are listed in 'DAMON' section of
-'MAINTAINERS' file.
+The DAMON subsystem covers the files that are listed in 'MEMORY MANAGEMENT -
+DAMON' section of 'MAINTAINERS' file.
 
 The mailing lists for the subsystem are damon@lists.linux.dev and
-linux-mm@kvack.org.  Patches should be made against the `mm-new tree
-<https://git.kernel.org/akpm/mm/h/mm-new>`_ whenever possible and posted to the
-mailing lists.
+linux-mm@kvack.org.
+
+Non-urgent patches should be made against the damon.git `for-next
+<https://git.kernel.org/mm/damon/h/for-next>`_ tree.  Urgent patches should be
+made against the damon.git `for-next-fixes
+<https://git.kernel.org/mm/damon/h/for-next-fixes>`_ tree.  If there is a
+reason to not use those branches as the baseline of the patch, please explain
+the reason and what baseline is used.
+
+Patches should be posted to the mailing lists whenever possible.
 
 SCM Trees
 ---------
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

