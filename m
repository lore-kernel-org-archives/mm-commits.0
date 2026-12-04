Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342727;
	b=wEVpmsuZKyMhpqvLhcPN2Ha0h97uyiPc2XmY3BaG7I0IwIFrHz6ca6sAeplnQts31nMV
	 fw0Rbvjqcm2Ryu0fyT8nbeQLndx/s0bjFMVufaa5bKzod9CF78GCwCGMmcbvB9oMkoLa4
	 WZH4J2wkaIHLyrE8cgTfioHlHWoVHut655FsstJbPgn0R7iYf5C1CRf7dfTU4juT3XJt8
	 OPi+9vD9xM3gYeEUWlKt1RBledEtqBxfzMuzsOWGS/myMHHG4bNm7ZAUVRxSRr8tpphWy
	 WQIw8xlEtbKHjX6lfPwiYJPCQRiGC/k9qszsOF53i7ce6vMjDNgC5JQ1oMADq5TxkYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342727;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Pp+n58sLytH9e1iNCD6+lxwEfIbv94Yj9+/X9dZLEIE=;
	b=Y0TJfg7lbx8ayAaJvbAezhp8KgoB7C+33MdeU5rl8KDIjzI0dfJzOpal5GjnORErRVJV
	 x2iedN2Bo18eLildW64pxAWYWomFfyoJLM4LgazdiynXKyetTbXPVkgbzYIKkntHcH+/0
	 sgPaRvGXcGmVImUGw6DdNwmhXAQ8QKTyeWkqV/cePnhfzHhBwwKOwWI8Oe1qXYnAQ6LYO
	 jS/jhFu0fGh2GDg7G54koMPXuj0hiHY2/lG1ikj4lCmyOYARQrNCGPjQlHG1b2qPAPOio
	 k7oJZDs9pVZj4N/ZSVjjkGio0JR0ex31307f9RwJJTph5yatNGbHf3oQcxPtkJrDEXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KwCTEX42;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE86606A32C
	for <mm-commits@vger.kernel.org>; Fri,  4 Dec 2026 00:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KwCTEX42
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A08B31F000C2;
	Fri,  4 Dec 2026 00:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796342726;
	bh=Pp+n58sLytH9e1iNCD6+lxwEfIbv94Yj9+/X9dZLEIE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=KwCTEX42X8Sdodl3b88SN+OnMp6N95Z2Cs0dndKgDDNsFqG46exB+bMAbt/C84kr1
	 CXmXbGw5tEhGlsrDXQMRkfYvMi7C/kKcs7HgXYKhOzDHWr/1xEvFTMN+MugX5Npo06
	 ks0HKkTirzUYA5CTcpz7AoFQrV0hpuCQyqEK5lxg=
Date: Thu, 03 Dec 2026 16:05:26 -0800
To: mm-commits@vger.kernel.org,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <45997a78-95bd-4e50-b433-f64237f9ec1a@kernel.org>
References: <45997a78-95bd-4e50-b433-f64237f9ec1a@kernel.org>
Subject: [folded-merged] mm-hugetlb-account-temporary-folios-separately-fix.patch removed from -mm tree
Message-Id: <20261204000526.A08B31F000C2@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm-hugetlb-account-temporary-folios-separately-fix
has been removed from the -mm tree.  Its filename was
     mm-hugetlb-account-temporary-folios-separately-fix.patch

This patch was dropped because it was folded into mm-hugetlb-account-temporary-folios-separately.patch

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm-hugetlb-account-temporary-folios-separately-fix
Date: Sun, 22 Nov 2026 19:21:43 +0100

In combination with

	mm/hugetlb: preserve persistent flags when returning folios to the pool

This results in an issue during boot.

This fix is required.

Link: https://patch.msgid.link/45997a78-95bd-4e50-b433-f64237f9ec1a@kernel.org
Signed-off-by: "David Hildenbrand (Arm)" <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 mm/hugetlb.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/hugetlb.c~mm-hugetlb-account-temporary-folios-separately-fix
+++ a/mm/hugetlb.c
@@ -1792,8 +1792,8 @@ void free_huge_folio(struct folio *folio
 		h->resv_huge_pages++;
 
 	if (folio_test_hugetlb_temporary(folio)) {
-		folio_clear_hugetlb_temporary(folio);
 		remove_hugetlb_folio(h, folio, false);
+		folio_clear_hugetlb_temporary(folio);
 		spin_unlock_irqrestore(&hugetlb_lock, flags);
 		update_and_free_hugetlb_folio(h, folio, true);
 	} else if (h->surplus_huge_pages_node[nid]) {
_

Patches currently in -mm which might be from david@kernel.org are

mm-mprotect-dont-skip-uffd-marker-install-when-racing-with-pte-table-reclaim.patch
mm-userfaultfd-prevent-poison-marker-loss.patch
mm-hugetlb-compare-against-persistent-count-when-freeing-lowmem-folios.patch
mm-hugetlb-preserve-reservations-when-shrinking-on-highmem.patch
mm-hugetlb-account-temporary-folios-separately.patch
mm-hugetlb-serialize-page-cache-allocations-with-truncation.patch
mm-hugetlb-serialize-page-cache-allocations-with-truncation-fix.patch
mm-memfd-recheck-the-page-cache-before-allocating-a-hugetlb-folio.patch
mm-hugetlb-count-again-if-the-reserve-map-shrank.patch
mm-hugetlb-account-restored-reservations-before-freeing-folios.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush.patch
mm-userfaultfd-reject-dax-mappings.patch
mm-filemap-avoid-retrying-faults-on-uffd-wp-markers.patch
mm-hugetlb-restore-the-reservation-if-vma_needs_reservation-fails.patch
mm-hugetlb-restore-the-reservation-when-racing-with-another-reservation.patch
mm-hugetlb-return-the-reservation-to-the-subpool-on-error.patch
mm-hugetlb-report-reservations-that-we-actually-added-from-hugetlb_reserve_pages.patch
mm-hugetlb-keep-hpage_resv_unmapped-when-forking.patch
mm-hugetlb-always-mark-new-page-cache-folios-migratable.patch
mm-memfd-mark-new-hugetlb-folios-migratable.patch
mm-hugetlb-free-surplus-folios-of-other-nodes-on-free.patch
mm-hugetlb-wait-for-deferred-frees-before-failing-an-allocation.patch
mm-hugetlb_cma-reset-hugetlb_cma_size-if-the-arch-doesnt-support-it.patch
fs-proc-task_mmu-dont-clear-vm_softdirty-on-hugetlb-vmas.patch
hugetlbfs-fix-integer-overflow-when-punching-holes.patch
hugetlbfs-dont-zero-poisoned-pages-in-a-hole-punch.patch
hugetlbfs-dont-overflow-the-pseudo-vma-address-in-fallocate.patch
hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit.patch
hugetlbfs-dont-skip-private-vmas-when-unmapping-on-truncation.patch
mm-hugetlb-serialize-private-faults-with-truncation.patch
mm-hugetlb-check-eof-for-uffdio_copy-and-uffdio_poison.patch
hugetlbfs-zero-all-hugetlbfs-specific-fields-of-new-inodes.patch
mm-rmap-dont-fail-unmapping-hugetlb-folios-from-private-vmas.patch
mm-hugetlb-only-check-pmd-table-sharing-for-pmd-sized-folios.patch
mm-migrate-check-hugetlb-pmd-sharing-in-move_pages.patch
mm-hugetlb-dont-share-page-tables-of-a-vma-during-mprotect.patch
mm-hugetlb-count-migration-entries-at-fork-and-unmap.patch
mm-hugetlb-stop-accounting-hugetlbpages-once-pmd-tables-were-shared.patch
mm-hugetlb_cgroup-charge-faults-to-mm-owner.patch

