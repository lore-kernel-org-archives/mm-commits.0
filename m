Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883675;
	b=CS5wV0l9zgh0/0AbM+49jPpvMTBY389gND3kCg9Igo3PhLEUqRn7gxrRSelsDkWK8nqn
	 x+LuAKZa3DUFUW673RjmjLnJBnOIAsiKN/JnftQvLbYSnuCds56tpDuIZiE5FvVwL+7Qz
	 k6U0UWD25/E9ffd5ZQQTfTNaIAwwNhpLh0PJZO4Vj3qK0HZK/JeRIhzc7zbGhe8+2G7PH
	 sMAIFYtjd0Iai+gmXRJQoEa42RwC8/+/3m7EjzWiCoeCl9+Dj3VI/GGoQZ0XNZULGvDP8
	 c7l5VzW8jwm2KTHC/3Xt3NVnyvLB8sYyBPFaUVkgPWKRw3OZRDe2Q06l4oBH6FoB4JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883675;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=X9ZM1yBQ2Op2LISY+HHll9uFN/0EkPE5bSUL8fXyXYw=;
	b=p4Y0R6Tk6+TDWEUUGpwfZ6damHzPavW1BZ+7oL2hcViPcESzHVSzRdd6F8tTfJe0X7YG
	 M7dEodTjphtqWl58BJx4hj2cMGpaJabI57KQM+29Fan+v5MKESbqggUTpnqCItVZJ8/ce
	 bsUQI9GHyXBJ030ZH1qvnGJUjKx6U70ptH56XpegSN5LILFIWJMGe50jpWWJejeXxi2zW
	 NqubMR4x41g1XivezaP2JCmpptT7OVHHycLm2Va2BG30X7ytMdN1Q5dH5dtgISqAmieg1
	 r6+5g14I8RUwE+yUXZqsigMv5SVBSXjQE0IQRuVEJiV1r3p5Na8RfwP2KTwFQHmoIGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0j3P+R4E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 076B3606A31A;
	Thu, 10 Dec 2026 06:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0j3P+R4E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 809BA1F0092B;
	Thu, 10 Dec 2026 06:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796883674;
	bh=X9ZM1yBQ2Op2LISY+HHll9uFN/0EkPE5bSUL8fXyXYw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0j3P+R4Ec7tN69EhS282agJgUfjVtgfEJYUhIHhpS8hKqHC7pAE67guyL/9yKcrth
	 5G8PPb/Cl1zo8/1hGVGiUzLhL9TDjtu9MpSQYKBTji3nKVxX3d586RqMaK8hvo5WWb
	 sXTHyYKjE4ziNwwd+QZX2Uxpt/0LEi+hcY+I9PGQ=
Date: Wed, 09 Dec 2026 22:21:14 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,ravis.opensrc@gmail.com,
	sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209142639.87202-2-sj@kernel.org>
References: <20261209142639.87202-2-sj@kernel.org>
Subject: + mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch added to mm-hotfixes-unstable branch
Message-Id: <20261210062114.809BA1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
has been added to the -mm mm-hotfixes-unstable branch.  Its filename is
     mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch

This patch will later appear in the mm-hotfixes-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/core: use pfns covered physical addresses for eligible_mem_bp
Date: Wed, 09 Dec 2026 06:26:37 -0800

Patch series "mm/damon: fix infinite folio walk loops from PHYS_PFN() info
loss".

The DAMON physical address space operation set and the core layer could
have infinite loops under certain theoretical setups.  It requires the
system to have different types for physical addresses and pfns.  For
example, Physical Address Extension enabled 32-bit systems.  Users should
also use DAMON with regions that have very high addresses that cannot be
covered by pfns.

The issue should be only rare as sane users ain't set such DAMON
regions.  But the consequences, infinite loops, are bad.  Fix the
problem by limiting DAMON code to use only pfns-covered addresses.

Fix the issue in the core layer and the physical address space operation
set, via patches 1 and 2, respectively.


This patch (of 2):

For DAMOS_QUOTA_NODE_ELIGIBLE_MEM_BP, damos_calc_eligible_bytes() walks
folios of each region.  The walk start and end addresses are calculated
entirely in the phys_addr_t.  To retrieve the folio in the loop, it
converts the current walking address to pfn.  To advance to the next
folio, the pfn is again converted to the physical address.

In some systems, phys_addr_t and pfn may have different types.  For
example, in 32bit systems having Physical Address Extension, phys_addr_t
is 64 bits while pfns use 32bits (unsigned long).  In such systems,
converting a high physical address to pfn may lose some information. The
physical address that is converted back from the information-loss pfn
could be lower than the original address.

As a result, the walk loop can continue infinitely.  The user impact is
bad.  From the user's perspective, DAMON stops doing the expected work.
The kdamond fully consumes the assigned CPU.  The kdamond does not
respond to any user request.  Users cannot stop the infinite loop, until
the system is rebooted.  The issue is not likely to happen on real
usages. The real users would not set such extremely high address
regions, and test their setup before deploying to the production.

Fix the issue by setting an upper limit of the physical addresses.  The
limit is set to the highest address that pfn-based conversion can be
done without the information loss.

Link: https://lore.kernel.org/20261209142639.87202-1-sj@kernel.org
Link: https://patch.msgid.link/20261209142639.87202-2-sj@kernel.org
Fixes: 9138e27a3bc3 ("mm/damon: add node_eligible_mem_bp goal metric")
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-05c97aa2-c84c-453e-936d-ddab87da4f5b
Reviewed-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: <stable@vger.kernel.org> # 7.2.x

 mm/damon/core.c |   15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

--- a/mm/damon/core.c~mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp
+++ a/mm/damon/core.c
@@ -3085,6 +3085,17 @@ static unsigned long damos_get_node_memc
 }
 
 #ifdef CONFIG_DAMON_PADDR
+
+static phys_addr_t damon_phys_addr(unsigned long addr, unsigned long addr_unit)
+{
+	phys_addr_t pa;
+
+	pa = (phys_addr_t)addr * addr_unit;
+	if (sizeof(phys_addr_t) != sizeof(unsigned long))
+		pa = min(pa, PFN_PHYS(ULONG_MAX) - 1 + PAGE_SIZE);
+	return pa;
+}
+
 /*
  * damos_calc_eligible_bytes() - Calculate raw eligible bytes per node.
  * @c:		The DAMON context.
@@ -3116,8 +3127,8 @@ static phys_addr_t damos_calc_eligible_b
 				continue;
 
 			/* Convert from core address units to physical bytes */
-			addr = (phys_addr_t)r->ar.start * c->addr_unit;
-			end_addr = (phys_addr_t)r->ar.end * c->addr_unit;
+			addr = damon_phys_addr(r->ar.start, c->addr_unit);
+			end_addr = damon_phys_addr(r->ar.end, c->addr_unit);
 			while (addr < end_addr) {
 				struct folio *folio;
 				phys_addr_t folio_start, folio_end;
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch
mm-damon-api-define-damon_filter_type_active.patch
mm-damon-ops-common-implement-damon_filter_type_active-operation.patch
mm-damon-sysfs-support-lru-activeness-based-damon-filter-setup.patch
docs-mm-damon-design-update-for-damon_filter_type_active.patch
maintainers-change-damon-scm-tree-to-mm-damongit.patch
docs-mm-damon-maintainer-profile-use-damongit-for-patch-baselines.patch
docs-mm-damon-maintainer-profile-drop-scm-trees-section.patch
docs-mm-damon-maintainer-profile-update-key-cycle-dates-for-damongit.patch
mm-damon-api-introduce-struct-damon_report.patch
mm-damon-core-implement-data-attribute-report-queue.patch
mm-damon-core-introduce-damon_submit_report.patch
mm-damon-sysfs-add-admin-reports-directory.patch
mm-damon-sysfs-add-reports-producers-directory.patch
mm-damon-sysfs-add-producers-nr_producers-file.patch
mm-damon-sysfs-implement-report-producer-directory.patch
mm-damon-sysfs-implement-report-producer-type-and-state-files.patch
docs-mm-damon-design-update-for-report-system.patch
docs-admin-guide-mm-damon-usage-update-for-report-producer-sysfs.patch
docs-abi-damon-update-for-report-producer-sysfs-files.patch
mm-damon-core-introduce-damon_filter_type_report_made.patch
mm-damon-core-introduce-damon_report_exist.patch
mm-damon-paddr-support-report_made-type-probe-filter.patch
mm-damon-sysfs-add-filter_report_type-file-under-probe-filter-directory.patch
mm-damon-sysfs-support-report_made-type-probe-filter-setup.patch
docs-mm-damon-design-update-for-report_made-probe-filter-type.patch
docs-admin-guide-mm-damon-usage-update-for-report_made-probe-filter.patch
docs-abi-damon-update-for-report_made-probe-filter.patch
mm-damon-api-introduce-user_report-report-type.patch
mm-damon-sysfs-add-user_report-support-for-report-type-input.patch
mm-damon-sysfs-implement-report-producer-addr_startend-files.patch
mm-damon-sysfs-implement-submit-command-for-report-producer.patch
selftests-damon-sysfssh-add-basic-tests-for-admin-reports.patch
docs-mm-damon-design-update-for-user-report-support.patch
docs-admin-guide-mm-damon-usage-update-for-user_report-report-support.patch
docs-abi-damon-update-for-user_report-report-support.patch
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

