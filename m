Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942447;
	b=IJFdg7Ng62h9jrw41aJj5fpOIDKFV3RUoaBqZNcIacnwfhCB5nUR1npzXCXocsBovbGQ
	 jZyg/BdBKFSLaBvAzwLY19LblSHkKI9VBTe/PDgG9BDEnYPzOanMcEDk6EeUygm5YzX8q
	 ESUSjMTMsTTWdG7e60i07A6dpQqD1ZPwl/iAP525sEPFFuYbuMr4NJOxHM/ARV8dCNkt1
	 KBhHM2yTGtQ2ujIKYHAviUiPjpydz6Po/zWCyqpNDxa3GvHN8s1z8dq5RNhQIiK6bskd0
	 StqvKLk4yoXCttIJ8p8Vniy4jENKtm5p/l/PnuddiSvoe0Ua+E1tXp+O5avtcl8LnmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942447;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=OYMVimkU7mLbbMscsGQZGRxcd/3OTF4HrcPvltufJ+g=;
	b=cjI9cuo8Il5Ao7t33G+SpMWMtyyfAo1an8nQBoTysh0lK4Iq9ZTB+gc0JYlEnFcPaPWo
	 n++0Km5zjE6SdKEIDrTwBDRcHMLFeeWurFdn366McojqyqtkMg0Q4VUutu9hxE5IBiCDQ
	 Lk/9LT/z0SEGMU/N5e/EMM7U5agO0mpiXI0PuMROGvX5C8J2a9h9WvHPwoh/DMCd58nmA
	 s8JJMlZCV7MeSurpb1AfRy7H8O1q1RquH8XAulMjiVAP9+7PpwmswRNs/ER+E3qn+YTvu
	 szVlGrRJlcH5bWHoAaP7iDNSV+ALmqXHG+CygkREj0ej3NPlNyYRUBdQW2pvilhzeLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AiexfWAv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A64E606A327
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=AiexfWAv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7D831F0092B;
	Thu, 10 Dec 2026 22:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942447;
	bh=OYMVimkU7mLbbMscsGQZGRxcd/3OTF4HrcPvltufJ+g=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=AiexfWAvGx4MJ6JZ0EgIpIU+AJY4DVCYNeKVZr/lDeELiL9XJfJLoQRVJHFWBJgyl
	 9EliqlCXwwJF9jEYiX60UwOmVfMVxLl+HF+ExVtdwDtgdT/HUvLTglua9nHyZKSLUK
	 9jQCCueHt5sAA19eudgZDUirzUgHcQS+C1QXuMBE=
Date: Thu, 10 Dec 2026 14:40:46 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,
	rdunlap@infradead.org,david@kernel.org,corbet@lwn.net,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124160124.93482-4-sj@kernel.org>
References: <20261124160124.93482-4-sj@kernel.org>
Subject: [merged mm-stable] docs-mm-damon-maintainer-profile-drop-scm-trees-section.patch removed from -mm tree
Message-Id: <20261210224046.E7D831F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/mm/damon/maintainer-profile: drop 'SCM Trees' section
has been removed from the -mm tree.  Its filename was
     docs-mm-damon-maintainer-profile-drop-scm-trees-section.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: Docs/mm/damon/maintainer-profile: drop 'SCM Trees' section
Date: Tue, 24 Nov 2026 08:01:21 -0800

Right after 7.5-rc1, DAMON will onboard the mm-next transition [1].  The
major change is that it will use damon.git [2] as its SCM tree.  'SCM
Trees' section on the maintainer profile document will be outdated.  The
updates for the new process would make the roles of the new trees clear.
Hence 'SCM Trees' section would be no more necessary.  Remove the
section.

Link: https://patch.msgid.link/20261124160124.93482-4-sj@kernel.org
Link: https://lore.kernel.org/bed81e01-7303-4957-bd7d-38e3a094e96f@kernel.org/ [1]
Link: https://git.kernel.org/pub/scm/linux/kernel/git/mm/damon.git/ [2]
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: David Hildenbrand <david@kernel.org>

 Documentation/mm/damon/maintainer-profile.rst |   20 ----------------
 1 file changed, 20 deletions(-)

--- a/Documentation/mm/damon/maintainer-profile.rst~docs-mm-damon-maintainer-profile-drop-scm-trees-section
+++ a/Documentation/mm/damon/maintainer-profile.rst
@@ -18,26 +18,6 @@ the reason and what baseline is used.
 
 Patches should be posted to the mailing lists whenever possible.
 
-SCM Trees
----------
-
-There are multiple Linux trees for DAMON development.  Patches under
-development or testing are queued in `damon/next
-<https://git.kernel.org/sj/h/damon/next>`_ by the DAMON maintainer.
-Sufficiently reviewed patches will be queued in `mm-new
-<https://git.kernel.org/akpm/mm/h/mm-new>`_ by the memory management subsystem
-maintainer.  As more sufficient tests are done, the patches will move to
-`mm-unstable <https://git.kernel.org/akpm/mm/h/mm-unstable>`_ and then to
-`mm-stable <https://git.kernel.org/akpm/mm/h/mm-stable>`_.  And finally those
-will be pull-requested to the mainline by the memory management subsystem
-maintainer.
-
-Note again the patches for `mm-new tree
-<https://git.kernel.org/akpm/mm/h/mm-new>`_ are queued by the memory management
-subsystem maintainer.  If the patches require some patches in `damon/next tree
-<https://git.kernel.org/sj/h/damon/next>`_ which have not yet merged in mm-new,
-please make sure the requirement is clearly specified.
-
 Submit checklist addendum
 -------------------------
 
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

