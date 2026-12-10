Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942448;
	b=nyTs7BixNF1LQR9zY5KcgKCBIPHPHVXXwKMlK6yy5UY11K490jNVY5+ZNYsrWyfoZ/2F
	 NMEC6WA+GcZ8hrbbscPceGzuWo2O0LSUdMPp++Dj5PH/e3MGF3PEVJ0HAeUrvfM0v1eKD
	 DbaJ3Gzg17QrxifRyUPgC3FUNfLVJritf+s/eowBaXqcdLt9PKgKmWN3GVHyZ2R6sMc3H
	 eo9qi0lgAlH0Tbp8f+MM2RXUJmTJXiJjFI93VqgV2rBtESET8H54zvzJRfetEokACa2wM
	 305dk2ljj+sIH498Z6IR3ifYQyChCJsTf3hGqz4Y5B9hojZBI2QrGQ9hrlfFyDfM7mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942448;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=YsR0PAEz7OeNiIgO1n12dtXFE1HIKuPQ5syPbafnsKk=;
	b=nteG4iso7+0vBx925JQxJqsGcWsgz47TnN70qkWM41Acb44wUKNfS0Y5NV4CQspKw107
	 /OAszkKBxtm+UuY2L+7tvQkaCMilXCJFlKPVtfSjWTM0JkKvUh3TcAvG/WT49yX1l8eVU
	 zPQjeViG9xcRK+xicMxzsmbCkShYrMpm80adNH8CTPRIgOA6OJJD+IbkJpd87kaKR47pR
	 a6hiEdk/nzh81mokLh3aI08VLhzbqEkJ1+zFzClHJNd+w8TEyLDCyXEZimXj2WVjeN0JK
	 wzWV5uod5g5fooV8I/e/pQb+222X6otawECI5tNmakCe/2t88V9rnkz+mJvn/BZJYBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="v/XgoqXn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578A9606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=v/XgoqXn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21AF61F0092B;
	Thu, 10 Dec 2026 22:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942448;
	bh=YsR0PAEz7OeNiIgO1n12dtXFE1HIKuPQ5syPbafnsKk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=v/XgoqXn/YMyequ9nq5xnRBx16N8r1LUpu0G5ryyY/17JU/IUPVue/Kv4mrAgcHs9
	 m7iqoj/I+CZ+L1IQw/Zfe77DgPNmLq7t7M27NkbbleHrAxJcXIvAPPMLX7HZvCMbMH
	 6YHHl0UNiSY/hsh4tsROnNKlo8d+GhRT1qHKLRgQ=
Date: Thu, 10 Dec 2026 14:40:47 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,
	rdunlap@infradead.org,david@kernel.org,corbet@lwn.net,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124160124.93482-5-sj@kernel.org>
References: <20261124160124.93482-5-sj@kernel.org>
Subject: [merged mm-stable] docs-mm-damon-maintainer-profile-update-key-cycle-dates-for-damongit.patch removed from -mm tree
Message-Id: <20261210224048.21AF61F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/mm/damon/maintainer-profile: update key cycle dates for damon.git
has been removed from the -mm tree.  Its filename was
     docs-mm-damon-maintainer-profile-update-key-cycle-dates-for-damongit.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: Docs/mm/damon/maintainer-profile: update key cycle dates for damon.git
Date: Tue, 24 Nov 2026 08:01:22 -0800

Right after 7.5-rc1, DAMON will onboard the mm-next transition [1].  It
will make a few changes to the expected timeline for patches.  Update
'key cycle dates' to align with the changes.

Link: https://patch.msgid.link/20261124160124.93482-5-sj@kernel.org
Link: https://lore.kernel.org/bed81e01-7303-4957-bd7d-38e3a094e96f@kernel.org/ [1]
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: David Hildenbrand <david@kernel.org>

 Documentation/mm/damon/maintainer-profile.rst |   24 ++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

--- a/Documentation/mm/damon/maintainer-profile.rst~docs-mm-damon-maintainer-profile-update-key-cycle-dates-for-damongit
+++ a/Documentation/mm/damon/maintainer-profile.rst
@@ -41,11 +41,25 @@ Further doing below and putting the resu
 Key cycle dates
 ---------------
 
-Patches can be sent anytime.  Key cycle dates of the `mm-new
-<https://git.kernel.org/akpm/mm/h/mm-new>`_, `mm-unstable
-<https://git.kernel.org/akpm/mm/h/mm-unstable>`_ and `mm-stable
-<https://git.kernel.org/akpm/mm/h/mm-stable>`_ trees depend on the memory
-management subsystem maintainer.
+Patches can be sent to and reviewed on the mailing lists anytime.
+
+Patches that are sufficiently reviewed will be merged into damon.git
+``for-next`` or ``for-next-fixes`` trees.  The destination tree is decided
+based on the urgency of the patches.  Non-urgent patches are merged into
+``for-next``.  Urgent patches are merged into ``for-next-fixes``.  Being merged
+into damon.git is only for additional review and testing.  All patches in
+damon.git can be reviewed, modified and dropped at any time.
+
+Patches in ``for-next-fixes`` tree stay there for at least one week, for
+additional review and testing.  After that, those would be pull-requested to
+the mainline.
+
+Patches in ``for-next`` tree stay there at least two weeks, for additional
+review and testing.  After that, those would be pull-requested to the mainline,
+in the next merge window.
+
+``for-next`` tree is closed for new patches from -rc6 release to next -rc1
+release.
 
 Review cadence
 --------------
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

