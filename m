Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942502;
	b=nHnix/TiIVpYGpxzjiv1nKx+Ks6qSqy8uhzdUE7tU8saoinZwIch95jepHLSuljWZZw/
	 mS8a1P/xn3g3gpVGzyg5S6Sn0cO9wacdr4VzG/vw6YK3mLJ7mNkKNcuM2ZCrlGJCBCGN+
	 Bcrw6/MbWbCfXR/0ddvGFZKlocpW+l0s70p+slEyqwPEmSwcYpn4xBHxvTy2Zy1BRNsUY
	 0/3aKVxqIQ9doFGvWzCVi5AP4arGWSvQanKgM8kmxRFqOpqDBYWFPfmieax2uszQZ9fvg
	 2TwAln0JaKnXZGyyNigjAKkNCFOpBHn0SfKD9iIQt1rHeC1eZRNmQ1olvWHejnEhx4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942502;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Ech1c3yWXEj6zBMkCwwNCYdNKOxvf25i7aVGX8gHf1Q=;
	b=VbDZ/QL898H1Y94aZ0GQdx2VK8fj9yAZj6sRLqlKOJSlq6iTcBjlQeNCvqwuOjhK1Tap
	 LnDaQVvVlCxtGVF4dU9wX5LS4k/eV/vvvkQXjLrewxgy8mTEpAXHVFB7xdGAqr+GyFeG0
	 HUWzX4+HVtj5DpQ4oZs7XyYxAqfuS71QAte5LESBzWGWJdwrYZsJyngkaaMrfomJfI5MO
	 edQIHwEby8at+q+WHqH+F3b/ipUzXIunKrOoMnyBNks8+dWOPbZH1x0l2p8XT589l2i/0
	 eEVAGKUfFmoCV+YIWpLfdtDBNl5XezrbqvIE2dF4OCzg6x/li9JGo8eOK+xcN8w/4fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jbC7cLtz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6892606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jbC7cLtz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A046F1F0092B;
	Thu, 10 Dec 2026 22:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942502;
	bh=Ech1c3yWXEj6zBMkCwwNCYdNKOxvf25i7aVGX8gHf1Q=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=jbC7cLtzK6jpPV37AhIYh7fr3XxPO0a+yl+W5rbkApzpj8DeqdYwDyoCSmEioOmb1
	 GqC4Om2ZA0uDWw9zx89qpLqKocR9PlRSKs7nIdbiumxBp+PuwYYxMEVd45im2aTEV8
	 rkl7mvSFEzo6nQRlHOAPVHV5ZvwfYUiYaxNi34wQ=
Date: Thu, 10 Dec 2026 14:41:42 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-24-sj@kernel.org>
References: <20261124153636.91854-24-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-sysfs-implement-submit-command-for-report-producer.patch removed from -mm tree
Message-Id: <20261210224142.A046F1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/sysfs: implement submit command for report producer
has been removed from the -mm tree.  Its filename was
     mm-damon-sysfs-implement-submit-command-for-report-producer.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/sysfs: implement submit command for report producer
Date: Tue, 24 Nov 2026 07:36:29 -0800

Let users manually submit a report of a data attribute for a given
address range of memory.  Let producer_state receive "submit" input for
that.  For the input, generate the report based on user inputs that are
written to the appropriate sysfs files and submit to DAMON using the
core API, damon_submit_report().

Link: https://patch.msgid.link/20261124153636.91854-24-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: Lian Wang <lianux.mm@gmail.com>

 mm/damon/sysfs.c |   19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

--- a/mm/damon/sysfs.c~mm-damon-sysfs-implement-submit-command-for-report-producer
+++ a/mm/damon/sysfs.c
@@ -3107,13 +3107,26 @@ static ssize_t producer_state_store(stru
 {
 	struct damon_sysfs_producer *producer = container_of(kobj,
 			struct damon_sysfs_producer, kobj);
+	struct damon_report report;
+	int err;
 
-	if (sysfs_streq(buf, "on"))
+	if (sysfs_streq(buf, "on")) {
 		producer->enabled = true;
-	else if (sysfs_streq(buf, "off"))
+	} else if (sysfs_streq(buf, "off")) {
 		producer->enabled = false;
-	else
+	} else if (sysfs_streq(buf, "submit")) {
+		if (!producer->enabled)
+			return -EINVAL;
+		if (producer->report_type != DAMON_REPORT_TYPE_USER_REPORT)
+			return -EINVAL;
+		report.type = DAMON_REPORT_TYPE_USER_REPORT;
+		report.addr_range = producer->addr_range;
+		err = damon_submit_report(&report);
+		if (err)
+			return err;
+	} else {
 		return -EINVAL;
+	}
 	return count;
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

