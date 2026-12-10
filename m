Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942499;
	b=QIxj4ATNvqZ32rFAe7WuctTS08Lgp6TqDTK6FczN96tDIBmEBL7YLgyd6fGjAUDW393V
	 +tFBEZlqOiFRbgWpb8u5I0oqDJgHHifY5A9k2KC/Qx37u+FqEUsCzemtgGK3GT0SmWCuF
	 p9+iah5w/HmQ9ljI3Ds4TxLuXVJqPWmvUVJaAxl0LncRcFhKKWwsOnl8DXtX8qyDlYJlV
	 sTl+ea8RONvmaksMr32QKmmj/Y4j6k8xhvVg7DmpxcDxe1aBaWpHniHtaEW6+66YkNP5o
	 1RuKLVUIOfuI5Q0sz0PGKTSxM4z67Kf8F+2vGXXisfljUesAG7aHRTAbkpP/MHuyGtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942499;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=gEsCPXNzKVMBDTnzmf6BaiHcBIUkg3F849Ezg+utCqg=;
	b=RFREq2VXLtytH6QDDwH0YYODSFAYKXDr16uEC0k29oRYcq8yUtvZ0Xwmdk9hEfCgK/7l
	 fKHXdLJ06hdtSTQGgZ3aGFEv+jQmfwn7ZbRNshKbC5qjrF7Hk3Kc3q2yzn+gcLGBC7ZFz
	 EL1D8drpOIrpSgTxFDdehY5t/4X1X2VZHE4TBm5LzXDw4ydvBj7O8+hLwXzEifoTIxFaq
	 Uv3QDobAtS1knyc8upbLooJLIOkcA4zJF13hyU9yjkJqT2AzW5j2PQmBrOaUsymBFOjIm
	 Nytn0Slp+IX3zB4tkbnJg6kpRxh+NFNelCvFlHwtf8lLkadIBfYPCSIFpd7MFD4bboA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oAJJKkq8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57505606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oAJJKkq8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F51D1F0092B;
	Thu, 10 Dec 2026 22:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942499;
	bh=gEsCPXNzKVMBDTnzmf6BaiHcBIUkg3F849Ezg+utCqg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=oAJJKkq8gDsyK369QHv/bCVqJ1m+oqZyEiSqweS9WWKsSnBdto0VDUSg5Fw5n/ShW
	 le4uZGf/TNMdLf2XilG0KC2USZGsVsousbClS3lL3xkub2mvSjGt+e9dosHK7qwNKA
	 E3ExhzWY6shkrMGgmHB8JuGBuaQVE4/w/cLIRC5I=
Date: Thu, 10 Dec 2026 14:41:38 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-21-sj@kernel.org>
References: <20261124153636.91854-21-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-api-introduce-user_report-report-type.patch removed from -mm tree
Message-Id: <20261210224139.1F51D1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/api: introduce user_report report type
has been removed from the -mm tree.  Its filename was
     mm-damon-api-introduce-user_report-report-type.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/api: introduce user_report report type
Date: Tue, 24 Nov 2026 07:36:26 -0800

Users could know some data attribute information and willing to provide
that to DAMON.  Introduce a new damon_report_type,
DAMON_REPORT_TYPE_USER_REPORT, for such user-provided reports.

Link: https://patch.msgid.link/20261124153636.91854-21-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>

 include/linux/damon.h |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/include/linux/damon.h~mm-damon-api-introduce-user_report-report-type
+++ a/include/linux/damon.h
@@ -759,9 +759,11 @@ struct damon_intervals_goal {
 
 /**
  * enum damon_report_type - Type of &struct damon_report.
+ *
+ * @DAMON_REPORT_TYPE_USER_REPORT:	User-generated report.
  */
 enum damon_report_type {
-	NR_DAMON_REPORT_TYPES,
+	DAMON_REPORT_TYPE_USER_REPORT,
 };
 
 /**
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

