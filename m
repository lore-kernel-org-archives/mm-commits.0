Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974536;
	b=UQe1HJYT0doUp4+6IenjT1fB4Fv9rIcgZsjD8RZygl668UqwDTrIWTBlG0svBDD39Yra
	 CmDSJYCxc4/H+jPZFQX/CFKt7U4iJVlzCaAb1v32a6eZ7UmHq6DycGOE2oHY4usKeSyzY
	 E6wUuBfb65lTiU81l7uUK97BYGmA2PSxluWioNZdgV3NcpDD2IqCrbDRgCFY4nCd26+2L
	 7TRklqz/rJszcXOowKef/JvOM+pHewQxmkf0UBa4YYQ5NhnrfvfAQMnDbrSWU/9A3if6g
	 vpZwDPt3zS74VL9OoNF2eLXZR+i04TVk9ulvH7SzuSNrwB278/l1ZB8ldnKlis50XjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974536;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=Ln/A+sONBIAGeOmUxtXpBEmxZVBzMM/IHmVgzzLgxW8=;
	b=s3cyti/skco5A9AKXLZb/RnXzNuJmbK1Vp3upFWiedeyjGtY3xFdR5fJsXNzZExcfkKP
	 WX+dgOpr7PwaQhFhwpm88bwQN6c7fD9zwbFmecLEiW85oUSq/aVSKJ1q69Ctsk40XIkHu
	 KMUuG0EzjB5AbCkdiJKqJQlFERMJJSV9lxxNH59cQxtzbZxG1zP5SD1WGHuqeJr3YviUF
	 qFKitKcwz9vflK5R6TFa2YNf2zhLe0bSxDNzvYappFRKh+2GNRNrdYWa/qpK2ncu7xmbO
	 TsNgBa0m1ihu1VxdyeXEuceNSo6B9xofGar3RxD2AOSvhI+QLIiaPTNQlhgAuthZeZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1H06JEZM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C355606A325
	for <mm-commits@vger.kernel.org>; Fri, 11 Dec 2026 07:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1H06JEZM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D38F1F0093B;
	Fri, 11 Dec 2026 07:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796974535;
	bh=Ln/A+sONBIAGeOmUxtXpBEmxZVBzMM/IHmVgzzLgxW8=;
	h=Date:To:From:Subject;
	b=1H06JEZMgszyM8Fx2RHSHvB/J71o9DfxLJLpegFTjoh3/Zh+jCnds8zYlDk1ftVuS
	 naTeVM30C9JbnwYUuMLBqrf9QxGMJeWIr02rmmCjT2bGVHKlaxzid4o9ACu/xIFq1L
	 XWQuijvVfJWviwQZDFXVTxKE8b+FE70/KMJwcrpo=
Date: Thu, 10 Dec 2026 23:35:35 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,mason@kernel.org,
	leon@kernel.org,jgg@ziepe.ca,james.bottomley@hansenpartnership.com,
	hagen@jauu.net,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch removed from -mm tree
Message-Id: <20261211073535.6D38F1F0093B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix
has been removed from the -mm tree.  Its filename was
     mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch

This patch was dropped because it was folded into mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix
Date: Sun Nov 29 01:16:10 PM PST 2026

s/directmap/direct map/, per Mike

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Chris Mason <mason@kernel.org>
Cc: David Hildenbrand (Arm) <david@kernel.org>
Cc: Hagen Paul Pfeifer <hagen@jauu.net>
Cc: James Bottomley <james.bottomley@hansenpartnership.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: Mike Rapoport (Microsoft) <rppt@kernel.org>

 mm/hmm.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/hmm.c~mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix
+++ a/mm/hmm.c
@@ -612,7 +612,7 @@ static int hmm_vma_walk_test(unsigned lo
 	 *
 	 * Devices must not gain ordinary write access to shadow stacks.
 	 *
-	 * secretmem folios have no directmap and drivers are not aware of
+	 * secretmem folios have no direct map and drivers are not aware of
 	 * that; refuse such mappings, just like GUP does.
 	 *
 	 * If a fault is requested for an unsupported range then it is a hard
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch
lib-test_hmm-serialize-chunk-removal-with-migration.patch
mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

