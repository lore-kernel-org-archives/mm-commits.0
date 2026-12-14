Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237731;
	b=un5U4+8/Gbd10/uQW8Re1G/INAqh/sTJDVm1nh3sSx7iGb7R7KT9e9Hg8qSeEx1sESUd
	 SXoOMtr79Muyz5rpHKJdVVXtPzm4uQwkxkpFeUI1cjSIovgwX646ikW4MCBXN5sguTZXp
	 DmozZxklUOuVhwYdb0zmJY92QBdHyZExW9WlpZ8mgEhdhiIYmS53D4hR96YjrQ6n4OaBY
	 XUu901PTWgzDGNk6dY959aXoQuwmD7/VfRSCLKXAUQ6tzCl1WwN/lDsomRBjpSzbTNypJ
	 AZ2mI/qB0Re7eYQr65w9NA9mW4IKxeRtDQbyLEtYpbVilRDx3QxESIppRwDoteeptNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237731;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=L1StHqAxeD9rhSldCVukzNsPhb5uA4xqSXpcq1xt5gs=;
	b=b5s4QvYLja5CH8alGOAFc0Uk8lZUjsVarlB0HnFTMnZcIiFPuE0/5aqfIkYMzq8JzLOL
	 bKEemWODahi62yf1HuEWgLoHtE6SYGvTiHP7bpQS4GpqeZ6JxwQxom2IjJAY0cVtcS0tm
	 NUTvuHqHbckgyVXqcfFrjEzpd73KVMqu+VlEgN+7d6iekX1mS2F68gQ1eNduG93mF4STg
	 +gxsPbCK7x7zUNoji7O/TxjweqqM80DsokzcAmAcShw1Er2KDjny+nyOPNVeDmceeaEBD
	 zD1q2DMFYK3rSuOAm3w8lhXtukcY0RVJHR+MEDtCsNGFZTrhv86B+II1fRiWWsNuheA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SSTv8Lhd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33BE606A31D
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 08:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SSTv8Lhd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DAB71F00936;
	Mon, 14 Dec 2026 08:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797237731;
	bh=L1StHqAxeD9rhSldCVukzNsPhb5uA4xqSXpcq1xt5gs=;
	h=Date:To:From:Subject;
	b=SSTv8LhdGDSqZbeivJE1mgwD8YmVldUmRR6UcItffwIQq2LCtNhOGN2Fl7FM8zEML
	 4bNgEm3w+4y7lo7sUGcsxauGEYvZ7ABqMkXGABDGYdZOuGe0QodegdPnTsf1OP3YBQ
	 VJXL7Uts47MKOwugJJT+B/qzIDrr1zgvaLjTCHKg=
Date: Mon, 14 Dec 2026 00:42:10 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,rppt@kernel.org,
	peterx@redhat.com,panteleev_p@mcst.ru,ljs@kernel.org,kas@kernel.org,
	david@kernel.org,azpijr@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: + userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch added to mm-new branch
Message-Id: <20261214084211.2DAB71F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: userfaultfd: don't wait on a missing entry for an RWP fault
has been added to the -mm mm-new branch.  Its filename is
     userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch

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
Subject: userfaultfd: don't wait on a missing entry for an RWP fault
Date: Fri, 11 Dec 2026 22:10:00 -0800

"userfaultfd: don't wait on a missing entry for a write-protect fault"
fixed a hang for VM_UFFD_WP.  VM_UFFD_RWP faults have the same hang:

  CPU0 (read fault)                    CPU1 (monitor)

  handle_pte_fault()
    userfaultfd_pte_rwp() is true
    do_uffd_rwp()
      pte_unmap()
                                       madvise(MADV_DONTNEED)
                                         zap_pte_range()
                                           the PTE is now none
                                       userfaultfd_rwprotect()
                                         mrwprotect_range()
                                           nothing to unprotect
                                         wake_userfault()
                                           CPU0 is not queued yet
      handle_userfault(vmf, VM_UFFD_RWP)
        __add_wait_queue()
        userfaultfd_must_wait()
          pte_none(ptent): return true
        schedule()

RWP never leaves a marker in a none entry, so a none entry is not
RWP-protected and there is nothing to wait for.  Treat VM_UFFD_RWP like
VM_UFFD_WP in the pte_none(), pmd_none() and huge_pte_none() tests.
do_huge_pmd_uffd_rwp() and hugetlb_fault() reach them the same way.

Fixes: 2d427bb01639 ("mm/userfaultfd: add RWP fault delivery and expose UFFDIO_REGISTER_MODE_RWP")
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

To hit the window reliably, a test-only 2 second delay was added between
pte_unmap() and handle_userfault() in do_uffd_rwp(),
do_huge_pmd_uffd_rwp() and hugetlb_fault().  One thread reads an
RWP-protected page.  During the delay another thread does MADV_DONTNEED
on it and then unprotects it with UFFDIO_RWPROTECT.  Nothing reads fault
messages.

                              without patch   with patch
  anon pte                    3/3 hung        3/3 completed
  THP pmd                     3/3 hung        3/3 completed
  hugetlb                     3/3 hung        3/3 completed
  shmem pte                   2/2 hung        2/2 completed
  page table freed, pmd_none  2/2 hung        2/2 completed

Unlike the write-protect case, this one also hits without the delay.
Eight reader/unprotect pairs on a 64 CPU guest, 20 seconds per run,
counting readers left asleep:

                              without patch   with patch
  anon pte                    2 in 2.57M      0 in 2.59M
  anon pte, reader preempted  352 in 725k     0 in 1.26M
  THP pmd                     0 in 505k       0 in 488k
  THP pmd, reader preempted   110 in 343k     0 in 375k
  hugetlb                     547 in 125k     0 in 148k
  hugetlb, reader preempted   556 in 107k     0 in 99k

("reader preempted": a SCHED_FIFO thread preempts the reader in the
window.)

Faults which should still wait do so with the patch: a region also
registered MISSING or MINOR (the retried fault blocks as a missing or
minor fault and its message is delivered), and a page which was
migrated, paged out or had its THP split but was not unprotected.  A
thread whose page is dropped and never unprotected now completes
instead of waiting, and no RWP message is sent for it.

uffd-unit-tests (122/122), uffd-stress and uffd-wp-mremap pass with and
without the patch, with KASAN and lockdep enabled and no reports.

The patch changes only a constant mask on the slow path, so no
performance test was run.

 mm/userfaultfd.c |   15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

--- a/mm/userfaultfd.c~userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault
+++ a/mm/userfaultfd.c
@@ -2639,7 +2639,7 @@ static inline bool userfaultfd_huge_must
 
 	/* Entry is still missing, wait for userspace to resolve the fault. */
 	if (huge_pte_none(pte))
-		return !(reason & VM_UFFD_WP);
+		return !(reason & (VM_UFFD_WP | VM_UFFD_RWP));
 	/* UFFD PTE markers require userspace to resolve the fault. */
 	if (pte_is_uffd_marker(pte))
 		return true;
@@ -2685,10 +2685,11 @@ static inline bool userfaultfd_huge_must
  * UFFDIO_COPY|ZEROPAGE are being run simultaneously on two different
  * threads.
  *
- * A pte_none() entry means wait, except for a write-protect fault: a pte_none()
- * entry is not write-protected, so there is nothing for userspace to resolve,
- * and the UFFDIO_WRITEPROTECT unprotect which cleared it may already have
- * been and gone without waking us.  Return false and the fault is retried.
+ * A pte_none() entry means wait, except for a WP or RWP fault: a pte_none()
+ * entry is not protected, so there is nothing for userspace to resolve, and
+ * the UFFDIO_WRITEPROTECT or UFFDIO_RWPROTECT unprotect which cleared it may
+ * already have been and gone without waking us.  Return false and the fault
+ * is retried.
  */
 static inline bool userfaultfd_must_wait(struct userfaultfd_ctx *ctx,
 					 struct vm_fault *vmf,
@@ -2719,7 +2720,7 @@ static inline bool userfaultfd_must_wait
 again:
 	_pmd = pmdp_get_lockless(pmd);
 	if (pmd_none(_pmd))
-		return !(reason & VM_UFFD_WP);
+		return !(reason & (VM_UFFD_WP | VM_UFFD_RWP));
 
 	/*
 	 * A race could arise which would result in a softleaf entry such as
@@ -2751,7 +2752,7 @@ again:
 	ret = true;
 	/* Entry is still missing, wait for userspace to resolve the fault. */
 	if (pte_none(ptent)) {
-		ret = !(reason & VM_UFFD_WP);
+		ret = !(reason & (VM_UFFD_WP | VM_UFFD_RWP));
 		goto out;
 	}
 	/* UFFD PTE markers require userspace to resolve the fault. */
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

