Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237734;
	b=ePrgAKEZqNMTTpRpy+YsEbNQgbFYUkO2HCm106decDuvPWJ+wEAxcaZVp6uhv4Kuzj0W
	 AUDckqi1FxIMLzHebXV14MtO++NfMH/t536sDtulfGR7i+NrwXreG1qSyDriIvisU9kTw
	 kkp9vCNfyzxX1K4obaqRNEw2nqJsZk6PRdN2w7W2TxMQqj0/U9RjLWfixvzwnHGLaDsRy
	 6I5zUalZb+PspGt3HiL10CTo18NM1oBpKtNWao8LyT5vQ3IdDTYtdbBMhTia8f2x3tw0q
	 HaBdzMxlcRujJ35O9QaK9qFTcURNnPMhMudUSe96WmtUwcF+68LV7I+kdu5PXKaA53A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237734;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=q+v0x97BbwJ3GHhRaf7/aCmmVYWdMvepk/zVXNg13mg=;
	b=RNedHb/DQHea5Cao43jQPx486BQr6Sta+WSPZTeA2NlU4/oKBUmdzktkxcY9aq5sScLz
	 o2F0f9wQdl+8tHRypo01hNZwp1cLxq9onTTnGsWRIeUahg8eEI3QIfHovxrRPq1XWmNEG
	 hwtjrmBZQbj/WDQHykKtnTdt5MkaYgKfUDCnC/KFLlAewXlbyvfxPYUst+o8TkG5VLIrP
	 cjIXI1CzIUJfbqJxwuOPmXW9Z+XxhWgBqGfa0eEx3GtVmuc6FDBvprfdpOvuk6hS325RI
	 y8UMvA7lN/NRd2zF5R4jK1rvJbNuLordpMo1cXPM7g0iM7e7bI8jX2kvV6UEzfCfbpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Bb5dP5TU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E08D606A31D
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 08:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Bb5dP5TU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B5EC1F00936;
	Mon, 14 Dec 2026 08:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797237734;
	bh=q+v0x97BbwJ3GHhRaf7/aCmmVYWdMvepk/zVXNg13mg=;
	h=Date:To:From:Subject;
	b=Bb5dP5TUS4E5OkRNQsJPaacAqkLtkScPN7unoEqUyPwiKakfa8Kysd99VtIJ7LAnC
	 qCZUd6jScGDgJ6XYB7N/mnSVG7X57keAj1bzs9bpFyp9ZDDv9HHlHwbif0RwAhPHRK
	 KndYNL0Uv9IKV36/H+YchAn1Qd334HEeL3nnfFXs=
Date: Mon, 14 Dec 2026 00:42:13 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,rppt@kernel.org,
	peterx@redhat.com,panteleev_p@mcst.ru,ljs@kernel.org,kas@kernel.org,
	david@kernel.org,azpijr@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: + userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch added to mm-new branch
Message-Id: <20261214084214.0B5EC1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp marker
has been added to the -mm mm-new branch.  Its filename is
     userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch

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
Subject: userfaultfd: let UFFDIO_ZEROPAGE fill a uffd-wp marker
Date: Fri, 11 Dec 2026 22:10:00 -0800

UFFDIO_ZEROPAGE fails with -EEXIST on an address whose missing fault it is
meant to resolve, when a uffd-wp marker sits in the PTE.  The faulting
thread is not woken.  A monitor which takes -EEXIST to mean "already
filled" and does UFFDIO_WAKE sends the thread round the same fault
forever.

That happens for a range registered MISSING|WP in two cases:

- a MAP_PRIVATE shmem or file mapping: UFFDIO_WRITEPROTECT on a none
  PTE installs a marker, and UFFDIO_ZEROPAGE on a private mapping goes
  to mfill_atomic_pte_zeropage()

- an anonymous mapping with UFFD_FEATURE_WP_UNPOPULATED

A read of the marked address goes handle_pte_marker() -> do_pte_missing()
and reports a VM_UFFD_MISSING fault.  mfill_atomic_pte_zeropage() then
refuses anything but pte_none().  mfill_atomic_install_pte(), which
UFFDIO_COPY uses, already accepts a marker for this reason.

Then userfaultfd(2) manpage tells users that with
UFFDIO_REGISTER_MODE_MISSING the faulting thread stays stopped until the
fault is resolved by either UFFDIO_COPY or UFFDIO_ZEROPAGE.  The kernel
does report a missing fault on an address which holds a uffd-wp marker,
and UFFDIO_COPY resolves it, but UFFDIO_ZEROPAGE fails with -EEXIST and
leaves the thread stopped.

Accept a uffd-wp marker in mfill_atomic_pte_zeropage() too, and keep the
write protection it held on the zero page PTE, as do_anonymous_page()
does, so a later write is still reported.  Test pte_none() first, so
the common case does not pay for decoding a marker.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Pavel V. Panteleev <panteleev_p@mcst.ru>
Cc: Shuah Khan <shuah@kernel.org>
---
Testing (x86_64 KVM guest, with and without this patch):

A thread reads an address holding a uffd-wp marker in a range registered
MISSING|WP.  The monitor answers each MISSING fault with UFFDIO_ZEROPAGE
and wakes the thread on -EEXIST.

                                without patch       with patch
  MAP_PRIVATE memfd             3/3 never complete  3/3 completed
  MAP_PRIVATE tmpfs file        3/3 never complete  3/3 completed
  anon, WP_UNPOPULATED          3/3 never complete  3/3 completed

Without the patch the monitor saw about 100,000 MISSING faults and
-EEXIST returns in 3 seconds.  With it the first UFFDIO_ZEROPAGE
succeeds, the read returns zero, the PTE maps the zero page with the
uffd-wp bit set, and a later write raises one write-protect fault.

Unchanged with the patch: DONTWAKE is honoured, hugetlb still gets
-EINVAL, and present, poison, guard and swap entries still get -EEXIST.
UFFDIO_ZEROPAGE holding the page table lock serializes correctly against
UFFDIO_WRITEPROTECT and a read fault on the same page.

uffd-unit-tests, uffd-stress and uffd-wp-mremap pass with and without the
patch, with KASAN and lockdep enabled and no reports.

UFFDIO_ZEROPAGE over 256MB of none PTEs, medians of ten 20 second runs:
27.30ns/page without the patch, 27.50ns/page with it (ranges 27.2-27.7
and 27.4-27.9).

 mm/userfaultfd.c |   12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

--- a/mm/userfaultfd.c~userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker
+++ a/mm/userfaultfd.c
@@ -618,7 +618,7 @@ static int mfill_atomic_pte_zeropage(str
 	struct vm_area_struct *dst_vma = state->vma;
 	unsigned long dst_addr = state->dst_addr;
 	pmd_t *dst_pmd = state->pmd;
-	pte_t _dst_pte, *dst_pte;
+	pte_t _dst_pte, *dst_pte, dst_ptep;
 	spinlock_t *ptl;
 	int ret;
 
@@ -637,8 +637,14 @@ static int mfill_atomic_pte_zeropage(str
 		goto out_unlock;
 	}
 	ret = -EEXIST;
-	if (!pte_none(ptep_get(dst_pte)))
-		goto out_unlock;
+	dst_ptep = ptep_get(dst_pte);
+	/* A uffd-wp marker holds no data, only the protection: keep that */
+	if (unlikely(!pte_none(dst_ptep))) {
+		if (pte_is_uffd_wp_marker(dst_ptep))
+			_dst_pte = pte_mkuffd(_dst_pte);
+		else
+			goto out_unlock;
+	}
 	set_pte_at(dst_vma->vm_mm, dst_addr, dst_pte, _dst_pte);
 	/* No need to invalidate - it was non-present before */
 	update_mmu_cache(dst_vma, dst_addr, dst_pte);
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

