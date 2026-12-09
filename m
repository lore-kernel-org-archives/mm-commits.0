Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776646;
	b=CccA1lWvwHQBUCanICA2Y8WXjTCQZjDJqsFbWE0zYs2U03NOzU6cmocZrJz7jguH0oz0
	 9MfxoKCfSB9jOlqdR7NIysAzAmxMzemGAes4UeCSdVlsuwUxTBmEVbVxY2Ogu5eyYnK/j
	 Vrz/XXf+ydccgDB+RsRcE45j1NJDcGagkmOjo/KWUJx6djvZPbbdxh2cLpDxsZ3XfQjq1
	 cxW+vouCVvS+xgAcH1o80WMNYUMfZRibLw9KZxL/Q4mR/UEb/DxImvJflrf2PxANNyMu3
	 +uPgTcvMugu0Ux8fomHi5ns9HWQ3nDB0QgRGkb+JOEn5PoBUD9P44+uZyGQ5B/F9O3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776646;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=cZcetKcU2+jjQqZ2GKSFU2qSFyQPZx/nS+asW4YXPZw=;
	b=TCZcduj5kcpDEqKOZMYZzdtbqQUdoMqaIBGsGd92o7JsfNvSZMs/KpgXcjeQlQXou2K8
	 oGDclVl1RXvW9P2/KK20GaVrXQS+67caFbEz/maultyk1136iq5qM91UMgWR1TXCTJLLc
	 Le8JDoMLa9/01NjOUXVyP5EPpmKujdyvUanEEeinYSr4d7H+LL/s6IVy51A5zO1UBCQwd
	 cXeix90h6Q4p0lc3ETaRrX0rQBzlT15RIMQxoN9FRaMB7rlgLJc6ekKRDLI26dBCsdvVY
	 BKJy1QOGGKzXBEJeM3k1IIA0WgEz/O9dRwDF8E3eepYIvcVK1pOoZ5hhrxYq1UbkSiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zmjDumSt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBC8606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 00:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zmjDumSt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12E3C1F0092B;
	Wed,  9 Dec 2026 00:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796776646;
	bh=cZcetKcU2+jjQqZ2GKSFU2qSFyQPZx/nS+asW4YXPZw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=zmjDumStsl/voAE5z30gmw4osHgTvoYM+7E/Bjlq3RJBneI9Y3Qfaa/NrQAY60Inm
	 YYSdasDHNbtRcku53dHGJOoZRlfdCW+5uPP3XVqpExql7THSxo5ce5h+tsOCSp4gaH
	 BcM2VuCo/c+rmbN56u62NPlQukxfyHureXQPAebc=
Date: Tue, 08 Dec 2026 16:37:25 -0800
To: mm-commits@vger.kernel.org,osalvador@suse.de,muchun.song@linux.dev,
	david@kernel.org,lienze@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261128133954.87349-1-enze.li@linux.dev>
References: <20261128133954.87349-1-enze.li@linux.dev>
Subject: + mm-hugetlb-use-account_new_hugetlb_folio-in-add_hugetlb_folio.patch added to mm-new branch
Message-Id: <20261209003726.12E3C1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb: use account_new_hugetlb_folio() in add_hugetlb_folio()
has been added to the -mm mm-new branch.  Its filename is
     mm-hugetlb-use-account_new_hugetlb_folio-in-add_hugetlb_folio.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb-use-account_new_hugetlb_folio-in-add_hugetlb_folio.patch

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
From: Enze Li <lienze@kylinos.cn>
Subject: mm/hugetlb: use account_new_hugetlb_folio() in add_hugetlb_folio()
Date: Sat, 28 Nov 2026 21:39:54 +0800

Every other place that accounts a new huge page already calls
account_new_hugetlb_folio(), and add_hugetlb_folio() was the odd one out,
still open-coding the same two increments.  Swap it over.

No functional change intended.

Link: https://patch.msgid.link/20261128133954.87349-1-enze.li@linux.dev
Signed-off-by: Enze Li <lienze@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>

 mm/hugetlb.c |   32 ++++++++++++++------------------
 1 file changed, 14 insertions(+), 18 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-use-account_new_hugetlb_folio-in-add_hugetlb_folio
+++ a/mm/hugetlb.c
@@ -1251,6 +1251,19 @@ bool __vma_private_lock(struct vm_area_s
 		is_vma_resv_set(vma, HPAGE_RESV_OWNER);
 }
 
+static void account_new_hugetlb_folio(struct hstate *h, struct folio *folio)
+{
+	const int nid = folio_nid(folio);
+
+	lockdep_assert_held(&hugetlb_lock);
+	h->nr_huge_pages++;
+	h->nr_huge_pages_node[nid]++;
+	if (folio_test_hugetlb_temporary(folio)) {
+		h->temporary_huge_pages++;
+		h->temporary_huge_pages_node[nid]++;
+	}
+}
+
 void hugetlb_dup_vma_private(struct vm_area_struct *vma)
 {
 	VM_WARN_ON_ONCE_VMA(!vma_is_hugetlb(vma), vma);
@@ -1532,8 +1545,7 @@ void add_hugetlb_folio(struct hstate *h,
 				BIT(HPG_cma)), folio);
 
 	INIT_LIST_HEAD(&folio->lru);
-	h->nr_huge_pages++;
-	h->nr_huge_pages_node[nid]++;
+	account_new_hugetlb_folio(h, folio);
 
 	if (adjust_surplus) {
 		h->surplus_huge_pages++;
@@ -1902,22 +1914,6 @@ void free_huge_folio(struct folio *folio
 		kfree(spool);
 }
 
-/*
- * Must be called with the hugetlb lock held
- */
-static void account_new_hugetlb_folio(struct hstate *h, struct folio *folio)
-{
-	const int nid = folio_nid(folio);
-
-	lockdep_assert_held(&hugetlb_lock);
-	h->nr_huge_pages++;
-	h->nr_huge_pages_node[nid]++;
-	if (folio_test_hugetlb_temporary(folio)) {
-		h->temporary_huge_pages++;
-		h->temporary_huge_pages_node[nid]++;
-	}
-}
-
 void init_new_hugetlb_folio(struct folio *folio)
 {
 	__folio_set_hugetlb(folio);
_

Patches currently in -mm which might be from lienze@kylinos.cn are

docs-hugetlbpagerst-clarify-hugepages_total-in-hugetlbpagerst.patch
mm-hugetlb-drop-unused-mm-parameter-from-unmap_ref_private.patch
mm-hugetlb_cma-remove-two-unused-include-files.patch
mm-damon-core-use-list_nextprev_entry-in-damon_nextprev_region.patch
docs-mm-damon-design-replace-same-to-with-same-as.patch
selftests-damon-sysfs_memcg_path_leak-use-common-check_dependencies.patch
mm-hugetlb-use-account_new_hugetlb_folio-in-add_hugetlb_folio.patch

