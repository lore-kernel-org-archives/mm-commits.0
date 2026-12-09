Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795032;
	b=p2PwogBRvLFuh6AuB/b4U+a9wlFEabIAaGKMyXhafOCzO24iNLluk2ILbDJqkAXGaWpE
	 IFRv7iVQTOZQWLu9LOWj85kevLRYLwaUqgkHbZlYIJ3NFkNaz3yn3dAPSNNqoH8a9iIEo
	 h1RwkbB+xqMXWSu9oR15QelNv96JPlTCRnLst+KyrNlsSsS2jXK5D4gQrTPQAjn5RaBco
	 B9eCXIz00oxWU4GCu3JvOP/7pbWb0l2Kxs1gGwNCVHa43bnlzyl+ljasQcERO0QJBbK0C
	 LQbQ0nklckfS9Y22Sb/uF7CEopSfYf+g5p6AejFBU3O9mbJxsbJeQqq8G/ehx3pP6yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795032;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=nd6Xii9U2cjE3C8MC/Dreu/y8JqzIkxBnokwx9MXegY=;
	b=BdDJNl0aloiVMSnly7StQ+hJBJqOef5qSWx1viloTFveqlvkKGz7I61ai9jN4S2zfAJi
	 AimIsOBR83yBW6bR64bG4l+6ESHBd9BLhIMknNG99y0ENmuVP7pPko600P4BuuEM40Jwt
	 awQkic8eHWAOuFP5w1AhkHDOeJ4gDsyh19wERFeeKdE4Qy1dhnziEiyFtT1pvTALs0WaU
	 Eo8YolnJ+oJTtaBS0kPF3+OYaLgLiLmRbxMStJSYS0kjDM7dim+T6DMBaxLUoEiF2ov2b
	 gogFAK7GhWFRMy9nBFHO+KDsi2QyLGyEyM+dzeiH+POtY7wbHYkSLAjY/A0p2B2JB/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=c07Hi54H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E30606A31D;
	Wed,  9 Dec 2026 05:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=c07Hi54H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E21601F0092B;
	Wed,  9 Dec 2026 05:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795032;
	bh=nd6Xii9U2cjE3C8MC/Dreu/y8JqzIkxBnokwx9MXegY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=c07Hi54Hh5yuBWkeziouFDepQIaMhUU+cxAnBXMsN5SNipuYUBSCCICgiS7EWw7pp
	 emhePkOSlGs9OkVCc9w4DQdEeWLvGDaiLGZeeysiC3Gf6TRa3liUHbCEOXyI655k80
	 7Bv6obHIdlQMxcEIAdjrC4tHH/7c8GFNIgyFSttY=
Date: Tue, 08 Dec 2026 21:43:51 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,stable@vger.kernel.org,
	shr@devkernel.io,jack@suse.cz,akpm@linux-foundation.org,
	dennylin0707@gmail.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103193627.71959-1-dennylin0707@gmail.com>
References: <20261103193627.71959-1-dennylin0707@gmail.com>
Subject: [merged mm-stable] mm-page-writeback-avoid-overflow-when-reporting-bdi-byte-limits.patch removed from -mm tree
Message-Id: <20261209054351.E21601F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/page-writeback: avoid overflow when reporting BDI byte limits
has been removed from the -mm tree.  Its filename was
     mm-page-writeback-avoid-overflow-when-reporting-bdi-byte-limits.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hungyu Lin <dennylin0707@gmail.com>
Subject: mm/page-writeback: avoid overflow when reporting BDI byte limits
Date: Tue,  3 Nov 2026 19:36:26 +0000

bdi_get_bytes() multiplies unsigned long operands before assigning the
result to u64.  On 32-bit kernels, the intermediate product wraps and
min_bytes and max_bytes report incorrect limits.  For example, with
vm.dirty_bytes set to 104857600 and max_ratio set to 100, max_bytes
reports 268 instead of 104857600.

Convert the page count to bytes in u64 and use mul_u64_u32_div() to avoid
overflow in the subsequent multiplication.  This also handles large dirty
limits on systems with larger pages.  Combining the two divisions keeps
the existing rounding behavior.

Link: https://patch.msgid.link/20261103193627.71959-1-dennylin0707@gmail.com
Fixes: 00df7d51263b ("mm: add bdi_get_max_bytes() function")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Stefan Roesch <shr@devkernel.io>
Cc: <stable@vger.kernel.org>

 mm/page-writeback.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/page-writeback.c~mm-page-writeback-avoid-overflow-when-reporting-bdi-byte-limits
+++ a/mm/page-writeback.c
@@ -665,7 +665,8 @@ static u64 bdi_get_bytes(unsigned int ra
 	u64 bytes;
 
 	global_dirty_limits(&background_thresh, &dirty_thresh);
-	bytes = (dirty_thresh * PAGE_SIZE * ratio) / BDI_RATIO_SCALE / 100;
+	bytes = mul_u64_u32_div((u64)dirty_thresh << PAGE_SHIFT, ratio,
+				100 * BDI_RATIO_SCALE);
 
 	return bytes;
 }
_

Patches currently in -mm which might be from dennylin0707@gmail.com are

hugetlbfs-report-inode-limits-without-a-memory-subpool.patch
delayacct-preserve-delay-extrema-when-aggregating-taskstats.patch
shmem-clamp-negative-used-block-samples-in-statfs.patch

