Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359295;
	b=17OlbdWxdQF05azfuljYanefuvON18W/P+2AA7UYoFSBfo6NeSBqC/VaQ6d+fFjE0OpC
	 O1tyNPJVNuPPXDVB5AgM/8y7p4Q1oOczmlVF1M3YGEoo9L+zUsgKuwLTve39z2uksHDYK
	 +ShONDsjByHuPvbX1AGns+L3Spk7Yr2x4+EuqssOQd9BXgnnJJ+IVk5JN6U0hqtwGFgTS
	 IDjgOPcJHGq40aZsyaKZ76qgpUq765lVtmvYxHXRw5YiYBXOnC4r84EHm6/DKdZ1WNHCP
	 sTB6LiEh0JwO3+tBo9v1+5YpSyNbwrPf4rY3FJR2qvCMJB7bf7pRgb96VD2pZlw16yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359295;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=aHmWXnwuckGqEZK9EEUbGxCdGMX2KYZJS8rlZ2FycyI=;
	b=AO1Id+OyzmmqyMTdCwy5PdgbfBLOgw1IKRTYYtYeZlT5Bw8o2i47j7qoec8QBsMcQGw9
	 70Ta13jad3N6ciRMnwxZ0mnTArBPcJlsag5f307dSptOswUtlx5kYaFeq7XW7H34eylI1
	 7pzT2ByxZH17hvweJ0OS/qmvhrKAHKcZQDHmloF9SGxv1oSnSEVmopdF7LYtgUUMMwKrh
	 ukeVLSYt82EHYXxTZ/AMnjdYV5UpG6gTpqlhejH07k4u/wHtqvv9hG/wZRZ1CC5h9RdgJ
	 cM1CgL42cU1BQgB05zG9CdTfR9SxeH+pCP0Jv6pEq3cRy/2X4pE39vxb+DtII1rzXHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jLKIzlKd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678AD606A31D;
	Tue, 15 Dec 2026 18:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jLKIzlKd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D82E31F00936;
	Tue, 15 Dec 2026 18:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797359295;
	bh=aHmWXnwuckGqEZK9EEUbGxCdGMX2KYZJS8rlZ2FycyI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=jLKIzlKdQe9+cfdf8j5Uwmt67oTFLtHrbvPre9mi7zAYbUOlNHvmbnxmrsE35n6xm
	 +PnCzNyIQLSFThKN4Cust0TacTKYQ0oc54CubrX94RHkvGh/XEPK9I2+vTnzLuwzpj
	 D+uIu6nobnLHGOvYqY/s7Qshybyx9m+UnPwhJ29Q=
Date: Tue, 15 Dec 2026 10:28:14 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	stable@vger.kernel.org,shakeel.butt@linux.dev,riel@surriel.com,
	pfalcato@suse.de,liam@infradead.org,jannh@google.com,hughd@google.com,
	hang.zhengyang1010@gmail.com,david@kernel.org,baolin.wang@linux.alibaba.com,
	ljs@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
References: <20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org>
Subject: + mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch added to mm-new branch
Message-Id: <20261215182814.D82E31F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/mincore: use correct swap entry for large swapped out shmem folios
has been added to the -mm mm-new branch.  Its filename is
     mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch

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
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: mm/mincore: use correct swap entry for large swapped out shmem folios
Date: Tue, 15 Dec 2026 16:46:04 +0000

A swapped out large shmem folio is stored in the page cache as a single
multi-index entry, which however contains the swap entry of its first page
only.

mincore_page() as a result incorrectly looks up this entry for every page
in the folio's range and checks the swap cache for the first entry only,
thus misreporting residency.

This is an issue as the swap cache may contain only some of the folio's
pages if it is partially swapped in.

For instance, madvise(..., MADV_WILLNEED) could read in only the first page
of a folio, after which mincore() reports the entire range as resident.

Fix this by introducing shmem_swap_entry() and using it in mincore_page().

This function looks up the entry and its order under the i_pages lock and
offsets the swap entry to that of the page at the specified index.

While here, de-duplicate shmem swap sub-entry lookup with
shmem_swapin_folio() in shmem_swap_sub_entry().

Link: https://patch.msgid.link/20261215-fix-mincore-large-shmem-swap-v2-1-c962f32550d3@kernel.org
Fixes: 809bc86517cc ("mm: shmem: support large folio swap out")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Closes: https://lore.kernel.org/all/20261206042154.2023282-1-hang.zhengyang1010@gmail.com/
Reviewed-by: Rik van Riel <riel@surriel.com>
Cc: Hugh Dickins <hughd@google.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Jann Horn <jannh@google.com>
Cc: <stable@vger.kernel.org>

 include/linux/shmem_fs.h |    1 
 mm/mincore.c             |    5 ++
 mm/shmem.c               |   66 ++++++++++++++++++++++++++++++++++---
 3 files changed, 66 insertions(+), 6 deletions(-)

--- a/include/linux/shmem_fs.h~mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios
+++ a/include/linux/shmem_fs.h
@@ -171,6 +171,7 @@ static inline void shmem_uncharge(struct
 #endif
 extern unsigned long shmem_partial_swap_usage(struct address_space *mapping,
 						pgoff_t start, pgoff_t end);
+softleaf_t shmem_swap_entry(struct address_space *mapping, pgoff_t index);
 
 /* Flag allocation requirements to shmem_get_folio */
 enum sgp_type {
--- a/mm/mincore.c~mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios
+++ a/mm/mincore.c
@@ -107,9 +107,12 @@ static unsigned char mincore_page(struct
 		return 0;
 
 	if (xa_is_value(folio)) {
+		softleaf_t entry;
+
 		if (!shmem_mapping(mapping))
 			return 0;
-		return mincore_swap(radix_to_swp_entry(folio), true);
+		entry = shmem_swap_entry(mapping, index);
+		return mincore_swap(entry, true);
 	}
 	present = folio_test_uptodate(folio);
 	folio_put(folio);
--- a/mm/shmem.c~mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios
+++ a/mm/shmem.c
@@ -1239,6 +1239,66 @@ static bool shmem_free_swap(struct addre
 }
 
 /*
+ * A large swap entry is that of the first page in its range, so if index points
+ * to the middle of it, offset it to get the sub entry.
+ */
+static softleaf_t shmem_swap_sub_entry(softleaf_t swap, pgoff_t index,
+		int order)
+{
+	pgoff_t offset;
+
+	if (!order)
+		return swap;
+
+	offset = index - round_down(index, 1 << order);
+	return swp_entry(swp_type(swap), swp_offset(swap) + offset);
+}
+
+/* Get raw softleaf entry at specified index, and the order of the entry. */
+static softleaf_t __shmem_softleaf_entry(struct address_space *mapping,
+		pgoff_t index, int *order)
+{
+	softleaf_t softleaf = softleaf_mk_none();
+	XA_STATE(xas, &mapping->i_pages, index);
+	void *entry;
+
+	*order = 0;
+
+	xas_lock_irq(&xas);
+	entry = xas_load(&xas);
+	if (xa_is_value(entry)) {
+		softleaf = radix_to_swp_entry(entry);
+		*order = xas_get_order(&xas);
+	}
+	xas_unlock_irq(&xas);
+
+	return softleaf;
+}
+
+/**
+ * shmem_swap_entry() - Look up the softleaf entry backing a page of a
+ * swapped out shmem mapping.
+ * @mapping: The shmem mapping.
+ * @index: The page offset within @mapping.
+ *
+ * Large swapped-out folios comprise single entries in the mapping spanning the
+ * folio's range, so account for this by offsetting into the entry as necessary.
+ *
+ * Return: The swap entry of the page at @index, a swapin-error marker if one is
+ * present there, or an empty entry if it is not swapped out.
+ */
+softleaf_t shmem_swap_entry(struct address_space *mapping, pgoff_t index)
+{
+	int order;
+	const softleaf_t entry = __shmem_softleaf_entry(mapping, index, &order);
+
+	if (!softleaf_is_swap(entry))
+		return entry;
+
+	return shmem_swap_sub_entry(entry, index, order);
+}
+
+/*
  * Determine (in bytes) how many of the shmem object's pages mapped by the
  * given offsets are swapped out.
  *
@@ -2538,7 +2598,6 @@ static int shmem_swapin_folio(struct ino
 	struct swap_info_struct *si;
 	struct folio *folio = NULL;
 	int error, nr_pages, order;
-	pgoff_t offset;
 
 	VM_BUG_ON(!*foliop || !xa_is_value(*foliop));
 	index_entry = radix_to_swp_entry(*foliop);
@@ -2562,10 +2621,7 @@ static int shmem_swapin_folio(struct ino
 	}
 
 	/* index may point to the middle of a large entry, get the sub entry */
-	if (order) {
-		offset = index - round_down(index, 1 << order);
-		swap = swp_entry(swp_type(swap), swp_offset(swap) + offset);
-	}
+	swap = shmem_swap_sub_entry(swap, index, order);
 
 	/* Look it up and read it in.. */
 	folio = swap_cache_get_folio(swap);
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-vma-fix-mk_vma_flags-failing-to-constant-fold.patch
mm-vma-ensure-constant-folding-of-vma-flag-operations.patch
mm-mmap-free-gathered-pages-before-mmf_oom_skip.patch
percpu-fix-contig-hints-that-are-too-low.patch
percpu-search-the-whole-reserved-chunk.patch
mm-filemap-convert-fault-and-readahead-logic-to-use-vma_flags_t.patch
mm-madvise-convert-madvise_vma_behavior-to-use-vma_flags_t.patch
mm-convert-miscellaneous-vma-flag-tests-to-use-vma_flags_t.patch
fs-proc-task_mmu-convert-vma-flag-tests-to-use-vma_flags_t.patch
fs-coredump-convert-vma_dump_size-to-use-vma_flags_t.patch
uprobes-convert-vma-flag-tests-to-use-vma_flags_t.patch
perf-convert-vma-flag-tests-to-use-vma_flags_t.patch
apparmor-convert-vma-flag-tests-to-use-vma_flags_t.patch
ima-convert-vma-flag-tests-to-use-vma_flags_t.patch
ipe-convert-vma-flag-tests-to-use-vma_flags_t.patch
maintainers-remove-inactive-per-cpu-maintainers.patch
maintainers-remove-inactive-memory-failure-reviewer.patch
maintainers-remove-inactive-gup-reviewers.patch
maintainers-remove-inactive-migration-reviewers.patch
maintainers-remove-inactive-mglru-reviewers.patch
maintainers-remove-inactive-swap-reviewer.patch
maintainers-remove-inactive-ksm-reviewer.patch
maintainers-remove-inactive-slab-reviewers.patch
maintainers-remove-inactive-zswap-reviewer.patch
maintainers-remove-inactive-kho-reviewer.patch
maintainers-remove-inactive-thp-reviewers.patch
maintainers-remove-inactive-vma-reviewers.patch
maintainers-remove-inactive-rmap-reviewer.patch
mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch

