Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237721;
	b=MQ60FQklqaya3uxBOpdvptNNfgldq1xKtXeLgNITvKkTo65tx+mL8nUzCnQk16aMvlMr
	 Ru3tQ9mcSmzuqW0sD9T/RHYG0GPmIZOO0CZclqDHCmz+FWXCgzWeUsteQrTVMZxECha/M
	 g/jZExJodYBdXR9M1bZUfjk7T8WR8FiTD0cGIzOyQcJ4xY+smr4j99AAkaRetFk8w3tZL
	 SEqIk1+yaQXu1CfoD5CShhl0xSfn2kFpAbRsoSoVVvY14n+/tZuFeVLl3GN7PZyPZXh2r
	 H9NygBq0wgTZHqtbOQFfeWWD5abHtpiM+y1ZeiMVO3RQAq0lQi8fkrpSWeB0TgsZvHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237721;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=wgSu4lKHzwfXxOqHoTw1Et8jROmc5MRQhnHKeMLnI8g=;
	b=LVkxCimsJV9UOHtfw5pVVcQDexl2EZ48o5b6b15027rqDG9m5LYj2b6ncYT5o8JB9ndb
	 HQXenB6nFL0ZaEBuaEXDzM+BoFJ6LHK9PdhNB7FMcUQtx0s+aRZYobDI+7RsTvVMV93AM
	 715i8OhA02ibdi/UyRaIXXF3qc1ngptjwsTT/x3dgi0aZ6d7swLaovJGDpVeU98F3N42u
	 f8Gx/KwKxe2Yrai/8tMIMUGt51MxpFTK3RV+sAqOevfGu5i5QnKpHVStQgzLuIQS7lfOX
	 UYe0SBMHipAvrErQoBnhs3GJCTttVK+x4AWRy2oynkPgtDDS8PswogeBrQtoRaUT1lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nX09FbtB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EDE606A331
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 08:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nX09FbtB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F2EC1F00936;
	Mon, 14 Dec 2026 08:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797237721;
	bh=wgSu4lKHzwfXxOqHoTw1Et8jROmc5MRQhnHKeMLnI8g=;
	h=Date:To:From:Subject;
	b=nX09FbtBP3Oa0Iu7HdGyRWeqOsZ8/m4p2PcYBvOLvjpbK7OEnzWlZeL0GCMEFZ7fK
	 I7dedj0CBzzMYefwBB6vy7JeY5Sto5J2yOh04bxdZyIoMVBEpXFRyVDFcb8CMIeu4x
	 U9NkQpJxdDnTD1yQrnkm3YIbHIarmxa91HBlMZaI=
Date: Mon, 14 Dec 2026 00:42:00 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,rppt@kernel.org,
	peterx@redhat.com,panteleev_p@mcst.ru,ljs@kernel.org,kas@kernel.org,
	david@kernel.org,azpijr@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: + userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch added to mm-new branch
Message-Id: <20261214084201.2F2EC1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: userfaultfd: fix lost wakeup after UFFDIO_WRITEPROTECT unprotect
has been added to the -mm mm-new branch.  Its filename is
     userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch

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
Subject: userfaultfd: fix lost wakeup after UFFDIO_WRITEPROTECT unprotect
Date: Fri, 11 Dec 2026 14:45:00 -0800

Patch series "mm/userfaultfd: various fixes".

A fix for a race which Pavel reported plus fixes for three issues I
encountered while working on that.

Two of the races were demonstrated on regular mainline code; the third
race is so tight I could only demonstrate it by adding a race-widening
delay.

Fixes 1-3 are minor and aren't securiy-affecting.  Patch #5 is probably
less minor - we aren't doing what the manpage says we do.

1: Fix race in the WP fault re-check against UFFDIO_WRITEPROTECT unprotect
2: Don't sleep on a WP fault whose page was zapped and then unprotected
3: The same as 2: for RWP faults
4: Add a selftest for 5:
5: Let UFFDIO_ZEROPAGE fill a uffd-wp marker rather than fail with -EEXIST


This patch (of 5):

A thread which takes a userfaultfd write-protect fault can be left asleep
after UFFDIO_WRITEPROTECT has unprotected the page.  It sleeps until a
signal arrives or that address is unprotected or UFFDIO_WAKEd again.  A
monitor which only protects and unprotects, and never reads fault
messages, never wakes it.

	fault				UFFDIO_WRITEPROTECT, unprotect
	do_wp_page()
	  sees the uffd bit
	  drops the page table lock
					change_protection()
					  clears the uffd bit
					  leaves the write bit clear
					wake_userfault()
					  nobody is queued
	handle_userfault()
	  queues on fault_pending_wqh
	  userfaultfd_must_wait()
	    !pte_write(), so wait

Unprotect leaves the write bit clear when a write must still fault: a
page which has to be copied, a clean PTE in a shared mapping, and any
hugetlb page.  Before v6.3 unprotect never set the write bit in a private
mapping, so there every anonymous page is affected.

userfaultfd_must_wait() and userfaultfd_huge_must_wait() re-check the
page table after queueing, but they test the write bit.  Test the uffd
bit instead, as do_wp_page(), wp_huge_pmd() and hugetlb_fault() do before
calling handle_userfault().

Fixes: 63b2d4174c4a ("userfaultfd: wp: add the writeprotect API to userfaultfd ioctl")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Pavel V. Panteleev <panteleev_p@mcst.ru>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
---
Testing (x86_64 KVM guest, 7.4-rc6 based mm tree, with and without
this patch):

To hit the window reliably, a test-only 2 second delay was added between
dropping the fault locks and calling handle_userfault() in do_wp_page(),
wp_huge_pmd() and hugetlb_fault().  The test registers a region with
UFFDIO_REGISTER_MODE_WP, write-protects it and forks so the page is shared
copy-on-write.  One thread writes the page.  Another thread unprotects it
800ms later with UFFDIO_WRITEPROTECT (wake enabled) and never reads fault
messages.

                        without patch   with patch
  anon pte, do_wp_page  3/3 hung        3/3 completed
  THP pmd, wp_huge_pmd  3/3 hung        3/3 completed
  hugetlb               3/3 hung        3/3 completed

With the patch the write completes right after the delay and the written
value is seen.  The THP stayed a single huge pmd on every run.

Without the delay, 48 threads racing copy-on-write writes against
unprotect on an otherwise idle 64 CPU guest lost the wakeup 57 times in
2.29 million writes without the patch (about 1 in 40,000), and never in
2.68 million writes with it.

uffd-unit-tests (122/122) and uffd-stress on anon, shmem and hugetlb
pass with and without the patch, with KASAN and lockdep enabled and no
reports.

A write-protect fault loop which takes the re-check on every fault
showed no performance difference: medians of five 20 second runs were
83480 faults/sec without the patch and 83476 with it.

 mm/userfaultfd.c |   10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

--- a/mm/userfaultfd.c~userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect
+++ a/mm/userfaultfd.c
@@ -2646,7 +2646,7 @@ static inline bool userfaultfd_huge_must
 	/*
 	 * Concurrent migration may have replaced the present PTE with a
 	 * non-marker swap entry between fault delivery and this lockless
-	 * re-check. huge_pte_write() on a swap entry decodes random offset
+	 * re-check. huge_pte_uffd() on a swap entry decodes random offset
 	 * bits, so gate it on pte_present(). The migration completion path
 	 * will re-deliver the fault if it still needs userspace.
 	 */
@@ -2656,7 +2656,7 @@ static inline bool userfaultfd_huge_must
 	 * If VMA has UFFD WP faults enabled and WP fault, wait for userspace to
 	 * resolve the fault.
 	 */
-	if (!huge_pte_write(pte) && (reason & VM_UFFD_WP))
+	if (huge_pte_uffd(pte) && (reason & VM_UFFD_WP))
 		return true;
 	/*
 	 * PTE is still RW-protected (protnone with uffd bit), wait for
@@ -2725,7 +2725,7 @@ again:
 		return false;
 
 	if (pmd_trans_huge(_pmd)) {
-		if (!pmd_write(_pmd) && (reason & VM_UFFD_WP))
+		if (pmd_uffd(_pmd) && (reason & VM_UFFD_WP))
 			return true;
 		if (pmd_protnone(_pmd) && pmd_uffd(_pmd) &&
 		    (reason & VM_UFFD_RWP))
@@ -2753,7 +2753,7 @@ again:
 	/*
 	 * Concurrent swap-out / migration may have replaced the present PTE
 	 * with a non-marker swap entry between fault delivery and this
-	 * lockless re-check. pte_write() on a swap entry decodes random
+	 * lockless re-check. pte_uffd() on a swap entry decodes random
 	 * offset bits, so gate it on pte_present(). The page-in path will
 	 * re-deliver the fault if it still needs userspace.
 	 */
@@ -2765,7 +2765,7 @@ again:
 	 * If VMA has UFFD WP faults enabled and WP fault, wait for userspace to
 	 * resolve the fault.
 	 */
-	if (!pte_write(ptent) && (reason & VM_UFFD_WP))
+	if (pte_uffd(ptent) && (reason & VM_UFFD_WP))
 		goto out;
 	/*
 	 * PTE is still RW-protected (protnone with uffd bit), wait for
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

