Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942505;
	b=D0Oegx4z+vXHFim5RhhqwVVQW1AIgjWn55WY38WdSfMlCxJIO0P7to7H9DnQQAQmUQ/P
	 gzAHKGOKoxs/2I8yoBdjFNVaJBI1Tye4zmZZTb3aqM7/TaaSXAeV2IWIrWfPsTlI/fGW3
	 fGlkYcOzrosBlYfhlRQH9fQYSfXAUBluxNGZWQDkynwMMk84Ax64kb+KSHMDrJ/jNg6jo
	 PJ6HMVi4/I8KayEcRTQWqGMh/jAda9Hn/jpDb0j7JxN171C+8gyA1IiByQyy3OZPmyRqp
	 6q0CJFrsiFgOWd0c8gu22Uo6H4zheo0sTas/QQ+8HNXukdLqkdiVo4TRwXSmNIoqkYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942505;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=hOiqeXHNNJEvc5WvzP5qDVVA0i/XBT9RwP4yj6CykaY=;
	b=X64jSEmsFzMz6MhInifiMrspXzC72xP90ETbMt7wP7eoba861naa1LAVUQo18Z9J1eZw
	 t/aoY2HQrULpTOgyy120n/cJIUfWEGJUn6DSr5I0MhcJUgJnxjtUeiW1tnfvhSEjvzvGu
	 4W5qX57C2lWULJJUnNNPlOsckK++CY0uwvVTn4DwDAnhKWVF0VXqcKen8JAosd80fw5Jx
	 IdB0SI/UQ1bzoaEkjT6SIrPI95fOQos1tlTO25XFqw8H32HTe6oGLPguDImqV7FmIrTay
	 PTQFeuW4RxQkDCzmaiInZbBA/usfUOi4+X2qPDi2JDvjUwkrsnEgRIfq92EXwE6lYmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="F+/9Qv6s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAAF606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=F+/9Qv6s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04A341F0092B;
	Thu, 10 Dec 2026 22:41:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942505;
	bh=hOiqeXHNNJEvc5WvzP5qDVVA0i/XBT9RwP4yj6CykaY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=F+/9Qv6sKTfMvzC6gmDMtFsBvNC74FNJzO8Cd8PjbNGbNQpb6ARpIYEeRvXA4E7j4
	 3+U7eT+3I8MlfH5ozhHFDq4yyAS4xyMFGyi4kDPiMXHoZcKeaSKerLhj5esB9/iCwi
	 oGxOg+GLLJMIsQfIXBEovYUDyhp20AT4OPHBuYtI=
Date: Thu, 10 Dec 2026 14:41:44 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,
	rdunlap@infradead.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,corbet@lwn.net,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-26-sj@kernel.org>
References: <20261124153636.91854-26-sj@kernel.org>
Subject: [merged mm-stable] docs-mm-damon-design-update-for-user-report-support.patch removed from -mm tree
Message-Id: <20261210224145.04A341F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/mm/damon/design: update for user report support
has been removed from the -mm tree.  Its filename was
     docs-mm-damon-design-update-for-user-report-support.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: Docs/mm/damon/design: update for user report support
Date: Tue, 24 Nov 2026 07:36:31 -0800

Update DAMON design document for the newly aded user_report type data
attribute reports.

Link: https://patch.msgid.link/20261124153636.91854-26-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>

 Documentation/mm/damon/design.rst |   15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

--- a/Documentation/mm/damon/design.rst~docs-mm-damon-design-update-for-user-report-support
+++ a/Documentation/mm/damon/design.rst
@@ -382,12 +382,25 @@ can generate and submit reports of the g
 submissions could be done automatically by the kernel or manually by the user,
 depending on the type of the report.
 
-For now, no report type is supported.
+Below report types are supported.
+
+- ``user_report``: User-provided report.  To use this, the user should set the
+  address range of the memory to report for.  This type of report is not
+  automatically generated and submitted to DAMON.  The user should manually
+  generate and submit each report using the interface.
 
 The data attribute probe supports the reports.  The probes can be configured to
 hit for a given memory region if a specific type of valid reports that are
 associated with the probing memory exist in the reports queue.
 
+For example, users can run DAMON in the classical page table accessed bits
+based access monitoring.  In addition to that, users could find hot data that
+might not be able to found by DAMON.  DAMON might not able to find that due to
+limitations in page table accessed bits or its overhead control mechanism.
+Users may be able to find that using their access to workload source code,
+experiment results or other tools.  Users can complement monitoring results by
+feeding the information as user reports.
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

