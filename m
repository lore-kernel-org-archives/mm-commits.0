Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942383;
	b=apFXgkQpyTf/fgZF9iFdwKTe2pQXcVzHp2hwa433lP7WK8d9gGQKrlKYNu46r0qgprgG
	 jw8hCcZr7pzxF3YxTjbseQUgsX0U9L3ieiAW0tN6885aDM+574Lfkbk27+FTDjEN5Snve
	 n2GwMS5BwyaJ0uJwrkjxAlh05J4f/cCRXosWjmwaMpDbv32M8cuPcglpqn0KrncHZvMlJ
	 HUaJwnsQCkpdI9OaU/mBe9xOBBDvBb22qm8hq1MF1Ihc6DoqPF5D4STun+YuEQgCtRrIz
	 IHBczqMdsq4EjQcAMom6rRMvDBvRrDgpUWDm8W+tRdrRguQBMhTzvsBy0Xgp+SNcdKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942383;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=2zBYTUNVufV2/Hk3bG4YHBdkRuQ/uj5Q0jrMdDe1XH4=;
	b=4gJu7ILfi+wMu/48llvhht2tsswp80qPsFkFZuDlj16YYXscAOCZ3J/cmsVHFIgp7iyl
	 t7VBBNP/t9elfSfMrPy61Uve8bhPafAsDQ/AfSaDEqvU+ZywOLFzHrt50Lqo139kLtgll
	 w8EPGmdLHhSAtNsxduTyGZHzW0++/j6aSPXSO80vilQ2IxjfrpRilVVWHk1N+zkz2iQrE
	 YDrhxJzlr+heLpDcUqYZC3fef/Cl6FFgtOQb5s3vocNexXm03bl3orFlCzadLva1PIe2L
	 gzE3byAwHLCT5p//0NW8LT95Udz/cETUf3B8sF5Rzvszhu5RPhZspP62gX8x1FMH3tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bgYnXmkH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11901606A31D;
	Thu, 10 Dec 2026 22:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bgYnXmkH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDFA71F00A07;
	Thu, 10 Dec 2026 22:39:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942382;
	bh=2zBYTUNVufV2/Hk3bG4YHBdkRuQ/uj5Q0jrMdDe1XH4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=bgYnXmkH6g7XaFwGzkBb+jM1afkj58CCbdwVEBqD7FzTCy2SPJSHBxc2/gzUeAzm9
	 uP5+X31tg1rzqWaTW7nODK2LqgSO/HOvG6ZMBdt+S8OUbrFgMizdyJO5wvtJvfEhjT
	 rmJjuhlWdCHfaGqK9qI8bnjFV//za9mX1+WXHHZU=
Date: Thu, 10 Dec 2026 14:39:42 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,yuzhao@google.com,
	willy@infradead.org,tz2294@columbia.edu,stable@vger.kernel.org,
	rppt@kernel.org,osalvador@suse.de,nao.horiguchi@gmail.com,
	muchun.song@linux.dev,linmiaohe@huawei.com,kaitao.cheng@linux.dev,
	jane.chu@oracle.com,david@kernel.org,mt4022@columbia.edu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103-hugetlb-hwpoison-leak-v2-2-98085750c145@columbia.edu>
References: <20261103-hugetlb-hwpoison-leak-v2-2-98085750c145@columbia.edu>
Subject: [merged mm-stable] mm-hugetlb-clear-the-hugetlb-flag-before-leaking-a-hwpoisoned-folio.patch removed from -mm tree
Message-Id: <20261210223942.CDFA71F00A07@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: clear the hugetlb flag before leaking a hwpoisoned folio
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-clear-the-hugetlb-flag-before-leaking-a-hwpoisoned-folio.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Mani Tofigh <mt4022@columbia.edu>
Subject: mm/hugetlb: clear the hugetlb flag before leaking a hwpoisoned folio
Date: Tue, 03 Nov 2026 16:00:50 -0500

If hugetlb_update_hwpoison() fails to allocate a raw_hwp_page, the folio
is marked raw_hwp_unreliable and __update_and_free_hugetlb_folio() leaks
it intentionally.  With hugetlb_free_vmemmap=on, it's leaked before the
hugetlb flag is cleared, since commit 32c877191e02 ("hugetlb: do not clear
hugetlb dtor until allocating vmemmap") doesn't remove the flag until the
vmemmap is restored.

The leaked folio is then a hugetlb folio with refcount 0 and on no list
(the same state as a hugetlb folio that is being freed), but nothing is
freeing it, and dissolve_free_hugetlb_folio() keeps retrying on it. 
Offlining its memory block then never completes, even on SIGKILL, and
other tasks block on the memory hotplug lock:

  [    3.271255] Memory failure: 0x20007: recovery action for free huge page: Failed
  [   41.729695] INFO: task hugeoffline:77 blocked for more than 20 seconds.
  ...
  [   41.733014]  get_online_mems+0xc1/0xd0
  [   41.733026]  soft_offline_page+0xfd/0x9b0

alloc_and_dissolve_hugetlb_folio() loops on it the same way.  The
refcount is 0 since commit bd225530a4c7 ("mm/hugetlb_vmemmap: fix race
with speculative PFN walkers").  Before that these paths failed with
-EBUSY.

Check raw_hwp_unreliable after the hugetlb flag is cleared so that the
folio is leaked as a non-hugetlb folio, as without vmemmap
optimization.  unpoison_memory() keeps refusing to unpoison it.  With
the fix, offlining retries as it does for any page it can't isolate,
and stops on a signal.

Link: https://patch.msgid.link/20261103-hugetlb-hwpoison-leak-v2-2-98085750c145@columbia.edu
Fixes: 32c877191e02 ("hugetlb: do not clear hugetlb dtor until allocating vmemmap")
Fixes: bd225530a4c7 ("mm/hugetlb_vmemmap: fix race with speculative PFN walkers")
Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Miaohe Lin <linmiaohe@huawei.com>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Jane Chu <jane.chu@oracle.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Kaitao Cheng <kaitao.cheng@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Yu Zhao <yuzhao@google.com>
Cc: Tal Zussman <tz2294@columbia.edu>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |   15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-clear-the-hugetlb-flag-before-leaking-a-hwpoisoned-folio
+++ a/mm/hugetlb.c
@@ -1488,13 +1488,6 @@ static void __update_and_free_hugetlb_fo
 	}
 
 	/*
-	 * If we don't know which subpages are hwpoisoned, we can't free
-	 * the hugepage, so it's leaked intentionally.
-	 */
-	if (folio_test_hugetlb_raw_hwp_unreliable(folio))
-		return;
-
-	/*
 	 * If folio is not vmemmap optimized (!clear_flag), then the folio
 	 * is no longer identified as a hugetlb page.  hugetlb_vmemmap_restore_folio
 	 * can only be passed hugetlb pages and will BUG otherwise.
@@ -1522,6 +1515,14 @@ static void __update_and_free_hugetlb_fo
 	}
 
 	/*
+	 * If we don't know which subpages are hwpoisoned, we can't free
+	 * the hugepage, so it's leaked intentionally, but only once it is
+	 * no longer a hugetlb folio.
+	 */
+	if (folio_test_hugetlb_raw_hwp_unreliable(folio))
+		return;
+
+	/*
 	 * Move PageHWPoison flag from head page to the raw error pages,
 	 * which makes any healthy subpages reusable.
 	 */
_

Patches currently in -mm which might be from mt4022@columbia.edu are


