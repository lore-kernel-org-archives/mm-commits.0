Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942486;
	b=4mkFFdEhUHZ9BGb7dvPAcSkONF+epABxmXR+cXypSSP99ni6syt971n9qWct7/2b6zoM
	 0KgWtZ4AsHgoegIvL/uM/ZDeV9G0AkXew18/4eWUvOYuWYt0G3ObeLpX3ERvh0fNwg4a4
	 m8+tCfhus3YDzYDbuynd8QViYRQFlTdVrsyYknMle487DOAQPXaJhEix4UbHnrVrS9Gvc
	 dLiAhQ6jXvNTXTOfzqCnSsnCNu6m0Ws4MFPzLmZ2fmCIxyif27XZXmGvPhOT8maN2N2nN
	 MWPTAA0MRI3L1TMnqG+dKagOuuG7y0K6L/YHypIloGzVA/TJBHXBzRs89yLx3rJpSkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942486;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=hwH91soPyM+iJepP6DVnT3nEy6FafZaj30YkvN/WrNk=;
	b=VW2SkRFbLZn2C/pGBHZKsGRrmVkAHnqLqE1lBq0YiC5IHqy5nV+xHUHEkWVoeajU12si
	 6o7DXhh+AxSDfo+gsmT8rQMedlkqfyH08EVQXtUxlthpfxLxYPTNwbAJdOrN8cwqTXD/M
	 N05bUqYlXN0YfN00Z70ZOczdIdL+uSxzevUPZbeQw2coFLBVXNdR+qDlHhq2EQqDxHPF7
	 WCZLWdOugyaMUueUITqZsKj26e1ifvj2xzU3ml9kQBZIBXmogMmOsVZV1MBqjs3s3kThv
	 31CzZq4ED9YUZwvsKD37SY9XKG0YWOdr6aipoBssHyHy6l4Zmlubego1IOUhAR9MOJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gSgqDcsK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFB3606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gSgqDcsK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 272D01F0092B;
	Thu, 10 Dec 2026 22:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942486;
	bh=hwH91soPyM+iJepP6DVnT3nEy6FafZaj30YkvN/WrNk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=gSgqDcsKQvKcs7w49VmshybddNiB18amqgP0zZaI6C9hNE1kzcnj6UB/iB6RmioBB
	 cB8QE+mPnU1/uzWeABEAyI9abiVndLjTIltYIGbCYRkAKH3mmhFKGSS9vzUA4JUZgX
	 F8j6PrAYPvZWLA5F7jzKkUhF85RK9hp8G6m95iFY=
Date: Thu, 10 Dec 2026 14:41:25 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,
	rdunlap@infradead.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,corbet@lwn.net,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-10-sj@kernel.org>
References: <20261124153636.91854-10-sj@kernel.org>
Subject: [merged mm-stable] docs-mm-damon-design-update-for-report-system.patch removed from -mm tree
Message-Id: <20261210224126.272D01F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/mm/damon/design: update for report system
has been removed from the -mm tree.  Its filename was
     docs-mm-damon-design-update-for-report-system.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: Docs/mm/damon/design: update for report system
Date: Tue, 24 Nov 2026 07:36:15 -0800

Update DAMON design for the data attribute report system.

Link: https://patch.msgid.link/20261124153636.91854-10-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>

 Documentation/mm/damon/design.rst |   26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

--- a/Documentation/mm/damon/design.rst~docs-mm-damon-design-update-for-report-system
+++ a/Documentation/mm/damon/design.rst
@@ -356,6 +356,32 @@ monitoring.
 Refer to the :ref:`admin guide <damon_usage_sysfs_probes>` to know how users
 can use the mode.
 
+.. _damon_design_attr_reporting:
+
+Data Attributes Reporting
+~~~~~~~~~~~~~~~~~~~~~~~~~
+
+DAMON-external entities such as other kernel components and users may have
+special data attribute information.  DAMON provides a system that let them
+report such information to DAMON.
+
+DAMON provides the kernel API for submitting a report of data attribute
+information to DAMON.  A report describes what type of the report is,
+representing the reporting data attribute type.  A report also describes the
+address range of the memory that the report is made for.  Depending on the
+report type, the report can have additional information.  The report is saved
+in DAMON's internal queue.  The queue is automatically managed by DAMON with
+its best effort.
+
+DAMON provides the user :ref:`ABI <damon_usage_sysfs_reports_producers>` for
+configuring report producers.  Each producer is configured for a specific
+report type.  Users can dynamically enable and disable those.  When enabled, it
+can generate and submit reports of the given type.  The generations and
+submissions could be done automatically by the kernel or manually by the user,
+depending on the type of the report.
+
+For now, no report type is supported.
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

