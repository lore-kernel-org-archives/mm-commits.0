Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381608;
	b=yDRBxqKHDRg8wV81pRy1Txy204PIAK3b8eDeZsr51FjN7mO76fKJdP/OiUuS7eA3O+Fa
	 b2xgYYB1NZijKT04/2h5oB884H+HkmavhAMxHiB8lCJ2OdsDbcp6FDGLKRp1xWwgotEMe
	 uCjQhQKMEtjDqcS/Hp1MlvgfBhO6UFlO7HBQyKj+maUaSg5A+221gcopvBPooF30whPD/
	 pozEg2vRNPM8QSPsm+QI+DBG2fvgP4Kd+m6hTzoDbaKZ+P74xM5b2JeAHi+QUiDBhyHw6
	 uas/HKyJrvQIn5XPMItCbI5qGFrY0buMy90BWn3625CUqLO73fTnF3bIzjdqz//WDjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381608;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=wKDmxgVoV5GD0uQ7z2u7lNBCXpAG7tlxdQTmaUtUPSQ=;
	b=Nm9iuIEnb2etLRD0UZDNd3AWfGpVar4Q4Ag7MLa89JaFm9CaTLuX+2iyazIvUUTtRlHv
	 HR9dsVpQQCQUkGBSt7pWX4c3kSnjotVdKGYuHLDwHZO9Xyc1sqsOq+4afMTjnXRQW08dP
	 byYFdLdG4nqNBM5VNgPj156yUHmZ0Yyb0lPhK/znwYcvFPFYJB00gxm+Nra2FP51oaOPK
	 XRQIJAtAiXT5hSqlj7msGxMStKrWuSbiZ/BuBB85d/X+4tNDmzN9+oyC9gSdiry4MithZ
	 NdMRgjyOqD5i+022pUz6UgJq6C3+QCTsFpqmkK9XOagPMu5BKLA06KA9O0J72veUokQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1FWbi8GS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DBD1606A321
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=1FWbi8GS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBE9B1F00936;
	Wed, 16 Dec 2026 00:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381607;
	bh=wKDmxgVoV5GD0uQ7z2u7lNBCXpAG7tlxdQTmaUtUPSQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=1FWbi8GS7S+BmZ4spYLgb/ApvO+0HqdDuj3a9GW1X6UlBWH3VvhLZHY0Dge2mWobg
	 7531MKEAmn2vKxMsYWlb/XqGLW3e+WVvPuWFUIJZD27zZ8JRUNfA7oZahZ8B0ttS1p
	 r8nh3dmTTarXZuWh+ba3Xsw3kuVaswTXipyzy12Y=
Date: Tue, 15 Dec 2026 16:40:07 -0800
To: mm-commits@vger.kernel.org,hao.ge@linux.dev,david@kernel.org,
	baoquan.he@linux.dev,urezki@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261213181635.2596444-1-urezki@gmail.com>
References: <20261213181635.2596444-1-urezki@gmail.com>
Subject: [merged mm-stable] mm-vmalloc-fix-__gfp_nofail-retry-after-mapping-failure.patch removed from -mm tree
Message-Id: <20261216004007.CBE9B1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vmalloc: fix __GFP_NOFAIL retry after mapping failure
has been removed from the -mm tree.  Its filename was
     mm-vmalloc-fix-__gfp_nofail-retry-after-mapping-failure.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Uladzislau Rezki (Sony)" <urezki@gmail.com>
Subject: mm/vmalloc: fix __GFP_NOFAIL retry after mapping failure
Date: Sun, 13 Dec 2026 19:16:35 +0100

__vmap_pages_range() may fail during installing PTEs.  When __GFP_NOFAIL
is specified, the attempt is retried without clearing the PTEs left in the
previous attempt.

The problem is that the next attempt will trigger a kernel splat if PTEs
have been partially installed within the mapping range, the
__vmap_pages_range() fails and the retry loop never makes progress.

This can be reproduced with a map fault injection:

<snip>
...
WARNING: mm/vmalloc.c:586 at vmap_pages_range_noflush_walk
CPU: 33 PID: 2091 Comm: vmalloc_test/36
...
<snip>

Fix this by calling vunmap_range() to clear the mapping, flush the caches
and TLB before retrying.

Link: https://patch.msgid.link/20261213181635.2596444-1-urezki@gmail.com
Fixes: 9376130c390a ("mm/vmalloc: add support for __GFP_NOFAIL")
Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://sashiko.dev/#/bug/linux-a99dfd25-ba6c-40a4-94db-2046a2d97d70
Reviewed-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Hao Ge <hao.ge@linux.dev>
Cc: David Hildenbrand <david@kernel.org>

 mm/vmalloc.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/mm/vmalloc.c~mm-vmalloc-fix-__gfp_nofail-retry-after-mapping-failure
+++ a/mm/vmalloc.c
@@ -4148,8 +4148,11 @@ static void *__vmalloc_area_node(struct
 	do {
 		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
 				page_shift, nested_gfp);
-		if (nofail && (ret < 0))
+		if (nofail && (ret < 0)) {
+			/* Remove PTEs before next repeat. */
+			vunmap_range(addr, addr + size);
 			schedule_timeout_uninterruptible(1);
+		}
 	} while (nofail && (ret < 0));
 	memalloc_restore_scope(flags);
 
_

Patches currently in -mm which might be from urezki@gmail.com are


