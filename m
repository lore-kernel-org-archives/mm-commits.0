Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775884;
	b=dOwcMTxkicGAST1VFFBfHliY9/Vn20i26mLrpBJXMAj/jxHdIPHiGhca76gq2ld8gsyX
	 RvJIYMhye8/pFOIw1x/AyJ8kPw7O3ZpYBFvi4PgkxNZMERgZcNdPxZKsdhBoxa6dpRH4S
	 j+e3rQyaFt2Hr9x9WP60+VL+6uhO2akOWxuequX3TxyWwLI3FtW1MIQTI/61RLJoysUKn
	 mMM+VaX9ldvoae7m1BPOKsv9R1YNzHhGScaAk+8a9lDfIjKvLDX6N1R2G1sPjR2dBCJ8X
	 LrUth6/9Me8BqOeFdYOOWjRDljOZVtMZgtKUPFPjTJd83N20PF9u1r4DAqMT9lq9tJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775884;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=vyhxoMiWVqToxRvFB6jF01wPaBffrmEAc21FvZRPnMg=;
	b=fqRcZvTWXhvqYMBAlKQItZ8aUD0toqOPKJPxohCZnlHLQ64urD4lzKUzwjKE/gh/KxEH
	 gXBSQ/z+y7ahkz0K5sQCYWaN6B/cHZCJyGJ8raxM4o+ov03Zx53n0pa9mTcw71GLGxkP+
	 1aJPT2KK5NwhT35U5JDQKEHZuKUB1JV8/DB8BO6aZUB5qDU64sU0P+pgB6oTIwPZyl0Hj
	 4WmjsQh/m31OE9c9hZuWpafynjgxw0jpFe07BLLZlYqw8BRciA87M9dav2U58b4uh4pFA
	 tXoc4Ww5Z1zIr/q9/lrqbpLjk2HlGr8c9g4XoFHi1YtPHy3IRUA64iaE26025W05QJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uZ5G7PKl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BD7606A330
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 00:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uZ5G7PKl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 489F31F0092B;
	Wed,  9 Dec 2026 00:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796775883;
	bh=vyhxoMiWVqToxRvFB6jF01wPaBffrmEAc21FvZRPnMg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uZ5G7PKlDOAN/EiYdf5D+gKUhiury+HIgz2/dvswmi8hgNtilJq/xJKUZZoiVCqMc
	 hduAdfz1nbDh5tFNxqa+Iq5sN1yICCj/EwmuKVG3KLa+8F2LlmMq2NeB9qMsm/0TeN
	 RLbUyaS2///I3vWf12ipRm9Kl/xSkdJvZ64jjAUc=
Date: Tue, 08 Dec 2026 16:24:42 -0800
To: mm-commits@vger.kernel.org,wuqiang.matt@bytedance.com,mhiramat@kernel.org,
	baijiaju1990@gmail.com,hanguidong02@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261128124922.3900189-1-hanguidong02@gmail.com>
References: <20261128124922.3900189-1-hanguidong02@gmail.com>
Subject: + objpool-fix-missing-acquire-when-reading-slot-last.patch added to mm-nonmm-unstable branch
Message-Id: <20261209002443.489F31F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: objpool: fix missing acquire when reading slot->last
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     objpool-fix-missing-acquire-when-reading-slot-last.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/objpool-fix-missing-acquire-when-reading-slot-last.patch

This patch will later appear in the mm-nonmm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
From: Gui-Dong Han <hanguidong02@gmail.com>
Subject: objpool: fix missing acquire when reading slot->last
Date: Sat, 28 Nov 2026 20:49:22 +0800

__objpool_try_add_slot() writes slot->entries[idx] and publishes it with
smp_store_release(&slot->last, tail + 1).  __objpool_try_get_slot() checks
slot->last with plain READ_ONCE() before loading slot->entries[idx].

Because idx is derived from head rather than slot->last, there is no
address dependency to order the entry load after the slot->last checks. 
On weakly ordered architectures, the entry load can be reordered after
smp_load_acquire(&slot->head) but before the slot->last checks, reading a
stale entry from the previous ring cycle:

  // Initially: head == last == k, entries[idx] holds old_obj

  CPU 0                         CPU 1
  -----                         -----
  // __objpool_try_add_slot()   // __objpool_try_get_slot()
                                head = smp_load_acquire(&slot->head);
                                // reordered before slot->last checks:
                                obj = READ_ONCE(slot->entries[idx]);
                                  // reads old_obj
  WRITE_ONCE(slot->entries[idx], new_obj);
  smp_store_release(&slot->last, k + 1);
                                while (head != READ_ONCE(slot->last))
                                  // sees k + 1
                                if (READ_ONCE(slot->last) - head - 1
                                    >= pool->nr_objs)
                                  // sees k + 1
                                try_cmpxchg_release(&slot->head,
                                                    &head, k + 1);
                                return obj;

CPU 1 then returns old_obj while new_obj is lost.

I reproduced it on ARM64 (Apple M5 Pro via QEMU HVF with -cpu host,
running Ubuntu 26.04.1 LTS, kernel 7.0.0-43-generic).  Using a 2-CPU
ping-pong test module (2 pre-allocated objects cycled between CPU 0 push
and CPU 1 pop, checking whether the popped pointer matches the expected
object for each round), the unpatched code returned a stale object (2/5
runs failed within 200M iterations, 3/3 within 1B).  With
smp_load_acquire(), 1x200M + 2x1B runs all passed.

Use smp_load_acquire(&slot->last) in the range check to pair with
smp_store_release(&slot->last, ...). The initial loop condition can
remain READ_ONCE().

Link: https://patch.msgid.link/20261128124922.3900189-1-hanguidong02@gmail.com
Fixes: b4edb8d2d464 ("lib: objpool added: ring-array based lockless MPMC")
Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Matt Wu <wuqiang.matt@bytedance.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Jia-Ju Bai <baijiaju1990@gmail.com>

 include/linux/objpool.h |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/include/linux/objpool.h~objpool-fix-missing-acquire-when-reading-slot-last
+++ a/include/linux/objpool.h
@@ -144,7 +144,8 @@ static inline void *__objpool_try_get_sl
 		 * that is equivalent to 'last - head - 1 < nr_objs' as
 		 * 'last' and 'head' are both unsigned int32
 		 */
-		if (READ_ONCE(slot->last) - head - 1 >= pool->nr_objs) {
+		/* pair with smp_store_release() in __objpool_try_add_slot() */
+		if (smp_load_acquire(&slot->last) - head - 1 >= pool->nr_objs) {
 			head = READ_ONCE(slot->head);
 			continue;
 		}
_

Patches currently in -mm which might be from hanguidong02@gmail.com are

objpool-fix-missing-acquire-when-reading-slot-last.patch

