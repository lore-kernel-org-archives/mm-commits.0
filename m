Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942467;
	b=IrPvaLNLmIbcBgbwvaW5kMHHE2otfRCDQJgoxstnk2K9B86Cs5P/KMxefjV2miq0pY1c
	 bqDqS2v7dDC82x10QDhmV6bVyHbkoD1VXQWX7cQKNulIw+igZjK4xLS2O/EvbE1dFb9rP
	 m0RulgXNqtbsuYtZK21lsMNSTVA+/k9+bZa/Olr4bh/kN5ncOFXlsGHHzw6wXt4468Mdz
	 6jVjehJUPF5IwynUK70uiIUXdP7+En/f2zWkD6CjZ2drHmtmljUjujiz5QCOcKRjs1P2C
	 mCnuwIq7t4eWhoLQraKiRV3x57jxKqFD1jfxBnLWJ6FSNXt4OZgsfwieBKodT8PVBSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942467;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=nZeqrJXw/0Jub5XKqEvPQIosICpzE5LINIYWdAc2ySo=;
	b=xzTLc/2NU7wZ2P4Fulvgs6Wmt7O9WXskhR05Mcv4pd7edrr67xW90sl9+ptgKqIot+/q
	 9Dyb7SMiFv2nuMY/4LhfU4QzdC+4JIGNys9NGFZzCYIT0GFqx7eajM0lz9ZxTCbd6kwDo
	 a/TMcxYuTaAz1tLnYi9xJL8wXBF1vIFz8gTrnzjJpC7mjUDj2b2rWnHcRhxwUvzTwR7d+
	 p7wz0HCzsNlqGkkP1pLW5o++C5CQ/Kl5BJpEWquSBNg+5Gu1C50LaHOfPhcreFGMC1+CR
	 rc3LxPuPDyXwbIs0Skffpn+TI0OLiw8wB7+xLYAK4zzjN4Tbdhtg2yTDIYXsikF0nOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Lk9uahuI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E5C606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Lk9uahuI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EEB91F0092B;
	Thu, 10 Dec 2026 22:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942467;
	bh=nZeqrJXw/0Jub5XKqEvPQIosICpzE5LINIYWdAc2ySo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Lk9uahuIWC3TojQ46AeJlfPzFFOF612hOdCDruvOXzkSoM6uIYET1cwvfPP/kF6iJ
	 CR1gv8EoVB59LYpiuSIw5KZM9KqVsfFELhDCBVoWXYwzSPFGXPI2HjM6Vz/Xwba1wt
	 ZhMLS5ARvkS/Zrd3/ufFlmvjDS1RmRoq6d3XoHmQ=
Date: Thu, 10 Dec 2026 14:41:06 -0800
To: mm-commits@vger.kernel.org,usama.anjum@arm.com,rppt@kernel.org,
	peterx@redhat.com,pankaj.gupta@amd.com,mason@kernel.org,gourry@gourry.net,
	azpijr@gmail.com,1045704958@qq.com,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261118-dax_uffd-v1-1-d776cca1ae17@kernel.org>
References: <20261118-dax_uffd-v1-1-d776cca1ae17@kernel.org>
Subject: [merged mm-stable] mm-userfaultfd-reject-dax-mappings.patch removed from -mm tree
Message-Id: <20261210224107.5EEB91F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/userfaultfd: reject DAX mappings
has been removed from the -mm tree.  Its filename was
     mm-userfaultfd-reject-dax-mappings.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/userfaultfd: reject DAX mappings
Date: Wed, 18 Nov 2026 11:03:00 +0100

UFFD_FEATURE_WP_ASYNC made DAX mappings eligible for userfaultfd
write-protection, but the DAX fault paths have never fully supported it.

DAX faults use vmf_insert_mixed() and vmf_insert_mixed_mkwrite(), which
treats any non-empty PTE, including uffd-wp markers, as an existing
mapping.  A read fault on an uffd-wp marker therefore returns
VM_FAULT_NOPAGE without replacing the marker, causing the fault to repeat
indefinitely.

PAGEMAP_SCAN can also write-protect a DAX PMD, but the huge DAX
write-fault path can make it writable without clearing its uffd-wp bit,
breaking async write tracking.

Device DAX mappings requiring huge-page alignment and cannot serve PTE
faults after UFFDIO_WRITEPROTECT has split their huge mappings.

So let's just disallow DAX mappings in vma_can_userfault() entirely,
making UFFDIO_REGISTER fail with EINVAL.

Link: https://patch.msgid.link/20261118-dax_uffd-v1-1-d776cca1ae17@kernel.org
Fixes: d61ea1cb0095 ("userfaultfd: UFFD_FEATURE_WP_ASYNC")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Reported-by: Jingyi Sun <1045704958@qq.com>
Closes: https://lore.kernel.org/all/tencent_1874C71D4177A1624528043E008DB1A5EF05@qq.com
Reviewed-by: Pankaj Gupta <pankaj.gupta@amd.com>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Muhammad Usama Anjum <usama.anjum@arm.com>

 mm/userfaultfd.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/userfaultfd.c~mm-userfaultfd-reject-dax-mappings
+++ a/mm/userfaultfd.c
@@ -2156,6 +2156,9 @@ static bool vma_can_userfault(struct vm_
 	/* Only mm-backed memory can have its faults handled by userspace. */
 	if (!vma_is_mm_backed(vma))
 		return false;
+	/* DAX fault handlers do not support uffd-wp. */
+	if (vma_is_dax(vma))
+		return false;
 	/* Core mm may discard droppable memory at any time. */
 	if (vma_test_single_mask(vma, VMA_DROPPABLE))
 		return false;
_

Patches currently in -mm which might be from david@kernel.org are

mm-filemap-avoid-retrying-faults-on-uffd-wp-markers.patch
mm-hugetlb-restore-the-reservation-if-vma_needs_reservation-fails.patch
mm-hugetlb-restore-the-reservation-when-racing-with-another-reservation.patch
mm-hugetlb-return-the-reservation-to-the-subpool-on-error.patch
mm-hugetlb-report-reservations-that-we-actually-added-from-hugetlb_reserve_pages.patch
mm-hugetlb-keep-hpage_resv_unmapped-when-forking.patch
mm-hugetlb-always-mark-new-page-cache-folios-migratable.patch
mm-memfd-mark-new-hugetlb-folios-migratable.patch
mm-hugetlb-free-surplus-folios-of-other-nodes-on-free.patch
mm-hugetlb_cma-reset-hugetlb_cma_size-if-the-arch-doesnt-support-it.patch
fs-proc-task_mmu-dont-clear-vm_softdirty-on-hugetlb-vmas.patch
hugetlbfs-fix-integer-overflow-when-punching-holes.patch
hugetlbfs-dont-zero-poisoned-pages-in-a-hole-punch.patch
hugetlbfs-dont-overflow-the-pseudo-vma-address-in-fallocate.patch
hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit.patch
mm-hugetlb-check-eof-for-uffdio_copy-and-uffdio_poison.patch
hugetlbfs-zero-all-hugetlbfs-specific-fields-of-new-inodes.patch
mm-rmap-dont-fail-unmapping-hugetlb-folios-from-private-vmas.patch
mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios.patch
mm-migrate-check-hugetlb-pmd-sharing-in-move_pages.patch
mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect.patch
mm-hugetlb-dont-unshare-pmds-without-pmd-table-sharing.patch
mm-hugetlb-count-migration-entries-at-fork-and-unmap.patch
mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared.patch
mm-hugetlb_cgroup-charge-faults-to-mm-owner.patch

