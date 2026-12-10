Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942487;
	b=d1DR9k6DH0y0t4GqHqpX9UveMppj95tZME3vzWQ3VdD3SUqS5E31xNVSoc3KquXIVViF
	 tRt49U8RtLjgNflf4xSiVRKGBmf8fdHQMHxGr+pnOfdvzkpOY4T/s4+CQ06OQOLSKg73m
	 Gg9Qy0LbUSyMxU/OuaSawObFrJcxtQ2p5jj6YGS3ow6ECqkZK+8q7P/TUYYufK4x7Ezgs
	 rXjn34Rysq5Sy+PxVutzEJBDcHRlCnlDghRKmzEydJZW+Q5Mf1mEcQOvZmXToBCQHsUm3
	 U+zJu3FeaaFVwYTHe9ev2qtX3S4HXWGiodW29AlgLxsOGnytmjtJ8Ssr0ZHvP4CQkTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942487;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=K5FrwZWdHr4m+IDIIcRXv2Jny2SWhXlM77MtQ9gcQfk=;
	b=3IKlBrZ/1QlP33GtExt8FkXfNfkHIlZcaSHH2uLmvuF7UKak4PRjqO5CvBYHm68A/CVo
	 cQETo4aZXX35MHjaMW9u12JPWJG5PC/DSTzI4HfAjpK710XYsHDg7XutMqYdmIgu85+1l
	 qyBH3bS4sXX/2DLXZg7igQevHZY01c4rsx7WbhNqKa00vKmg2MyXJE0jzn6GLnVtV51D/
	 QipRK3PhTNvQ+BItBsqYaOnsLmDoTz0WT3jRCCKfUbkCvoC8pfR2L8Byve2iyVFVT+6+m
	 /diIbP0ceLciiDZos6HuZDJ93vZ9gbBgoMSb+78lgj3x3xlTujHCM1DI58j4UpUPxtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gWwG0ANF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A9F606A329
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gWwG0ANF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 526491F0092B;
	Thu, 10 Dec 2026 22:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942487;
	bh=K5FrwZWdHr4m+IDIIcRXv2Jny2SWhXlM77MtQ9gcQfk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=gWwG0ANFfNIU2ItcwKAblBo2zAQa2xMuXkqIMVfP/Puu/UmWVtfxD8YohUyIRJ8hu
	 pW1+zqLYd2OD1YYwmGpidP25ST21BSFadLrXhGyND1ebO6FG9m34dZSnoD8BD6a4lw
	 hxojDYk7iULA2hPMXHUkTCvtLZy1QNa0Kj8nsjwU=
Date: Thu, 10 Dec 2026 14:41:26 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,
	rdunlap@infradead.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,corbet@lwn.net,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-11-sj@kernel.org>
References: <20261124153636.91854-11-sj@kernel.org>
Subject: [merged mm-stable] docs-admin-guide-mm-damon-usage-update-for-report-producer-sysfs.patch removed from -mm tree
Message-Id: <20261210224127.526491F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/admin-guide/mm/damon/usage: update for report producer sysfs
has been removed from the -mm tree.  Its filename was
     docs-admin-guide-mm-damon-usage-update-for-report-producer-sysfs.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: Docs/admin-guide/mm/damon/usage: update for report producer sysfs
Date: Tue, 24 Nov 2026 07:36:16 -0800

Update DAMON usage document for the newly added report producer control
sysfs files.

Link: https://patch.msgid.link/20261124153636.91854-11-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>

 Documentation/admin-guide/mm/damon/usage.rst |   35 +++++++++++++++++
 1 file changed, 35 insertions(+)

--- a/Documentation/admin-guide/mm/damon/usage.rst~docs-admin-guide-mm-damon-usage-update-for-report-producer-sysfs
+++ a/Documentation/admin-guide/mm/damon/usage.rst
@@ -118,6 +118,10 @@ comma (",").
     │ │ │ │ │ │ ...
     │ │ │ │ ...
     │ │ ...
+    │ reports/
+    │ │ producers/nr_producers
+    │ │ │ 0/report_type,producer_state
+    │ │ │ ...
 
 .. _sysfs_root:
 
@@ -732,6 +736,37 @@ Please note that it's highly recommended
 <https://github.com/damonitor/damo>`_ rather than manually reading and writing
 the files as above.  Above is only for an example.
 
+.. _damon_usage_sysfs_reports_producers:
+
+reports/producers/
+------------------
+
+Under the `admin/` directory, ``reports/producers/`` directory exists.  This
+directory is for configuring :ref:`DAMON report producers
+<damon_design_attr_reporting>`.  The file below exists in the directory.
+
+``nr_producers`` file is for generating report producers setup files.  Writing
+an integer ``N`` to the file creates the number of directories named ``0`` to
+``N-1``.  Each number-named directory is for configuring each report producer
+and called "producer directory".
+
+reports/producers/<N>/
+----------------------
+
+Files below exist in each producer directory.
+
+``report_type`` file is for setting the type of the report to produce.  Users
+can set the type by writing the type name to the file.  Reading the file shows
+the last successfully written input.  Refer to the :ref:`design document
+<damon_design_attr_reporting>` for the list of supported report types.
+
+``producer_state`` file is for reading and updating the state.  Reading it
+shows ``on`` or ``off`` if the producer is enabled or disabled, respectively.
+Users can write below keywords for the producer to the file.
+
+- ``on``: Enable the producer.
+- ``off``: Disable the producer.
+
 .. _tracepoint:
 
 Tracepoints for Monitoring Results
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

