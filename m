Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065521;
	b=ggrbTvZQymGdW+RC3iD8S/4yHYEfZSZcX3Mygg5ScJd4F99qEYgfKqA7Sn7veFRL/JNH
	 SayVsQ5RjQTcTzfd10SiEJL/A/tAEXlghXKWcqd1jVzaEz7QxX2/+fonYt4V8QPQfs0FY
	 Ic3TBpVHqtpKokY9bg4eHPFjpYtgAHdEIHqUq3fd5n0ojy5M8khXfomQxgyxGq3uIIIGY
	 tRQRt1SYimMMJaeE+XJVgfpoHZNrhLAtrFdM0H6BclUtD9tASIfaGo5k30onykDVRky1v
	 Ue8cvm3zZ4Qm8jSpEYqfb3bNGt4yHYk/w9Pb171c9SKznLLbsrjEgJS1+Qt+iSyLiKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065521;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=5hkeKqv9qCzC7LRuV0/SiRXCZs7EAfBPVwNc8SjNpZA=;
	b=CQCWqcZkrT1rLdwpPNe4XH7hrxK9tKIFAdDsLUwzBs7yDOTLtrQdNHluyJNNnKh/mm4g
	 caWs2cXAlYFNfTtvas+893Kn/pKf02l0H8DPfAxC140wDaiijF3wr3DMm8bvBUztUrKM/
	 h2Som3Huib6LA67bfTA8qUsDH/daCa9/xBFL+CJ1Z1tws8Z7SwhAwuUk0dNBEjJxv/Hx3
	 cPDEIW9/rzQJa1q/BuqVJ2kDbGfifR5ownA6E80JPIljzlooPnkk2bC2QGCNMyF+RhHJW
	 lEjBPorH/EhuB1k66RDZWaQQkClnVZw7NI7v7fFY6rBKXGvRdXJYzS93zepH/7C/czQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sR3yx3Rs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C949606A325
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sR3yx3Rs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C3B1F01562;
	Sat, 12 Dec 2026 08:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065520;
	bh=5hkeKqv9qCzC7LRuV0/SiRXCZs7EAfBPVwNc8SjNpZA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=sR3yx3RsIjVxawutyEt5khN4tSLzM7n8ERC2+ajXD9/E1usIhLvpE7x3fPvxbt/Wl
	 kCnVnPJ9VrD88PY8AM+oq4kidDk010B+m3+wN9EjL5XNb2i91tiym3e4pZXiqFXx07
	 7F06iwv5HHg3s6ewUNMia+DstNdKCF4MxAEXe4TI=
Date: Sat, 12 Dec 2026 00:52:00 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,ts930@dgu.ac.kr,
	surenb@google.com,shuah@kernel.org,rppt@kernel.org,pfalcato@suse.de,
	mhocko@suse.com,ljs@kernel.org,liam@infradead.org,jannh@google.com,
	david@kernel.org,alx@kernel.org,azpijr@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261102074412.189554-2-azpijr@gmail.com>
References: <20261102074412.189554-2-azpijr@gmail.com>
Subject: [merged mm-stable] mm-mlock-make-a-zero-length-request-a-no-op-whatever-the-alignment.patch removed from -mm tree
Message-Id: <20261212085200.A1C3B1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mlock: make a zero length request a no-op whatever the alignment
has been removed from the -mm tree.  Its filename was
     mm-mlock-make-a-zero-length-request-a-no-op-whatever-the-alignment.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: mm/mlock: make a zero length request a no-op whatever the alignment
Date: Mon, 02 Nov 2026 08:43:59 +0100

Patch series "mm/mlock: make zero length requests a no-op and reject
wrapping ranges".

Follow-up to Park Tae-sun's patch [1], which was dropped.  David asked
which of the cases it raised can actually be triggered, and for selftests
that show them.  Two can.

Patch 1 makes a zero length mlock()/munlock() a no-op before the address
is rounded. Today mlock(addr + 5, 0) locks a page and munlock(addr + 5, 0)
unlocks one.

Patch 2 rejects ranges where start + len overflows, or where the end
overflows when rounded to a page. Today these get a silent success, act
on a single page, or get -ENOMEM/-EINVAL depending on CAP_IPC_LOCK.

Patch 3 adds both cases to mlock2-tests.

I could not find the commit that introduced either behaviour in the git
history.  Both are already present in the earliest history I could find,
so they may predate the imported git history.  There is therefore no
commit to use for a Fixes tag.  I have not added Cc: stable since these
changes intentionally alter UAPI-visible behaviour.

The mlock-random-test failure CI reported on [1] came from that patch, not
the test: it assigned 0 to do_mlock()'s error, which has to stay -ENOMEM
for the over-limit case, so mlock() over RLIMIT_MEMLOCK without
CAP_IPC_LOCK returned 0 without locking anything.  With [1] applied the
test fails 40 runs out of 40; with error set back to -ENOMEM after the
check_mlock_range() call it passes all 40, as it does with this series.

Tested on x86_64 (KASAN, lockdep) in QEMU: mlock2-tests 31/31 as root and
as nobody, 24/31 and 23/31 on mm-unstable; mlock-random-test and
on-fault-limit pass.


This patch (of 3):

A zero length mlock() or munlock() at an unaligned address is rounded up
to a page, so mlock(addr + 5, 0) locks a page that was never asked for,
and munlock(addr + 5, 0) unlocks one the caller may still rely on.  An
aligned zero length is already a no-op.

Return early for a zero length, before the rounding and before
can_do_mlock().  This is a uapi change: with RLIMIT_MEMLOCK=0 and no
CAP_IPC_LOCK, mlock(addr, 0) returns 0 instead of -EPERM, which is what
munlock(addr, 0) already returns.  man 2 mlock does not say what a zero
length should do, and -EINVAL would break callers that pass one today and
get 0.

Link: https://lore.kernel.org/20261102074412.189554-1-azpijr@gmail.com
Link: https://patch.msgid.link/20261102074412.189554-2-azpijr@gmail.com
Link: https://lore.kernel.org/all/179066531783.50175.13377521828379196177@dgu.ac.kr/ [1]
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

 mm/mlock.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/mm/mlock.c~mm-mlock-make-a-zero-length-request-a-no-op-whatever-the-alignment
+++ a/mm/mlock.c
@@ -612,6 +612,9 @@ static __must_check int do_mlock(unsigne
 
 	start = untagged_addr(start);
 
+	if (!len)
+		return 0;
+
 	if (!can_do_mlock())
 		return -EPERM;
 
@@ -678,6 +681,9 @@ SYSCALL_DEFINE2(munlock, unsigned long,
 
 	start = untagged_addr(start);
 
+	if (!len)
+		return 0;
+
 	len = PAGE_ALIGN(len + (offset_in_page(start)));
 	start &= PAGE_MASK;
 
_

Patches currently in -mm which might be from azpijr@gmail.com are


