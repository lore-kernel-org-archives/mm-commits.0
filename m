Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942334;
	b=pONVOn9uMrxokZURc8jFh5eLVMbZuZCySRIYtBFaTqn4UVFVUa2AgNu9UxLvSZzEhm2Q
	 lf5n0xNM6VgJQkwd3gfrnJ3gR8SajPqxJ6TJ02JlYrpMIYGG2evmKxEgzD9brnbeVZjL4
	 QVa6LhMfNwXohDhnK73iJfc346FAE55V3LWTdsCiTKtBk3Tnbot1i6ncDGnvNDToBTtft
	 Md7um5YX3KCOjbGfPJsmfyu8HCLP6qJdAAm43FZBuzZogmyw3UPLDXU6FlKHjvodLtWi8
	 WpQj3PK316o1ykoJ+WbsjQs3YmWu8YuePdOVPn5EGGATPHOhpQuYuaKGIHeMmUQq8Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942334;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=EIsr9tvuJTLd446V4a8kestOVs7xPdv9JmbRePu1on0=;
	b=cV5z+1beW0WGGG7Kl1ONGm8U6L18cinNIemKfZFxMSL6AfY/fcVihQ2boh25D0OZ/69+
	 WeCXKWaTYEq+/0bVUmthAy9XCVntGyYoFVv7xVifcp05HZwJjPEdZCR5qw1keFmXRl7D+
	 rti+g3pBxzBF9YJ7u3g8SvJtmyQiV1MWutSAPAfTWGI0o1Bkt4CCsgDrYhj1t9MUeJxId
	 QxBjToHlZEuS6AlzLWjM7a76lHh2WQd/H4LFsVMdQ8En1UxrJwWzZkERBFOtGknrR9F4q
	 BLd0uwpzQ1XfOttD05tNSBEKZ1719ya2ePLkC+izzTBoIACzNfm6Rvtzadz4CAnKZiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JN6nY7Xn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3DD8606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JN6nY7Xn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90A2F1F0092B;
	Thu, 10 Dec 2026 22:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942333;
	bh=EIsr9tvuJTLd446V4a8kestOVs7xPdv9JmbRePu1on0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=JN6nY7Xn6lZZiAz24Zf+IcrysAm9T5IEgSDhW+2zKy4wCfLU2jMziZ/Q9c1mCE5qF
	 3blp2T7DX2K3jN1B+dzRLMnBtlNhhgGXLU7XQjIvQdGJrxT8bb5pO0G1RtddHpF/V+
	 jP0ZI4zPhmLXG2p2nXxJndp8k1lFim//NbiRnVjI=
Date: Thu, 10 Dec 2026 14:38:53 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261113051711.89274-3-sj@kernel.org>
References: <20261113051711.89274-3-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-ops-common-implement-damon_filter_type_active-operation.patch removed from -mm tree
Message-Id: <20261210223853.90A2F1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/ops-common: implement DAMON_FILTER_TYPE_ACTIVE operation
has been removed from the -mm tree.  Its filename was
     mm-damon-ops-common-implement-damon_filter_type_active-operation.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/ops-common: implement DAMON_FILTER_TYPE_ACTIVE operation
Date: Thu, 12 Nov 2026 21:17:08 -0800

Implement DAMON_FILTER_TYPE_ACTIVE operation.  Use folio_test_active()
to show if the folio of the given memory is on an active LRU list.  The
implementation is made on ops-common, so both vaddr and paddr gain the
support of the filter type.

Link: https://patch.msgid.link/20261113051711.89274-3-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 mm/damon/ops-common.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/mm/damon/ops-common.c~mm-damon-ops-common-implement-damon_filter_type_active-operation
+++ a/mm/damon/ops-common.c
@@ -574,6 +574,13 @@ bool damon_ops_filter_match(struct damon
 		matched = filter->range_min <= folio_sz &&
 			folio_sz <= filter->range_max;
 		break;
+	case DAMON_FILTER_TYPE_ACTIVE:
+		if (!folio) {
+			matched = false;
+			break;
+		}
+		matched = folio_test_active(folio);
+		break;
 	default:
 		break;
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

