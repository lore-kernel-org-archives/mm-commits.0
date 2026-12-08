Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757452;
	b=uvOMgOKr/XheS+V+mvB2+TsNVF8se7Z8oChh1KCeQEWXtKc9v5QiDx9/SMKRr4935Lu2
	 g+gVfUYJIi9X4uPbe82JDyyR4+Xc8qM69pl97UNi+V2hc4ar7pRsagvZA1OX5IVMwN4nH
	 H5ejcuZWbJAvQuhcshBrN4pXlESOFBBSkv/XCm0QrD+KYh4HlwzkhZ3CJQUQh+mqOFuou
	 4rpyMr9cB9NMfj+jvbszjkSrh+NjH7bq7TCxhECFWPIB1Xw2Gx8bzYrRb9icModdrLNLa
	 /6Dlw36YEu/VWLrfYc3DDwROKUCdjy8L+K2t9wqqCoi+TkAJDI+5lbfpm28ja8knrTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757452;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=vSfgEG0+ldeZfHKRvAhJfgZ+ftjHge04Iha3rHuDACY=;
	b=LAXdPa9QvpIjvrofgIRFjztPwx1DoIqakdhACqCBuK0LclynRC2J4a2f18DGv0K758uD
	 g0+1pHEXW2RHJvBPEpOpuZ7HApnn+2XPOjVM4Cwjy1LkR0SUQoNrRpeid8je5utKAjCbj
	 j7II1T3DQ85VFRHKsKDwjLKzSdC7qfqKoisAEz+0lP1y5/n8LVCzU+XZDFpcbgfb1imE9
	 2QHaMGgQQHsIqH0gEuJ2q1u0dn4D/B9OShkbKykt2+rkmTJ3rTFhSrT6XjPgGey21dEcG
	 7QwC+Giu5BaSbgAYRzy0yUKttdm/rkgX/UGz6jU8Vd+SreS6BRjKG0c28n6BaRwC/+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xGIv7tR9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2A3606A33B;
	Tue,  8 Dec 2026 19:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xGIv7tR9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 489BA1F00A07;
	Tue,  8 Dec 2026 19:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796757452;
	bh=vSfgEG0+ldeZfHKRvAhJfgZ+ftjHge04Iha3rHuDACY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=xGIv7tR9gNpId3L2AvLT0yh+3/Iv8bs1Hu1JjGjtRL/dsM+X1s6INTabvWohrwo5B
	 Of+G78OXRQRh1Xxc1ruJxW/gftWfKA8TEOmLj19/6j7W3Jhj7rTUVDmSbCqFbWDxst
	 MPVkU/QNdFnY2rdGR+oNTLGeU72OwKro9k9w5vgw=
Date: Tue, 08 Dec 2026 11:17:31 -0800
To: mm-commits@vger.kernel.org,yangge1116@126.com,stable@vger.kernel.org,
	rppt@kernel.org,osalvador@suse.de,muchun.song@linux.dev,david@kernel.org,
	lihongfu@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn>
References: <20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn>
Subject: + mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch added to mm-unstable branch
Message-Id: <20261208191732.489BA1F00A07@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb: always wait for free_hpage_work in test_pages_isolated()
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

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
From: Hongfu Li <lihongfu@kylinos.cn>
Subject: mm/hugetlb: always wait for free_hpage_work in test_pages_isolated()
Date: Tue, 08 Dec 2026 21:15:18 +0800

wait_for_freed_hugetlb_folios() skips flush_work(&free_hpage_work) when
hpage_freelist is empty, but free_hpage_workfn() calls llist_del_all()
first, which leaves hpage_freelist empty, and only then walks the detached
chain, restoring the vmemmap and freeing each folio with cond_resched() in
between.  The list gives no indication that the work is still in progress:
while the worker is walking the detached chain, hpage_freelist stays empty
and the folios are neither in the hugetlb pool nor in the buddy allocator.

test_pages_isolated() can therefore run in that window, find
PageBuddy(page) == false for the folios that are still being freed, and
fail with a spurious -EBUSY.  cma_alloc() then returns NULL although the
memory is already free.

Flush unconditionally; flush_work() returns immediately when the work is
not queued or running.

Link: https://patch.msgid.link/20261208-for-hugetlb-patch2-v1-1-0ef4fe6c7bed@kylinos.cn
Fixes: 67bab13307c8 ("mm/hugetlb: wait for hugetlb folios to be freed")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Ge Yang <yangge1116@126.com>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |    3 ---
 1 file changed, 3 deletions(-)

--- a/mm/hugetlb.c~mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated
+++ a/mm/hugetlb.c
@@ -3063,9 +3063,6 @@ int replace_free_hugepage_folios(unsigne
 
 void wait_for_freed_hugetlb_folios(void)
 {
-	if (llist_empty(&hpage_freelist))
-		return;
-
 	flush_work(&free_hpage_work);
 }
 
_

Patches currently in -mm which might be from lihongfu@kylinos.cn are

mm-hugetlb-charge-hugetlb-cgroup-and-memcg-in-alloc_hugetlb_folio_reserve.patch
selftests-mm-mlock2-tests-fix-fclosenull-in-is_vmflag_set.patch
selftests-mm-protection_keys-use-_exit-in-aarch64-ptrace-tracee.patch
mm-hugetlb-fix-nr_hugetlb-accounting-for-kept-surplus-folios.patch
hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted.patch
mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

