Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942492;
	b=G5xo59NmMXyXTpD75ZvSgH281gNudngPjw61BPP29krOWVfoXb7RJNaFBNwkp4iVeAjc
	 64fSo1OBxmrXNU9Fcmv4KNMDMjCOgKQFIKACybSFveJFoFz9wOBAQ2aOQ2DTEiEZb4UpX
	 V4E/W7VOJn2pnH6F0pVvmmx+apDDpIHdBOx9SYi5aWiKlKmT8ggEZshpRKIm8kMzDIG5O
	 jzZxbgCnEAEQ/Pu8uuH9/jE88ck9B0SccTGeBsC1QZBSWhyyNnRKfMw8xLD5BViFNfHH4
	 5pBfXUF6OxeYPKfmgHs2HUusn/QJ2VKQviEXVWEkPm/37i/jNBEg0fiNp+G8VwTJIpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942492;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=YhXXjCHGQCUYUE7RtHmJApErPkcbkv9MjeW7aJk5EUA=;
	b=pIxI5E3dsRjpgk4nli92RDoJyK8q4aXNLSwsnVtFFW7Mf5foqaCiFlORrJGIIiqml0+I
	 IlOYzp0gnCDPW8QOWsbqf+VDn/HEY+u5yaNtKC5Eibcld1RNRI93l20MLbLCuWXDNBEys
	 CzPBFG0JmNeSJcE3B6GwgOrZ7pLmS+7kGOAhPJloYwhBly+593uvHSg9PkC+LaOvh7l+z
	 y4G/Osum3HmqpmmKUadDflerLKLRJ8gtcauoFHVERyeW71MSo36qg97sWhIFpaLe7ykRj
	 4ejULqHtlN+c/UK0d+pLdPyNy4uF4hdnxhu+Pkq0zx5bGBXDhe1wZzykMeRpGOmaHEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PCuMdpfF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F444606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PCuMdpfF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 065F41F0092B;
	Thu, 10 Dec 2026 22:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942492;
	bh=YhXXjCHGQCUYUE7RtHmJApErPkcbkv9MjeW7aJk5EUA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=PCuMdpfF1XMG2I0nOe8JGnm/2uwUJzp15BzW79XLBR/zT6xQKjHV8yDZA04XadDpp
	 SxF/RGInl8CS9T0VxRetTayF5vaksxE5JarBfsIq7qZoDJZ+a72X7fcCytr8cwLRSt
	 5kj8U9fDZe+2CmBgCQDaQ//DWOUqBWs9uHR5atGo=
Date: Thu, 10 Dec 2026 14:41:31 -0800
To: mm-commits@vger.kernel.org,lianux.mm@gmail.com,jm5905938@gmail.com,
	sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-15-sj@kernel.org>
References: <20261124153636.91854-15-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-paddr-support-report_made-type-probe-filter.patch removed from -mm tree
Message-Id: <20261210224132.065F41F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/paddr: support REPORT_MADE type probe filter
has been removed from the -mm tree.  Its filename was
     mm-damon-paddr-support-report_made-type-probe-filter.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/paddr: support REPORT_MADE type probe filter
Date: Tue, 24 Nov 2026 07:36:20 -0800

Add a support of DAMON_FILTER_TYPE_REPORT_MADE type probe filter to the
physical address space operation set.  Use the DAMON core API function,
damon_report_exist() for the core report search functionality.  Set the
time range as the last sampling interval.  Pass damon_ctx to the filter
matching function for getting the sampling interval.

Link: https://patch.msgid.link/20261124153636.91854-15-sj@kernel.org
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Lian Wang <lianux.mm@gmail.com>
Cc: Aveline Noir <jm5905938@gmail.com>

 mm/damon/paddr.c |   17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

--- a/mm/damon/paddr.c~mm-damon-paddr-support-report_made-type-probe-filter
+++ a/mm/damon/paddr.c
@@ -140,9 +140,10 @@ static void damon_pa_prep_probes(struct
 }
 
 static bool damon_pa_filter_match(struct damon_filter *filter,
-		struct folio *folio)
+		struct folio *folio, phys_addr_t pa, struct damon_ctx *ctx)
 {
 	bool matched = false;
+	struct damon_addr_range addr_range;
 
 	switch (filter->type) {
 	case DAMON_FILTER_TYPE_PGIDLE_UNSET:
@@ -157,19 +158,27 @@ static bool damon_pa_filter_match(struct
 		else
 			matched = damon_folio_young(folio) == false;
 		break;
+	case DAMON_FILTER_TYPE_REPORT_MADE:
+		addr_range.start = damon_pa_core_addr(pa, ctx->addr_unit);
+		addr_range.end = addr_range.start + 1;
+		matched = damon_report_exist(filter->report_type, &addr_range,
+				jiffies -
+				usecs_to_jiffies(ctx->attrs.sample_interval));
+		break;
 	default:
 		return damon_ops_filter_match(filter, folio);
 	}
 	return matched == filter->matching;
 }
 
-static bool damon_pa_filter_pass(struct folio *folio, struct damon_probe *p)
+static bool damon_pa_filter_pass(struct folio *folio, struct damon_probe *p,
+		phys_addr_t pa, struct damon_ctx *ctx)
 {
 	struct damon_filter *f;
 	bool pass = true;
 
 	damon_for_each_filter(f, p) {
-		if (damon_pa_filter_match(f, folio)) {
+		if (damon_pa_filter_match(f, folio, pa, ctx)) {
 			pass = f->allow;
 			break;
 		}
@@ -199,7 +208,7 @@ static unsigned int damon_pa_apply_probe
 					ctx->addr_unit);
 			folio = damon_get_folio(PHYS_PFN(pa));
 			damon_for_each_probe(p, ctx) {
-				if (damon_pa_filter_pass(folio, p))
+				if (damon_pa_filter_pass(folio, p, pa, ctx))
 					r->probe_hits[i]++;
 				i++;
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

