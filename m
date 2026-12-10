Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946303;
	b=v415GXJP7AHF9iyLV2o3q757gLrWCI5sgez+Z/iPQvT9i1H+8h5NLsVlABDauAi+bjHl
	 E+U7JV2F2aBOvGdbB5UPPhJvgmYVFHE1P+gnSRtBRAnGi07dpo4Tz11bNvjgEN2kL+Lwm
	 w9QIm02Vq7cGLi1aLAi6LZgcBCGYm/Sxwm9lg5R7GwrxteSD+G7VCQdQ5Vx+AkMflsUJh
	 EqRusgaGXP4o6h5DJ0+zVUTn2PFMT2s+b5WEdO7+eh8ofmDzQFgEqMcA2XIK+Z4qB7u8G
	 npeF9LVuLiy5dnX2TtMi/fxoeOvm2xgzbBpNl0DNip8ruiogbZFADoNvyMYX2DCVmeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946303;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4xiXe8ZsXqP2yMuG+Z3k9Avk1h++7GxWVAIcJ/5RxD8=;
	b=SUpo6XGCWB/tzwDbHuPCAMda4BmW0B0eqLzwGr/xG/c/k4h4MErv8kZ8doTEZXDzyQ3M
	 88Ghopad0bgbkgkxzTt6EKhXxHqEFyIu2fBGlyHTcDvZGBgQ+iNGP6uVujO+LsLNyIWhe
	 SjomGGR41YjBmypP/Chs0qkU+qePRu+DbGkBFzyJecBNln3LFkktA8+mtydQY29T0jJul
	 9ZbFM676GzCj23mKUhuaE5E8i8+hYd2sPowlPrtYbK9MDXjJ1jjMzd03mUN1PllzrrvZb
	 VowhkjzKxK5+kv5U2+EaBHRSXlSwInwTvUtDS5OpJpjhXuHs2JRfWWCbXBegJrZ9Q0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uHVNRhr8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AC36606A334
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uHVNRhr8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65ADE1F0092B;
	Thu, 10 Dec 2026 23:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946303;
	bh=4xiXe8ZsXqP2yMuG+Z3k9Avk1h++7GxWVAIcJ/5RxD8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uHVNRhr8C0i/mmboLqW8XUeEFUVQDUyjL0+aOkrznnsoMQaDZyeQNxyhK/NxNPqWn
	 pwPcz6gTewUmUUaXaNipT31r5jLtgGbjT3OKlVVQg2CzghXve0N0VOhZjYPdThFbjA
	 3vmbBoIGiwGy2zzQj/Or9q84Im7DJXIULx869GU4=
Date: Thu, 10 Dec 2026 15:45:03 -0800
To: mm-commits@vger.kernel.org,wuqiang.matt@bytedance.com,mhiramat@kernel.org,
	jain.sm@gmail.com,baijiaju1990@gmail.com,hanguidong02@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261128124922.3900189-1-hanguidong02@gmail.com>
References: <20261128124922.3900189-1-hanguidong02@gmail.com>
Subject: [merged mm-nonmm-stable] objpool-fix-missing-acquire-when-reading-slot-last.patch removed from -mm tree
Message-Id: <20261210234503.65ADE1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: objpool: fix missing acquire when reading slot->last
has been removed from the -mm tree.  Its filename was
     objpool-fix-missing-acquire-when-reading-slot-last.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
Cc: Shashank Mohan Jain <jain.sm@gmail.com>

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


