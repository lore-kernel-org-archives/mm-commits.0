Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292797;
	b=N5G1g7/Ri64Gbe8qrctbocr9Bls+lNM76ABx7mRexs/3psKEkLgv1cdpOhRQ7KZ14SWI
	 8fr7kkfC+BC+UUyFQZq9gqfO1miRGez8Az3zdCL9K1qKlWtJCp8FmFySOzeeTGim3ArQh
	 qNwIbi8ZriisTh7uVBdneEVucZQD9skuChAoaUZmMXoFxUfpKEaW0NRdogcaNz4YJND0s
	 KXC2x5DXVzdUt1czO0d19gUEvUiYHmoxNbg2c2+FckbCh9l20TBflm+wye+nH2836/5Xx
	 U3VZO2LBkbOhSgjtqC3e/pBfw1hw6hNKsRXf3Zojq5OCMv+nmUZKl4YY2mTNkm495HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292797;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mTkrlVNyIpsnHoQJWV0/5cty60pqwdlsztOAiCqm3Bs=;
	b=ek8pWhJyUSFucRaBUrikRIR5t6K+bLWC3PjuYZFmVEWVLziL5hKobDraYAZdyACSy2tU
	 sDEpoMso3f1CBmBJaBiqrlsQTvsms5jr0mt1yOkQzgbmUJM9oH8selEaU0UxsCbj24x/7
	 QkfDIG0QXX8YOBiDms3SaFbjb7JtYnPO4S5zND+E+gHZMqwOzDFN7vyW4kIDFL8VHPCxI
	 UAUzhv3r8+ReP7g7U5rzLTXfacgGs4px5afWhQjQyoW8EfhgWHvEYWqyaSWL/xinaF8T7
	 tVauimNZZ+554rJE3UTzmo3ZpbwHHuVIQkPY1EPbCUtsy16kYO/m0D11r3DAHUPF5Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="HJE1/I+W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6DA606A31D;
	Mon, 14 Dec 2026 23:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HJE1/I+W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83FBE1F01564;
	Mon, 14 Dec 2026 23:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797292796;
	bh=mTkrlVNyIpsnHoQJWV0/5cty60pqwdlsztOAiCqm3Bs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=HJE1/I+W2ZspVo0h5fkl6rZ2VNta+frgCCfiMHnFHiSrzEPmFn4kjln5xnRCxIWaj
	 tS0FikWVJhp/6S7bAGxr6yRsBbstuuHoduo6Mjq7rrtbg846YVBLGURFb6fDmveaQZ
	 iZF5M1Q5B1iBgH1F+NCVB7RO31eY8+ErXxAku0So=
Date: Mon, 14 Dec 2026 15:59:56 -0800
To: mm-commits@vger.kernel.org,vincenzo.frascino@arm.com,vbabka@kernel.org,
	stable@vger.kernel.org,ryabinin.a.a@gmail.com,harry@kernel.org,
	glider@google.com,elver@google.com,dvyukov@google.com,andreyknvl@gmail.com,
	ptosi@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201-fix-mempool-resample-v1-1-79bdf0278f68@google.com>
References: <20261201-fix-mempool-resample-v1-1-79bdf0278f68@google.com>
Subject: + kasan-fix-resampling-of-mempool-page-unpoisoning.patch added to mm-unstable branch
Message-Id: <20261214235956.83FBE1F01564@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: kasan: fix resampling of mempool page unpoisoning
has been added to the -mm mm-unstable branch.  Its filename is
     kasan-fix-resampling-of-mempool-page-unpoisoning.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/kasan-fix-resampling-of-mempool-page-unpoisoning.patch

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
From: "Pierre-Clément Tosi" <ptosi@google.com>
Subject: kasan: fix resampling of mempool page unpoisoning
Date: Tue, 01 Dec 2026 16:22:45 +0100

With CONFIG_KASAN_HW_TAGS and kasan.page_alloc.sample > 1, alloc_pages()
tags sampled allocations with a random tag while skipped allocations
are marked with KASAN_TAG_KERNEL.

When a page-backed mempool caches an allocation in add_element(),
__kasan_mempool_poison_pages() already skips unsampled pages. However,
a later remove_element() ends up rolling kasan_sample_page_alloc() a
second time, from executing __kasan_unpoison_pages() through
__kasan_mempool_unpoison_pages().

When remove_element() rolls a "no-sample" on an element previously
sampled by alloc_pages(), it skips unpoisoning and the region stays
tagged with KASAN_PAGE_FREE while page_address(page) is tagged with
the random tag. Any subsequent access to the allocation (or returning it
to the mempool) triggers tag mismatches and false-positives such as

    "BUG: KASAN: double-free [...] Pointer tag: [fd], memory tag: [fe]"

during mempool_free(), under

    kasan.mode=sync
    kasan.page_alloc.sample=2
    kasan.page_alloc.sample.order=2

Note that in this illustration, mempool then drops the element (as it
should for genuine double-frees) which leaks its pages, permanently
shrinking the pool's reserve.

Therefore, skip unsampled allocs in __kasan_mempool_unpoison_pages() and
remove the double-sampling, as likely originally intended.

Link: https://patch.msgid.link/20261201-fix-mempool-resample-v1-1-79bdf0278f68@google.com
Fixes: 44383cef54c0 ("kasan: allow sampling page_alloc allocations for HW_TAGS")
Fixes: 9f41c59ae316 ("kasan: introduce kasan_mempool_unpoison_pages")
Signed-off-by: Pierre-Clément Tosi <ptosi@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Andrey Konovalov <andreyknvl@gmail.com>
Cc: Alexander Potapenko <glider@google.com>
Cc: Dmitry Vyukov <dvyukov@google.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: Marco Elver <elver@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/kasan/common.c |   28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

--- a/mm/kasan/common.c~kasan-fix-resampling-of-mempool-page-unpoisoning
+++ a/mm/kasan/common.c
@@ -137,22 +137,28 @@ asmlinkage void kasan_unpoison_task_stac
 }
 #endif /* CONFIG_KASAN_STACK */
 
-bool __kasan_unpoison_pages(struct page *page, unsigned int order, bool init)
+static void unpoison_page_alloc(struct page *page, unsigned int order,
+				bool init)
 {
 	u8 tag;
 	unsigned long i;
 
+	tag = kasan_random_tag();
+	kasan_unpoison(set_tag(page_address(page), tag),
+		       PAGE_SIZE << order, init);
+	for (i = 0; i < (1UL << order); i++)
+		page_kasan_tag_set(page + i, tag);
+}
+
+bool __kasan_unpoison_pages(struct page *page, unsigned int order, bool init)
+{
 	if (unlikely(PageHighMem(page)))
 		return false;
 
 	if (!kasan_sample_page_alloc(order))
 		return false;
 
-	tag = kasan_random_tag();
-	kasan_unpoison(set_tag(page_address(page), tag),
-		       PAGE_SIZE << order, init);
-	for (i = 0; i < (1 << order); i++)
-		page_kasan_tag_set(page + i, tag);
+	unpoison_page_alloc(page, order, init);
 
 	return true;
 }
@@ -527,7 +533,15 @@ bool __kasan_mempool_poison_pages(struct
 void __kasan_mempool_unpoison_pages(struct page *page, unsigned int order,
 				    unsigned long ip)
 {
-	__kasan_unpoison_pages(page, order, false);
+	if (unlikely(PageHighMem(page)))
+		return;
+
+	/* Bail out if allocation was excluded due to sampling. */
+	if (!IS_ENABLED(CONFIG_KASAN_GENERIC) &&
+	    page_kasan_tag(page) == KASAN_TAG_KERNEL)
+		return;
+
+	unpoison_page_alloc(page, order, false);
 }
 
 bool __kasan_mempool_poison_object(void *ptr, unsigned long ip)
_

Patches currently in -mm which might be from ptosi@google.com are

kasan-fix-resampling-of-mempool-page-unpoisoning.patch

