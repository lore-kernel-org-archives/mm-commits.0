Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065522;
	b=QQEOHong1qcKRfK0ErMs0mblUBd6BNrg7HUiaT9I0zi+LWO5rPc2JZc1NSvPbaD9GiJX
	 hEQUF2yWM0NbBOWJieRsK1ByWdkP//7ZAs5qdtzv5J5UMw1iD6Rm3NHpcd5rM1hkoTKEK
	 1+GfQbI+bWXxQYwKrtyQoCFuRMNlBpDhKbigh0VNQ+FNaQWRHBSdKHtkabjT9anGpGkOC
	 iUT4TKy4oc5vBnqTsTf8KeBehCyX53aWmLyoU8pjWG8YK5Zw5oyTrh/QHIiHCQBN8FVCf
	 ZLUlF/2PmnPCJr2aTEkKcleNdO2sI9qFzQSxU1uorkDU4tUKpd77HaBrAYSXgEpxRTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065522;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=kJUoH786tDyVXa6bjWajlZWqYFjb8jenESt2p1JKl2k=;
	b=YigfEvNaiGn1sD5wzG7AFj5raAEKCs1bh2+5ua9Q34GLwVxdUfl4oiAzEjDkObJzIG3B
	 HS5mwm591ugNphTP8A+KL1kztEc31YlQgmc6K1pG9vhHdx7I28BWi9KSdG611lYtJz2HJ
	 gUs8qaP9HVKU1hQRZRdwml32RiiSwMqdb6s5siL7zxb9YwsWjdZGBDc0KjMXrdU0p+Xc9
	 Q3bBFz/lGAMuyxITcyqoS6bHEPBwcVCVnZS/846YNtrBFG1sxURhFiQZDtioyvWWtYu49
	 EhcUxXyHI8PQIJp8hCSDTCGYjxxrvFtJVZ7Y1vsWiJicLPtZrbwQ1kj5yEYGIcEZqKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=pgs+hiJo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1A7606A325
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=pgs+hiJo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0119F1F01562;
	Sat, 12 Dec 2026 08:52:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065522;
	bh=kJUoH786tDyVXa6bjWajlZWqYFjb8jenESt2p1JKl2k=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=pgs+hiJoTzfVvIsWGw9CriVcz5suxjqwkV/qLF813OyNwpojxf9Fiubh0p3YFK4Sd
	 L4MeBluBrbTiOS7E+tTci3tZS5AJeRt6RBt+ib9LXlLpZqUVuaYiCQ8w0cHzoO2CnD
	 +bSUagBGigsjdy6E9PeUnHd/BZg9hIoYOZg+T/mI=
Date: Sat, 12 Dec 2026 00:52:01 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,ts930@dgu.ac.kr,
	surenb@google.com,shuah@kernel.org,rppt@kernel.org,pfalcato@suse.de,
	mhocko@suse.com,ljs@kernel.org,liam@infradead.org,jannh@google.com,
	david@kernel.org,alx@kernel.org,azpijr@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261102074412.189554-3-azpijr@gmail.com>
References: <20261102074412.189554-3-azpijr@gmail.com>
Subject: [merged mm-stable] mm-mlock-reject-ranges-that-cannot-be-represented.patch removed from -mm tree
Message-Id: <20261212085202.0119F1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mlock: reject ranges that cannot be represented
has been removed from the -mm tree.  Its filename was
     mm-mlock-reject-ranges-that-cannot-be-represented.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: mm/mlock: reject ranges that cannot be represented
Date: Mon, 02 Nov 2026 08:44:00 +0100

A length within a page of ULONG_MAX wraps when mlock() and munlock() round
the range to pages.  At an aligned address the length becomes 0 and the
call is a silent success; at an unaligned one it becomes a single page,
which is then locked or unlocked.  An overflowing start + len is only
caught in apply_vma_lock_flags(), after the RLIMIT_MEMLOCK check, so
mlock() returns -ENOMEM without CAP_IPC_LOCK and -EINVAL with it.

Return -EINVAL, as man 2 mlock documents, when start + len overflows or
the end overflows when rounded up to a page.  Doing this before
can_do_mlock() also avoids making the result depend on
RLIMIT_MEMLOCK/CAP_IPC_LOCK.  Requests that get a silent success today now
fail.

Link: https://patch.msgid.link/20261102074412.189554-3-azpijr@gmail.com
Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Park Tae-sun <ts930@dgu.ac.kr>
Closes: https://lore.kernel.org/all/179066531783.50175.13377521828379196177@dgu.ac.kr/
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Alejandro Colomar <alx@kernel.org>

 mm/mlock.c |   23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

--- a/mm/mlock.c~mm-mlock-reject-ranges-that-cannot-be-represented
+++ a/mm/mlock.c
@@ -608,6 +608,7 @@ static __must_check int do_mlock(unsigne
 {
 	unsigned long locked;
 	unsigned long lock_limit;
+	unsigned long end;
 	int error = -ENOMEM;
 
 	start = untagged_addr(start);
@@ -615,12 +616,19 @@ static __must_check int do_mlock(unsigne
 	if (!len)
 		return 0;
 
+	/* Reject a wrapping range before can_do_mlock() and the rlimit check. */
+	end = start + len;
+	if (end < start)
+		return -EINVAL;
+	end = PAGE_ALIGN(end);
+	if (!end)
+		return -EINVAL;
+	start &= PAGE_MASK;
+	len = end - start;
+
 	if (!can_do_mlock())
 		return -EPERM;
 
-	len = PAGE_ALIGN(len + (offset_in_page(start)));
-	start &= PAGE_MASK;
-
 	lock_limit = rlimit(RLIMIT_MEMLOCK);
 	lock_limit >>= PAGE_SHIFT;
 	locked = len >> PAGE_SHIFT;
@@ -676,6 +684,7 @@ SYSCALL_DEFINE3(mlock2, unsigned long, s
 
 SYSCALL_DEFINE2(munlock, unsigned long, start, size_t, len)
 {
+	unsigned long end;
 	vma_flags_t flags = EMPTY_VMA_FLAGS;
 	int ret;
 
@@ -684,8 +693,14 @@ SYSCALL_DEFINE2(munlock, unsigned long,
 	if (!len)
 		return 0;
 
-	len = PAGE_ALIGN(len + (offset_in_page(start)));
+	end = start + len;
+	if (end < start)
+		return -EINVAL;
+	end = PAGE_ALIGN(end);
+	if (!end)
+		return -EINVAL;
 	start &= PAGE_MASK;
+	len = end - start;
 
 	if (mmap_write_lock_killable(current->mm))
 		return -EINTR;
_

Patches currently in -mm which might be from azpijr@gmail.com are


