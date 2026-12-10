Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946232;
	b=5tq2YS+HpaKZwnEEy/MIcaLVwLNDC0cZ9Jw4plL41kxD+Yf9MIS0wMnSJFluqFGu1xvj
	 NhevfdpTxtBW2RhtKOWxZFOmA5nAsQ6HR3wYNu3LL4fvbGrtJTjRsEfFE4AwVYxr9QcFA
	 8UOtLbuiGjk3L7+co0euS/Uzw/WWlEGanmJFMw0DTmnwyhCmNFFk1oWnC1+CCtSHUWcLN
	 dGlcjGkJLPdAquWqXMPZd12IQoRA/2BTXx6sfZKjGFGQxNwrgeKZlkBpop0ca/KIAdtOp
	 WAb24cVKvhrXmP+syJSTjnRZlnGAbhLgghAqISbNBc/sP27G6aH6LDkWCclzlbbXUlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946232;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=1C1jfDdLoiDgq20B+PSQW/drudTIvh0+AoN0b7YNbkE=;
	b=qymXtCz7Zf3WNdqbJnaYfAP52EqNlL7tqld97OFAVA06+/SNtcPFcSZul5cshCrXBkne
	 OlTE+Rlm9V92LrdEXC6XAsyV/sJf8ffqtsNxV6XEr3QJ9z61UCzwVQRhlle8uY5K8Gu+E
	 Wfnb6RdnXODfXnaZVmneed+VkyV6ScDt6YLMpXYMFRnKFxd6+HW3LJ68BWmXdl7hlroJz
	 JZ+ywQE1CYEXr5QRnQudfba0cYjUuoX/1o3HjZZziCGYQ0nBbMg3ZfTzGYkaJXL1+VSgp
	 4g/8SSNGleUEtnX5Lsc514+aEHUD5vH3z5iQq0qwqKY5QVVmp2PdjzS1QK3Ct5Z1uEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=j8hmF7sa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40B5606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=j8hmF7sa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 595C81F00936;
	Thu, 10 Dec 2026 23:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946232;
	bh=1C1jfDdLoiDgq20B+PSQW/drudTIvh0+AoN0b7YNbkE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=j8hmF7sa43aoZ8eWasCYn3sOLyakxxhksZr9+ugCQqdSD166jyzA2PZ9O60GaP2v5
	 AtGL8BC7J31UFu2hDYFFoHDAiQsYOoRM8UUsc2Gpxa8wsUtCgsMRzZb1L27JIVv+Wr
	 2l1K2hV/l3N3g45pAGKJPknDkcVjds518JH++PJE=
Date: Thu, 10 Dec 2026 15:43:51 -0800
To: mm-commits@vger.kernel.org,yukuai@fygo.io,xiao@kernel.org,song@kernel.org,
	markus.stockhausen@collogia.de,magiclinan@didiglobal.com,hch@lst.de,
	ebiggers@kernel.org,david.laight.linux@gmail.com,mc@raidlab.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261122032933.2306875-4-mc@raidlab.org>
References: <20261122032933.2306875-4-mc@raidlab.org>
Subject: [merged mm-nonmm-stable] raid6-prefetch-q-with-prefetcht0-in-the-x86-x4-xor_syndrome-functions.patch removed from -mm tree
Message-Id: <20261210234352.595C81F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: raid6: prefetch Q with prefetcht0 in the x86 x4 xor_syndrome functions
has been removed from the -mm tree.  Its filename was
     raid6-prefetch-q-with-prefetcht0-in-the-x86-x4-xor_syndrome-functions.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Miroslav Cimerman <mc@raidlab.org>
Subject: raid6: prefetch Q with prefetcht0 in the x86 x4 xor_syndrome functions
Date: Sun, 22 Nov 2026 03:29:33 +0000

The x4 xor_syndrome() functions for SSE2, AVX2 and AVX-512 prefetch Q
with prefetchnta. That hint is meant for data that is used once. Q is
read, updated and written back with normal stores, and md calls
xor_syndrome() twice on the same P/Q page for each write.

Prefetch Q with prefetcht0, which keeps it in all cache levels. The data
blocks are read once and keep prefetchnta.

Time per write measured in a userspace harness in md's read-modify-write
pattern (two xor_syndrome() calls on the same P/Q page), avx512x4 on a
Xeon Gold 6130, 2-24 data disks, write to the first, middle and last
data disk, median of 10 passes:

  P and Q in DRAM:      -2.2% (geometric mean), up to -5.7%
  P and Q in L3:        +0.2%
  P and Q in L1/L2:     +0.3%

The gain comes with 2-8 data disks, where Q is a larger part of the
work. The SSE2 and AVX2 versions were not measured.

Link: https://patch.msgid.link/20261122032933.2306875-4-mc@raidlab.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Eric Biggers <ebiggers@kernel.org>
Link: https://lore.kernel.org/linux-raid/20261116210440.GE229817@google.com/
Reviewed-by: Eric Biggers <ebiggers@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Cc: Song Liu <song@kernel.org>
Cc: Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>
Cc: Xiao Ni <xiao@kernel.org>
Cc: David Laight <david.laight.linux@gmail.com>
Cc: Markus Stockhausen <markus.stockhausen@collogia.de>

 lib/raid/raid6/x86/avx2.c   |    4 ++--
 lib/raid/raid6/x86/avx512.c |    4 ++--
 lib/raid/raid6/x86/sse2.c   |    4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

--- a/lib/raid/raid6/x86/avx2.c~raid6-prefetch-q-with-prefetcht0-in-the-x86-x4-xor_syndrome-functions
+++ a/lib/raid/raid6/x86/avx2.c
@@ -408,8 +408,8 @@ static void raid6_avx24_xor_syndrome(int
 			asm volatile("vpxor %ymm13,%ymm12,%ymm12");
 			asm volatile("vpxor %ymm15,%ymm14,%ymm14");
 		}
-		asm volatile("prefetchnta %0" :: "m" (q[d]));
-		asm volatile("prefetchnta %0" :: "m" (q[d+64]));
+		asm volatile("prefetcht0 %0" :: "m" (q[d]));
+		asm volatile("prefetcht0 %0" :: "m" (q[d+64]));
 		/* P/Q left side optimization */
 		for (z = start-1 ; z >= 0 ; z--) {
 			asm volatile("vpxor %ymm5,%ymm5,%ymm5");
--- a/lib/raid/raid6/x86/avx512.c~raid6-prefetch-q-with-prefetcht0-in-the-x86-x4-xor_syndrome-functions
+++ a/lib/raid/raid6/x86/avx512.c
@@ -476,8 +476,8 @@ static void raid6_avx5124_xor_syndrome(i
 				       "m" (dptr[z][d+128]),
 				       "m" (dptr[z][d+192]));
 		}
-		asm volatile("prefetchnta %0\n\t"
-			     "prefetchnta %1\n\t"
+		asm volatile("prefetcht0 %0\n\t"
+			     "prefetcht0 %1\n\t"
 			     :
 			     : "m" (q[d]), "m" (q[d+128]));
 		/* P/Q left side optimization */
--- a/lib/raid/raid6/x86/sse2.c~raid6-prefetch-q-with-prefetcht0-in-the-x86-x4-xor_syndrome-functions
+++ a/lib/raid/raid6/x86/sse2.c
@@ -405,8 +405,8 @@ static void raid6_sse24_xor_syndrome(int
 			asm volatile("pxor %xmm13,%xmm12");
 			asm volatile("pxor %xmm15,%xmm14");
 		}
-		asm volatile("prefetchnta %0" :: "m" (q[d]));
-		asm volatile("prefetchnta %0" :: "m" (q[d+32]));
+		asm volatile("prefetcht0 %0" :: "m" (q[d]));
+		asm volatile("prefetcht0 %0" :: "m" (q[d+32]));
 		/* P/Q left side optimization */
 		for ( z = start-1 ; z >= 0 ; z-- ) {
 			asm volatile("pxor %xmm5,%xmm5");
_

Patches currently in -mm which might be from mc@raidlab.org are


