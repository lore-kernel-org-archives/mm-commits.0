Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237728;
	b=h/Vj+NPG+SMocnXGj1VFRWFFrGyTFOdzV09pyDTjrkFh9UaxT5PbwW4med2sfs6l34Ti
	 20EBWoH9RvIlmCBlsncJV8SoTYsr8+2zI5t21L+y+pVYn/45g7wAZ5kQN5lJesb0dG3Xp
	 k8N8b8DTZdbmfWIQTtUUJAYnmq90wNzsNCzylb+2SMl4UYUqfxCL0d25L9WUPic7yq7cF
	 wp2Otb+OXXB8JelOAiQP8RzZYV8UHo7qikncWf48NiYUMYTdf4VH3y9qfoqZoMkyTupPo
	 Rl4FXdFJ+DVwmngkK6EYzpwAxwIVkGcklxOMGHOKknenkjPIa3ZXglqFQKA1tMIs+5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237728;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=68s0qnJalBle4aqrwNpOFMEjm6vmuSp6acoXY0AbN+M=;
	b=hGHCbiTXOIyxLlcnmtBT4bKeldphxHEFL4OfUJ6iQFoZ8aM1ndeVsbMprNaDgt6iVkuE
	 pYvhDMza9x3kGwqm8I2ymq6cXuKHRU07myFrydUFWHzBpGfKu6D57PspmKfORFedX/6Am
	 czrfFSEjciU7UhWixXSqgczMmfV+KH6d3IsfkNgMG1pVg9p+4e2sSf3AbjfNKh2+ZLmJy
	 k9ZFtvpszqCEGqyFFjrUXCtQqHRtGQ5ZILdZpCjJTCORhjLIrlOhreULBQ/mOkxiqOAG2
	 dtNADRxxHG4Z2BZOPaV0sqkVpcWYgAkyWQIBs0uIEDFEhR14PHSgqQfd74F3SmVRsKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=c9R4YKW0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F72606A31D
	for <mm-commits@vger.kernel.org>; Mon, 14 Dec 2026 08:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=c9R4YKW0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72B861F00936;
	Mon, 14 Dec 2026 08:42:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797237728;
	bh=68s0qnJalBle4aqrwNpOFMEjm6vmuSp6acoXY0AbN+M=;
	h=Date:To:From:Subject;
	b=c9R4YKW0jc0HFffp+8IURSP83+peHGjENoNJj/Fb3VmxUp1DxEO9x78JFClIC7aTF
	 WRS2+wyMHBJNJtNKvEdPRYBCYe/2d2OT6iy4pYFw/fzhW5a1QNr3sz+D7AzyqTzYin
	 NfoFNXnuq+5r2yEcVFOrHJkMKG1duvHtHySobym8=
Date: Mon, 14 Dec 2026 00:42:08 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,rppt@kernel.org,
	peterx@redhat.com,panteleev_p@mcst.ru,ljs@kernel.org,kas@kernel.org,
	david@kernel.org,azpijr@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: + userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch added to mm-new branch
Message-Id: <20261214084208.72B861F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: userfaultfd: don't wait on a missing entry for a write-protect fault
has been added to the -mm mm-new branch.  Its filename is
     userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch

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
Subject: userfaultfd: don't wait on a missing entry for a write-protect fault
Date: Fri, 11 Dec 2026 19:20:00 -0800

A thread which takes a userfaultfd write-protect fault can be left asleep
if the page is unmapped and then unprotected before the thread has put
itself on the wait queue:

  CPU0 (write fault)                   CPU1 (monitor)

  do_wp_page()
    userfaultfd_pte_wp() is true
    pte_unmap_unlock()
                                       madvise(MADV_DONTNEED)
                                         zap_pte_range()
                                           the PTE is now none
                                       userfaultfd_writeprotect()
                                         mwriteprotect_range()
                                           nothing to unprotect
                                         wake_userfault()
                                           CPU0 is not queued yet
    handle_userfault(vmf, VM_UFFD_WP)
      __add_wait_queue()
      userfaultfd_must_wait()
        pte_none(ptent): return true
      schedule()

userfaultfd_must_wait() is there to catch a wakeup which came before
__add_wait_queue(), but for pte_none() it returns true whatever the fault
was.  That is right for VM_UFFD_MISSING and VM_UFFD_MINOR faults, which
wait for userspace to fill in the PTE.  It is wrong for VM_UFFD_WP: a none
PTE is not write-protected and the wakeup has been and gone.  CPU0 sleeps
until it gets a signal or the monitor wakes that address again, which a
monitor that never reads fault messages won't do.

Return false there for VM_UFFD_WP, so that the fault is retried on the
missing entry.  Do the same for pmd_none() and for huge_pte_none() in
userfaultfd_huge_must_wait(), which wp_huge_pmd() and hugetlb_fault()
reach the same way.  A write-protected unpopulated PTE holds a marker,
and pte_is_uffd_marker() still waits for that.

A none PTE can also be seen briefly while change_protection() updates it.
The fault is then retried and sees the updated PTE.

CPU1 has to do all this between CPU0's pte_unmap_unlock() and
userfaultfd_must_wait(), so it is rare.  It was found by reading the
code and has only been reproduced with a delay added there.

Fixes: 63b2d4174c4a ("userfaultfd: wp: add the writeprotect API to userfaultfd ioctl")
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
Testing:

To hit the window reliably, a test-only 2 second delay was added
between dropping the fault locks and calling handle_userfault() in
do_wp_page(), wp_huge_pmd() and hugetlb_fault().  One thread writes a
populated, write-protected page.  During the delay another thread does
MADV_DONTNEED on it and then unprotects it with UFFDIO_WRITEPROTECT.
Nothing reads fault messages.

                              without patch   with patch
  anon pte, do_wp_page        3/3 hung        3/3 completed
  THP pmd, wp_huge_pmd        3/3 hung        3/3 completed
  hugetlb                     3/3 hung        3/3 completed
  shmem pte, do_wp_page       3/3 hung        3/3 completed
  THP split in the window     3/3 hung        3/3 completed

With the patch the write completes right after the delay and the
written value is seen.  UFFDIO_WRITEPROTECT_MODE_DONTWAKE, or migrating
the page with move_pages() first, changes nothing.  Without the delay
no hang was seen in 4.6 million writes, with or without the patch.

Faults which should still wait do so with the patch, and their messages
are delivered:

- region also registered MISSING or MINOR: the retried fault blocks as
  a missing or minor fault (pte, pmd, shmem, hugetlb)
- MADV_DONTNEED with no unprotect on shmem and hugetlb, where the
  re-check finds a write-protect marker
- UFFDIO_REGISTER_MODE_RWP read and write faults, with MADV_DONTNEED
  before the access or while blocked: same with and without the patch

A monitor which does read messages no longer gets a write-protect
message for the missing entry.

A write-protect fault loop which takes the re-check on every fault showed
no performance difference (medians of six 20 second runs: 84895 faults/sec
without the patch, 83629 with it).

 mm/userfaultfd.c |   13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

--- a/mm/userfaultfd.c~userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault
+++ a/mm/userfaultfd.c
@@ -2639,7 +2639,7 @@ static inline bool userfaultfd_huge_must
 
 	/* Entry is still missing, wait for userspace to resolve the fault. */
 	if (huge_pte_none(pte))
-		return true;
+		return !(reason & VM_UFFD_WP);
 	/* UFFD PTE markers require userspace to resolve the fault. */
 	if (pte_is_uffd_marker(pte))
 		return true;
@@ -2684,6 +2684,11 @@ static inline bool userfaultfd_huge_must
  * userfault that has already been resolved, if userfaultfd_read_iter and
  * UFFDIO_COPY|ZEROPAGE are being run simultaneously on two different
  * threads.
+ *
+ * A pte_none() entry means wait, except for a write-protect fault: a pte_none()
+ * entry is not write-protected, so there is nothing for userspace to resolve,
+ * and the UFFDIO_WRITEPROTECT unprotect which cleared it may already have
+ * been and gone without waking us.  Return false and the fault is retried.
  */
 static inline bool userfaultfd_must_wait(struct userfaultfd_ctx *ctx,
 					 struct vm_fault *vmf,
@@ -2714,7 +2719,7 @@ static inline bool userfaultfd_must_wait
 again:
 	_pmd = pmdp_get_lockless(pmd);
 	if (pmd_none(_pmd))
-		return true;
+		return !(reason & VM_UFFD_WP);
 
 	/*
 	 * A race could arise which would result in a softleaf entry such as
@@ -2745,8 +2750,10 @@ again:
 
 	ret = true;
 	/* Entry is still missing, wait for userspace to resolve the fault. */
-	if (pte_none(ptent))
+	if (pte_none(ptent)) {
+		ret = !(reason & VM_UFFD_WP);
 		goto out;
+	}
 	/* UFFD PTE markers require userspace to resolve the fault. */
 	if (pte_is_uffd_marker(ptent))
 		goto out;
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

