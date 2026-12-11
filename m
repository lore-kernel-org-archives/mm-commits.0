Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028909;
	b=K0hTv/0vUh/8IKkbw0DRZORayxPiJ1FLXhdQ5p0NCFEK7cjF/IBy6oZa2e4VckwMkfQG
	 VEuQNSEGNi3r+UUxd328o1wNMhaj9AU7nzB+6zMRJxCjM55JsUkJVs9/kl329XIMFCHki
	 S2WSThfdIvSchsn3OguZl6p89dOYTHueqUp705gj68vcKLwrXw/P/5aUUE+CsLOnfJNxN
	 Xy4NKkMuOJIJCywJ2PiKPV8Ca8qLMbxCXHUYkFDRKuUTXZhJ2TWKOURI6ouZ9B4998TPC
	 J0Hdo6oOn1+ri+RU+pdJNEcKaRqCTCNmFHaOFT3wXjNUx3//FcOJr2CIQHOvtEpYltw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028909;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=MiFTYEJ8AC5XDjNSLZrkMm11OzbzTfe1wbkRQ+4FSIU=;
	b=uR09GgCg/9i/z4pfPJVq8Pz/SJN4LyHKGA7SZDn8dQ+gbmrzDlsazapgBNfNXunX/AEK
	 Rdr0NTz8u3L3EFs8MMc/rLOhseAKgs8wzWTni80nSrYlQohRyUKrnWF48CdiZ81G77QMa
	 1JqiRfHquvqRfBsVmKjybu1b6JXkY1OIa5V6NNMX67dsrNhU01CjFV41Z9QSQ+RTwsAAr
	 2MSZfnG6DR9EpDhLJQO72eVzMZ5UJJhP5nFz0m+UJyHay7VZPQUn9HA0RTan7HavqqSBF
	 YZbqO0oSSDsGVC6zx7g2nvJcu9Rxdx16MkD+6w0p820UnwjDCx+iG81QyCztTq6g0cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XZTvjZbe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B008606A325
	for <mm-commits@vger.kernel.org>; Fri, 11 Dec 2026 22:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XZTvjZbe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E63471F01562;
	Fri, 11 Dec 2026 22:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797028909;
	bh=MiFTYEJ8AC5XDjNSLZrkMm11OzbzTfe1wbkRQ+4FSIU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=XZTvjZbeWEFPXBcA9YWNVK5SfApo1qKm0LPO0TQZx5VP9f5vwiyR8DigHGcjvd/B5
	 N5g+rVZcL8H8wayDVTLP7yZXHxkLmQznv1WpMKgx8j71jYI0XMXI05IaegusSqmctu
	 5Q4n5GrIggRetFuZvQ9oP7y3NOyfY+RoirHicPfg=
Date: Fri, 11 Dec 2026 14:41:48 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,qi.zheng@linux.dev,
	osalvador@suse.de,lance.yang@linux.dev,david@kernel.org,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211094320.1731184-7-songmuchun@bytedance.com>
References: <20261211094320.1731184-7-songmuchun@bytedance.com>
Subject: + mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static.patch added to mm-unstable branch
Message-Id: <20261211224148.E63471F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/vmemmap-optimization: make vmemmap_shared_tail_page() static
has been added to the -mm mm-unstable branch.  Its filename is
     mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static.patch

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
Subject: mm/vmemmap-optimization: make vmemmap_shared_tail_page() static
Date: Fri, 11 Dec 2026 17:43:19 +0800

vmemmap_shared_tail_page() is only used within vmemmap-optimization.c. 
Make the helper local and remove the unused header declaration.

Link: https://patch.msgid.link/20261211094320.1731184-7-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Lance Yang <lance.yang@linux.dev>

 include/linux/vmemmap-optimization.h |    6 ------
 mm/vmemmap-optimization.c            |    2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

--- a/include/linux/vmemmap-optimization.h~mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static
+++ a/include/linux/vmemmap-optimization.h
@@ -83,7 +83,6 @@ int vmemmap_optimize_folio(const struct
 			   struct list_head *vmemmap_pages, unsigned long flags);
 int vmemmap_restore_folio(const struct folio *folio, unsigned long flags);
 void vmemmap_free_page_list(struct list_head *list);
-struct page *vmemmap_shared_tail_page(unsigned int order, struct zone *zone);
 int vmemmap_optimizable_pte_populate(pte_t *pte, unsigned long addr, int node);
 void section_vmemmap_optimization_disable(unsigned long start, unsigned long end);
 #else
@@ -126,11 +125,6 @@ static inline void vmemmap_remap_write_u
 {
 }
 
-static inline struct page *vmemmap_shared_tail_page(unsigned int order,
-						    struct zone *zone)
-{
-	return NULL;
-}
 #endif /* CONFIG_VMEMMAP_OPTIMIZATION */
 
 DEFINE_LOCK_GUARD_0(vmemmap_remap,
--- a/mm/vmemmap-optimization.c~mm-vmemmap-optimization-make-vmemmap_shared_tail_page-static
+++ a/mm/vmemmap-optimization.c
@@ -74,7 +74,7 @@ static inline void SetPageVmemmapOptimiz
 	set_bit(PG_vmemmap_optimized, &page->flags.f);
 }
 
-struct page __ref *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
+static __ref struct page *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
 {
 	const unsigned int idx = order - VMEMMAP_OPTIMIZATION_MIN_ORDER;
 	struct page *page, **pages;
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

