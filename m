Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946231;
	b=zGAHc2Uvu3EC2amKTwv7iK6bwYfh3xh1QpehvJtS675NObADoTJ9LAHjOPXjaCfmThxs
	 A/lfcQh8k2KVTRTsAbB3IdOpiMVK5OIa1C+F4jXqT8wj2ayC/RRJiC5c7B2Io3DVkGYEO
	 WrgAhj6S0li/faqJnrju2RC+lVNKvsp66z7G6EoeNfC9MnijKwznjs6w6ipygkX8tsK1m
	 vW1kOhcWHo+wEj1FJbEyIcL5fxCAB/Und9wcMobI/+gTWK4V6z32fg3I3uOaRhNzfHrkx
	 vX5XbQ1s7QdLo+5aM5ihkiOg7NFpaGBQ7hdZ9AbyqjbzbyLqOM6JFgv6vJZuAsLiS9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946231;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=AQ+RhbfVGJwMJqxozSRbuGR3YyPpmLyog6ZpR5KT0pk=;
	b=Ssk2L+TySozSBcQ0x2Up+25U14EkEmEf2mPF9z5I8ScMeh77JyzJO31Xzoo+MSOGjFnO
	 lDjzEF/vYfTKGFq6pgrh8d3YLiARRbcdmYzAMGmQctm4yUlbyh1PUCNJeZATbFIE89xqN
	 bFo3JH0ETIbFlSkAnVyfSaQsZdPc6kjFrZUjryerjpeYJv0MmuLR27vSEWjEpaxPskQhm
	 wfHHQYfwx4ueiXwAqMpKcK/0dFbz4j2flg9k1vtnNG//p0FZ7sTmy3gORPVlz4iVqLOux
	 iIFA2Ri1txEjr23yTHp1+bNrdDohemZAa1LqQ5wiYe5bwOgQotBxTj4ORA1/rY0DBfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="ixOH/85U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F575606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ixOH/85U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B2C51F0092B;
	Thu, 10 Dec 2026 23:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946231;
	bh=AQ+RhbfVGJwMJqxozSRbuGR3YyPpmLyog6ZpR5KT0pk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ixOH/85UmqcSvkpG1Lh2oFrd4SHy/usa6r0ZpV8srrYxJ1A8o2WV8GLEf2Sbj6sOY
	 i3M0xuYiVjbFnCNIy1E+/leVQsGQ1yc96k6gyD72sI0NBzq1IrFMJg3h1bXlR+NjJR
	 B9mphUPWm/xLgUdwSH7+8U9fRo4rYwQRK6313Ta4=
Date: Thu, 10 Dec 2026 15:43:50 -0800
To: mm-commits@vger.kernel.org,yukuai@fygo.io,xiao@kernel.org,song@kernel.org,
	markus.stockhausen@collogia.de,magiclinan@didiglobal.com,hch@lst.de,
	ebiggers@kernel.org,david.laight.linux@gmail.com,mc@raidlab.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261122032933.2306875-3-mc@raidlab.org>
References: <20261122032933.2306875-3-mc@raidlab.org>
Subject: [merged mm-nonmm-stable] raid6-remove-the-sfence-from-the-x86-xor_syndrome-functions.patch removed from -mm tree
Message-Id: <20261210234351.2B2C51F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: raid6: remove the sfence from the x86 xor_syndrome functions
has been removed from the -mm tree.  Its filename was
     raid6-remove-the-sfence-from-the-x86-xor_syndrome-functions.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Miroslav Cimerman <mc@raidlab.org>
Subject: raid6: remove the sfence from the x86 xor_syndrome functions
Date: Sun, 22 Nov 2026 03:29:32 +0000

The SSE2, AVX2 and AVX-512 xor_syndrome() functions end with an sfence.
It orders non-temporal stores, but none of these functions uses them
anymore. The x4 versions stopped with "raid6: use normal stores in the
x86 x4 xor_syndrome functions", and the x1 and x2 versions never used
them.

Remove the sfence from all nine functions. The gen_syndrome() functions
still write P and Q with non-temporal stores and keep their sfence.

The asm of the AVX-512 functions relied on the "memory" clobber of the
sfence. "raid6: declare the AVX-512 P/Q stores as asm outputs" declares
their stores as outputs instead.

The memory operands are still declared as single bytes while the asm
accesses 16 to 64 bytes. This is unchanged. No C code in these functions
accesses the buffers.

Link: https://patch.msgid.link/20261122032933.2306875-3-mc@raidlab.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Christoph Hellwig <hch@lst.de>
Link: https://lore.kernel.org/linux-raid/avqegZd_W0kce0UA@infradead.org/
Reviewed-by: Eric Biggers <ebiggers@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Cc: Song Liu <song@kernel.org>
Cc: Yu Kuai <yukuai@fygo.io>
Cc: Li Nan <magiclinan@didiglobal.com>
Cc: Xiao Ni <xiao@kernel.org>
Cc: David Laight <david.laight.linux@gmail.com>
Cc: Markus Stockhausen <markus.stockhausen@collogia.de>

 lib/raid/raid6/x86/avx2.c   |    3 ---
 lib/raid/raid6/x86/avx512.c |    3 ---
 lib/raid/raid6/x86/sse2.c   |    3 ---
 3 files changed, 9 deletions(-)

--- a/lib/raid/raid6/x86/avx2.c~raid6-remove-the-sfence-from-the-x86-xor_syndrome-functions
+++ a/lib/raid/raid6/x86/avx2.c
@@ -115,7 +115,6 @@ static void raid6_avx21_xor_syndrome(int
 		asm volatile("vmovdqa %%ymm2,%0" : "=m" (p[d]));
 	}
 
-	asm volatile("sfence" : : : "memory");
 	asm volatile("vzeroupper");
 	kernel_fpu_end();
 }
@@ -245,7 +244,6 @@ static void raid6_avx22_xor_syndrome(int
 		asm volatile("vmovdqa %%ymm3,%0" : "=m" (p[d+32]));
 	}
 
-	asm volatile("sfence" : : : "memory");
 	asm volatile("vzeroupper");
 	kernel_fpu_end();
 }
@@ -448,7 +446,6 @@ static void raid6_avx24_xor_syndrome(int
 		asm volatile("vmovdqa %%ymm12,%0" : "=m" (q[d+64]));
 		asm volatile("vmovdqa %%ymm14,%0" : "=m" (q[d+96]));
 	}
-	asm volatile("sfence" : : : "memory");
 	asm volatile("vzeroupper");
 	kernel_fpu_end();
 }
--- a/lib/raid/raid6/x86/avx512.c~raid6-remove-the-sfence-from-the-x86-xor_syndrome-functions
+++ a/lib/raid/raid6/x86/avx512.c
@@ -135,7 +135,6 @@ static void raid6_avx5121_xor_syndrome(i
 			     : "+m" (q[d]), "=m" (p[d]));
 	}
 
-	asm volatile("sfence" : : : "memory");
 	asm volatile("vzeroupper");
 	kernel_fpu_end();
 }
@@ -290,7 +289,6 @@ static void raid6_avx5122_xor_syndrome(i
 			       "=m" (p[d+64]));
 	}
 
-	asm volatile("sfence" : : : "memory");
 	asm volatile("vzeroupper");
 	kernel_fpu_end();
 }
@@ -527,7 +525,6 @@ static void raid6_avx5124_xor_syndrome(i
 			       "=m" (p[d+192]), "+m" (q[d]), "+m" (q[d+64]),
 			       "+m" (q[d+128]), "+m" (q[d+192]));
 	}
-	asm volatile("sfence" : : : "memory");
 	asm volatile("vzeroupper");
 	kernel_fpu_end();
 }
--- a/lib/raid/raid6/x86/sse2.c~raid6-remove-the-sfence-from-the-x86-xor_syndrome-functions
+++ a/lib/raid/raid6/x86/sse2.c
@@ -113,7 +113,6 @@ static void raid6_sse21_xor_syndrome(int
 		asm volatile("movdqa %%xmm2,%0" : "=m" (p[d]));
 	}
 
-	asm volatile("sfence" : : : "memory");
 	kernel_fpu_end();
 }
 
@@ -241,7 +240,6 @@ static void raid6_sse22_xor_syndrome(int
 		asm volatile("movdqa %%xmm3,%0" : "=m" (p[d+16]));
 	}
 
-	asm volatile("sfence" : : : "memory");
 	kernel_fpu_end();
 }
 
@@ -445,7 +443,6 @@ static void raid6_sse24_xor_syndrome(int
 		asm volatile("movdqa %%xmm12,%0" : "=m" (q[d+32]));
 		asm volatile("movdqa %%xmm14,%0" : "=m" (q[d+48]));
 	}
-	asm volatile("sfence" : : : "memory");
 	kernel_fpu_end();
 }
 
_

Patches currently in -mm which might be from mc@raidlab.org are


