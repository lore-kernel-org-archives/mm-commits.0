Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760729;
	b=i0TvkywBVYXCyxGMFZ2R7kO/QM+NDNg4Uh3wSVpLa7hxE24AFeucM/mRNZHT2hD6bwzt
	 YRtAIqz87x2kqhR4CO9WUepNWA3PlhrXUnhTozlcFSsNUmrdFTUjZpY4TpmvhSos8dkv8
	 RF5ArP2FfFCzb0Qx550N9qAi0GCZvugBCW9dHeI4V0IfhORkRJRArdjewdu1HqbB5Ictv
	 xbTCA7Jj4CV7sNssV3a0vqY1VKf5e/npPx21heKXNRfItTlyriRNYLbl5Uc0/AOPibhAt
	 /5eSgwR6hzJmgWFHTM7R4+YePLVd6Ggk/2DM05zpmSQPOx3vlfV+omSkFIiDVQSdjNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760729;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=9b7GZiC/t5DBETMyb9o2KpbM9XJHmidjq4zb2BxR0KA=;
	b=yTu8jTxAL2/oJyyXqrgvCtArXTJVvAvd3JjkMkk3A24c0MGClX8nOStYI9awUUU66zla
	 jN10sG7SZXyF130P7scO6VVTzg20NPX7TOotQlGXyJGwDcrLThcSw58ovuAoogGStx+5C
	 iQl6T7DB1Zbx0ueI/D43Kxd2U0E6F8AHkqTVkOnAPxeCJzz52YVs3QWNH1f1HlrEYb7E5
	 pmej+uwBHpxAynJUem22k0jPPejnjXq6eqsfEDULJAoZzmNyMWJlnKYyQo332SmkZN5KD
	 O5lxB/ZwVwNjkirmOlHnYgVC26RkwEq7q597o8J2zf7sl5KR3Txjr3Nm56FHr+pqlsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=P9ir2Stk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD9E606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 20:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=P9ir2Stk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B8071F0092B;
	Tue,  8 Dec 2026 20:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796760728;
	bh=9b7GZiC/t5DBETMyb9o2KpbM9XJHmidjq4zb2BxR0KA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=P9ir2Stkea910N+Ltbc6z2wYq4C5RN/DAuMvIJRKUHVeN1gi0yH6CStmT7a3Tt5N7
	 l8qSDnM0n6T6RehAJN7f+sLibeTLI75u0AtV4QjKM9Ax3m1P3Ev2UWsH0mIM7IB1nt
	 8mQTW2kO1vT5PWuTe72+VF6kIInyYGlf9nALjQ/k=
Date: Tue, 08 Dec 2026 12:12:08 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,sstabellini@kernel.org,
	rppt@kernel.org,qi.zheng@linux.dev,osalvador@suse.de,
	oleksandr_tyshchenko@epam.com,mhocko@suse.com,liam@infradead.org,
	lance.yang@linux.dev,jgross@suse.com,david@kernel.org,azpijr@gmail.com,
	songmuchun@bytedance.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208034431.2106799-3-songmuchun@bytedance.com>
References: <20261208034431.2106799-3-songmuchun@bytedance.com>
Subject: + xen-grant-table-reject-compound-pages-in-xen_page_foreign.patch added to mm-new branch
Message-Id: <20261208201208.9B8071F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: xen/grant-table: reject compound pages in xen_page_foreign
has been added to the -mm mm-new branch.  Its filename is
     xen-grant-table-reject-compound-pages-in-xen_page_foreign.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/xen-grant-table-reject-compound-pages-in-xen_page_foreign.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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
Subject: xen/grant-table: reject compound pages in xen_page_foreign
Date: Tue, 08 Dec 2026 11:44:29 +0800

PG_foreign is only meaningful for non-compound pages, but its test
accessor reads the aliased owner bit without enforcing that constraint.

Make xen_page_foreign() reject compound pages before interpreting
page->private as grant metadata. Genuine grant-mapped foreign pages are
base pages, so this preserves valid uses and allows PG_owner_priv_1 to be
reused safely for compound-page state.

Link: https://patch.msgid.link/20261208034431.2106799-3-songmuchun@bytedance.com
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Juergen Gross <jgross@suse.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Cc: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>

 include/xen/grant_table.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/include/xen/grant_table.h~xen-grant-table-reject-compound-pages-in-xen_page_foreign
+++ a/include/xen/grant_table.h
@@ -294,7 +294,7 @@ struct xen_page_foreign {
 
 static inline struct xen_page_foreign *xen_page_foreign(struct page *page)
 {
-	if (!PageForeign(page))
+	if (PageCompound(page) || !PageForeign(page))
 		return NULL;
 #if BITS_PER_LONG < 64
 	return (struct xen_page_foreign *)page->private;
_

Patches currently in -mm which might be from songmuchun@bytedance.com are

powerpc-mm-make-vmemmap_populate_compound_pages-static.patch
powerpc-mm-drop-powerpc-vmemmap_can_optimize.patch
mm-sparse-vmemmap-drop-vmemmap_can_optimize.patch
mm-sparse-vmemmap-drop-pgmap-from-vmemmap-population-apis.patch
mm-hugetlb_vmemmap-fix-hwpoison-state-races-during-optimization.patch
mm-hugetlb_vmemmap-fix-pmd-split-tlb-flush-race.patch
mm-hugetlb_vmemmap-fix-deadlock-during-pmd-split.patch
mm-list_lru-fix-potential-infinite-loop-on-xa-node-allocation-failure.patch
mm-mm_init-verify-zones-for-template-initialized-pages.patch
mm-mm_init-factor-out-common-struct-page-initialization.patch
mm-mm_init-simplify-zone-device-page-initialization.patch
mm-mm_init-factor-out-compound-page-initialization.patch
mm-hugetlb-drop-boot-time-hvo-handling-for-gigantic-folios.patch
mm-hugetlb-initialize-all-struct-pages-for-bootmem-hugepages.patch
mm-hugetlb-use-common-compound-page-initialization-helper.patch
mm-mm_init-make-__init_single_page-static.patch
mm-cma-centralize-cma-pageblock-initialization.patch
mm-cma-localize-init_cma_pageblock-to-cmac.patch
mm-mm_init-move-pageblock-migratetype-init-to-memmap-helpers.patch
kmsan-encapsulate-per-page-metadata-access.patch
mm-page_ext-fix-client-data-alignment.patch
mm-page_ext-always-use-vmalloc-for-section-page-extensions.patch
mm-page_ext-use-common-allocation-and-initialization-entry-points.patch
mm-page_ext-allocate-page-extensions-early-for-sparsemem.patch
mm-page_ext-inline-unchecked-page-extension-lookup.patch
kmsan-fix-metadata-loss-during-hugetlb-struct-page-reinitialization.patch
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

