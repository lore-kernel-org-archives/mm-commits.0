Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790206;
	b=ZcLEnCsfYMM/i5mSjpfiscQDHWWBdd4F7VtXC6tHKaHFFsiIyc0E4bQJ3xR2rD6JHY3S
	 TWOKfGyxUYTsfQRL34LXRUwVCY50HMuR+bL0gxAYSo9sEpDsL36ec/q288ARQvnQS/XoQ
	 2loK13H0xFdxAykxxkEJbkjhvru7xMI4O+EHBmBewiQ2CxEdX0s3MfJwVZlncxnUIbruJ
	 f7bIXMYdeFUWZdLMyKNkeNPN5HfU0r3KydzhmqZ6UFzQhASZCJRz1cWS4hpfZ0KNW7mjK
	 91TbXiQaswhPv0aoHlTPjBTh6B149wHSxg6yf2UxmuUzhawuoBN0QvXO52nU6ccqnbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790206;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=qBGK06VffwFVsuuJwQaVeiGpUCQY0RCdBGwUqlvRMPo=;
	b=RGg/WTypIOniWQQYokW9dW9hgjcOh19l8MuoEqkLXsy73Dw2WAxZo2O9cvA6bKhMkzHj
	 t5J4O+z1Pw1U8VxQeYt3JmSuJ4fEtaOSwo0SnWKEm3PEWychoSGTsoqYIB53EmrBIOO3Q
	 KgKvVU1edhmX9fJ+6mHC7Nco7/UHGt68EzH+AR5roPNFxu5VLBXlznugCgkk06wdlOsb3
	 7RlWWAPo9SA11RtL/SaniIk1EtPq2mdEwjh+pcfiCzO1pR0Wdst4ug++Z17hqcCnZcn4x
	 FhWuMrf8R3Buqlq0VwL0vgkDOL3ixHlmBy4eqwt54HVgL2r3XAMlExyuf9XFT/bRdkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sKMCQYUn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AAB1606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 04:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sKMCQYUn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE50D1F0092B;
	Wed,  9 Dec 2026 04:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796790205;
	bh=qBGK06VffwFVsuuJwQaVeiGpUCQY0RCdBGwUqlvRMPo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=sKMCQYUnIvZ9461w0LLGTzYcLkOIKwweSbwag09Jfx/KqH4oHWtpVrxpovm6bJi1k
	 8T7o+l0nctB4lF7VnylzQOWA+208hnmoUGHN/isfSpg5R+RW4OUETvIFlc9wRGvGw4
	 gusUYhQW8TvI3NnLmW4So6I3yyJXly4HZHJCXwZQ=
Date: Tue, 08 Dec 2026 20:23:25 -0800
To: mm-commits@vger.kernel.org,osalvador@suse.de,muchun.song@linux.dev,
	david@kernel.org,wujianyue000@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209004300.110088-1-wujianyue000@gmail.com>
References: <20261209004300.110088-1-wujianyue000@gmail.com>
Subject: + mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap.patch added to mm-unstable branch
Message-Id: <20261209042325.AE50D1F0092B@smtp.kernel.org>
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
Date: Wed,  9 Dec 2026 08:43:00 +0800

Based on akpm/mm-unstable 6e0881316159.

When the reservation owner cannot allocate a CoW folio, it unmaps that
folio from other private VMAs. It sets HPAGE_RESV_UNMAPPED on those VMAs
so later faults return SIGBUS instead of silently replacing their data.

A VMA split copies vm_private_data before it takes the file rmap lock.
If the owner unmaps a folio in that interval, it marks only the source
VMA. The new VMA can cover the unmapped address without the flag.

The same problem occurs when mremap() copies a VMA. The owner can unmap
the source after the VMA copy but before the page-table move. The move
then skips the empty source PTE and leaves the destination without the
flag. A later fault can silently return a zeroed folio.

Both races can cause silent data loss.  If a reservation owner fails to
allocate a HugeTLB CoW folio, it unmaps that folio from other private
VMAs.  A concurrent VMA split or mremap() can leave the affected address
in a VMA without HPAGE_RESV_UNMAPPED.  A later fault can then supply a
zeroed folio instead of failing with SIGBUS.

Copy HPAGE_RESV_UNMAPPED from the source VMA in hugetlb_split() and
move_hugetlb_page_tables(). Both helpers hold the file rmap write lock,
which also protects unmap_ref_private(). Copy the flag before completing
the split or moving the PTEs. If the owner unmaps the folio later, it can
find the destination mapping.

Link: https://patch.msgid.link/20261209004300.110088-1-wujianyue000@gmail.com
Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/bug/linux-b89ccaf3-004c-438f-993c-41b1dce2da11
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>

 mm/hugetlb.c |   12 ++++++++++++
 1 file changed, 12 insertions(+)

--- a/mm/hugetlb.c~mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap
+++ a/mm/hugetlb.c
@@ -4978,6 +4978,14 @@ void hugetlb_split(struct vm_area_struct
 	vma_assert_write_locked(new);
 	i_mmap_assert_write_locked(vma->vm_file->f_mapping);
 
+	/*
+	 * The reservation owner can unmap folios after vm_area_dup().
+	 * Copy the source VMA's flag while holding the file rmap lock.
+	 */
+	if (!(vma->vm_flags & VM_MAYSHARE) &&
+	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
+		set_vma_resv_flags(new, HPAGE_RESV_UNMAPPED);
+
 	/* Shared PMDs require a hugetlb VMA lock. */
 	if (!__vma_shareable_lock(vma))
 		return;
@@ -5360,6 +5368,10 @@ unsigned long move_hugetlb_page_tables(s
 	/* Prevent race with file truncation */
 	hugetlb_vma_lock_write(vma);
 	i_mmap_lock_write(mapping);
+	/* Copy the source VMA's flag even if its PTEs are empty. */
+	if (!(vma->vm_flags & VM_MAYSHARE) &&
+	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
+		set_vma_resv_flags(new_vma, HPAGE_RESV_UNMAPPED);
 	if (anon_vma)
 		anon_vma_lock_write(anon_vma);
 	for (; old_addr < old_end; old_addr += sz, new_addr += sz) {
_

Patches currently in -mm which might be from wujianyue000@gmail.com are

mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap.patch

