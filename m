Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107743;
	b=4iAuxGKvI3nmIlQ3PiVnl5OkV5Bj1ecs4Ruww4hqfgOgVhQTBMU4IhUEenXg8F+R5uLd
	 SNk+wk6eKVOlwm822aYO5A5t2k5JnnTIlJ3nqa0KBVHAJu5uhwnoOAFzporpjkecr7MYy
	 sBIiOBEpQ5C9EvIBiWnMXTNkiRoKbN3R67fQxx7klC6wioD+esq8NFvI5bAXGGVFXF8Oq
	 XBrc9ImA4TvWra7nxTgGpD6N8iaYV92VhHAc3xUNP08qLgqc1DtwoN/X9BuTePM3p6u/X
	 hgr31xUEDvyWFTDUNk4KuBrX6+Anz65AnVC9CXSPQTWV7gau0ZKul6+O1GY9PiW5PFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107743;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=T9f4VCrKe9WMCrc8Fu19p+OKdJrz2AhKTGRqO5/JXCM=;
	b=Kp+xEYLZIo4muCO8YZmGugVWmHNxqTIjHirBsY0viXUXcc1+OLgJJtTs0XqAFWIrhpXN
	 IEbi3FFsqsgfTfcWcELXwiExLoST4x1IhB35w+5NHFyy15kYY5Bz7tWJx+Xx0nyhWIMOf
	 uqgnlfVLt0QCCNsaEjWOt0e/amOcEKlTbh0ajv94w2FpOlnvXYiMLXbzdl+BHFlRTztz+
	 Vjd23HAk84R8N9DboyoVWYiEcLRPmSCN2tF5Y2El/MxQVpfnGMukC7ASZXqhW6P0bTH+L
	 AKWx4OKDKtp5LMRywl/jjn2iImAbsCyw1EI2RRC7yVK3Pr3+X15puu9h4pAoqwrqTEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LzZaecZh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AB3606A31A
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 20:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LzZaecZh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C94151F00936;
	Sat, 12 Dec 2026 20:35:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797107742;
	bh=T9f4VCrKe9WMCrc8Fu19p+OKdJrz2AhKTGRqO5/JXCM=;
	h=Date:To:From:Subject;
	b=LzZaecZhnzxuhsm66tVY/VZi6efj087zwtWdfYpuxhy5bRhA9Bdsk6HO5rtElJPqA
	 z3r8mXSckqD/Sfz1RlQLVv7RijxL3/gmduHq3kP8sgD3DdcQmMb8MBNMjK2+1tNWPy
	 s3kh8BI3H8DY1MVQbLiYVFxNWRya7dNtTBBapzO4=
Date: Sat, 12 Dec 2026 12:35:42 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,hao.ge@linux.dev,
	abhishekbapat@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch removed from -mm tree
Message-Id: <20261212203542.C94151F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix
has been removed from the -mm tree.  Its filename was
     alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch

This patch was dropped because it was folded into alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix
Date: Fri Nov  6 07:24:18 AM PST 2026

mark alloc_tag_is_traced __always_inline also, per Hao Ge

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Abhishek Bapat <abhishekbapat@google.com>
Cc: Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>

 include/linux/alloc_tag.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/include/linux/alloc_tag.h~alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix
+++ a/include/linux/alloc_tag.h
@@ -157,7 +157,7 @@ static inline void alloc_tag_clear_trace
 	atomic_andnot(CODETAG_FLAG_TRACE_ON, &tag->ct.flags);
 }
 
-static inline bool alloc_tag_is_traced(const struct alloc_tag *tag)
+static __always_inline bool alloc_tag_is_traced(const struct alloc_tag *tag)
 {
 	return !!(atomic_read(&tag->ct.flags) & CODETAG_FLAG_TRACE_ON);
 }
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

