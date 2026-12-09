Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794984;
	b=bwcnFpX2OVefMFUqjEVFyf0oKHqbhuaOiiAPVBEHDWf8W0sGuS7jcDwCjGpP54dcUayc
	 R6KIu4Ttjt6hsj8uKlM6nlR6hbwLoGZ7Y/ZWgNRs6U453G7jdRI6W0qrz4OdAf0alz5Nc
	 XXren8/Z0Yx3sC1ca9LVXKQ5uuJJMNTK+fFqq/KuBTUlmPKDC9SxFJaSa2/joqbk5lnuS
	 gycmj9Z4jOOSabvpFmKpnV54ZhsRVlNqS7QG9kJ14N0RJxkrzCu7+Zx3KdSPfFAP9f8HW
	 kxs6igY5Fx7OZP0Fbb6qcKd7qUvwtG6cu0V1FZgdYOVwDY/DFI7oLT7UBlm4s3mCF6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794984;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=bt1VH/O8l3kjJbJ4NdO2cnztRYRDexlaCmPk+2me8tc=;
	b=5iRZJidgpf2iQU74l9hkArflIVmhcKsnqauiW61tQ2LBT4feBG6cWOHh2e0mXqVOhkok
	 qXlR5k0Z+o6xDiHnQDx7deEUh55y08Ax/Cps/j1/9RqpANvUJbP9UNosVNHeCEzpIKPnb
	 kFG+s6+U8D9Ssqe2upX0i7CCjAgZPZE9kvrfNTm0qCMy+g8u3MyOOIlYsdwu0pBEreKTO
	 6XRgJoa3t9LnU66iuVNWfJnkawdmkBAzjok8iJwqTkUVrdVXEU2ovumgoLp2HAUmNYH73
	 xrUobLrRVTLmQH9vobi9DyvO1pnEEoY+57+r2bAE5mTln++FQ9CL4HoLFb+3+Nxm49A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ujA1CzWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1691E606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ujA1CzWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3F6C1F0092B;
	Wed,  9 Dec 2026 05:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794983;
	bh=bt1VH/O8l3kjJbJ4NdO2cnztRYRDexlaCmPk+2me8tc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ujA1CzWirftTmz/ah7qGxw0cqpYmIKYxud0ykTW3WjRUaimG4HkAswA2qhaNY1fCB
	 2ptgm2KhayljmFiBM6HU/JtMiGqRMwfgctCyPdpHB1nLBDcAfS0Tgx85OGhyrBuFXx
	 0UbtvyDHZHjyDRZbjvrm3bEGpw8kRJi4PSTQk1Bk=
Date: Tue, 08 Dec 2026 21:43:03 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,peterx@redhat.com,
	azpijr@gmail.com,tz2294@columbia.edu,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261031-uffd-fork-ctx-v1-1-a837fd576ffc@columbia.edu>
References: <20261031-uffd-fork-ctx-v1-1-a837fd576ffc@columbia.edu>
Subject: [merged mm-stable] mm-userfaultfd-store-the-childs-new-uffd-context-in-the-wait-queue-entry.patch removed from -mm tree
Message-Id: <20261209054303.D3F6C1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/userfaultfd: store the child's new uffd context in the wait queue entry
has been removed from the -mm tree.  Its filename was
     mm-userfaultfd-store-the-childs-new-uffd-context-in-the-wait-queue-entry.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Tal Zussman <tz2294@columbia.edu>
Subject: mm/userfaultfd: store the child's new uffd context in the wait queue entry
Date: Sat, 31 Oct 2026 11:47:48 -0400

A UFFD_EVENT_FORK message cannot carry the child's fd when it is queued,
because the fd has to be installed in the fd table of whichever task reads
the event.  The forking task has to hand the reader the new context
itself.  It does that by casting the child's userfaultfd_ctx pointer into
the arg.reserved.reserved1 field of the UAPI struct uffd_msg, which the
readers cast back.

That temporarily puts a kernel pointer in a struct that is copied to
userspace, and results in ugly casts when passing the uffd context around.
While resolve_userfault_fork() currently zeroes reserved1 before it is
exposed to userspace, this unnecessarily risks leaking a kernel pointer to
userspace if future modifications are buggy.

Store the fork_ctx pointer in struct userfaultfd_wait_queue instead, which
is kernel-internal and passed around anyway.  The casts and the zeroing go
away, at the (negligible) cost of 8 more bytes on the stack.

No functional change.

Link: https://patch.msgid.link/20261031-uffd-fork-ctx-v1-1-a837fd576ffc@columbia.edu
Signed-off-by: Tal Zussman <tz2294@columbia.edu>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>

 mm/userfaultfd.c |   19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

--- a/mm/userfaultfd.c~mm-userfaultfd-store-the-childs-new-uffd-context-in-the-wait-queue-entry
+++ a/mm/userfaultfd.c
@@ -2435,6 +2435,8 @@ struct userfaultfd_wait_queue {
 	struct uffd_msg msg;
 	wait_queue_entry_t wq;
 	struct userfaultfd_ctx *ctx;
+	/* UFFD_EVENT_FORK: the context created for the child */
+	struct userfaultfd_ctx *fork_ctx;
 };
 
 struct userfaultfd_wake_range {
@@ -3004,14 +3006,8 @@ static void userfaultfd_event_wait_compl
 			 * didn't.
 			 */
 			__remove_wait_queue(&ctx->event_wqh, &ewq->wq);
-			if (ewq->msg.event == UFFD_EVENT_FORK) {
-				struct userfaultfd_ctx *new;
-
-				new = (struct userfaultfd_ctx *)
-					(unsigned long)
-					ewq->msg.arg.reserved.reserved1;
-				release_new_ctx = new;
-			}
+			if (ewq->msg.event == UFFD_EVENT_FORK)
+				release_new_ctx = ewq->fork_ctx;
 			break;
 		}
 
@@ -3109,7 +3105,7 @@ static void dup_fctx(struct userfaultfd_
 	msg_init(&ewq.msg);
 
 	ewq.msg.event = UFFD_EVENT_FORK;
-	ewq.msg.arg.reserved.reserved1 = (unsigned long)fctx->new;
+	ewq.fork_ctx = fctx->new;
 
 	userfaultfd_event_wait_completion(ctx, &ewq);
 }
@@ -3421,7 +3417,6 @@ static int resolve_userfault_fork(struct
 	if (fd < 0)
 		return fd;
 
-	msg->arg.reserved.reserved1 = 0;
 	msg->arg.fork.ufd = fd;
 	return 0;
 }
@@ -3499,9 +3494,7 @@ static ssize_t userfaultfd_ctx_read(stru
 			*msg = uwq->msg;
 
 			if (uwq->msg.event == UFFD_EVENT_FORK) {
-				fork_nctx = (struct userfaultfd_ctx *)
-					(unsigned long)
-					uwq->msg.arg.reserved.reserved1;
+				fork_nctx = uwq->fork_ctx;
 				list_move(&uwq->wq.entry, &fork_event);
 				/*
 				 * fork_nctx can be freed as soon as
_

Patches currently in -mm which might be from tz2294@columbia.edu are

userfaultfd-use-anonymous-memory-for-uffdio_zeropage-on-private-file-mappings.patch
userfaultfd-refuse-uffdio_move-into-a-non-present-huge-destination-pmd.patch
fs-proc-task_mmu-downgrade-writable-migration-entries-in-pagemap_scan-write-protect.patch
fs-proc-task_mmu-write-protect-device-private-thps-in-pagemap_scan.patch
mm-huge_memory-build-the-moved-huge-zero-pmd-from-the-destination-vma.patch
mm-mremap-resolve-uffd-state-when-the-context-is-dropped-not-during-the-move.patch
mm-userfaultfd-check-the-hugetlb-alignment-of-every-vma-in-the-pre-scan.patch

