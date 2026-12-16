Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381433;
	b=1/GzalHFgLtE/Uu6BEul8iKl8VIwWmjCDX3KiDssmXWv+PJd9hN7KDa/GA6fC8fJm17B
	 hjNpeHn8af23Avw2N/IrHSpBWTGOnIfThV/fa3QXo6cEBl3AkB8MenaILOXgFXtTRZktg
	 Z519vSQF9TapzDzSMUA7D00tov0Gt8KHzzSDkhXFTatm3n5TAdv1CHddsgkoOhkxl7/VC
	 Co1LQeM+ZQgreqL6w2I4GzJv4ltea6vToElMgEDWz6DO811ojl9GPiLR42mSW53XlHxEJ
	 D2BVgxZrEFXeYpzGOtknEoNMJtPBf9VLdRfvQO2Oko2Xu8UdmXsfsv0nTqvktM0UxMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381433;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=gEStpDTIQFiwOHqfB01koH4RLeFajTBjx2+u7nqLVvU=;
	b=2BOtvCpptBQAnKjRqJhBo9PixDYmhtCZjbjODpoVFsrakBSGBlmcYVj7umQIfWoyxwWm
	 0pJP2laQQqLZzViJbyUe/f4gFStO6EUGtMiAe5L+CHN4RfFfwfmvV/E+RrQV5OmizZ0xZ
	 VfJR9EXx8TgBl0oRnfJFw75ZtMpjwF16Cd84y+7iDyzzLoc5/jvpYEBynwc6a10O8ecz/
	 DZ6r0AQI30yS9WCfniYe7zwX7JbhmAJGDrP5yTrPJxC8HEo6uBUQ3V8jcnoNIIU8vWJxh
	 WfQw1oyjkjSjyN4ua4draHwneY23MMZO9KPYYJuyisZ6XQ5EvIGbbkV02xvt+FRafKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="n/BfAfsX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E09606A324;
	Wed, 16 Dec 2026 00:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=n/BfAfsX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61F661F00936;
	Wed, 16 Dec 2026 00:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381433;
	bh=gEStpDTIQFiwOHqfB01koH4RLeFajTBjx2+u7nqLVvU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=n/BfAfsX8t6MxF2djKGgsuafHYDdQc+uc7OWAYd7XxsUHShvt+fouRclPIlyfL2gn
	 pVVwV4BAI46pmMQ0IUIp0x6Kf1qcDwTeBJeK45Y1lG8AFtq0wrXQJpxlpWo+xtU1oZ
	 uqEwgP29Ude0gb10SgfEI+pN68d6S+KrEXIJ/a7Y=
Date: Tue, 15 Dec 2026 16:37:12 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,rppt@kernel.org,
	leon@kernel.org,jgg@nvidia.com,james.bottomley@hansenpartnership.com,
	hagen@jauu.net,david@kernel.org,mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129-hmm_secretmem-v1-1-113c4f5e18a1@kernel.org>
References: <20261129-hmm_secretmem-v1-1-113c4f5e18a1@kernel.org>
Subject: [merged mm-stable] mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault.patch removed from -mm tree
Message-Id: <20261216003713.61F661F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hmm: refuse secretmem VMAs in hmm_range_fault()
has been removed from the -mm tree.  Its filename was
     mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/hmm: refuse secretmem VMAs in hmm_range_fault()
Date: Sun, 29 Nov 2026 09:47:02 +0100

secretmem folios are removed from the directmap.  GUP refuses secretmem
VMAs for that reason, but hmm_range_fault() hands out secretmem folios to
drivers.

Consequently, drivers that are not aware of this might access these folios
through the direct map, resulting in a kernel page fault.  For example,
the rxe ODP code accesses the folios through kmap_local_page() when
copying data or performing atomic operations on a memory region.

Let's fix it by refusing secretmem VMAs in hmm_range_fault(), just like
GUP does.

This has low urgency, as it requires registering secretmem with a driver
that uses hmm_range_fault(), such as rxe ODP.

[akpm@linux-foundation.org: s/directmap/direct map/, per Mike]
[david@kernel.org: adjust description and comment]
Link: https://patch.msgid.link/20261129-hmm_secretmem-v1-1-113c4f5e18a1@kernel.org
Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: James Bottomley <james.bottomley@hansenpartnership.com>
Cc: Hagen Paul Pfeifer <hagen@jauu.net>
Cc: <stable@vger.kernel.org>

 mm/hmm.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/mm/hmm.c~mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault
+++ a/mm/hmm.c
@@ -28,6 +28,7 @@
 #include <linux/pci-p2pdma.h>
 #include <linux/mmu_notifier.h>
 #include <linux/memory_hotplug.h>
+#include <linux/secretmem.h>
 
 #include "internal.h"
 
@@ -598,7 +599,7 @@ static int hmm_vma_walk_test(unsigned lo
 
 	if (!vma_test_any(vma, VMA_IO_BIT, VMA_PFNMAP_BIT) &&
 	    !vma_test_single_mask(vma, VMA_SHADOW_STACK) &&
-	    vma_test(vma, VMA_READ_BIT))
+	    !vma_is_secretmem(vma) && vma_test(vma, VMA_READ_BIT))
 		return 0;
 
 	/*
@@ -611,6 +612,9 @@ static int hmm_vma_walk_test(unsigned lo
 	 *
 	 * Devices must not gain ordinary write access to shadow stacks.
 	 *
+	 * secretmem folios have no direct map and drivers are not aware of
+	 * that; refuse such mappings, just like GUP does.
+	 *
 	 * If a fault is requested for an unsupported range then it is a hard
 	 * failure.
 	 */
_

Patches currently in -mm which might be from mason@kernel.org are

mm-mglru-fix-a-potential-memory-leak-in-reset_bloom_filter.patch
mm-mlock-dont-mlock-zone_device-folios.patch
mm-madvise-stop-madv_guard_install-on-a-fatal-signal.patch

