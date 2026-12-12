Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065602;
	b=VKoy0E1EkrQDFYnEy/zIhe+A1hxPElM+A0fubqWiNrGf6h8WljqJUnAabWqlvd55z9xU
	 CnGjMw6lAD1DH6U6uPq/Nj/LFp2srlFm+fKXZz19Pa+TgDRSEnIi6r6QRRxE1WLqohjqg
	 2S0tueNVN+KIAD6hyUK7qWGBmZ+NKxPkdVhfmoBGQRPONKaGEAMRlmgQpA8DHPXcFs+kC
	 rp/2fNzKE/sg6/AYG5yzFy0vd1SkDCmU4HsUHvNHj49yMq5xT/8EeiZccWn+rCoSzgITT
	 UVVjwRhPp2X7pRXtpKc3CJFWYMaNHPvRSktA1FW3Z0oK4ulstH+54RzL2ALfN3ot82w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065602;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=73pu1s/cWdazJHKL9vD5sMOM2dBPPfyg+4RvuLbhJpY=;
	b=IzYfBTjqohoNbIFbcD4npBgqex9CVHafib/dlZl6HApKTHYZNyX16lxDsULJc5SgVQ1/
	 Z8JhspGWlZm8a1SP2yNIoIFgxaQRbA31zWHiwIiKTA90G/fhlwYuwKfzPsDAFWmGI1afJ
	 KLkD83TzK7Wg1QH0ZAzvdJ0iwkV+f2LyeLvkYhEUvBW3Tr9pwfrl3hKMZtSOauDv7RZ8u
	 cCocu2PeeC0w194VgT68Q28rWwyGked5waazuGiAOwIsjHeLeLcQZ3C2qWFP2qMntGI+J
	 Jd3dgTiUH7M0JAqbELtsuXbWHBMbzNgbR2+iHG59ESBbm2LcfL6VPPK4VBeVSpHSsag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=pPmYYa+Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15042606A33B
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=pPmYYa+Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE0B41F01562;
	Sat, 12 Dec 2026 08:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065601;
	bh=73pu1s/cWdazJHKL9vD5sMOM2dBPPfyg+4RvuLbhJpY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=pPmYYa+Y2wxRk6CH1mJ3PyUBNvCXjqZVgsBY131TdZbMXNiu3m5/MF0Tx7JeCqmex
	 uKcemYXEsmv5jrUuz4YNmdDnWOwOkwiUPCvGoJwKCEJ09m1ONUtjgk1gsY4F445Oba
	 UAPnI4PgN6P1i/P2VuqcV4dyp7b5bMSHVXi45Z2M=
Date: Sat, 12 Dec 2026 00:53:21 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261204234637.93274-3-sj@kernel.org>
References: <20261204234637.93274-3-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-core-apply-damos-core-filter-in-__damos_valid_target.patch removed from -mm tree
Message-Id: <20261212085321.CE0B41F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/core: apply damos core filter in __damos_valid_target()
has been removed from the -mm tree.  Its filename was
     mm-damon-core-apply-damos-core-filter-in-__damos_valid_target.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/core: apply damos core filter in __damos_valid_target()
Date: Fri, 04 Dec 2026 15:46:34 -0800

DAMOS uses damos_access_pattern as the primary target region selection
method.  Meanwhile, DAMOS core filters are used as a secondary method.
The filters are applied when needed, in addition to damos access pattern
check.

There is no real reason to keep filters as secondary class.  DAMOS core
filters are effectively applied on every place that damos_acces_pattern
is applied.  The node_eligible_mem_bp DAMOS quota goal type handling is
the only one exception.  Having DAMOS core filters handling in multiple
places only makes it easy to add mistakes.  Also, probe_hits_wsum DAMOS
core filter type is the only method to specify DAMOS target regions with
probe_hits.  For this reason, core filters become the primary target
region selection method in the attributes only monitoring mode.

Treat DAMOS core filter as the primary method.  Handle core filters and
damos_access_pattern together in the central region selection function,
__damos_valid_target().  Update __damos_valid_target() to receive
damon_target, to be able to apply core filters.

The node_eligible_mem_bp DAMOS quota goal type intentionally ignores
core filters.  Keep the behavior by splitting damos_access_pattern check
logic out of __damos_valid_target(), and call it from the quota goal
handling.

Link: https://patch.msgid.link/20261204234637.93274-3-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 mm/damon/core.c |   31 +++++++++++++++++++------------
 1 file changed, 19 insertions(+), 12 deletions(-)

--- a/mm/damon/core.c~mm-damon-core-apply-damos-core-filter-in-__damos_valid_target
+++ a/mm/damon/core.c
@@ -2535,8 +2535,12 @@ static noinline_for_stack void kdamond_t
 	damon_set_attrs(c, &new_attrs);
 }
 
-static bool __damos_valid_target(struct damon_region *r, struct damos *s,
-		struct damon_ctx *c)
+static bool damos_core_filter_out(struct damon_ctx *ctx,
+		struct damon_target *t, struct damon_region *r,
+		struct damos *s);
+
+static bool damos_access_pattern_eligible(struct damon_region *r,
+		struct damos *s, struct damon_ctx *c)
 {
 	unsigned long sz;
 	unsigned int nr_accesses = damon_nr_accesses_mvsum(r, c);
@@ -2550,6 +2554,14 @@ static bool __damos_valid_target(struct
 		r->age <= s->pattern.max_age_region;
 }
 
+static bool __damos_valid_target(struct damon_region *r, struct damos *s,
+		struct damon_ctx *c, struct damon_target *t)
+{
+	if (!damos_access_pattern_eligible(r, s, c))
+		return false;
+	return !damos_core_filter_out(c, t, r, s);
+}
+
 /*
  * damos_quota_is_set() - Return if the given quota is actually set.
  * @quota:	The quota to check.
@@ -2563,9 +2575,9 @@ static bool damos_quota_is_set(struct da
 }
 
 static bool damos_valid_target(struct damon_ctx *c, struct damon_region *r,
-		struct damos *s)
+		struct damos *s, struct damon_target *t)
 {
-	bool ret = __damos_valid_target(r, s, c);
+	bool ret = __damos_valid_target(r, s, c, t);
 
 	if (!ret || !damos_quota_is_set(&s->quota) || !c->ops.get_scheme_score)
 		return ret;
@@ -2896,9 +2908,6 @@ static void damos_apply_scheme(struct da
 	}
 
 	if (c->ops.apply_scheme) {
-		if (damos_core_filter_out(c, t, r, s))
-			return;
-		sz = damon_sz_region(r);
 		if (damos_quota_is_set(quota) &&
 				quota->charged_sz + sz > quota->esz) {
 			sz = ALIGN_DOWN(quota->esz - quota->charged_sz,
@@ -2957,7 +2966,7 @@ static void damon_do_apply_schemes(struc
 				s->max_nr_snapshots <= s->stat.nr_snapshots)
 			continue;
 
-		if (damos_valid_target(c, r, s))
+		if (damos_valid_target(c, r, s, t))
 			damos_apply_scheme(c, t, r, s);
 
 		if (damon_is_last_region(r, t))
@@ -3218,7 +3227,7 @@ static phys_addr_t damos_calc_eligible_b
 		damon_for_each_region(r, t) {
 			phys_addr_t addr, end_addr;
 
-			if (!__damos_valid_target(r, s, c))
+			if (!damos_access_pattern_eligible(r, s, c))
 				continue;
 
 			/* Convert from core address units to physical bytes */
@@ -3565,9 +3574,7 @@ static void damos_adjust_quota(struct da
 			(DAMOS_MAX_SCORE + 1));
 	damon_for_each_target(t, c) {
 		damon_for_each_region(r, t) {
-			if (!__damos_valid_target(r, s, c))
-				continue;
-			if (damos_core_filter_out(c, t, r, s))
+			if (!__damos_valid_target(r, s, c, t))
 				continue;
 			score = c->ops.get_scheme_score(c, r, s);
 			c->regions_score_histogram[score] +=
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

