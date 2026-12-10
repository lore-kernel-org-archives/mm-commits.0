Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946251;
	b=Y6A9RYunawEyUde8j8kyQzveqU6PVWx19eSEasOECaTXCKatfKWyoLpJFJKE5QJtXkPe
	 j2+5YtVQLWmq00tch+I7U9foSH3jK3RlwgiiOkyQwh8DoA0LiDvXT+fLPuSq4wsjWWF5R
	 ZX/oLMTiw3LspYCzKBO2kcy28zg4qKBx3TEXNRyQb8dLWUhqFj0hbTaGdfJNYMMF1z6xU
	 u3Mc5pHtouQ8qylTpajAu80iyTqMXgJfE+wnr8ZyEK5JL42sKxannyHQqrb5uxfHcwrsj
	 YKGlQaVQ4dO319Kr996Nqmm8wCd/nFR9157NyViqi7bOcTY2+ew3sPOjnOgpHYLsKCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946251;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=O6W0w8t3nKW9Ipso4N2pwqA+bwRes3IE3398FDG9XVM=;
	b=d1X1tHhN/iSBMK2Gf80sZeyrxRp1mWuzKgIQNSeO1SsP/75YndMNTFRg2FRZx9qGQ1SP
	 LHvuiX16fMAZ/hnjW574WDkvXpzEH+BHtWcyvp2oVkal9T0Qq2TQro4FnsrFILlunDNBN
	 VGrlELpXnHxAQU39hkQ4rGUU3rGxMQ8LJMG0CWwfww2kUj+L5OFoYUvnass0zIwr7AMZY
	 EYvD/uPxcNHvYqLfF2RkgGieRP3a54D2eQ94WAxjgVqqctL+bZoWuRFICfbokTJJoCCY5
	 MctZ5zY1FV3wtHVnm0fACC6dp66EoTh+hA/Ir3bdqqVJDXLxclfTzVRwaR2gIeMSzQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tJP6j6dO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D45E606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tJP6j6dO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6770C1F00936;
	Thu, 10 Dec 2026 23:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946251;
	bh=O6W0w8t3nKW9Ipso4N2pwqA+bwRes3IE3398FDG9XVM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=tJP6j6dOMUNfEp03G8PkB82hWLdrMkEIcOi4fR61Cq/yft/kQ82jRK9+o2tq8ZVvI
	 Wr5IeEEOETdybzw3MiBnogr8cXOjZnXJIj4LWX+lcUumDH0ak4CbH79p8Zeg626Zck
	 zeMREBg7hmyW9U6hmwa06wuxoTXuXZ8Y7UvVnT1Q=
Date: Thu, 10 Dec 2026 15:44:11 -0800
To: mm-commits@vger.kernel.org,listdansp@mail.ru,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261128004018.135865-1-listdansp@mail.ru>
References: <20261128004018.135865-1-listdansp@mail.ru>
Subject: [merged mm-nonmm-stable] lib-interval_tree_test-fix-division-by-zero-on-a-zero-endpoint.patch removed from -mm tree
Message-Id: <20261210234411.6770C1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib: interval_tree_test: fix division by zero on a zero endpoint
has been removed from the -mm tree.  Its filename was
     lib-interval_tree_test-fix-division-by-zero-on-a-zero-endpoint.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Danila Chernetsov <listdansp@mail.ru>
Subject: lib: interval_tree_test: fix division by zero on a zero endpoint
Date: Sat, 28 Nov 2026 00:40:18 +0000

The test draws an interval endpoint with

  last = (prandom_u32_state(&rnd) >> 4) % max_endpoint;

so last is in [0, max_endpoint), and then draws the start with

  start = (prandom_u32_state(&rnd) >> 4) % last;

When last is zero this is a division by zero. The result is undefined,
and on x86 it triggers a divide error and causes a kernel oops during
module initialization.

Commit c1fff9794a16 ("lib: interval_tree_test: validate benchmark
parameters") rejects max_endpoint values below 2, so the case where
every endpoint is zero is already excluded. It does not prevent an
individual draw from being zero. With max_endpoint=2 about half of the
draws are zero, and with the default max_endpoint of ~0 it takes a
shifted random value of zero, roughly 1 in 2^28 per draw.

The same two-statement pattern is used in init() to generate the nodes
and in intersection_range_check() and span_iteration_check() to
generate search ranges, so all three are affected.

The only interval whose last endpoint is 0 is the point [0, 0], and the
tree allows start == last. When last is zero, use that point and skip
the modulo. Behavior for last > 0 is unchanged.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Link: https://patch.msgid.link/20261128004018.135865-1-listdansp@mail.ru
Fixes: a8ec14d4f6aa ("lib/interval_tree_test.c: allow users to limit scope of endpoint")
Fixes: 82114e45131f ("lib/interval_tree: add test case for interval_tree_iter_xxx() helpers")
Fixes: ccaf3efceefc ("lib/interval_tree: add test case for span iteration")
Signed-off-by: Danila Chernetsov <listdansp@mail.ru>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 lib/interval_tree_test.c |    9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

--- a/lib/interval_tree_test.c~lib-interval_tree_test-fix-division-by-zero-on-a-zero-endpoint
+++ a/lib/interval_tree_test.c
@@ -48,7 +48,8 @@ static void init(void)
 
 	for (i = 0; i < nnodes; i++) {
 		u32 b = (prandom_u32_state(&rnd) >> 4) % max_endpoint;
-		u32 a = (prandom_u32_state(&rnd) >> 4) % b;
+		/* A zero endpoint is the point [0, 0], not a divisor. */
+		u32 a = b ? (prandom_u32_state(&rnd) >> 4) % b : 0;
 
 		nodes[i].start = a;
 		nodes[i].last = b;
@@ -165,7 +166,8 @@ static int intersection_range_check(void
 				last = ULONG_MAX;
 			} else {
 				last = (prandom_u32_state(&rnd) >> 4) % max_endpoint;
-				start = (prandom_u32_state(&rnd) >> 4) % last;
+				/* A zero endpoint is the point [0, 0], not a divisor. */
+				start = last ? (prandom_u32_state(&rnd) >> 4) % last : 0;
 			}
 
 			/* Walk nodes to mark intersection nodes */
@@ -272,7 +274,8 @@ static int span_iteration_check(void)
 				last = ULONG_MAX;
 			} else {
 				last = (prandom_u32_state(&rnd) >> 4) % max_endpoint;
-				start = (prandom_u32_state(&rnd) >> 4) % last;
+				/* A zero endpoint is the point [0, 0], not a divisor. */
+				start = last ? (prandom_u32_state(&rnd) >> 4) % last : 0;
 			}
 
 			mas_span.first_index = start;
_

Patches currently in -mm which might be from listdansp@mail.ru are


