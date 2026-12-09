Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795126;
	b=cLLGLvMmRBzd0MBxFvNKSU5w6BK13lXfRdjQ+RuVOlwtZgCl3qwgGB0FXoSAMhc7sep1
	 yrb3nB+gKbDocxFGYoPGpTOwiiR7nJuHoEFCxI/53poKQILjEnzgOgc/bIsPyyO8IX/BI
	 S58dmgXesAZd/9//YTI4zdg66RI2zJ7AZPxUwhRn3IeFc/TwvcZwfJZL7003kfQH24M6a
	 PoR8v0Jk5khWkUuk8NzxnQNfyLBHf9V41Y+Jq3+OvWUoV0oNSUaxRbL7R0tDybE+Bp1kJ
	 Pysq1+7jvIdIBMALlsiPu7wjTBZya05mBWIkhYEPuUk5kRAdk1EejgIka8o+kavt8MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795126;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=DKVtvAWbaviVTLnEJYlLrxM0wTTUujVEnibrFqeZG2Q=;
	b=dkJDE2IAwaPpFoZM0GJwzoe9fncchI+Lx3qolNpV1zKn3cHse22r4L/4F5Os4xerUptr
	 k2mZTwlZzy+FI62heW3Po1Jp5doCO2ygmTaDTHsgYvHNIQEScoNFBXC9SeK9ZXoLJGIwf
	 Aq+wt2w+tqxP8YrkF2+yV2sdd10DMILzhSHPvZc32XbYacdI9PjEMaUvm04LE1jFdH+jD
	 aRuG4D4ehTrVm4OYFwXkWXrJGLJK7DvLlsCT0QC7OEfsWHijk99ZmJfx3jKtSxhd5d5w8
	 E0oendFTaEgI2Iw/4h1aA0MhS18TmZhlBhOUPymU8GHQcnGcj9C373Ipnbz7w9O5auQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=L6ZsZeZJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0F8606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=L6ZsZeZJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85BFA1F0092B;
	Wed,  9 Dec 2026 05:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795126;
	bh=DKVtvAWbaviVTLnEJYlLrxM0wTTUujVEnibrFqeZG2Q=;
	h=Date:To:From:Subject;
	b=L6ZsZeZJbXK19k4VrHDzcvDDS3rHXFr5zvF+EVqKRBYBkr56ey+cFuWw9eI8NcRAb
	 hFk0rotHCDayYn4ewuG7HXU+Lv3ljzji96wa0+86zTFzZSq6TpeH0OLX0zuL+lECP7
	 HhoWCsm8+IqZ6RTdYABUA9qqY/ZpCe4o+0zsA++A=
Date: Tue, 08 Dec 2026 21:45:26 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,tytso@mit.edu,
	lczerner@redhat.com,jack@suse.cz,hughd@google.com,dennylin0707@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] mm-skip-empty-finite-ranges-in-truncate_pagecache_range.patch removed from -mm tree
Message-Id: <20261209054526.85BFA1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: skip empty finite ranges in truncate_pagecache_range
has been removed from the -mm tree.  Its filename was
     mm-skip-empty-finite-ranges-in-truncate_pagecache_range.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hungyu Lin <dennylin0707@gmail.com>
Subject: mm: skip empty finite ranges in truncate_pagecache_range
Date: Wed,  4 Nov 2026 18:27:00 +0000

For a finite range ending before the first page boundary,
truncate_pagecache_range() calculates unmap_end as -1.  The unsigned
comparison then treats the empty full-page interval as nonempty.

For example, lstart == 0 and lend == 0 cause unmap_mapping_range() to be
called with a zero length, meaning unmap to EOF.  Punching one byte at
offset zero in a mapped FUSE file can therefore remove mappings outside
the hole, causing unnecessary page-table work and subsequent faults.

Set unmap_end to zero for these small finite ranges so that the existing
unsigned comparison skips the empty interval.  Explicitly handle lend ==
-1 and lend == LLONG_MAX with LLONG_MAX, preserving EOF handling and
avoiding wrapping in the endpoint calculation at the largest inclusive
end.

Link: https://lore.kernel.org/20261104182700.88789-1-dennylin0707@gmail.com
Link: https://lore.kernel.org/r/20261027211505.22044-1-dennylin0707@gmail.com
Fixes: 5a7203947a1d ("mm: teach truncate_inode_pages_range() to handle non page aligned ranges")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Jan Kara <jack@suse.cz>
Reviewed-by: Jan Kara <jack@suse.cz>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Lukas Czerner <lczerner@redhat.com>
Cc: Theodore Ts'o <tytso@mit.edu>
Cc: Hugh Dickins <hughd@google.com>

 mm/truncate.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

--- a/mm/truncate.c~mm-skip-empty-finite-ranges-in-truncate_pagecache_range
+++ a/mm/truncate.c
@@ -954,7 +954,15 @@ void truncate_pagecache_range(struct ino
 {
 	struct address_space *mapping = inode->i_mapping;
 	loff_t unmap_start = round_up(lstart, PAGE_SIZE);
-	loff_t unmap_end = round_down(1 + lend, PAGE_SIZE) - 1;
+	loff_t unmap_end;
+
+	if (lend == -1 || lend == LLONG_MAX)
+		unmap_end = LLONG_MAX;
+	else if (lend < PAGE_SIZE - 1)
+		unmap_end = 0;
+	else
+		unmap_end = round_down(1 + lend, PAGE_SIZE) - 1;
+
 	/*
 	 * This rounding is currently just for example: unmap_mapping_range
 	 * expands its hole outwards, whereas we want it to contract the hole
_

Patches currently in -mm which might be from dennylin0707@gmail.com are

hugetlbfs-report-inode-limits-without-a-memory-subpool.patch
delayacct-preserve-delay-extrema-when-aggregating-taskstats.patch
shmem-clamp-negative-used-block-samples-in-statfs.patch

