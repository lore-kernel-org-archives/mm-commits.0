Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942335;
	b=o7O9jZ3GVxBJ/XZwx4wURsz6QmqEskJ4eZshSJv3HRTljiS46E4pqfP1X1a68SeanY0S
	 MbkZnLV0yekdh0iXTTrnFu2cGAjKaNNWn4AbDA9e8JCQKoMPCU4NKVCevyKbw0yl8aH7p
	 sHlW6GIjk5l2ZwwAy1g8mN/CMtn/oMTUow4UN/EF/4fgnQR+ZZCE5GJRFTp6hPX19oR7A
	 8VDHlrAbpgbPOsZSgPoyWmlYhv2IulEZ7ppAi+NClxtEysbRPDcLgsJIV7NER7SVlxNeY
	 jeHDPe01TW0GN0LRk/5bZ9xrKcT/8H8Hsrkh1mkgbn2Oj3UxsW5d6jQ8FwomH4rJ3Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942335;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=QNDD9sDZ6Ploc/PKCrocfJEOBpbZr7NzbAfCPz3cnBc=;
	b=33Vqj6nFRqaElmYMIKBez6EJ0ZnjjNsmVfSSW/lod/9A9yV8UosGcY3EhlHKcQQgcy9/
	 HV88O8kx37Xr6BAg7VpXiBJdDM6pZ+0Admm1mvfRlcQ+GBlui62ayWum1sqTgBmSn4CCj
	 eIu3AVuA7BWbw9hAKvNTQE4zOc7vLPgUP3/LtzsItnAK2xs4F2m0n49MyAZ4/CEmCrX3Y
	 KM+7w/CRfPl7nEvm+emNYjx138UFO93RaGyTWrg7/4zDc305kzNl1wGjUxfs6a2QfZpok
	 czcTYK3eDv/2PLwkA/ogKBU1EGBzIBTt64Cd58tC+jFfeIHByv2FbOk+84veCvKiIaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1Z7xjeAG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D28D606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1Z7xjeAG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D73B61F00936;
	Thu, 10 Dec 2026 22:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942335;
	bh=QNDD9sDZ6Ploc/PKCrocfJEOBpbZr7NzbAfCPz3cnBc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=1Z7xjeAGsaHqejCBmy6J6LewEkKrTazbF9qjK7i26POOmgybTAmc1dygrXpoYtT8G
	 8XzMxFIpVFVpyNM0uTvZ6cu2EnDIq6q7els1dYleRBywEa9aJ4tAzAnFczEXTVt0gm
	 0a66ycCLXUssBP6Y8Df6O3/Uo2Q0symsJQmH3i+o=
Date: Thu, 10 Dec 2026 14:38:54 -0800
To: mm-commits@vger.kernel.org,jm5905938@gmail.com,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261113051711.89274-4-sj@kernel.org>
References: <20261113051711.89274-4-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-sysfs-support-lru-activeness-based-damon-filter-setup.patch removed from -mm tree
Message-Id: <20261210223854.D73B61F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/sysfs: support LRU-activeness based DAMON filter setup
has been removed from the -mm tree.  Its filename was
     mm-damon-sysfs-support-lru-activeness-based-damon-filter-setup.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/sysfs: support LRU-activeness based DAMON filter setup
Date: Thu, 12 Nov 2026 21:17:09 -0800

Support DAMON sysfs interface based setup of DAMON_FILTER_TYPE_ACTIVE
type DAMON filters.  For that, wire the type with a new user keyword,
"active".  Users can set up the new type of filter using the existing
DAMON filter setup interface with the new keyword.

Link: https://patch.msgid.link/20261113051711.89274-4-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>

 mm/damon/sysfs.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/mm/damon/sysfs.c~mm-damon-sysfs-support-lru-activeness-based-damon-filter-setup
+++ a/mm/damon/sysfs.c
@@ -1011,6 +1011,10 @@ damon_sysfs_filter_type_names[] = {
 		.type = DAMON_FILTER_TYPE_HUGEPAGE_SIZE,
 		.name = "hugepage_size",
 	},
+	{
+		.type = DAMON_FILTER_TYPE_ACTIVE,
+		.name = "active",
+	},
 };
 
 static ssize_t type_show(struct kobject *kobj,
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

