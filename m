Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836972;
	b=kwp+31zj5F9Tzv2fAoJAz25iNDfwYlFT8V3gdc5VcSKFcopPB3gzBquf5GWsq4rp16tp
	 N9CrYPckH0jgcgErHKGS1azc1wRj3P/T13hRacj1fCd4b/eCdh8LN+vgU8OWA1Nl4runN
	 hd5y12QZvY/K5Xl2SXNGx3DSYlsJuqlmla4cQ+kJ9jn9FG8cwr6I+uXx7Lyt1Xr8RAJvE
	 Q3UwSxahkfHTKkFed9U75xEewnFvep0K+ZXCtgnw+3hapr7PS7FLXlycQI/QU949T0JmF
	 ZDIoh/977VmNx4oZl+L4SxRBX++NieKwMyEYM5AKhvZ/xlSMUFZaJ+f85NEr/Ia9Xvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836972;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=U/Xm8dBow2BURFrNZJThm/58SNOXWKSOrviJGhKJoNw=;
	b=wA8uVvZuKBDRRjnRrl1zK7iO7wc76ztuOgFfAgHH1JQTuYGWuvwwCRzRbL1/juVJFEdb
	 cFHfnXjI9hAJLGj06Kj8ejORdaw/BjCcCPJ2c7Eis+lZXhkMeHBDNqAbQJgIMCbFftxYp
	 Ni6/PifpUeDzil9rbsVcukb96tw29tDWuqBZUOUQnqdeYLeH5F9GBQDcb8M399qrQro01
	 EIQkmOzMnPhDNlBkR5/75hgEdFHl6g1dIVUhUSBrNWA9/rHDtJZrjT7Hu1IwHAE+nICTU
	 sBZ9Z69QQIXYUoZSzapo8LAbsBOcXfFoeVC5QkX5bhkAy69dl9L1t9EfjAV+/7zID3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Oscgl+zE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424CE606A687
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Oscgl+zE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B2EF1F00A13;
	Wed,  9 Dec 2026 17:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836972;
	bh=U/Xm8dBow2BURFrNZJThm/58SNOXWKSOrviJGhKJoNw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Oscgl+zEzHFrqP3IaTOHMj9KUmzdQgwhVe6JcrXH4pS+CQLf3BaMf0IoAeYLvwDcL
	 itMDAWtgi7bPheWNEskqT4U04LpSSCK9xq8X0fb+QWF1y+Z0hPUYQRJNN5K/RBj1Pa
	 iZmUhhHn4GY04uR0fO3DisPFow20wRSyRRf76N3w=
Date: Wed, 09 Dec 2026 09:22:51 -0800
To: mm-commits@vger.kernel.org,ljs@kernel.org,david@kernel.org,arnd@arndb.de,
	alexander@lechthaler.online,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20260522190507.97175-1-alexander@lechthaler.online>
References: <20260522190507.97175-1-alexander@lechthaler.online>
Subject: [merged mm-nonmm-stable] ipc-sem-fix-malformed-kernel-doc-comment.patch removed from -mm tree
Message-Id: <20261209172252.0B2EF1F00A13@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ipc/sem: fix malformed kernel-doc comment
has been removed from the -mm tree.  Its filename was
     ipc-sem-fix-malformed-kernel-doc-comment.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Alexander Lechthaler <alexander@lechthaler.online>
Subject: ipc/sem: fix malformed kernel-doc comment
Date: Fri, 22 May 2026 21:05:07 +0200

perform_atomic_semop[_slow]() uses unsupported kernel-doc syntax,
triggering a warning:

  This comment starts with '/**', but isn't a kernel-doc comment

Split the shared comment into separate kernel-doc blocks for
perform_atomic_semop() and perform_atomic_semop_slow().

No functional change.

Link: https://patch.msgid.link/20260522190507.97175-1-alexander@lechthaler.online
Signed-off-by: Alexander Lechthaler <alexander@lechthaler.online>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Lorenzo Stoakes <ljs@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: David Hildenbrand <david@kernel.org>

 ipc/sem.c |   21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

--- a/ipc/sem.c~ipc-sem-fix-malformed-kernel-doc-comment
+++ a/ipc/sem.c
@@ -627,8 +627,8 @@ SYSCALL_DEFINE3(semget, key_t, key, int,
 }
 
 /**
- * perform_atomic_semop[_slow] - Attempt to perform semaphore
- *                               operations on a given array.
+ * perform_atomic_semop_slow - Attempt to perform semaphore
+ *                             operations on a given array.
  * @sma: semaphore array
  * @q: struct sem_queue that describes the operation
  *
@@ -716,6 +716,23 @@ undo:
 	return result;
 }
 
+/**
+ * perform_atomic_semop - Attempt to perform semaphore
+ *                        operations on a given array.
+ * @sma: semaphore array
+ * @q: struct sem_queue that describes the operation
+ *
+ * Caller blocking are as follows, based the value
+ * indicated by the semaphore operation (sem_op):
+ *
+ *  (1) >0 never blocks.
+ *  (2)  0 (wait-for-zero operation): semval is non-zero.
+ *  (3) <0 attempting to decrement semval to a value smaller than zero.
+ *
+ * Returns 0 if the operation was possible.
+ * Returns 1 if the operation is impossible, the caller must sleep.
+ * Returns <0 for error codes.
+ */
 static int perform_atomic_semop(struct sem_array *sma, struct sem_queue *q)
 {
 	int result, sem_op, nsops;
_

Patches currently in -mm which might be from alexander@lechthaler.online are


