Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883677;
	b=J0i55mSh913KFZNjbXB02ifNM476phO4Cx3AZwD7l3SUm4Irq8SryGYUb6BdxaMWotnW
	 Ahd7XVz+swPMBB0ZtD4JtZWQuhYUOE18n2KpUFWCVjRJtsNNUzJTdqfzXAg6otty4l/ER
	 iNCp0XHoJH99hl1pqWTFBQ0giuZsVVF48fFWf1L8+LWg8koxvY3TnAN6mqaVyUdCfSvHP
	 hvA12i83m3L34wj5ZwkApwmBeBUXWP9ZeoAPJli6jGo/lTspN2wwI/euObOlt9GKVj2s5
	 3QT1+u+sF2SCqdfP5pmtV4z1D4OvUlC2lVs9DxQZ/w16ajbxXLqj6dCDFGmx7BgYv1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883677;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=c/g8Cd5JXmb41fPmXZYvMXWvxSsdJd4yn51u+7du1Ss=;
	b=USYEPHJSv7KZUtic4vgOyXWAoVL5lFmtMManHNtNIwxnHswI/FgKHYekGX39b3cAcQad
	 BAuhMncYpgIB+fV8GiFL6TLaRF4Ouhf+yKmvvWEsXwmZT07o32d9REHgOoDjRD9qxvlzV
	 1EReW35KCwT2d/iITc2+/Qoh6KbLAv5VoZtsukqf0oWvLBquIe0zxSu4KZ1zJu38rhuBt
	 R3rTkRnh90txWJ/7kv/iCSylhCwFkZd4zPUB9O5S+9kBUSGnBymHrJe8gUQfbjCwZEStB
	 oToMKzvkVSjwE0Hp2qg93LHQhUcsdScI5IvnypSR+AL/F/7TodD3rDMPrTzp/Ekz2CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Hz3ckaJT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175D8606A31D;
	Thu, 10 Dec 2026 06:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Hz3ckaJT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3C321F00936;
	Thu, 10 Dec 2026 06:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796883676;
	bh=c/g8Cd5JXmb41fPmXZYvMXWvxSsdJd4yn51u+7du1Ss=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Hz3ckaJT97SNsN9B3bsAQ5N67boz9uXTKXu560FyIR8DCmOiseqdSPsQmkO/sdsBx
	 tpFw4cRlocnhSeBOnVvdv7vEhm6OxUkNypWAEc9+jdr7ssmOe7GqqB7dD3bbCSjPrD
	 LAtzZL7ZLF58Tzo9GXUis/2gq51KnFsxMEABfGhA=
Date: Wed, 09 Dec 2026 22:21:16 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,ravis.opensrc@gmail.com,
	sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209142639.87202-3-sj@kernel.org>
References: <20261209142639.87202-3-sj@kernel.org>
Subject: + mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch added to mm-hotfixes-unstable branch
Message-Id: <20261210062116.C3C321F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
has been added to the -mm mm-hotfixes-unstable branch.  Its filename is
     mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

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
Subject: mm/damon/paddr: return pfns covered address from damon_pa_phys_addr()
Date: Wed, 09 Dec 2026 06:26:38 -0800

DAMOS action handling functions for the physical address space, such as
damon_pa_pageout(), walks folios of the given region.  The walk start
and end addresses are calculated entirely in the phys_addr_t.  To
retrieve the folio in the loop, it converts the current walking address
to pfn.  To advance to the next folio, the pfn is again converted to the
physical address.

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

Link: https://patch.msgid.link/20261209142639.87202-3-sj@kernel.org
Fixes: ac733f921d4f ("mm/damon/paddr: respect folio end for DAMOS_STAT")
Fixes: 1613ac9edf38 ("mm/damon/paddr: respect folio end for DAMOS actions except STAT")
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-05c97aa2-c84c-453e-936d-ddab87da4f5b
Reviewed-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: <stable@vger.kernel.org> # 7.4.x

 mm/damon/paddr.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/mm/damon/paddr.c~mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr
+++ a/mm/damon/paddr.c
@@ -19,7 +19,12 @@
 static phys_addr_t damon_pa_phys_addr(
 		unsigned long addr, unsigned long addr_unit)
 {
-	return (phys_addr_t)addr * addr_unit;
+	phys_addr_t pa;
+
+	pa = (phys_addr_t)addr * addr_unit;
+	if (sizeof(phys_addr_t) != sizeof(unsigned long))
+		pa = min(pa, PFN_PHYS(ULONG_MAX) - 1 + PAGE_SIZE);
+	return pa;
 }
 
 static unsigned long damon_pa_core_addr(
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

