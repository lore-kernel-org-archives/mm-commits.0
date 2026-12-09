Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794976;
	b=DVssk6n5x7Pa9Pp9vG+S8M/H7C1M5HsC+CJqZZOCZ+aAtqs4S9umod4u01/nVYiR0W06
	 MK6YO5Qyv3Ltma7jpes+yG5BfcVTQHBT6HOTGQqkSl2WTg7GVmxgAEVm5TxNbDRxF6Z7X
	 /GOMwRW6/e+DJOXfqLi36FXNdeJSM+w0GVh9GH6DxRg4b3USkdfw3yj4ZeDGwAkYhQgUp
	 XvnhnAfNPiPFePzgjGCNnXzFN2koBQancMLljAPTUWkn+eJ8EEDH/gAfmaCul4d/AZhrk
	 Q4Xnfg6AUCJrdt8zftPs13IBNbUHMB7++R//4ikNmhhBMMfCzyTzVPEfRkxfQh6Bwiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794976;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=qpb/RXTfZwmCyjCs/PWmoJIduQsNraxErvOVJlsR0EE=;
	b=krcHojvfcVs9FUifH1NASop4XLYeSJrLZTVy587nPLVqkFu9Sq8J0BEqCEj6n3mZV7TK
	 xm9a9+5n7Zl2kL0k8zpcVNUOetYNh0rP5peeFfJjIPq2Iukc3/Wv6doJkh/kgPtWbtzh2
	 rcolnMCZR48WBIenS0Li0EPLLDRjccxRCO/29Y34rZAwc7BCjOh4C6tithG5eyPJsYaFk
	 EnylRnPsdLHqeKjLYhxGHcOtSc/VbajG53zFmt3chBLJ+1drIguhHlgnVq1QKAc1iLvTj
	 PNQT8eV82Rp8+2yy+JoWBDUaxo97rtiWR8qQBVdno7QulJEPTMARSYcEwBpov89C5yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=eYbD76ND;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333A8606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=eYbD76ND
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F12051F0092B;
	Wed,  9 Dec 2026 05:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794976;
	bh=qpb/RXTfZwmCyjCs/PWmoJIduQsNraxErvOVJlsR0EE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=eYbD76NDvNIdfGrSkfvdyLDzDQa4nDMGPZ4CZq8U7uiC3fzZ9X62DKjYq3b83T7yT
	 5fJW8zhrZX0LnqB2rSirdO1S0ePIzKYSMZkpXRgRXaqWNrxsROX9lruGE06EDgr0cQ
	 7/4xhItOE9597qmj3afupMcgH+9JUz9gDnPeP7MA=
Date: Tue, 08 Dec 2026 21:42:55 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,peterx@redhat.com,
	david@kernel.org,corbet@lwn.net,akpm@linux-foundation.org,
	kmehltretter@gmail.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261003110137.88619-1-kmehltretter@gmail.com>
References: <20261003110137.88619-1-kmehltretter@gmail.com>
Subject: [merged mm-stable] userfaultfd-docs-fix-an-error-code-two-names-and-the-pollerr-cause.patch removed from -mm tree
Message-Id: <20261209054255.F12051F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: userfaultfd: docs: fix an error code, two names and the POLLERR cause
has been removed from the -mm tree.  Its filename was
     userfaultfd-docs-fix-an-error-code-two-names-and-the-pollerr-cause.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Karl Mehltretter <kmehltretter@gmail.com>
Subject: userfaultfd: docs: fix an error code, two names and the POLLERR cause
Date: Sat,  3 Oct 2026 13:01:37 +0200

Four statements in userfaultfd.rst do not match the code:

- UFFDIO_COPY is said to return -ENOSPC when the monitored process
  exits at the time of the copy. That error is -ESRCH since
  commit e86b298bebf7 ("userfaultfd: replace ENOSPC with ESRCH in case
  mm has gone during copy/zeropage"), and userfaultfd_copy() still
  returns -ESRCH when mmget_not_zero() fails.
- the postcopy example says that UFFDIO_ZEROCOPY is used for zero pages.
  The ioctl is UFFDIO_ZEROPAGE, as the same sentence says a line
  earlier.
- the write protect section says to clear UFFDIO_WRITEPROTECT_MODE_WP in
  pagefault.mode. struct uffd_msg's pagefault has no mode field. The
  flag goes in the mode field of struct uffdio_writeprotect, as the
  paragraph says when it sets the flag.
- poll() is said to report POLLERR "when ranges supplied were
  incorrect". userfaultfd_poll() never looks at ranges, and an ioctl
  with a bad range fails on its own. It returns EPOLLERR when the
  UFFDIO_API handshake has not been done yet and when the file does not
  have O_NONBLOCK set, and it did so when the sentence was written.

Say -ESRCH, UFFDIO_ZEROPAGE and mode, and name the two POLLERR cases.

Link: https://patch.msgid.link/20261003110137.88619-1-kmehltretter@gmail.com
Fixes: e86b298bebf7 ("userfaultfd: replace ENOSPC with ESRCH in case mm has gone during copy/zeropage")
Fixes: 25edd8bffd0f ("userfaultfd: linux/Documentation/vm/userfaultfd.txt")
Fixes: 57e5d4f278b9 ("userfaultfd: wp: UFFDIO_REGISTER_MODE_WP documentation update")
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>

 Documentation/admin-guide/mm/userfaultfd.rst |   11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

--- a/Documentation/admin-guide/mm/userfaultfd.rst~userfaultfd-docs-fix-an-error-code-two-names-and-the-pollerr-cause
+++ a/Documentation/admin-guide/mm/userfaultfd.rst
@@ -199,8 +199,9 @@ Notes:
   those IOCTLs wakes up the faulting thread.
 
 - Be sure to test for all errors including
-  (``pollfd[0].revents & POLLERR``).  This can happen, e.g. when ranges
-  supplied were incorrect.
+  (``pollfd[0].revents & POLLERR``).  This happens if the userfaultfd
+  does not have ``O_NONBLOCK`` set, or if it is polled before the
+  ``UFFDIO_API`` handshake.
 
 Write Protect Notifications
 ---------------------------
@@ -218,7 +219,7 @@ protect as many ranges as you like (insi
 Then, in the thread reading from uffd the struct will have
 ``msg.arg.pagefault.flags & UFFD_PAGEFAULT_FLAG_WP`` set. Now you send
 ``ioctl(uffd, UFFDIO_WRITEPROTECT, struct *uffdio_writeprotect)``
-again while ``pagefault.mode`` does not have ``UFFDIO_WRITEPROTECT_MODE_WP``
+again while ``mode`` does not have ``UFFDIO_WRITEPROTECT_MODE_WP``
 set. This wakes up the thread which will continue to run with writes. This
 allows you to do the bookkeeping about the write in the uffd reading
 thread before the ioctl.
@@ -584,7 +585,7 @@ The QEMU in the source node writes all p
 in the destination node, into the socket, and the migration thread of
 the QEMU running in the destination node runs ``UFFDIO_COPY|ZEROPAGE``
 ioctls on the ``userfaultfd`` in order to map the received pages into the
-guest (``UFFDIO_ZEROCOPY`` is used if the source page was a zero page).
+guest (``UFFDIO_ZEROPAGE`` is used if the source page was a zero page).
 
 A different postcopy thread in the destination node listens with
 poll() to the ``userfaultfd`` in parallel. When a ``POLLIN`` event is
@@ -672,7 +673,7 @@ asynchronously and the non-cooperative p
 soon as manager executes read(). The ``userfaultfd`` manager should
 carefully synchronize calls to ``UFFDIO_COPY`` with the events
 processing. To aid the synchronization, the ``UFFDIO_COPY`` ioctl will
-return ``-ENOSPC`` when the monitored process exits at the time of
+return ``-ESRCH`` when the monitored process exits at the time of
 ``UFFDIO_COPY``, and ``-ENOENT``, when the non-cooperative process has changed
 its virtual memory layout simultaneously with outstanding ``UFFDIO_COPY``
 operation.
_

Patches currently in -mm which might be from kmehltretter@gmail.com are


