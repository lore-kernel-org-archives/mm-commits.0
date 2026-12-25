Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160359;
	b=q+5/l1oAeXfc2LpPzMYXLn0q3pVVFXjcgw2qAgRYAmL2iqpUsRprUVj89JWiBSJkZOWB
	 6jh3V8EcAt/YL5vqyTgvUNklK+jrkyVFVmcSmJR1A3nIFbT92AcqMtumqLKrnwGwLwQN9
	 PtlpJe7x7XIBy68K1LjPAZPdKnTKrwVRGSUB43K84vVq9ZSJYDPZD7Ch5xrcKbw2DXPzP
	 5i7RYkEpPzbFRyQkSZFz299ie+xmvZT0URhere9OUIf7DFAIAAajbmXnAf8iYU08KISvC
	 uwi12/oHmPKzOvWhkhTeWWsE7I3pIkrKZ+/q5AIBmf+gfeMYzuNg3DzS69WNwxGj88A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160359;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=EN00Rkewzgfmn8cb+XEbxokfqm4e/65j5dx6pK+3l6o=;
	b=DTp39HMa5uzGr9Qa/Wz38thu06ve/yPQAskZlUEzeai3BN+3zXpfmid2DD6q1lR+Ratv
	 gcJ2Kn2SJKlBvVzWUQ9fmhqXEdkWxikQlhRNSg0bb/8gQSozjYqhwpGSbWmphfwnsXZ8G
	 7ZmYMKy+P0jk4tYR35DRDL3Ey3vSFmC/aYLyzP+QYuh/121kTi6Kk4aOx0MfoRz9HjfV3
	 Inn2CTD28YSbxDWVnQtiGWi/Nc7btgy4R14+Yndh5bRDZRXodOi3HbyVMLkAWnhrPwXcj
	 vkreSLUGfc4woA/mXNaVaNahsiKhorcs6ne36OvokgqkQDO8hlZsNYLOp55nOOMQ2Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gy3X+Z1D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF9A5606A31A
	for <mm-commits@vger.kernel.org>; Fri, 25 Dec 2026 00:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gy3X+Z1D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6618C1F000D9;
	Fri, 25 Dec 2026 00:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798160359;
	bh=EN00Rkewzgfmn8cb+XEbxokfqm4e/65j5dx6pK+3l6o=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=gy3X+Z1DB1J13uqK9QqDe1Dhg40rGov6VU6Lcw87DIujUCgUXDsmmGnyZmLapg8KA
	 i1mWEDoTFEJ3kAmkqsDFUS6k5faTUotj33FxWUEUH9BB67I6ZKB4oP8fMYSutDElpF
	 woaAUj4OpCAeqrbuQeuDn1b90Vr0XO7G8oQXnkPA=
Date: Thu, 24 Dec 2026 16:59:18 -0800
To: mm-commits@vger.kernel.org,tongweilin@linux.alibaba.com,
	stefan.wiehler@nokia.com,leitao@debian.org,david@kernel.org,
	2024302183046@whu.edu.cn,catalin.marinas@arm.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261222161059.2390225-2-catalin.marinas@arm.com>
References: <20261222161059.2390225-2-catalin.marinas@arm.com>
Subject: + mm-kmemleak-ignore-the-kasan-tags-when-splitting-an-object.patch added to mm-new branch
Message-Id: <20261225005919.6618C1F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: kmemleak: ignore the KASAN tags when splitting an object
has been added to the -mm mm-new branch.  Its filename is
     mm-kmemleak-ignore-the-kasan-tags-when-splitting-an-object.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-kmemleak-ignore-the-kasan-tags-when-splitting-an-object.patch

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
From: Catalin Marinas <catalin.marinas@arm.com>
Subject: mm: kmemleak: ignore the KASAN tags when splitting an object
Date: Tue, 22 Dec 2026 16:10:52 +0000

Patch series "mm: kmemleak: assorted fixes mostly from Sashiko reports".

These are the kmemleak follow-ups mostly to Sashiko's reports and one
more finding that turned up during code analysis. They are based on
mm-new as they depend on Stefan's "mm: kmemleak: keep full physical
address for OBJECT_PHYS objects". Normally I would have sent them at
-rc1 but I keep getting patches from others trying to fix the Sashiko
reports, so I might as well post them now (feel free to queue them post
-rc1).

Patch 1 fixes a potential page fault during scanning after vrealloc()
shrinks an allocation with tag-based KASAN enabled. It affects 7.2
onwards (including the 7.3 LTS) but I left out the Cc stable as it
depends on object_tree_addr() from Stefan's patch: it would apply
cleanly but fail to build. I'll send a separate backport once it's
upstream.

The other patches fix races reported by Sashiko, mostly around disabling
kmemleak at runtime:

- Patch 2 fixes a deadlock between stopping the scan thread via debugfs
  and the scan thread waiting for scan_mutex. Keqin also reported this
  one [1].

- Patch 3 is Weilin's earlier patch [2] with a new commit log as it
  fixes a different race, with the readers of the debugfs file, when
  kmemleak is disabled before kmemleak_init().

- Patch 4 prevents the scan thread from being stopped twice or restarted
  after the disable-time cleanup. It depends on patch 2, otherwise it
  would deadlock.

- Patch 5 keeps tracking the partial frees until the scanning has
  stopped, otherwise the scan can fault on the pages freed by
  vrealloc().

I'm sure there will be more but I think these are the ones worth fixing.

LLM help, other than Sashiko (Claude, Codex): race analysis, testing,
code and commit log checks/suggestions, identifying the problem fixed by
patch 1.


This patch (of 5):

delete_object_part() computes the size of the remaining objects from the
address passed by the caller and the one stored in the original object.
With tag-based KASAN, vrealloc() passes an untagged address while the
object has the tagged one returned by vmalloc(). The retained range ends
up with a huge size and the next scan page faults past the end of the
allocation. This was not a problem before vrealloc() started freeing the
unused pages as the other callers do not use tagged addresses.

Strip the tags before calculating the sizes, as already done for the
object look-up and insertion.

Link: https://lore.kernel.org/20261222161059.2390225-1-catalin.marinas@arm.com
Link: https://patch.msgid.link/20261222161059.2390225-2-catalin.marinas@arm.com
Link: https://lore.kernel.org/r/179782980660.186134.4965535990944003511@whu.edu.cn [1]
Link: https://lore.kernel.org/r/149d93f2cfe20d355f4d9882ce2bf99030217772.1793871596.git.tongweilin@linux.alibaba.com [2]
Fixes: 5ea8ec74c57c ("mm/vmalloc: free unused pages on vrealloc() shrink")
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Stefan Wiehler <stefan.wiehler@nokia.com>
Cc: Weilin Tong <tongweilin@linux.alibaba.com>
Cc: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Breno Leitao <leitao@debian.org>
Cc: David Hildenbrand <david@kernel.org>

 mm/kmemleak.c |   10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

--- a/mm/kmemleak.c~mm-kmemleak-ignore-the-kasan-tags-when-splitting-an-object
+++ a/mm/kmemleak.c
@@ -937,13 +937,13 @@ static void delete_object_part(kmemleak_
 
 	/*
 	 * Create one or two objects that may result from the memory block
-	 * split. Note that partial freeing is only done by free_bootmem() and
-	 * this happens before kmemleak_init() is called.
+	 * split.
 	 */
-	start = object->pointer;
-	end = object->pointer + object->size;
+	ptr = object_tree_addr(ptr, objflags);
+	start = object_tree_addr(object->pointer, objflags);
+	end = start + object->size;
 	if ((ptr > start) &&
-	    !__link_object(object_l, start, ptr - start,
+	    !__link_object(object_l, object->pointer, ptr - start,
 			   object->min_count, objflags))
 		object_l = NULL;
 	if ((ptr + size < end) &&
_

Patches currently in -mm which might be from catalin.marinas@arm.com are

mm-kmemleak-ignore-the-kasan-tags-when-splitting-an-object.patch
mm-kmemleak-do-not-block-the-scan-thread-on-scan_mutex.patch
mm-kmemleak-stop-the-scan-thread-with-scan_mutex-held.patch
mm-kmemleak-track-partial-frees-until-the-scanning-has-stopped.patch

