Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237740;
	b=h5gUM2ha+2uG3y3KDnBMvwDXLQUI+xfPnBDN9PTB4q0R3zgOb0mbPdKH3cuaREH8Cwts
	 JpO9FI8OIdaLEVQtxgYAZOZtb4r4eIeH3HzBWI0cYmHRvgmHJCNFKt6WIcV0mEZOlXKyV
	 AF3xybs3bvfWApz7MZggxXgOekvB82Q/l8yw1IlxmZ3rRL7XQPMqlYdvWy0wuiTmOMZFu
	 E/iA4auyAzefg5O+8FhinPnto3RV334xZ1WJz05IMvYWw0u9HDJn3pl7rR8htSsPDtTqA
	 uuJUI65uiHvc10YZxSdmRlejBAyAWQo73dwMKRNTiUC0el7OrMhtmEEwMxQ1lSfGIbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237740;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=8wk4pBK/D7SStIaA3f/9wkrSDCs2Z52ufgPt53TQCBA=;
	b=3sBT3hBgNl7IfyW9k2vC3zLllOg4ObFqHpzeW2rC1mbAoyYK3F7rhiuiq9sKsKxadbTP
	 L6J1jLkiOBaD8tfXsBapzkr7gWL15Lh6qeoMJQVbsviuOkw5LAoPvRQG5d9Bx6x50Oldn
	 PaPAWGRuSdS82Y8yuckGa6NcI6Xo9F2l/GXJMRds7l+cb6EHeerj2yokfgrp6woGLVIfH
	 BDEnxSH0IKDyn92B4psZVrjBHO0YdWKkuoUPdoWRvS8VQAlt3u/FvNZ0tbK5Nky2oF229
	 nf4q3YqDlw4to2ZVH6K4w8rSwLo9tEdmynzHvazAo0Wg3T0DfBITH1xqcIEWlQxXLLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fPrhb0eR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE4E606A31D
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 08:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fPrhb0eR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D8731F01563;
	Mon, 14 Dec 2026 08:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797237740;
	bh=8wk4pBK/D7SStIaA3f/9wkrSDCs2Z52ufgPt53TQCBA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=fPrhb0eRSLfflE47f8E2I4v9niLsEZ6qkp0m7Vyt6Wsk3TNaNgBedAtygR5HRD/et
	 yCnuOs8l8K8qYNfK7x1S1ZqRQyWpU+4H48fCkD0774GFTL9oglIUMDax5TJPZUm84s
	 hxZ9pOiJ6mH4+XYv3YlT0TW3/B5yGsGxG9D6mgZ0=
Date: Mon, 14 Dec 2026 00:42:20 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,rppt@kernel.org,
	peterx@redhat.com,panteleev_p@mcst.ru,ljs@kernel.org,kas@kernel.org,
	david@kernel.org,azpijr@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <ax-lkTE08MmYm8Mm@kernel.org>
References: <ax-lkTE08MmYm8Mm@kernel.org>
Subject: + userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker-fix.patch added to mm-new branch
Message-Id: <20261214084220.8D8731F01563@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker-fix
has been added to the -mm mm-new branch.  Its filename is
     userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker-fix.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker-fix.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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
From: Andrew Morton <akpm@linux-foundation.org>
Subject: userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker-fix
Date: Mon, 14 Dec 2026 00:40:00 -0800

s/dst_ptep/old_dst_pte/, per Mike

Link: https://lore.kernel.org/ax-lkTE08MmYm8Mm@kernel.org
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Pavel V. Panteleev <panteleev_p@mcst.ru>
Cc: Shuah Khan <shuah@kernel.org>

 mm/userfaultfd.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/mm/userfaultfd.c~userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker-fix
+++ a/mm/userfaultfd.c
@@ -618,7 +618,7 @@ static int mfill_atomic_pte_zeropage(str
 	struct vm_area_struct *dst_vma = state->vma;
 	unsigned long dst_addr = state->dst_addr;
 	pmd_t *dst_pmd = state->pmd;
-	pte_t _dst_pte, *dst_pte, dst_ptep;
+	pte_t _dst_pte, *dst_pte, old_dst_pte;
 	spinlock_t *ptl;
 	int ret;
 
@@ -637,10 +637,10 @@ static int mfill_atomic_pte_zeropage(str
 		goto out_unlock;
 	}
 	ret = -EEXIST;
-	dst_ptep = ptep_get(dst_pte);
+	old_dst_pte = ptep_get(dst_pte);
 	/* A uffd-wp marker holds no data, only the protection: keep that */
-	if (unlikely(!pte_none(dst_ptep))) {
-		if (pte_is_uffd_wp_marker(dst_ptep))
+	if (unlikely(!pte_none(old_dst_pte))) {
+		if (pte_is_uffd_wp_marker(old_dst_pte))
 			_dst_pte = pte_mkuffd(_dst_pte);
 		else
 			goto out_unlock;
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

mips-rename-unroll-to-avoid-clang-pragma-collision.patch
mm-zsmalloc-pin-the-module-once-its-movable_ops-are-registered.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker-fix.patch
selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch
lib-test_xarray-fix-lockdep-splat-in-check_xa_root_offset.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
kernfs-clear-sb_posixacl-on-new-superblocks.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

