Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926695;
	b=KCgxfDONrk6YQ13rGd83RmZZKRF+Z6T1h76FjDObKn1NtldGhsl9loz5nn7N2A0JHfjY
	 8ffkH4aMPLwkqOLoUtbxJuhff4N/vRKc79a9j2B6yRVoid9YrwbyJwXRIHJ7TGrimn2vd
	 /M+UWULNgU5EpDOYpvIRGaFVtEHAypWO1g2Fsgdf9Sjvht3CVDiagVoRcm3yKv+4lqxp5
	 FlT/GfFCKVQrpi3TzPoRYZmGsYXlLGTdZ4Ob/Cb/iy6ojq+xkpgCizvyUkcUKMc2BNtPQ
	 4XOJX6WMCWKMZD7KR95TTbw2KjHm+mz/yHM5RCzvr+PRl+RuDWWMQy22qMT4IPTLfKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926695;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=B/Kl03298WXQSMKFoTB0Dh/eRbUgSC17CunOl8ez3Yg=;
	b=qwUFF+NCCAG6rahgUGU98MhW7G7g93AulBqS1JrPZbBZwOGR+ECXT6wd66zuBqYl69am
	 daT0lOdNvv3K4TOWcuYb+qP8tpflqXIl3aCD3POf1iQKSVYpq06g9HBMEfJQoZ+oh0YCh
	 40sM6OX2iuGXuC/pfDbQuByEddiez5+tND9J9yruOxoVTv9yy8CQ2La0Ko8hsVTD8syBr
	 /DumbjUAhhOTGqUB6qzJjnfw5Q1kdva4LyLUM1N5ItKRsfvA4GyCU1GwrJkOAWumG9nIq
	 vFE1VsznmuE+inMrOvnqHlIONPCUwB+jAvm0d5ub0qKW6YrafPEyfWoRpaoyDRv3qbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JmHC+zdS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2AF606A690;
	Thu, 10 Dec 2026 18:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JmHC+zdS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EF021F00A07;
	Thu, 10 Dec 2026 18:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796926695;
	bh=B/Kl03298WXQSMKFoTB0Dh/eRbUgSC17CunOl8ez3Yg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=JmHC+zdShXHFM1v+xod78X0eSkM4MgYp9lYJgczxJKDWshJ5Q8USaFuCe+LPT/4cv
	 agFsWaIyeVRcHf/zfFQKnUCW5CTMW6hlvtzQE0mXdZH8ZmeNyTgdzMuZGlWp1U7zSF
	 nn1oHCwJ1R6/BO5QQyuJqXI28Fwi5PNbztYEAsdQ=
Date: Thu, 10 Dec 2026 10:18:14 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,osalvador@suse.de,
	muchun.song@linux.dev,david@kernel.org,wujianyue000@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261210130607.149402-1-wujianyue000@gmail.com>
References: <20261210130607.149402-1-wujianyue000@gmail.com>
Subject: + mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap.patch added to mm-unstable branch
Message-Id: <20261210181815.2EF021F00A07@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/hugetlb: preserve HPAGE_RESV_UNMAPPED across VMA splits and mremap
has been added to the -mm mm-unstable branch.  Its filename is
     mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap.patch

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
From: Jianyue Wu <wujianyue000@gmail.com>
Subject: mm/hugetlb: preserve HPAGE_RESV_UNMAPPED across VMA splits and mremap
Date: Thu, 10 Dec 2026 21:06:07 +0800

When the reservation owner cannot allocate a HugeTLB CoW folio, it unmaps
that folio from other private VMAs.  It sets HPAGE_RESV_UNMAPPED on those
VMAs so later faults fail with SIGBUS instead of silently replacing their
data.

A VMA split copies vm_private_data before it takes the file rmap lock.  If
the owner unmaps a folio in that interval, it marks only the source VMA. 
The new VMA can cover the unmapped address without the flag.

The same problem occurs when mremap() copies a VMA.  The owner can unmap
the source after the VMA copy but before the page-table move.  The move
then skips the empty source PTE and leaves the destination without the
flag.

Both races can cause silent data loss in userspace: the affected address
remains in a VMA without HPAGE_RESV_UNMAPPED, so a later fault supplies a
zeroed folio instead of failing with SIGBUS.

Copy HPAGE_RESV_UNMAPPED from the source VMA in hugetlb_split() and
move_hugetlb_page_tables().  Both helpers hold the file rmap write lock,
which also protects unmap_ref_private().  Copy the flag before completing
the split or moving the PTEs.  If the owner unmaps the folio later, it can
find the destination mapping.

With a widened race, both VMA split and mremap reproduced the bug: after
the owner's failed CoW allocation, the copied VMA lost HPAGE_RESV_UNMAPPED
and a later fault returned zeroes.  With the patch, the same interleavings
retained the flag and the fault delivered SIGBUS.  Successful-CoW controls
preserved the original data on both kernels.

Link: https://patch.msgid.link/20261210130607.149402-1-wujianyue000@gmail.com
Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-b89ccaf3-004c-438f-993c-41b1dce2da11
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/hugetlb.c |   16 ++++++++++++++++
 1 file changed, 16 insertions(+)

--- a/mm/hugetlb.c~mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap
+++ a/mm/hugetlb.c
@@ -4978,6 +4978,14 @@ void hugetlb_split(struct vm_area_struct
 	vma_assert_write_locked(new);
 	i_mmap_assert_write_locked(vma->vm_file->f_mapping);
 
+	/*
+	 * The reservation owner can unmap a folio after vm_area_dup(),
+	 * leaving the new VMA without the flag that makes faults fail.
+	 */
+	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
+	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
+		set_vma_resv_flags(new, HPAGE_RESV_UNMAPPED);
+
 	/* Shared PMDs require a hugetlb VMA lock. */
 	if (!__vma_shareable_lock(vma))
 		return;
@@ -5360,6 +5368,14 @@ unsigned long move_hugetlb_page_tables(s
 	/* Prevent race with file truncation */
 	hugetlb_vma_lock_write(vma);
 	i_mmap_lock_write(mapping);
+	/*
+	 * The reservation owner can unmap the source folio before the
+	 * move, leaving the destination VMA without the flag that makes
+	 * faults fail.
+	 */
+	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
+	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
+		set_vma_resv_flags(new_vma, HPAGE_RESV_UNMAPPED);
 	if (anon_vma)
 		anon_vma_lock_write(anon_vma);
 	for (; old_addr < old_end; old_addr += sz, new_addr += sz) {
_

Patches currently in -mm which might be from wujianyue000@gmail.com are

mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap.patch

