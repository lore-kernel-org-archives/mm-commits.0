Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797107745;
	b=DVN//mPX4s+Rl/VOV3HQoObZPC64cA/sueb+ct51/SYmwUj9fnMQE/iFt0FEz3QI15py
	 5/sZ8griXKx6WPpuZk3j9pWneIaoE4pPaEgDjVR0hbXPPh2/dXap7yFyn9rotORP0BUT+
	 IqS07LuPUftkRhIghdNGdjnhYckMRnYKry0da8ypUBO8yj+N9OQaefr8GRfrUdOu5fehl
	 vL4UvHwMWapo1N33ENGdF+5A7+r7fc/kes9XRI0mBPfwkK/js278SKkCD1U30n+HEVYPT
	 l13KboPYnHbb/fDLKQ+H7kyjW1M/PAD4673tZ3dhQqDmtmcGELPuYbhs5FUse2q8T7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107745;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=BkU2Z5OfMhm48FVLqYn8tV1hf0AeUdUP0Li4xSReyfY=;
	b=kCE9dsJBFznQCp0TK1xk294m+nrUr7jssGMiJ6Gg8EvUnaHataSb9LBlWLkahqvV9/pc
	 IHvwEvHEe+/EOIP29Kj17kXjj3g0vFF77loit6FRB9oOpQzR89Qpk0KZNmdViJi4qc/nq
	 B+nBTOEWuNNv47KHg5QcyGZ1w53qp95Uh37kyJLLz97aiiswx6qTXlTVbG+YZS0HCz/Jp
	 XKbp88uzLSIUAThMnLYrShMWuf5hrSIYRbLOsMtQtOE9CDkSYAECZqXzSC8RlpflCS1aH
	 52dhIUnp3dSWfz81l9d0stI4Kx3/hX11ezwTs/ke2HHMBBS+lT9ZcCs2aKNXO21JFBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Kf+gMI2Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609D3606A31A
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 20:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Kf+gMI2Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10BBE1F00936;
	Sat, 12 Dec 2026 20:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797107745;
	bh=BkU2Z5OfMhm48FVLqYn8tV1hf0AeUdUP0Li4xSReyfY=;
	h=Date:To:From:Subject;
	b=Kf+gMI2YqxgbxweZ4ZVxPQCVdk7xLNp2MVtDXlaI37eAYd8W5gixiqIzEpPiispVk
	 0Mu7HgwuMIgPF1/74GQlYmRzVRUG6qRLIvKE7VOsJftLlpOpfXzQhqZOqBCesuulIH
	 a4UMIeI19EaxtxYEbmK1h7TxBXdzyuMHQ7CEm60w=
Date: Sat, 12 Dec 2026 12:35:44 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,lkp@intel.com,
	hao.ge@linux.dev,abhishekbapat@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch removed from -mm tree
Message-Id: <20261212203545.10BBE1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: alloc_tag: force inline the allocation tracing check
has been removed from the -mm tree.  Its filename was
     alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch

This patch was dropped because it was folded into alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: alloc_tag: force inline the allocation tracing check
Date: Thu, 05 Nov 2026 17:18:09 -0800

alloc_tag_trace_enabled() is declared inline, but the compiler can
still emit an out-of-line copy. Force it inline,

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202611052344.mDV2DB89-lkp@intel.com/
Cc: Abhishek Bapat <abhishekbapat@google.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Hao Ge <hao.ge@linux.dev>

 include/linux/alloc_tag.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/include/linux/alloc_tag.h~alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix
+++ a/include/linux/alloc_tag.h
@@ -162,7 +162,7 @@ static __always_inline bool alloc_tag_is
 	return !!(atomic_read(&tag->ct.flags) & CODETAG_FLAG_TRACE_ON);
 }
 
-static inline bool alloc_tag_trace_enabled(const struct alloc_tag *tag)
+static __always_inline bool alloc_tag_trace_enabled(const struct alloc_tag *tag)
 {
 	if (static_branch_unlikely(&alloc_tag_trace_key))
 		return tag && alloc_tag_is_traced(tag);
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

