Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292426;
	b=r3H8K4F6ewrlkImNwDLasqifvU1++ABtQTlaz8umEY9L4DsXx8W3iLFXxIYSDfLfn6AD
	 Z/S+zlMiwh7Ishc1YsrXtCXC9u/Mn8qfNVM86pq0MthPQnU3JR65fFSz606epZGsD85lN
	 VYI2kTCBSRqFmeGA4s14U5nMeaceGzw9vD523KiSWLHLligJUthHWu3BOICPLHS9Kxztq
	 gytKHZFAoKcbBWdyz6OboPwCQ/rYbeVTtkTKMcqYvLv0sVcbiB+xqVhfSFuyQ6UbgH3cF
	 Nf5STShS9ydGwQrg0KmL1RmcfOFE47MG8llIxG8GcbhqxSoso0RUPVz9sGGH86fNqvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292426;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=iu9pulG7+94tyyJ5hgwDV5qIO2alPubZ5n2PJlpKRTA=;
	b=3FItp/5eHVCy3SUvp2Kor51MryLORySY+yXwt6G/fGENIEzQ5Chumxt/exalhwaWQnzb
	 ePk0ZwYxtaqh4/Q+ZqHMXob0xK6P2Xf2Wq95nxO5py8aY8ysnj9EbkZ5/Sh02Z0bmjEPD
	 X5GcNltVLbJbFLgjxppMonG+Vhy/+Qv42QlWk1TMft4oVcjPK2HnXmJ0Yg71eNGcaYm6m
	 lhjCVF89LoUnjFfJcCGz1fe73Q6xnp+YgMVIxh7EWyS0HqyHnJcKjt35S46SKvjOAd7yG
	 pZQJv+2aveBRdfEFN5o21vCYzC5wgilyDeAyBaNVb880qAculPXe4vV/Zch2/fvqRFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ArDdEdOS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28511606A31D
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 23:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ArDdEdOS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 843641F01564;
	Mon, 14 Dec 2026 23:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797292425;
	bh=iu9pulG7+94tyyJ5hgwDV5qIO2alPubZ5n2PJlpKRTA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ArDdEdOS5aWCUXocSGOc41h7bQhoLb7mGBytyTWKtyuuDYCOalzcLFOWEAsrcmt5r
	 KUPFjIUf9lUxcZozlYXDNXi3nJ/XmtmHCkpkkFcFEFW6kVvl0U+BUKFx9ShHhoMY2D
	 cCPt4wjda4fmirDDP93jubNGrJgoyIzvd1q3BRDs=
Date: Mon, 14 Dec 2026 15:53:45 -0800
To: mm-commits@vger.kernel.org,youngjun.park@lge.com,
	shikemeng@huaweicloud.com,nphamcs@gmail.com,kasong@tencent.com,
	chrisl@kernel.org,baoquan.he@linux.dev,baohua@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261214205942.73554-1-baohua@kernel.org>
References: <20261214205942.73554-1-baohua@kernel.org>
Subject: + mm-swap-update-stale-comments-in-get_swap_device.patch added to mm-unstable branch
Message-Id: <20261214235345.843641F01564@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/swap: update stale comments in get_swap_device()
has been added to the -mm mm-unstable branch.  Its filename is
     mm-swap-update-stale-comments-in-get_swap_device.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-swap-update-stale-comments-in-get_swap_device.patch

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
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: mm/swap: update stale comments in get_swap_device()
Date: Tue, 15 Dec 2026 04:59:42 +0800

__swap_duplicate() and swap_map no longer exist.  Update the comments in
get_swap_device() to reflect the current swap cache insertion path and
swap table implementation.

Link: https://patch.msgid.link/20261214205942.73554-1-baohua@kernel.org
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Youngjun Park <youngjun.park@lge.com>

 mm/swapfile.c |   14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

--- a/mm/swapfile.c~mm-swap-update-stale-comments-in-get_swap_device
+++ a/mm/swapfile.c
@@ -1950,15 +1950,15 @@ void folio_put_swap(struct folio *folio,
  *   do_swap_page()
  *     ...				swapoff+swapon
  *     __swap_cache_alloc_folio()
- *       // check swap_map
+ *       // check swap table
  *     // verify PTE not changed
  *
- * In __swap_duplicate(), the swap_map need to be checked before
- * changing partly because the specified swap entry may be for another
- * swap device which has been swapoff.  And in do_swap_page(), after
- * the page is read from the swap device, the PTE is verified not
- * changed with the page table locked to check whether the swap device
- * has been swapoff or swapoff+swapon.
+ * In __swap_cache_add_check(), the swap table needs to be checked before
+ * adding a folio to the swap cache partly because the specified swap
+ * entry may be for another swap device which has been swapoff.  And in
+ * do_swap_page(), after the page is read from the swap device, the PTE
+ * is verified not changed with the page table locked to check whether
+ * the swap device has been swapoff or swapoff+swapon.
  */
 struct swap_info_struct *get_swap_device(swp_entry_t entry)
 {
_

Patches currently in -mm which might be from baohua@kernel.org are

mm-mglru-avoid-placing-rejected-folios-below-populated-gen.patch
mm-mglru-run-aging-when-one-type-is-drained.patch
mm-mglru-run-aging-when-one-type-is-drained-fix.patch
mm-mglru-restrict-eviction-accounting-to-eligible-zones.patch
mm-mglru-reduce-lru-lock-contention-by-shrinking-folio-batches-in-inc_min_seq.patch
mm-mglru-make-swappiness=1-file-reclaim-more-aggressive.patch
mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command-fix.patch
mm-swap-remove-unused-swap_entry_order.patch
mm-mglru-reparent-without-aging-the-parent-memcg-fix.patch
mm-swap-update-stale-comments-in-get_swap_device.patch
tools-mm-thp_swap_allocator_test-also-print-swapin-counters.patch

