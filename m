Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028904;
	b=VI6W5L0IgNW8kvR0+hPNMUuZf4BrKxTYGAXWbz4mZkLTdY9pIn1CzMFVoMie7dIOSPhB
	 jdZdEKFP40VyybwQ4UFddgoYm4lkS3EYkYf2qLTh8j002mCyFNCe6vKdq8MdHsLit1mA4
	 gRRs57NWK86HUlYuNGR5HRjpif0FSDAifM3XEGApt/jG/PQFJOBecqpC5vbI+voQn43yI
	 1Q1KOT+ZasM/7H5Gp9MJry1pGAnAhxqLfkMTwzHTQc9FScKp6ft7QIoeCpA9srvBlEo7S
	 mAgDuM4yQGS4CQejv2F63EXngWd3zQhkHdrcupzTMPPjXq6aUxHu4Kk4/D1tW4wwVXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028904;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=1MoG5uHUv/GwLDULyAdW0OZmUCYculoT1FveKkQXDJ8=;
	b=G3DtPMQhjifXd1cCI+0DBJG53i10WO8+czp6chHl/LapF+8aFV0fHW1Kp5hw0hKBoBa8
	 k8mnZwzqPiV6m0yhF9Sy75lQHAIunqp5f6DQ/cGo8vhN3hpKHGWk+8TXEfe4HqTjy6PMu
	 ZIhwlM2u3S1GGh5QrgMw5v+BjpQdhNYszijUGsePJ19eU2H47tXg68oZNSBgCvy8XguMO
	 OMWurxdgNKCphS1VIAJK6apHpXD+rbhp7FY8GXht5qW9snv9eW5ge4bfe+VA0wdrOKx+G
	 hczRCIifbYcPlCMhT4fuq8B0eMcewXVoCA8pxs+z632Tam+oaABGhzqMqXraEkQCo2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aCv8KjZa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 018C4606A327
	for <mm-commits@vger.kernel.org>; Fri, 11 Dec 2026 22:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aCv8KjZa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 948DB1F01562;
	Fri, 11 Dec 2026 22:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797028903;
	bh=1MoG5uHUv/GwLDULyAdW0OZmUCYculoT1FveKkQXDJ8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=aCv8KjZaq5CFHaY7OI6qrFEJcM58944KbHwVLHYOVJh5WjggWmMBUwfx9kYwf8TAA
	 HKRGlubhlLCbWIaytvHpqVOWj0IqF5WpxRWeJv2YVq9rjHa97HBjossPa+FadWa2rv
	 WcmDIbp5YvkMIt0PIA1MayC4H/voPI8cHOna2ugA=
Date: Fri, 11 Dec 2026 14:41:43 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211094320.1731184-4-songmuchun@bytedance.com>
References: <20261211094320.1731184-4-songmuchun@bytedance.com>
Subject: + mm-hugetlb_vmemmap-rename-vmemmap-remap-lock-helpers.patch added to mm-unstable branch
Message-Id: <20261211224143.948DB1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb_vmemmap: rename vmemmap remap lock helpers
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb_vmemmap-rename-vmemmap-remap-lock-helpers.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb_vmemmap-rename-vmemmap-remap-lock-helpers.patch

This patch will later appear in the mm-unstable branch at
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
From: Muchun Song <songmuchun@bytedance.com>
Subject: mm/hugetlb_vmemmap: rename vmemmap remap lock helpers
Date: Fri, 11 Dec 2026 17:43:16 +0800

The write lock helpers operate on vmemmap_remap_rwsem, but their names
still carry a hugetlb-specific prefix.  Rename them to match the semaphore
and the vmemmap_remap lock guard.

No functional change.

Link: https://patch.msgid.link/20261211094320.1731184-4-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Lance Yang <lance.yang@linux.dev>

 mm/hugetlb_vmemmap.h |   10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

--- a/mm/hugetlb_vmemmap.h~mm-hugetlb_vmemmap-rename-vmemmap-remap-lock-helpers
+++ a/mm/hugetlb_vmemmap.h
@@ -22,12 +22,12 @@ void hugetlb_vmemmap_optimize_folio(stru
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list);
 void hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsigned int order);
 
-static inline void hugetlb_vmemmap_write_lock(void)
+static inline void vmemmap_remap_write_lock(void)
 {
 	down_write(&vmemmap_remap_rwsem);
 }
 
-static inline void hugetlb_vmemmap_write_unlock(void)
+static inline void vmemmap_remap_write_unlock(void)
 {
 	up_write(&vmemmap_remap_rwsem);
 }
@@ -53,11 +53,11 @@ static inline void hugetlb_vmemmap_optim
 {
 }
 
-static inline void hugetlb_vmemmap_write_lock(void)
+static inline void vmemmap_remap_write_lock(void)
 {
 }
 
-static inline void hugetlb_vmemmap_write_unlock(void)
+static inline void vmemmap_remap_write_unlock(void)
 {
 }
 
@@ -67,7 +67,7 @@ static inline void hugetlb_vmemmap_optim
 #endif /* CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP */
 
 DEFINE_LOCK_GUARD_0(vmemmap_remap,
-		    hugetlb_vmemmap_write_lock(), hugetlb_vmemmap_write_unlock())
+		    vmemmap_remap_write_lock(), vmemmap_remap_write_unlock())
 
 static inline bool hugetlb_vmemmap_optimizable(const struct hstate *h)
 {
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

mm-hugetlb_vmemmap-remove-the-vmemmap-savings-boot-message.patch
mm-hugetlb_vmemmap-fold-vmemmap_should_optimize-into-its-callers.patch
mm-hugetlb_vmemmap-drop-the-redundant-hstate-argument.patch
mm-hugetlb_vmemmap-open-code-free_vmemmap_page.patch
mm-hugetlb_vmemmap-drop-obsolete-restore-refcount-warning.patch
mm-vmemmap-optimization-centralize-the-vmemmap-optimization-support-check.patch
mm-memory-failure-fix-races-when-handling-free-hugetlb-folios.patch
mm-move-max_folio_vmemmap_align-to-mmzoneh.patch
xen-grant-table-reject-compound-pages-in-xen_page_foreign.patch
mm-vmemmap-optimization-track-optimization-state-in-shared-vmemmap-pages.patch
mm-hugetlb_vmemmap-remove-hpg_vmemmap_optimized.patch
mm-sparse-vmemmap-use-page-table-constructors-for-runtime-tables.patch
mm-sparse-vmemmap-align-page-table-helpers-with-core-mm.patch
mm-sparse-vmemmap-introduce-vmemmap_optimizable_pte_populate.patch
mm-sparse-vmemmap-support-pmd-mappings-spanning-sections.patch
powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides.patch
powerpc-mm-remove-radix-specific-vmemmap-pmd-overrides-fix.patch
powerpc-mm-fix-uninitialized-zone_device-struct-pages-with-pmds.patch
powerpc-mm-reuse-generic-hvo-vmemmap-population.patch
mm-hugetlb_vmemmap-generalize-the-self-hosted-vmemmap-comment.patch
mm-hugetlb_vmemmap-rename-vmemmap-page-list-helpers.patch
mm-hugetlb_vmemmap-rename-vmemmap-remap-lock-helpers.patch
mm-vmemmap-optimization-move-folio-vmemmap-remapping-helpers.patch
mm-vmemmap-optimization-move-common-helpers-out-of-sparse-vmemmap.patch
mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static.patch
maintainers-add-vmemmap-optimization-reviewers.patch

