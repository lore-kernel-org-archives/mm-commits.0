Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942506;
	b=LDSz9jWB00gcTMjc68CaJEwV8f1ZNok0Px8hfr5Uv3umV2fLa01HnmqJxXNILqdZs6G7
	 JRkDbnipdF9MT+6gRsvAO5/XUNwCm6a10euoFVr4useaqABnE0ikMsFGR3ybYJIOEn1AY
	 BXHAnuvKflh+P1lJw9kWgNjckvVLv8Un3/5vcL2SOai9bctJkqeOO27cZIdIRmsl+YA9H
	 o3nQwOacvI8Y33iyB0Rl/ZGKbHeFSsOz+5HmBhyJ4JGrcQXbQizOOm9ZWdWK4bB/gRW9j
	 OqTDGglAKfFqjQ5uDD719EPfJzVZTKkcg90/5dLZ5PFuAAYPAuABECbOA4+w31vBDOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942506;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=HpAq3kuAyok6o51We78LCw5juQxQBu26s3CnmbOsXQg=;
	b=JOGl42m+olw7kBJxjkhWarrsBto36EKRx5yJM2Q+qEq9SAB/Vt1aucW3PJ+bPjczDKSf
	 m+g+a1kkHnPbh5L8sCBsQQbPcXVR5keYYl+/D7kyWEfe71tTNsqJWCJHo3zv0LOjOFxts
	 Pz3JNcS9kV83rtuwSoCrmyD2Z+xNaREcxoE0oz89IRgL0fxiW40alZMo4Y7ptY2lAe1Sz
	 d/Q8k7z0XlxZvAHoki+acBDr4EIdUkzcWadzLtLTinn4mEPcQZo03sc7gZccEIVyj3r9y
	 6B0LpEalDx0ax0mPtNp9Pv/ctRvzk5DVEDxZVCIJV65JsqbhLC/n9/fHY1w1lWncInw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="mUF/INFq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F0A606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mUF/INFq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 310861F0092B;
	Thu, 10 Dec 2026 22:41:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942506;
	bh=HpAq3kuAyok6o51We78LCw5juQxQBu26s3CnmbOsXQg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mUF/INFq2Z1LlADrGBdt9Z74EJo8EwrO3zDHWkrWur1eif/X+SAmlyRz/4Aiv/aNm
	 3yNlrBE5iV+E5zbI2b4SmOvEom1VdjCM2pomGERHIZJ6sB55SryrQtvJevcBj7OW0j
	 sgDCZTQHdO01rkLV59w5BSYz+sRbb0PvpQBuT+54=
Date: Thu, 10 Dec 2026 14:41:45 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,
	rdunlap@infradead.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,corbet@lwn.net,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-27-sj@kernel.org>
References: <20261124153636.91854-27-sj@kernel.org>
Subject: [merged mm-stable] docs-admin-guide-mm-damon-usage-update-for-user_report-report-support.patch removed from -mm tree
Message-Id: <20261210224146.310861F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/admin-guide/mm/damon/usage: update for user_report report support
has been removed from the -mm tree.  Its filename was
     docs-admin-guide-mm-damon-usage-update-for-user_report-report-support.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: Docs/admin-guide/mm/damon/usage: update for user_report report support
Date: Tue, 24 Nov 2026 07:36:32 -0800

Update DAMON usage document for the newly added user_report type data
attribute report support.

Link: https://patch.msgid.link/20261124153636.91854-27-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Lian Wang <lianux.mm@gmail.com>

 Documentation/admin-guide/mm/damon/usage.rst |   11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

--- a/Documentation/admin-guide/mm/damon/usage.rst~docs-admin-guide-mm-damon-usage-update-for-user_report-report-support
+++ a/Documentation/admin-guide/mm/damon/usage.rst
@@ -120,7 +120,7 @@ comma (",").
     │ │ ...
     │ reports/
     │ │ producers/nr_producers
-    │ │ │ 0/report_type,producer_state
+    │ │ │ 0/report_type,producer_state,addr_start,addr_end
     │ │ │ ...
 
 .. _sysfs_root:
@@ -770,6 +770,15 @@ Users can write below keywords for the p
 
 - ``on``: Enable the producer.
 - ``off``: Disable the producer.
+- ``submit``: Generate and submit a new ``user_report`` type report, if
+  ``report_type`` is ``user_report``, and the producer is enabled.
+
+``addr_start`` and ``addr_end`` files are used only for ``user_report`` report
+type.  Those set the address range of memory to manually report .  Users can
+set the start and end address of the address range by writing the addresses to
+the files.  Note that it is open-end range (``[addr_start,addr_end)``) and
+therefore the end address is exclusive.  Reading the files shows the last
+successfully written input.
 
 .. _tracepoint:
 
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

