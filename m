Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160368;
	b=uQxaZ6q+NCVLGMagLaonMUNmvHb3p5vta+YPQfylEs+UjFjFjxxrBw6b7/BRKIXxav2S
	 09qMkYQP0DrcvGqGSRurUaH+sQmUbt9cDn2EGDfk6UK+QEZThzypj9ZaqznAflJtZvaqj
	 l0/9fUD1pd4BxmFFlEbXqVFu60BdDbYT47k7pgk6c83Xb1nRImYjrvAeeUAtSt9NQXUtV
	 Bkyl/oAzMbVHvP3H5vqY4SHgIAUqsm5NblXZ/DnKKdK3AAACxBlgJR3tCqyuIzSIcGAur
	 BrShCyyxZZ79lSlWs0WEpcSY4+D0ampgAqnZjH8lqxtTSAh6MDAWIVDg2SEyTtlPVSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160368;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=+fGsZaBK8Pw5pfPJ1weKK0R46gqTl2tz43kFH67tbh0=;
	b=GZqvO9yrqWJfZ15oZg6A/7H1v+NV/z9s2+ktkoeGIZaIKdYhGpTwt8Z5OOk5mrm6hLkD
	 mOYcr8sujBRFTsluvIPG7LGJSv8TYFYZndoC+vHTzNN0a0zAihBROacluUzZhgPiyL5TT
	 UikPB7P5dhcIlpcssxM1pSx+tTsVjCerOyJ5BPDl+MZzi5ptQYVwmtOQG2ylrig8eandz
	 eU6z8G0JI9Bjoe3XWUlo2i1pSVfDMinvZosAzMswPH41BCaaLhohgKLugZV3mOalA5w9P
	 AqrHeA0qymtN86CwbSOQrBWkrqnoDZelWVHoBQubCy7Ps/a6JblJjRLWnkau4bVz7lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0RsWyt4N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C04606A31F
	for <mm-commits@vger.kernel.org>; Fri, 25 Dec 2026 00:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0RsWyt4N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7080A1F000DA;
	Fri, 25 Dec 2026 00:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798160368;
	bh=+fGsZaBK8Pw5pfPJ1weKK0R46gqTl2tz43kFH67tbh0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0RsWyt4N+cdU6i29l3Kmwt5YHTyebeTXnJf69DAkANHkhWI3uTSx0F4ggdk+yujJ9
	 3L9ydAw43i1MwiTUABW518LeTTm+43nzleEaw05qRNkCjrYMqhRKis1vmd1pghu3kl
	 Xh4P6s9KMdTgnO6C7AsQyG2V5VkjRQaVOSmqxRpc=
Date: Thu, 24 Dec 2026 16:59:28 -0800
To: mm-commits@vger.kernel.org,tongweilin@linux.alibaba.com,
	stefan.wiehler@nokia.com,leitao@debian.org,david@kernel.org,
	2024302183046@whu.edu.cn,catalin.marinas@arm.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261222161059.2390225-6-catalin.marinas@arm.com>
References: <20261222161059.2390225-6-catalin.marinas@arm.com>
Subject: + mm-kmemleak-track-partial-frees-until-the-scanning-has-stopped.patch added to mm-new branch
Message-Id: <20261225005928.7080A1F000DA@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: kmemleak: track partial frees until the scanning has stopped
has been added to the -mm mm-new branch.  Its filename is
     mm-kmemleak-track-partial-frees-until-the-scanning-has-stopped.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-kmemleak-track-partial-frees-until-the-scanning-has-stopped.patch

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
Subject: mm: kmemleak: track partial frees until the scanning has stopped
Date: Tue, 22 Dec 2026 16:10:56 +0000

kmemleak_free_part() does nothing once kmemleak_enabled is cleared, even
if a scan is still in progress. Similarly, delete_object_part() leaves
the original object in place if it fails to allocate the metadata for
the remaining parts, which also disables kmemleak. If this happens when
vrealloc() shrinks an allocation, the scan can access the unmapped pages
and page fault.

Use kmemleak_free_enabled for both partial-free hooks and always remove
the original object, even if split metadata allocation fails.
__delete_object() waits for any scan of the object before the tail is
unmapped.

Link: https://patch.msgid.link/20261222161059.2390225-6-catalin.marinas@arm.com
Fixes: 5ea8ec74c57c ("mm/vmalloc: free unused pages on vrealloc() shrink")
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-3b938e86-d841-4808-8931-cd320d86f1c7
Cc: Weilin Tong <tongweilin@linux.alibaba.com>
Cc: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Breno Leitao <leitao@debian.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Stefan Wiehler <stefan.wiehler@nokia.com>

 mm/kmemleak.c |   18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

--- a/mm/kmemleak.c~mm-kmemleak-track-partial-frees-until-the-scanning-has-stopped
+++ a/mm/kmemleak.c
@@ -922,13 +922,12 @@ static void delete_object_part(kmemleak_
 	kmemleak_addr_t start, end;
 	unsigned long flags;
 
+	/*
+	 * Kmemleak is disabled if these fail but the original object must still
+	 * be removed as a scan in progress may access the memory being freed.
+	 */
 	object_l = __alloc_object(GFP_KERNEL);
-	if (!object_l)
-		return;
-
 	object_r = __alloc_object(GFP_KERNEL);
-	if (!object_r)
-		goto out;
 
 	raw_spin_lock_irqsave(&kmemleak_lock, flags);
 	object = __find_and_remove_object(ptr, 1, objflags);
@@ -942,11 +941,11 @@ static void delete_object_part(kmemleak_
 	ptr = object_tree_addr(ptr, objflags);
 	start = object_tree_addr(object->pointer, objflags);
 	end = start + object->size;
-	if ((ptr > start) &&
+	if (object_l && ptr > start &&
 	    !__link_object(object_l, object->pointer, ptr - start,
 			   object->min_count, objflags))
 		object_l = NULL;
-	if ((ptr + size < end) &&
+	if (object_r && ptr + size < end &&
 	    !__link_object(object_r, ptr + size, end - ptr - size,
 			   object->min_count, objflags))
 		object_r = NULL;
@@ -962,7 +961,6 @@ unlock:
 #endif
 	}
 
-out:
 	if (object_l)
 		mem_pool_free(object_l);
 	if (object_r)
@@ -1235,7 +1233,7 @@ void __ref kmemleak_free_part(const void
 {
 	pr_debug("%s(0x%px)\n", __func__, ptr);
 
-	if (READ_ONCE(kmemleak_enabled) && ptr && !IS_ERR(ptr))
+	if (READ_ONCE(kmemleak_free_enabled) && ptr && !IS_ERR(ptr))
 		delete_object_part((unsigned long)ptr, size, 0);
 }
 EXPORT_SYMBOL_GPL(kmemleak_free_part);
@@ -1426,7 +1424,7 @@ void __ref kmemleak_free_part_phys(phys_
 {
 	pr_debug("%s(0x%px)\n", __func__, &phys);
 
-	if (READ_ONCE(kmemleak_enabled))
+	if (READ_ONCE(kmemleak_free_enabled))
 		delete_object_part(phys, size, OBJECT_PHYS);
 }
 EXPORT_SYMBOL(kmemleak_free_part_phys);
_

Patches currently in -mm which might be from catalin.marinas@arm.com are

mm-kmemleak-ignore-the-kasan-tags-when-splitting-an-object.patch
mm-kmemleak-do-not-block-the-scan-thread-on-scan_mutex.patch
mm-kmemleak-stop-the-scan-thread-with-scan_mutex-held.patch
mm-kmemleak-track-partial-frees-until-the-scanning-has-stopped.patch

