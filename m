Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926660;
	b=GhmIuniTlIZ+zpFCIODuYIXE7srm2GAqxHicKYHtjAFOOMICZmUGqhbSfu9oZ+9HtTQc
	 J181CCi1ihb7JBiCRbK0eeLtln5QJNzYpMUd/nDEbktpxWr/DnD+LB/gjAPAkwFz52gWv
	 k4xzDkqUvzN30yDztTrvamiyAa2j3vAzmKMF/Q4xUe88KkAUJX451vzyZZJUTbFtwgWKT
	 4wsc1hXD/C14F+ek9taEVRy/NN9petXXNlK6+Ll+oGUFqOsvvojHVmZzjYr7lGJtJwLKN
	 PcbHiEFm6Bcqhew7wCMFCogYtZhfO5EoFtld+hC/t/CwuDI2sYdqGmAS2rlSkzmfAMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926660;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=PuzLGxeEjCBP6GNG4fhrRu1HRXQcWTCNDPq63h6Z42k=;
	b=PJIGBS/8SF148Aj6jsZjfaPmvQRBjxMkWZHFoXU4P6YSDBoTARsM7G8pQsQIgp0mcmMa
	 KLIkp1j8uW/zwVmt1t1njcxZaN+QSqQHd1zH1Yv0UIuPLuc9DxsLj78JLSYwSKiUPrV0L
	 V/uBcfd0ojlh9rizAAlDUWkE8fiazu3YGqG6hPaESzHcSJH5ZRB8f4Z0vcE6ZekKjyOHX
	 4Q3zcT1/pZ/C1sm5rFRWPUIKbvwzkEt36aihs0wHcXXhIEbxLynzt18l6jqQS+jZvQ9oG
	 XSoVQAxocDbDwG+qV2SLp4Sd7HjL0pcGAqXUDEm39baLtkXWK0ObJdoa6s6Mp6EpvdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xYGJ5AxE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA98606A33E
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 18:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xYGJ5AxE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 164171F00936;
	Thu, 10 Dec 2026 18:17:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796926660;
	bh=PuzLGxeEjCBP6GNG4fhrRu1HRXQcWTCNDPq63h6Z42k=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=xYGJ5AxEW86TF5wQsTatEwfrQhjSAUwP2pmABVvgWo3kg9NfdHo9ViE44I8se/Zuw
	 Q7LakKp9vANj3L9QOqPRBJLG0TVB1jIwx60VYO4uQyDNMxYWzLmuz0mw6IPeZyiSKu
	 BbAdHk7ilsx0o178pWjGOuRLbH0F66gguyW1jf9I=
Date: Thu, 10 Dec 2026 10:17:39 -0800
To: mm-commits@vger.kernel.org,osalvador@suse.de,muchun.song@linux.dev,
	david@kernel.org,wujianyue000@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209004300.110088-1-wujianyue000@gmail.com>
References: <20261209004300.110088-1-wujianyue000@gmail.com>
Subject: [to-be-updated] mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap.patch removed from -mm tree
Message-Id: <20261210181740.164171F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb: preserve HPAGE_RESV_UNMAPPED across VMA splits and mremap
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: Jianyue Wu <wujianyue000@gmail.com>
Subject: mm/hugetlb: preserve HPAGE_RESV_UNMAPPED across VMA splits and mremap
Date: Wed,  9 Dec 2026 08:43:00 +0800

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

[akpm@linux-foundation.org: use vma_test() for reservation flag checks]
[wujianyue000@gmail.com: make comments explain why-not-what, per Muchun]
  Link: https://patch.msgid.link/20261210001916.129189-1-wujianyue000@gmail.com
Link: https://patch.msgid.link/20261209004300.110088-1-wujianyue000@gmail.com
Fixes: 04f2cbe35699 ("hugetlb: guarantee that COW faults for a process that called mmap(MAP_PRIVATE) on hugetlbfs will succeed")
Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/bug/linux-b89ccaf3-004c-438f-993c-41b1dce2da11
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>

 mm/hugetlb.c |   15 +++++++++++++++
 1 file changed, 15 insertions(+)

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
@@ -5360,6 +5368,13 @@ unsigned long move_hugetlb_page_tables(s
 	/* Prevent race with file truncation */
 	hugetlb_vma_lock_write(vma);
 	i_mmap_lock_write(mapping);
+	/*
+	 * The reservation owner can unmap the source folio before the
+	 * move. Preserve SIGBUS on later faults in the destination VMA.
+	 */
+	if (!vma_test(vma, VMA_MAYSHARE_BIT) &&
+	    is_vma_resv_set(vma, HPAGE_RESV_UNMAPPED))
+		set_vma_resv_flags(new_vma, HPAGE_RESV_UNMAPPED);
 	if (anon_vma)
 		anon_vma_lock_write(anon_vma);
 	for (; old_addr < old_end; old_addr += sz, new_addr += sz) {
_

Patches currently in -mm which might be from wujianyue000@gmail.com are


