Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942498;
	b=mkExvCz3io6HWHJwdLbBmUFCsmdmlTZHZ1Mj6hQy30ddD3nIrYTp80p0IVUBR+sFDCEq
	 mV5W403oyBrkVAUQ54Wl0EnzTb00+e/aChNKGh8aW44y337J8edprCne0/ljkXjbCt3fb
	 LRxMYseYwXk3ZdamfPZbfTcnYZGJ/8Cclb2wXEFbU1CgBh9wgYmolNVQbdCC2CT8tLZ+5
	 CY9RlGUCCa4JN+vn06/1zz3mYEhza28+94GOYSsn1iARbsP0spIeiEByUn2Tt/5fhdWkl
	 kgZkAFPQZ0VPd4BmDb9sPo6iLqkO0wyw2+2I7SfVRvsfGjwoGB1iB9iSAy4/6JO0d/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942498;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=l62hB/9CYLCtBnUvH/LyOK2m5p8ggb6+vT6//Quq/MI=;
	b=hI/Y0Ehd3b8yNgvRmCYhECks6YTJNPhHoAxmBUrbTLe6FWIElz0ldfajKgS1VivvSAK+
	 2OQxKjp+wkGF53RBtAozxlWu7X/uJ3hld8VKvNAb6hE5Hw5wEQcgQQ3hvzH4P+XlyPqZg
	 ST1gREnnqBdaN/0nby8UK16UhBoUR4JCKZh+PBlsUKFLCwCLGYbszW3IEKlv2E5997naM
	 AG9ah1L1Zm0hgaKypblCi8SUkglkrj61q4DQ8KHM8D0gYuw/t/fflIHrsR2B8Bs3OEzts
	 nzz6A4IOrxNcyJWvlxeNSipgb2/YMY3KjYUaxytcg9GlZF2GzFsszfheZKXSQW9FYDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=eR8zz1s+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D3CD606A327
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=eR8zz1s+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E40FF1F0092B;
	Thu, 10 Dec 2026 22:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942498;
	bh=l62hB/9CYLCtBnUvH/LyOK2m5p8ggb6+vT6//Quq/MI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=eR8zz1s+ALQyTmA5GtlenFNu3bVVLfkylpe5Rv5d7CvIN8m7qrfbUV7xFPIv0aelR
	 C5ZFUghicKEkB1OkMX/9+cfMAt8drIcpfu5cyKIHf2zAC2Hq0ud/qWDWPUq0fIkpSq
	 hdb8UIFryr3+I3vcfArZzn9onRa3JuBpxqn02oic=
Date: Thu, 10 Dec 2026 14:41:37 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-20-sj@kernel.org>
References: <20261124153636.91854-20-sj@kernel.org>
Subject: [merged mm-stable] docs-abi-damon-update-for-report_made-probe-filter.patch removed from -mm tree
Message-Id: <20261210224137.E40FF1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/ABI/damon: update for REPORT_MADE probe filter
has been removed from the -mm tree.  Its filename was
     docs-abi-damon-update-for-report_made-probe-filter.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: Docs/ABI/damon: update for REPORT_MADE probe filter
Date: Tue, 24 Nov 2026 07:36:25 -0800

Update DAMON ABI document for the newly added REPORT_MADE type probe
filter support.

Link: https://patch.msgid.link/20261124153636.91854-20-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>

 Documentation/ABI/testing/sysfs-kernel-mm-damon |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/Documentation/ABI/testing/sysfs-kernel-mm-damon~docs-abi-damon-update-for-report_made-probe-filter
+++ a/Documentation/ABI/testing/sysfs-kernel-mm-damon
@@ -233,6 +233,13 @@ Description:	Writing 'Y' or 'N' to this
 		hitting the probe for the memory that satisfies the 'type' and
 		the 'matching' of the directory.
 
+What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/monitoring_attrs/probes/<P>/filters/<F>/filter_report_type
+Date:		Nov 2026
+Contact:	SJ Park <sj@kernel.org>
+Description:	If 'report_made' is written to the 'type' file, writing to and
+		reading from this file sets and gets the 'report_type' of the
+		reports that this filter is working for.
+
 What:		/sys/kernel/mm/damon/admin/kdamonds/<K>/contexts/<C>/targets/nr_targets
 Date:		Mar 2022
 Contact:	SJ Park <sj@kernel.org>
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

