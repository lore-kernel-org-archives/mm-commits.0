Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381574;
	b=N0thRABS93yxk3V+VgGr1sOvGiX1hiiuQbBaVtt/tsz8FV5oIHr3wkiGnnByW6i8eFnX
	 Fpyjqea8UNfyhXuUtIzv8YVkS8SsS1l7LEe8lxZknoPCvf+FLS+oeHhF4UwOH4FPYvWFP
	 nNTbSgD2HPI39Nj7wNVvw5p05wzRmhZ+iuM6/yHukY++sIRz45+tyrpR65YuSYEW92R1l
	 MeJ+11VpY/0NzQ9KrkFCMidL2jbSJJgTIu0x8hCH6pc/U+43pHAvFCYfMgwDPbWNa76mj
	 VQLDzqpNVPf5UxZ5cPqq2iURCEXL5jJF+HQE2rEmB1iM1uNS3P3eawtvYd3+GhaWUAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381574;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=HT/NbI5tiCHfE5WH9q90DGUuD5VQWHDeuSRJLBZRcQ4=;
	b=FMf+8GVep+HPqAp6zR8L38X0tA0T/60tGQZV6yYagA7wgFbwGPKat6a3CpxYKNo1o3B7
	 5Y3x+f05etQCdktRVLXLO9bjfYSQAucjxQxnt6rhp3QhdtuG3nDPjo1q2jJ6AO7eNWqfM
	 ehzz7Hrvo8HENEUp3aQ7nUkJibcK6hU7bBB4GWaq5xK+3phE57ygngingUqrh5jC8C05r
	 qffwKI/QYttYLKz4VtqcOafzpYVR4IwS0YsNQ/XmGSP1R5JBtNHDopnIDIEFcUi0FL5Ri
	 NzpDqurFr8lx/kk9PYdNkgmjsARCNnIq/FCQNDWP3ZelGGc57RqTy6sRC06ZWnQtHOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=krbKXzkt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE4E606A31F
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=krbKXzkt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 787781F01565;
	Wed, 16 Dec 2026 00:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381574;
	bh=HT/NbI5tiCHfE5WH9q90DGUuD5VQWHDeuSRJLBZRcQ4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=krbKXzktI8syxQQWHz8yrNO7oW0KiBU06+M19UWnHdV/yGYN8HrH8zwWirDAw42Ts
	 PNBezZrO1yAa6I7mVtf1G7s9cUXma1Zwx3fZLO5XZMxIBW7qFlum1YHRYLNgCMdFnx
	 j9DDC0S+1SX9MSJVw4cGZAxWgesUJ1qb8yKgBdkk=
Date: Tue, 15 Dec 2026 16:39:34 -0800
To: mm-commits@vger.kernel.org,rppt@kernel.org,david@kernel.org,
	mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129-fixes-execmem-cache-free-v1-1-66a4c9c99272@kernel.org>
References: <20261129-fixes-execmem-cache-free-v1-1-66a4c9c99272@kernel.org>
Subject: [merged mm-stable] mm-execmem-make-sure-freed-memory-is-removed-from-busy_areas.patch removed from -mm tree
Message-Id: <20261216003934.787781F01565@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/execmem: make sure freed memory is removed from busy_areas
has been removed from the -mm tree.  Its filename was
     mm-execmem-make-sure-freed-memory-is-removed-from-busy_areas.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/execmem: make sure freed memory is removed from busy_areas
Date: Sun, 29 Nov 2026 17:16:40 +0200

When memory is freed to the ROX cache, __execmem_cache_free() adds it to
free_areas and then removes it from busy_areas by storing NULL over its
entry.

Even though this replaces a single existing entry, the maple tree may need
to allocate new nodes, e.g.  when the entry is the last one in its leaf. 
If that allocation fails, the error is ignored and the memory ends up in
both trees.

When the entire chunk is free, execmem_cache_clean() vfree()s it, but the
stale entry remains in busy_areas.  If an allocation outside the cache
later gets an address in that range, execmem_free() mistakes it for cache
memory.  Usually this leaks the allocation and causes endless CPA warnings
because the delayed work keeps trying to free it.

It is worse if new text was allocated at the start of the stale range. 
What is left of the stale entry still points there, so the new text
becomes non-executable.

For example:

	p0 = execmem_alloc(EXECMEM_BPF, SZ_4M);

	/*
	 * p0 is in both free_areas and busy_areas,
	 * execmem_cache_clean() frees the chunk
	 */
	execmem_free(p0);

	/* new 2M chunk at the same address, p1 == p0 */
	p1 = execmem_alloc(EXECMEM_MODULE_TEXT, SZ_64K);

	/* plain vmalloc() between p0 + 2M and p0 + 4M */
	p2 = execmem_alloc(EXECMEM_MODULE_DATA, SZ_64K);

	/*
	 * finds the stale entry at [p0 + 64K, p0 + 4M) that still points
	 * to p0, makes p1 non-executable and leaks p2
	 */
	execmem_free(p2);

The allocation can only fail when the system is nearly out of memory, so
this is unlikely to happen in practice.

Preallocate the maple tree nodes before adding the memory to free_areas. 
If this fails, let the delayed work free the memory later, just like for
any other error.

[rppt@kernel.org: rewrote the changelog and the comment, used goto for error handling]
Link: https://patch.msgid.link/20261129-fixes-execmem-cache-free-v1-1-66a4c9c99272@kernel.org
Fixes: 2e45474ab14f ("execmem: add support for cache of large ROX pages")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 mm/execmem.c |   18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

--- a/mm/execmem.c~mm-execmem-make-sure-freed-memory-is-removed-from-busy_areas
+++ a/mm/execmem.c
@@ -343,6 +343,11 @@ static inline void *pending_free_clear(v
 
 static int __execmem_cache_free(struct ma_state *mas, void *ptr, gfp_t gfp_mask)
 {
+	/*
+	 * Use a separate maple state because mas_preallocate() may modify it
+	 * and the callers need mas intact if freeing fails.
+	 */
+	MA_STATE(mas_busy, mas->tree, mas->index, mas->last);
 	size_t size = mas_range_len(mas);
 	int err;
 
@@ -353,12 +358,21 @@ static int __execmem_cache_free(struct m
 	execmem_fill_trapping_insns(ptr, size);
 	execmem_restore_rox(ptr, size);
 
-	err = execmem_cache_add_locked(ptr, size, gfp_mask);
+	err = mas_preallocate(&mas_busy, NULL, gfp_mask);
 	if (err)
 		return err;
 
-	mas_store_gfp(mas, NULL, gfp_mask);
+	err = execmem_cache_add_locked(ptr, size, gfp_mask);
+	if (err)
+		goto err_destroy_mas_busy;
+
+	mas_store_prealloc(&mas_busy, NULL);
+	mas_pause(mas);
 	return 0;
+
+err_destroy_mas_busy:
+	mas_destroy(&mas_busy);
+	return err;
 }
 
 static void execmem_cache_free_slow(struct work_struct *work);
_

Patches currently in -mm which might be from mason@kernel.org are

mm-mglru-fix-a-potential-memory-leak-in-reset_bloom_filter.patch
mm-mlock-dont-mlock-zone_device-folios.patch
mm-madvise-stop-madv_guard_install-on-a-fatal-signal.patch

