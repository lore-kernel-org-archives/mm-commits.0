Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946179;
	b=hgRtMkVo8Nt6HujjOPbxqPbtLgO2ccMa+UZicHYaBavhhjdjsdq0U1AaGb2YXDxPimoo
	 PhaAZdzMwMWD3IY/p6G7gWYexwWZhUdLMI9MwqDv8UNSU2bNJSTap3NtmHw4iMk5aYNBG
	 NTpNZpN+V0byCx+TGlQWRPhDXPhkpu+TiXubL5ohTL4d9kSkmQy/nKtSLc3RSh4pFaBzO
	 FtXem2ssWUnrlKs7pd7lFXqWVgV0os6Idc0xWdH6qarPN/5fQ6ni/4yC3zoS/znJbM47S
	 pRCcjtSmPjqEZp27r95tqXeG8FZ8H+7huEcmP51xD/WGbbJTz1JH1BFyzO0YxckQopQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946179;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=B+18izUXf/CQ3QUuorV990bgg3IkE2/eUdk+fWVoUU4=;
	b=a4nv+jhxPUwzvaYZ6lfplTXEA4f1aNE28p2ApfcA2ZWnEiBesoy3r3pFLrTd0iacrXXT
	 Z74ne4YL97lJMbMLo/k6Rkywrmq7RGV3xAj36D+Opd+rM53t1IT4pGbA3MuEV/Hxvyb7j
	 2zyW1zB7paTH7UbwuVL41/XcYl0xUtDye5HAOIP4lrbheyHYGJAMhqrR3M2UrmdOv2Zon
	 FisyTGkHJ5IuSmOoyOkFE0kL/L0/iyOPmSkuyKplnddy4hyqQI15AreooL7ABkjE48pLj
	 cDN8Q8+38SItMwlsulsvhtZ6J8jipSHd0rO+HxKkNU9vvB2RjPJDCGbMDI3DnKfkgEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EVnYFT9v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235B7606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EVnYFT9v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B05151F00A04;
	Thu, 10 Dec 2026 23:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946178;
	bh=B+18izUXf/CQ3QUuorV990bgg3IkE2/eUdk+fWVoUU4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=EVnYFT9vssAz+7caY9xxmzPWoN95QhQf4AviZk1c+dYUNTdFq1M+Jh9K8JY9hxos/
	 dly9Z8uogbtcXd1FgmqIeBioQTJkhM9GPc+1hxXbhOxJH/8+USPURvmhXlhtkoeJHI
	 6SJf36V7JVEMANgu3cByDA0ADGdNf2bMCJHqRIEw=
Date: Thu, 10 Dec 2026 15:42:58 -0800
To: mm-commits@vger.kernel.org,richard@nod.at,johannes@sipsolutions.net,
	hch@lst.de,anton.ivanov@cambridgegreys.com,ebiggers@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261111205604.47547-3-ebiggers@kernel.org>
References: <20261111205604.47547-3-ebiggers@kernel.org>
Subject: [merged mm-nonmm-stable] xor-opt-out-of-initializing-mxcsr-and-387-state.patch removed from -mm tree
Message-Id: <20261210234258.B05151F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: xor: opt out of initializing MXCSR and 387 state
has been removed from the -mm tree.  Its filename was
     xor-opt-out-of-initializing-mxcsr-and-387-state.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Eric Biggers <ebiggers@kernel.org>
Subject: xor: opt out of initializing MXCSR and 387 state
Date: Wed, 11 Nov 2026 12:56:03 -0800

The XOR code using "kernel-mode FPU" is integer code that does not use
any MMX or x87 instructions.  (MMX optimized code previously existed but
was recently removed.)  To the extent that float-domain instructions are
used at all, they are only moves, shuffles, and XORs, none of which
raises SIMD floating-point exceptions or depends on MXCSR.

Therefore, there's no need to initialize MXCSR or the 387 FPU state.

Opt out of this initialization by using kernel_fpu_begin_mask(0) instead
of kernel_fpu_begin().  This eliminates an 'ldmxcsr' instruction in
every kernel-mode FPU section, reducing overhead, which matters most for
short input lengths.  On 32-bit kernels it also eliminates 'fninit'.

This will make the RAID code consistent with the crypto and CRC code,
which are also switching to kernel_fpu_begin_mask(0)
(https://lore.kernel.org/linux-crypto/20261105005523.84925-1-ebiggers@kernel.org/).
Another precedent for this optimization can be found in
commit a58db7ad80e8 ("netfilter: nft_set_pipapo_avx2: Skip LDMXCSR, we
don't need a valid MXCSR state").

Link: https://patch.msgid.link/20261111205604.47547-3-ebiggers@kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Cc: Richard Weinberger <richard@nod.at>
Cc: Anton Ivanov <anton.ivanov@cambridgegreys.com>
Cc: Johannes Berg <johannes@sipsolutions.net>

 lib/raid/xor/x86/xor-avx.c    |    2 +-
 lib/raid/xor/x86/xor-avx512.c |    2 +-
 lib/raid/xor/x86/xor-sse.c    |    4 ++--
 3 files changed, 4 insertions(+), 4 deletions(-)

--- a/lib/raid/xor/x86/xor-avx512.c~xor-opt-out-of-initializing-mxcsr-and-387-state
+++ a/lib/raid/xor/x86/xor-avx512.c
@@ -110,7 +110,7 @@ DO_XOR_BLOCKS(avx512_inner, xor_avx512_2
 static void xor_gen_avx512(void *dest, void **srcs, unsigned int src_cnt,
 			   unsigned int bytes)
 {
-	kernel_fpu_begin();
+	kernel_fpu_begin_mask(0);
 	xor_gen_avx512_inner(dest, srcs, src_cnt, bytes);
 	asm volatile("vzeroupper");
 	kernel_fpu_end();
--- a/lib/raid/xor/x86/xor-avx.c~xor-opt-out-of-initializing-mxcsr-and-387-state
+++ a/lib/raid/xor/x86/xor-avx.c
@@ -145,7 +145,7 @@ DO_XOR_BLOCKS(avx_inner, xor_avx_2, xor_
 static void xor_gen_avx(void *dest, void **srcs, unsigned int src_cnt,
 			unsigned int bytes)
 {
-	kernel_fpu_begin();
+	kernel_fpu_begin_mask(0);
 	xor_gen_avx_inner(dest, srcs, src_cnt, bytes);
 	asm volatile("vzeroupper");
 	kernel_fpu_end();
--- a/lib/raid/xor/x86/xor-sse.c~xor-opt-out-of-initializing-mxcsr-and-387-state
+++ a/lib/raid/xor/x86/xor-sse.c
@@ -432,7 +432,7 @@ DO_XOR_BLOCKS(sse_inner, xor_sse_2, xor_
 static void xor_gen_sse(void *dest, void **srcs, unsigned int src_cnt,
 			unsigned int bytes)
 {
-	kernel_fpu_begin();
+	kernel_fpu_begin_mask(0);
 	xor_gen_sse_inner(dest, srcs, src_cnt, bytes);
 	kernel_fpu_end();
 }
@@ -448,7 +448,7 @@ DO_XOR_BLOCKS(sse_pf64_inner, xor_sse_2_
 static void xor_gen_sse_pf64(void *dest, void **srcs, unsigned int src_cnt,
 			unsigned int bytes)
 {
-	kernel_fpu_begin();
+	kernel_fpu_begin_mask(0);
 	xor_gen_sse_pf64_inner(dest, srcs, src_cnt, bytes);
 	kernel_fpu_end();
 }
_

Patches currently in -mm which might be from ebiggers@kernel.org are


