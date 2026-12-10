Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942381;
	b=gmgAQLl/U4deYXRoKli/eQqrWpDsMNWCOR/8OAaORWcWIpBXJUJy6X28Md7185o7moUg
	 48gLmfXOsEg6gbVNv+d7K1dqhC9p3E8Nc0NNajFGZiXy730wP0Phz05Egy+SZRhy+hmmR
	 +aWDRRLM4KuxK1ar/pbAGW2MBCjwGvn7CKkzI5djUg+GpopjGhIDPVIqCXCL+xbuZ0N7Z
	 01Mnnk5Zpep4jFdy7AXtoxrwU/osJJ47RMnfgOUcdoAPYPikRJtqpkFqwoo78DJuAv1Gf
	 SIZAajRmqkL41ztpQ1/Z7TTzc3z13W0mfzqTZVQdfnojGOfS30O5lt5NJ1WO7JqR3QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942381;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=gMBMfpkem+XehswWofdX2hkg+9q6gLUyq4LHMv1/QwE=;
	b=Q5FwHQYdpy6xLvX5ht/Fr4tb6fw1ginDOUBgI4xU5DORa3ToHJ9zl5MdhbBEZeZ+6wgQ
	 zS65cOfzVQpQ+yU484pFP6a9Je0u8ELIBMBW0VsDjfaDLhA3ciT/ltX4QQcVwOp5WlLJE
	 7/DPIZ7szV2qMAt6fd+TJCIb5zzN67+oIkvtlozbbEdzf0JU+Tk3AUILQuNvczEH/nHh3
	 vvuh41AgJL7Jr0IqzriI7RF6phycCTtrAbwlp6eakVypC3DXt8jD6gRMfIs6KflyGlx+j
	 ZYzToUlAMtJ+R2YuwvYvk635CI52h2YY5wuVcCriVI/0/M7+3Wq5jwRE+uYUHUpwLRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XH2ftans;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0AEB606A33A;
	Thu, 10 Dec 2026 22:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XH2ftans
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BC0A1F00936;
	Thu, 10 Dec 2026 22:39:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942381;
	bh=gMBMfpkem+XehswWofdX2hkg+9q6gLUyq4LHMv1/QwE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=XH2ftansYSRlTnR5U0/FoES3mEHfmRON3duM2TuozLLZnPdjY7T+bMGuiLuTsOW9b
	 DKDEDb82ESHY9S86F0gRv36OX8y63kj3wC6h5gge2yOoELzSDnZ0Z8e8NlUE5VRABe
	 VBkdNRWW8exft0C1I+nVswfrMuZwtLYVkT6dwfFA=
Date: Thu, 10 Dec 2026 14:39:41 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,yuzhao@google.com,
	willy@infradead.org,tz2294@columbia.edu,stable@vger.kernel.org,
	rppt@kernel.org,osalvador@suse.de,nao.horiguchi@gmail.com,
	muchun.song@linux.dev,linmiaohe@huawei.com,kaitao.cheng@linux.dev,
	jane.chu@oracle.com,david@kernel.org,mt4022@columbia.edu,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103-hugetlb-hwpoison-leak-v2-1-98085750c145@columbia.edu>
References: <20261103-hugetlb-hwpoison-leak-v2-1-98085750c145@columbia.edu>
Subject: [merged mm-stable] mm-memory-failure-dont-unpoison-a-leaked-raw_hwp_unreliable-folio.patch removed from -mm tree
Message-Id: <20261210223941.9BC0A1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/memory-failure: don't unpoison a leaked raw_hwp_unreliable folio
has been removed from the -mm tree.  Its filename was
     mm-memory-failure-dont-unpoison-a-leaked-raw_hwp_unreliable-folio.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Mani Tofigh <mt4022@columbia.edu>
Subject: mm/memory-failure: don't unpoison a leaked raw_hwp_unreliable folio
Date: Tue, 03 Nov 2026 16:00:49 -0500

Patch series "mm/hugetlb: clear the hugetlb flag before leaking a
hwpoisoned folio", v2.

If memory_failure() can't save the raw error page of a hugetlb folio,
the folio is marked raw_hwp_unreliable and leaked once it's freed.  With
hugetlb_free_vmemmap=on it's leaked while it's still a hugetlb folio,
and dissolving it then loops forever, e.g., when offlining its memory
block.  Patch 2 leaks it only after the hugetlb flag is cleared, as
without vmemmap optimization.

Miaohe pointed out that unpoison_memory() then doesn't see a hugetlb
folio anymore and unpoisons it.  That already happens without vmemmap
optimization, so patch 1 fixes it on its own and goes first.

Patch 2 lets a raw_hwp_unreliable folio reach the add_hugetlb_folio()
rollback when restoring its vmemmap fails, as
dissolve_free_hugetlb_folio() already does.  It relies on Kaitao's
"mm/hugetlb: preserve persistent flags when returning folios to the
pool" [1] to keep the flag there.

Reproducer:
https://github.com/manitofigh/files/blob/main/linux-repros/hugeoffline.c


This patch (of 2):

If memory_failure() can't save the raw error page of a hugetlb folio,
it marks the folio raw_hwp_unreliable and unpoison_memory() refuses to
unpoison it, since we don't know which subpages are poisoned.  Once the
folio is freed, __update_and_free_hugetlb_folio() leaks it on purpose.
If its hugetlb flag is cleared by then, e.g., without vmemmap
optimization, unpoison_memory() doesn't see a hugetlb folio anymore.
It treats the leaked folio as a normal page and clears PG_hwpoison on
its head, while the poisoned subpages are still unknown.

The leaked folio is still a large folio and raw_hwp_unreliable stays set
in folio->private.  We now check it on any large folio before taking the
page, so unpoison_memory() refuses the folio whether it's still hugetlb
or not.  With the fix, it returns -EBUSY for the leaked folio as it did
before the folio was freed.

[akpm@linux-foundation.org: add a unpoison_pr_info message. per Miaohe]
Link: https://lore.kernel.org/20261103-hugetlb-hwpoison-leak-v2-0-98085750c145@columbia.edu
Link: https://patch.msgid.link/20261103-hugetlb-hwpoison-leak-v2-1-98085750c145@columbia.edu
Link: https://lore.kernel.org/all/20261102024910.31486-3-kaitao.cheng@linux.dev/ [1]
Fixes: ac5fcde0a96a ("mm, hwpoison: make unpoison aware of raw error info in hwpoisoned hugepage")
Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Miaohe Lin <linmiaohe@huawei.com>
Closes: https://lore.kernel.org/all/ae6058ae-3703-a1d5-d82f-4102b46f227b@huawei.com/
Acked-by: Miaohe Lin <linmiaohe@huawei.com>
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

 mm/memory-failure.c |   13 +++++++++++++
 1 file changed, 13 insertions(+)

--- a/mm/memory-failure.c~mm-memory-failure-dont-unpoison-a-leaked-raw_hwp_unreliable-folio
+++ a/mm/memory-failure.c
@@ -2812,6 +2812,19 @@ int unpoison_memory(unsigned long pfn)
 		goto unlock_mutex;
 	}
 
+	/*
+	 * A hugetlb folio without reliable raw error info is leaked once it
+	 * is freed, and its hugetlb flag may be cleared by then.  Check the
+	 * flag in folio->private, which stays set on the leaked folio.
+	 */
+	if (folio_test_large(folio) &&
+	    folio_test_hugetlb_raw_hwp_unreliable(folio)) {
+		unpoison_pr_info("%#lx: cannot unpoison, poisoned subpages are unknown\n",
+				 pfn, &unpoison_rs);
+
+		goto unlock_mutex;
+	}
+
 	ghp = get_hwpoison_page(p, MF_UNPOISON);
 	if (!ghp) {
 		guard(vmemmap_remap)();
_

Patches currently in -mm which might be from mt4022@columbia.edu are


