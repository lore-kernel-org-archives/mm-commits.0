Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836942;
	b=RlcFldDVRqwg41XvTypWos3/gEc5fzL2cDCNi4GYMQINEu7dF1ptmIAvgqjrsWTMpp+g
	 UvYANQssb7DKvjN00VNbsLpQuOrAJOC5O2U9rJ77QyKlpFIRoFZAODyDmYx6q9Lhu/I9S
	 jUYoR70OK56o51Nw0cjlQUCmHoMTmVe7PmrJAp1t4AFFjeSF1bwXkyjHhszYcwZMHY9ZO
	 nsZwLea9+y9lY6TfYttA/jTPTVBuHwNqX6w2un0+kZwYo5RBY/lWdjR2CL03CCkPn2lnI
	 OG8PeiDmXVFxMAKWIseOB4bSuZDG9K7e4Z72wo52uRIeFW05Y8j1fPuzgVU/bchAtBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836942;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=K4chBWT2BcgpJWeeT4h0K+C6oWaduLlUuWFna+3Y0zc=;
	b=4FSu+4YSqjRrFBpGw9RqJdtf4rq3QbbXXGvhGOqZfafFK2zrlDUVJAmrFyjQxW1M46Bb
	 HvLSEQEkhXgYkCeJ6/pn7TzpSpVE+RItswPFo/mhpgfTUaWVHY9txXt9bbCls33EEk/vr
	 iOlA4w/PNj5Fvas4QzUFxH9Sg6ahvEiaPvHn86wQ9mVP0ROeoHA3t8zKCqOA2W/Y7ggml
	 q7Ghg+/YBlW/Hm2s9S3yfEGVc0O5xY7wTWc7NudeJycb5D7EgIw+2X5H5ttmChGijpQ2u
	 NbsQXDNw+TZx227zk3TTI+tV/iK9Sm8zWA7jClcjm8xVagNLvD1+qs+YAEvHzNqlb+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1DZb7h8e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E984606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1DZb7h8e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076B91F00936;
	Wed,  9 Dec 2026 17:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836942;
	bh=K4chBWT2BcgpJWeeT4h0K+C6oWaduLlUuWFna+3Y0zc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=1DZb7h8eX/9kjzQA5atpuyOcGSYORh2e/UGrhay/bTGVEqTULP9Lx6ZSCxur+4Mwc
	 hkwUpNm223WkuRF0Fn5LicxTRp5YRkr82ESTcek5UqalWQwau0/7CNU8ZK+5wo0xNR
	 KNdOAfbSOaLfXrNtmKJkwQu1CxBsms64oUidRtF8=
Date: Wed, 09 Dec 2026 09:22:21 -0800
To: mm-commits@vger.kernel.org,hch@lst.de,david.laight.linux@gmail.com,
	ebiggers@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261025191207.86590-4-ebiggers@kernel.org>
References: <20261025191207.86590-4-ebiggers@kernel.org>
Subject: [merged mm-nonmm-stable] raid6-simplify-cpu-feature-checks.patch removed from -mm tree
Message-Id: <20261209172222.076B91F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: raid6: simplify CPU feature checks
has been removed from the -mm tree.  Its filename was
     raid6-simplify-cpu-feature-checks.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Eric Biggers <ebiggers@kernel.org>
Subject: raid6: simplify CPU feature checks
Date: Sun, 25 Oct 2026 12:12:07 -0700

Remove unnecessary checks for features that are prerequisites for other
features, such as AVX which is a prerequisite for AVX2.

(Note: in most cases arch/x86/kernel/cpu/cpuid-deps.c warns about
missing prerequisites rather than enforcing them.  This is intentional,
and it does not mean the prerequisites should be checked elsewhere.)

Then, move the raid6_recov_algo_add() lines into the appropriate places
just above so that the same CPU features aren't checked multiple times.

Link: https://patch.msgid.link/20261025191207.86590-4-ebiggers@kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Cc: David Laight <david.laight.linux@gmail.com>

 lib/raid/raid6/x86/pq_arch.h |   51 +++++++--------------------------
 1 file changed, 11 insertions(+), 40 deletions(-)

--- a/lib/raid/raid6/x86/pq_arch.h~raid6-simplify-cpu-feature-checks
+++ a/lib/raid/raid6/x86/pq_arch.h
@@ -16,63 +16,34 @@ extern const struct raid6_recov_calls ra
 extern const struct raid6_recov_calls raid6_recov_avx2;
 extern const struct raid6_recov_calls raid6_recov_avx512;
 
-static inline int raid6_has_avx512(void)
-{
-	return boot_cpu_has(X86_FEATURE_AVX2) &&
-		boot_cpu_has(X86_FEATURE_AVX) &&
-		boot_cpu_has(X86_FEATURE_AVX512F) &&
-		boot_cpu_has(X86_FEATURE_AVX512BW) &&
-		boot_cpu_has(X86_FEATURE_AVX512VL) &&
-		boot_cpu_has(X86_FEATURE_AVX512DQ);
-}
-
-static inline bool raid6_has_avx2(void)
-{
-	return boot_cpu_has(X86_FEATURE_AVX2) && boot_cpu_has(X86_FEATURE_AVX);
-}
-
-static inline bool raid6_has_ssse3(void)
-{
-	return boot_cpu_has(X86_FEATURE_XMM) &&
-		boot_cpu_has(X86_FEATURE_XMM2) &&
-		boot_cpu_has(X86_FEATURE_SSSE3);
-}
-
-static inline bool raid6_has_sse2(void)
-{
-	return boot_cpu_has(X86_FEATURE_MMX) &&
-		    boot_cpu_has(X86_FEATURE_FXSR) &&
-		    boot_cpu_has(X86_FEATURE_XMM) &&
-		    boot_cpu_has(X86_FEATURE_XMM2);
-}
-
 static __always_inline void __init arch_raid6_init(void)
 {
-	if (raid6_has_avx2()) {
+	if (boot_cpu_has(X86_FEATURE_AVX2)) {
 		raid6_algo_add(&raid6_avx2x1);
 		raid6_algo_add(&raid6_avx2x2);
 		if (IS_ENABLED(CONFIG_X86_64))
 			raid6_algo_add(&raid6_avx2x4);
-		if (raid6_has_avx512()) {
+		if (boot_cpu_has(X86_FEATURE_AVX512BW) &&
+		    boot_cpu_has(X86_FEATURE_AVX512VL) &&
+		    boot_cpu_has(X86_FEATURE_AVX512DQ)) {
 			raid6_algo_add(&raid6_avx512x1);
 			raid6_algo_add(&raid6_avx512x2);
 			if (IS_ENABLED(CONFIG_X86_64))
 				raid6_algo_add(&raid6_avx512x4);
+			raid6_recov_algo_add(&raid6_recov_avx512);
+		} else {
+			raid6_recov_algo_add(&raid6_recov_avx2);
 		}
-	} else if (IS_ENABLED(CONFIG_X86_64) || raid6_has_sse2()) {
+	} else if (IS_ENABLED(CONFIG_X86_64) ||
+		   boot_cpu_has(X86_FEATURE_XMM2)) {
 		/* x86_64 can assume SSE2 as baseline */
 		raid6_algo_add(&raid6_sse2x1);
 		raid6_algo_add(&raid6_sse2x2);
 		if (IS_ENABLED(CONFIG_X86_64))
 			raid6_algo_add(&raid6_sse2x4);
+		if (boot_cpu_has(X86_FEATURE_SSSE3))
+			raid6_recov_algo_add(&raid6_recov_ssse3);
 	} else {
 		raid6_algo_add_default();
 	}
-
-	if (raid6_has_avx512())
-		raid6_recov_algo_add(&raid6_recov_avx512);
-	else if (raid6_has_avx2())
-		raid6_recov_algo_add(&raid6_recov_avx2);
-	else if (raid6_has_ssse3())
-		raid6_recov_algo_add(&raid6_recov_ssse3);
 }
_

Patches currently in -mm which might be from ebiggers@kernel.org are

um-define-kernel_fpu_begin_mask.patch
xor-opt-out-of-initializing-mxcsr-and-387-state.patch
raid6-opt-out-of-initializing-mxcsr-and-387-state.patch
lib-integrity-move-digsigc-into-security-integrity.patch

