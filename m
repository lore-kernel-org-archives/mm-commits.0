Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942489;
	b=zSmFnsyzs1sXDuMjotH48RDzT+KER0JrmGjifO1jxQB5YdQQp3MxpKdaHssgyS4d2Fpo
	 g/IZM6utFlZX3MVH79ZRDJyOmkOXUjl6f0P0ALHxzzlmdUaLIMYO9ZaMnzzvBILs4fuAr
	 EQykusNmtJxbVj1eP3XcDyNGTEGxn91rihGWZg/Nv73dK71dJT/3ijzW1pJusyynCxfle
	 v83ev677IzqTr3pKq7U/PHRqwSegkdpsmMAJubBSuNahOd1O6m49dpAn4QpSF1gZNu050
	 s/c2KUE/JxtIUbqu/ba8VErbx3k8nNcfqMBeMVFUeuOJWHuXB/IOZ8qpmS2FiWU0LZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942489;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=TRYM1Xe9HpgPCgQ8dTi975wMO0sG2e/m/WQtfydq2qY=;
	b=HXUTbHx87Q6MiyBmwNqd7cMuZkzRjYmCEB3aSzu7m1NoA7fl9Zk+2Ci3h5+0KYPxg3yV
	 o7LIsbAOSQYhkKxztGcVIAI6cxj7QzmraYscY2+oT86Hkr1Y9p7613uhNmd1x3HpnLroP
	 zzBSd+BLFWOzvHYBuG5FPcmtCcTGbTN21m/6sjhWjDGZdEN+F2WF4LvfAcT3jF76sUNJw
	 C/PzGa8/YFNswa9DfB4OnZCxiU00WLNv9lRXxhCuD6Cm8pIVHBs278k7N0nLdZLVbZy5J
	 Toq82ycY3hQG9s7IdqHKfwDkkCsLdyjIYkBnz/RSSG8lM/MTgbo7ni+Tfsh+6jDCKBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=GntliEM8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD75606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=GntliEM8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A61F91F00936;
	Thu, 10 Dec 2026 22:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942489;
	bh=TRYM1Xe9HpgPCgQ8dTi975wMO0sG2e/m/WQtfydq2qY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=GntliEM8zTANcO5bBfBujH4EqYCTZBN60U1D78BbSXBn3AHmBbyLBifU3D0pB944F
	 CObO/yE2aZKdKL0SpjNJ5theERKm/RWAsEkYC1BS8Y8ns/hXMjDkvC8ymsDum61+Ld
	 4qVhqqg7y6OplD9tK6ri+1SzF3dty7sw+olXAnWQ=
Date: Thu, 10 Dec 2026 14:41:29 -0800
To: mm-commits@vger.kernel.org,lianux.mm@gmail.com,jm5905938@gmail.com,
	sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153636.91854-13-sj@kernel.org>
References: <20261124153636.91854-13-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-core-introduce-damon_filter_type_report_made.patch removed from -mm tree
Message-Id: <20261210224129.A61F91F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/core: introduce DAMON_FILTER_TYPE_REPORT_MADE
has been removed from the -mm tree.  Its filename was
     mm-damon-core-introduce-damon_filter_type_report_made.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/core: introduce DAMON_FILTER_TYPE_REPORT_MADE
Date: Tue, 24 Nov 2026 07:36:18 -0800

Extend DAMON probe filter for the existence of data attribute reports
for the probing memory.  Define a new filter type, REPORT_MADE, for the
purpose.  Add a union argument for specifying the type of the reports
for the filter.  Update the new argument for the new type when new
filter parameters of the type are committed.

Link: https://patch.msgid.link/20261124153636.91854-13-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>

 include/linux/damon.h |    5 +++++
 mm/damon/core.c       |    6 ++++++
 2 files changed, 11 insertions(+)

--- a/include/linux/damon.h~mm-damon-core-introduce-damon_filter_type_report_made
+++ a/include/linux/damon.h
@@ -808,6 +808,7 @@ struct damon_prep {
  * @DAMON_FILTER_TYPE_PGIDLE_SET:	Pgidle is set.
  * @DAMON_FILTER_TYPE_HUGEPAGE_SIZE:	Page is part of a hugepage.
  * @DAMON_FILTER_TYPE_ACTIVE:		LRU-active pages.
+ * @DAMON_FILTER_TYPE_REPORT_MADE:	Report is submitted.
  */
 enum damon_filter_type {
 	DAMON_FILTER_TYPE_ANON,
@@ -816,6 +817,7 @@ enum damon_filter_type {
 	DAMON_FILTER_TYPE_PGIDLE_SET,
 	DAMON_FILTER_TYPE_HUGEPAGE_SIZE,
 	DAMON_FILTER_TYPE_ACTIVE,
+	DAMON_FILTER_TYPE_REPORT_MADE,
 };
 
 /**
@@ -827,6 +829,8 @@ enum damon_filter_type {
  * @memcg_id:	Memcg id of the question if @type is DAMON_FILTER_MEMCG.
  * @range_min:	Minimum value of range arguments.
  * @range_max:	Maximum value of range arguments.
+ * @report_type:	Type of the report, if @type is
+ *			DAMON_FILTER_TYPE_REPORT_MADE..
  */
 struct damon_filter {
 	enum damon_filter_type type;
@@ -838,6 +842,7 @@ struct damon_filter {
 			unsigned long range_min;
 			unsigned long range_max;
 		};
+		enum damon_report_type report_type;
 	};
 /* private: */
 	/* Siblings list. */
--- a/mm/damon/core.c~mm-damon-core-introduce-damon_filter_type_report_made
+++ a/mm/damon/core.c
@@ -1838,6 +1838,9 @@ static int damon_commit_filter(struct da
 		dst->range_min = src->range_min;
 		dst->range_max = src->range_max;
 		break;
+	case DAMON_FILTER_TYPE_REPORT_MADE:
+		dst->report_type = src->report_type;
+		break;
 	default:
 		break;
 	}
@@ -1881,6 +1884,9 @@ static int damon_commit_filters(struct d
 			new_filter->range_min = src_filter->range_min;
 			new_filter->range_max = src_filter->range_max;
 			break;
+		case DAMON_FILTER_TYPE_REPORT_MADE:
+			new_filter->report_type = src_filter->report_type;
+			break;
 		default:
 			break;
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

