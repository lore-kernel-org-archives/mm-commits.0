Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946177;
	b=fsrcPrCoOmeDkzr0Yzshf1yPKD6Rtcl/w4MReqRR0hlC81Ua8VYS1bR23g3QGx8MaIUM
	 3FoeSyVvldmic5hrshOWqAlPRMh1DOYLq/BEu8f11lA2ntXyqUbzGCcDwFhq7BqAKfuyM
	 4DVHJvv73yOxAeXrdKyGOfJFrSNUreT5+FSZv/NgxTBDiGpwVHbLmrggPQzBPx33mdu6I
	 Ulq0uOgyEd+DOAWK/s9bfb36oDb27yvE+nfa0f5y+MNbnXOXXdsujmbDZKfRKWotNGcNP
	 kLaOa0lt9Zt97/nGGvLPegazamGm/DkxlO1PogZjvNWsbK3H6bTwckd2KcZUOHfsuQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946177;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=9X5yh0giPoZxH133WALVN9ZDmcj3RjCBuOckMnw8YOg=;
	b=gDR4ewigDvNm0ME5lYkO8Hnudsnr2ZIfP28J/qk6aXH1/un7nRMToa7KJeh4DHvXf1n4
	 Qb0pU52FWWm4Ui1dfg9/dmxqJf3TiNcRZYniKh+Oa0k1MpupIXf13i5YOMORG5alWDR+g
	 MX3z00Gb+lmUn8GoMxi6uHUUOBpVhlMNlk2iBypHQw9E1TVYyg5PziY5fashXh9UMd5jX
	 6zPbqWgYnyA4FERTwCJkzYnE1/PL9nTpDls+/nkviX8/i5y0K3c9SI2r0woL0k+czHT3r
	 J644AUe4t82uDwv4AOWk8u7NaZtTZPHZ8Wx3itUAoySN6b/OlDOytyr/z5Fipbl7bBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=L3JI7Qg8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF51F606A329
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=L3JI7Qg8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9991F00936;
	Thu, 10 Dec 2026 23:42:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946177;
	bh=9X5yh0giPoZxH133WALVN9ZDmcj3RjCBuOckMnw8YOg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=L3JI7Qg8pYM2TOxSs0mes2BcxUAx6m2BdWESI5bdaKx87eX2Gto9TZBffA13DPWb2
	 53LtQiDhEp+VySXxDCzNccj0DR38Xo/klkKg3WDkNCeAn0UnVb1U2tuCcAUJC0WYBG
	 yPIzIwd8yuFG72gg2fvAtXThzVwsnHRY0NbbMuVc=
Date: Thu, 10 Dec 2026 15:42:57 -0800
To: mm-commits@vger.kernel.org,richard@nod.at,johannes@sipsolutions.net,
	hch@lst.de,anton.ivanov@cambridgegreys.com,ebiggers@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261111205604.47547-2-ebiggers@kernel.org>
References: <20261111205604.47547-2-ebiggers@kernel.org>
Subject: [merged mm-nonmm-stable] um-define-kernel_fpu_begin_mask.patch removed from -mm tree
Message-Id: <20261210234257.6A9991F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: um: define kernel_fpu_begin_mask()
has been removed from the -mm tree.  Its filename was
     um-define-kernel_fpu_begin_mask.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Eric Biggers <ebiggers@kernel.org>
Subject: um: define kernel_fpu_begin_mask()
Date: Wed, 11 Nov 2026 12:56:02 -0800

Patch series "lib/raid: opt out of initializing MXCSR and 387 state".

This series slightly reduces the overhead of the x86 kernel-mode "FPU"
sections in the RAID code by using kernel_fpu_begin_mask(0) instead of
kernel_fpu_begin(), thus opting out of the 'ldmxcsr' (and on 32-bit
kernels, also 'fninit').  MXCSR is irrelevant for integer code.

This mirrors similar optimizations for the crypto and CRC code
(https://lore.kernel.org/linux-crypto/20261105005523.84925-1-ebiggers@kernel.org/).
It's more important there than in the RAID code, since short lengths are
common in the x86-optimized crypto and CRC functions.  However, I think
it's worth updating the RAID code too for consistency.

Unlike the crypto and CRC code, the RAID code is built for user-mode
Linux.  Therefore, as a prerequisite for this change, patch 1 also
defines a stub for kernel_fpu_begin_mask() on user-mode Linux.


This patch (of 3):

Define a stub for kernel_fpu_begin_mask() on user-mode Linux so that
lib/raid/ can switch from kernel_fpu_begin() to kernel_fpu_begin_mask().

Note: this causes a checkpatch error due to the macro's value not having
outer parentheses, but it's left as-is for consistency with the existing
kernel_fpu_begin() and kernel_fpu_end() definitions right next to it.

Link: https://lore.kernel.org/20261111205604.47547-1-ebiggers@kernel.org
Link: https://patch.msgid.link/20261111205604.47547-2-ebiggers@kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Cc: Richard Weinberger <richard@nod.at>
Cc: Anton Ivanov <anton.ivanov@cambridgegreys.com>
Cc: Johannes Berg <johannes@sipsolutions.net>

 arch/um/include/asm/fpu/api.h |    1 +
 1 file changed, 1 insertion(+)

--- a/arch/um/include/asm/fpu/api.h~um-define-kernel_fpu_begin_mask
+++ a/arch/um/include/asm/fpu/api.h
@@ -11,6 +11,7 @@
  * UML code tree. */
 
 #define kernel_fpu_begin() (void)0
+#define kernel_fpu_begin_mask(mask) (void)(mask)
 #define kernel_fpu_end() (void)0
 
 static inline bool irq_fpu_usable(void)
_

Patches currently in -mm which might be from ebiggers@kernel.org are


