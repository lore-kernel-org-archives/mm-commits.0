Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795919170;
	b=P2HIh+nF9aqhMGbwHlunuP7VsnwwFJGVy/YW8yiPidqub89zaHSul5znRpfDAGumfi90
	 /qBvEsapi3iK+Fgx4BegU3zSdJh9bMcwdC6AXUxoMUowsP64Y5kZNSFler5Q1RliDfqs3
	 ysmi5pgbqjs8x0o2Z40Iht3B5DUFRvPizc8Whj4bLoqIn//Xatcs/d7AmaZfW2s92RyOL
	 7EsLEhFzWYLxLm5ckWDzFUoNU4BJS3h3tp73Agl88PgsPNgisuHnNtGIQ24AvFzlcBT2y
	 NF4mXewv7UaTRmLHXDePXi53A3vBpXF7AqF0iM5Rw88Rgj0sZhMvy0C56DgOUxVUO2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795919170;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=boyqzV4j3QvoyzCeQgAiO/IPyU3e8LvBy8SxAIxpwB0=;
	b=lXC+Fgc44HgsINECOYY+VOXJwmNLXB3eTmpvHGJbX5IVAgxBQzwZfRY5fb4OzshHlpLe
	 zrmcUEZi23pwwDvf2qQzhsluEPD0SZoEz/vBiCBfel+QKS2yadK5hmDNSDSiUrbZq3GUS
	 9AyXwT6hIlX7mlEE+uALfzCZLgzWvy8EpvIMpo48Kws7aBTvpz7gnqnvvMJKBhQkwOyNy
	 shlV+ttlzmLZLuj1uUhd9uLmfltarzmdP8c8w+8P4i5+9tVwH9FZEc9y1BLkUxKLTdcfY
	 3oe57fLa/7GTVamJpJkm5B9r9Q0gdouVL4RCboAp65wY+DCyGUtzUhDVTJSN6wLdiUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=M4ANsX0k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D378C606A31C
	for <mm-commits@vger.kernel.org>; Sun, 29 Nov 2026 02:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=M4ANsX0k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C53C1F00898;
	Sun, 29 Nov 2026 02:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795919170;
	bh=boyqzV4j3QvoyzCeQgAiO/IPyU3e8LvBy8SxAIxpwB0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=M4ANsX0kUZlUMECjYdAjCWLILw4gbyzguxaZUqq2sR5i216bQzv8hK5u/SxGpMluo
	 iRCzqAsWEklDSbMvhR9xnJJ+pWN0BUckbNEiEMQvpZjLk0PaVLHfOduOgSmXdIyWtZ
	 t03BgTGQy5gtmARzDJmme7XkLad+2prm/vsHdFUs=
Date: Sat, 28 Nov 2026 18:26:09 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	stephen.smalley.work@gmail.com,shakeel.butt@linux.dev,rppt@kernel.org,
	pfalcato@suse.de,peterz@infradead.org,paul@paul-moore.com,oleg@redhat.com,
	nico@fluxnic.net,namhyung@kernel.org,mingo@redhat.com,mhocko@suse.com,
	mhiramat@kernel.org,mason@kernel.org,mark.rutland@arm.com,ljs@kernel.org,
	liam@infradead.org,jolsa@kernel.org,jannh@google.com,james.clark@linaro.org,
	jack@suse.cz,irogers@google.com,andrii@kernel.org,
	alexander.shishkin@linux.intel.com,adrian.hunter@intel.com,acme@kernel.org,
	david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261128-cow_pfnmap_pgoff-v1-2-ad3733299f24@kernel.org>
References: <20261128-cow_pfnmap_pgoff-v1-2-ad3733299f24@kernel.org>
Subject: + mm-memory-store-the-pfn-of-cow-pfnmap-mappings-in-the-anon-page-offset.patch added to mm-new branch
Message-Id: <20261129022610.4C53C1F00898@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/memory: store the PFN of CoW PFNMAP mappings in the anon page offset
has been added to the -mm mm-new branch.  Its filename is
     mm-memory-store-the-pfn-of-cow-pfnmap-mappings-in-the-anon-page-offset.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-memory-store-the-pfn-of-cow-pfnmap-mappings-in-the-anon-page-offset.patch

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
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/memory: store the PFN of CoW PFNMAP mappings in the anon page offset
Date: Sat, 28 Nov 2026 23:15:11 +0100

remap_pfn_range() and its mmap_prepare variant overwrite vm_pgoff with the
first PFN of the range in CoW mappings, such that __vm_normal_page() can
reliably identify CoW'ed anon folios without arch support for pte_special.

However, vm_pgoff is also exposed to user space as the file offset,
through /proc/pid/maps, /proc/pid/smaps, PROCMAP_QUERY, PERF_RECORD_MMAP
and the NT_FILE note of core dumps, whereas /proc/pid/pagemap only
reports PFNs to CAP_SYS_ADMIN.

Consequently, such mappings can leak physical addresses to user space. In
particular, since commit 8be71e1ba093 ("selinux: mark status and policy
inodes as immutable, drop status mmap write checks"), a MAP_PRIVATE
mapping of /sys/fs/selinux/status can leak PFNs that way.

We don't want to expose the PFNs of mapped pages to user space.

Now that we have the anon page offset per VMA, let's fix it by storing
the PFN in there instead. That value is never exported to user space.

We already handle the anon page offset properly during VMA splits etc.
Only copy_vma() must be taught to not reset it for unmergeable VMAs,
which includes any PFNMAP mappings.

This has medium urgency. Do not CC stable, as backports would be tricky
either way and not worth it.

Link: https://patch.msgid.link/20261128-cow_pfnmap_pgoff-v1-2-ad3733299f24@kernel.org
Fixes: 8be71e1ba093 ("selinux: mark status and policy inodes as immutable, drop status mmap write checks")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Jiri Olsa <jolsa@kernel.org>
Cc: Ian Rogers <irogers@google.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>
Cc: James Clark <james.clark@linaro.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>
Cc: Andrii Nakryiko <andrii@kernel.org>
Cc: Nicolas Pitre <nico@fluxnic.net>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Jann Horn <jannh@google.com>
Cc: Jan Kara <jack@suse.cz>
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: Paul Moore <paul@paul-moore.com>

 fs/cramfs/inode.c               |    7 ---
 include/linux/mm.h              |   10 +++--
 mm/memory.c                     |   55 ++++++++++++++----------------
 mm/vma.c                        |    6 +--
 mm/vma.h                        |    3 -
 tools/testing/vma/include/dup.h |    3 +
 6 files changed, 41 insertions(+), 43 deletions(-)

--- a/fs/cramfs/inode.c~mm-memory-store-the-pfn-of-cow-pfnmap-mappings-in-the-anon-page-offset
+++ a/fs/cramfs/inode.c
@@ -402,12 +402,7 @@ static int cramfs_physmem_mmap(struct fi
 	}
 
 	if (pages == vma_pages(vma)) {
-		/*
-		 * The entire vma is mappable. remap_pfn_range() will
-		 * make it distinguishable from a non-direct mapping
-		 * in /proc/<pid>/maps by substituting the file offset
-		 * with the actual physical address.
-		 */
+		/* The entire vma is mappable. */
 		ret = remap_pfn_range(vma, vma->vm_start, address >> PAGE_SHIFT,
 				      pages * PAGE_SIZE, vma->vm_page_prot);
 	} else {
--- a/include/linux/mm.h~mm-memory-store-the-pfn-of-cow-pfnmap-mappings-in-the-anon-page-offset
+++ a/include/linux/mm.h
@@ -1766,7 +1766,8 @@ static inline bool vma_flags_can_merge(c
 	 * mapping not embodied in any attribute of the VMA.
 	 *
 	 * Additionally, private (CoW) PFN maps encode the source PFN of the
-	 * range in vma->vm_pgoff, which may otherwise cause spurious merges.
+	 * range in the anonymous page offset, which may otherwise cause
+	 * spurious merges.
 	 */
 	if (!vma_flags_is_mm_backed(flags))
 		return false;
@@ -4625,8 +4626,7 @@ static inline unsigned long vma_pages(co
  * If @vma is a MAP_PRIVATE file-backed mapping, then this returns the
  * page offset within the file.
  *
- * Edge cases: nommu does not abide by these and CoW MAP_PRIVATE-pfnmap regions
- * have their page offset set to the first PFN in the range.
+ * Edge cases: nommu does not abide by these.
  *
  * Returns: The page offset of the start of @vma.
  */
@@ -4680,6 +4680,10 @@ static inline pgoff_t vma_last_pgoff(con
  * This value is used for tracking MAP_PRIVATE file-backed mappings by their
  * anonymous page offset.
  *
+ * Edge cases: unmergeable VMAs keep their anonymous page offset when moved
+ * while unfaulted, and CoW MAP_PRIVATE-pfnmap regions have it set to the
+ * first PFN in the range.
+ *
  * Returns: The anonymous page offset of the start of @vma.
  */
 static inline pgoff_t vma_start_anon_pgoff(const struct vm_area_struct *vma)
--- a/mm/memory.c~mm-memory-store-the-pfn-of-cow-pfnmap-mappings-in-the-anon-page-offset
+++ a/mm/memory.c
@@ -687,10 +687,11 @@ static void print_bad_pte(struct vm_area
  *
  * The way we recognize COWed pages within VM_PFNMAP mappings is through the
  * rules set up by "remap_pfn_range()": the vma will have the VM_PFNMAP bit
- * set, and the vm_pgoff will point to the first PFN mapped: thus every special
- * mapping will always honor the rule
+ * set, and the anonymous page offset will point to the first PFN mapped: thus
+ * every special mapping will always honor the rule
  *
- *	pfn_of_page == vma->vm_pgoff + ((addr - vma->vm_start) >> PAGE_SHIFT)
+ *	pfn_of_page == vma_start_anon_pgoff(vma) +
+ *		       ((addr - vma->vm_start) >> PAGE_SHIFT)
  *
  * And for normal mappings this is false.
  *
@@ -745,13 +746,11 @@ static inline struct page *__vm_normal_p
 				if (!pfn_valid(pfn))
 					return NULL;
 			} else {
-				const pgoff_t index = linear_page_index(vma, addr);
-
 				/* Only CoW'ed anon folios are "normal". */
-				if (pfn == index)
-					return NULL;
 				if (!vma_is_cow_mapping(vma))
 					return NULL;
+				if (pfn == linear_anon_page_index(vma, addr))
+					return NULL;
 			}
 		}
 
@@ -3217,22 +3216,17 @@ static inline int remap_p4d_range(struct
 	return 0;
 }
 
-static int get_remap_pgoff(bool is_cow, unsigned long addr,
-		unsigned long end, unsigned long vm_start, unsigned long vm_end,
-		unsigned long pfn, pgoff_t *vm_pgoff_p)
+static int check_cow_pfnmap_range(unsigned long addr, unsigned long end,
+		unsigned long vm_start, unsigned long vm_end)
 {
 	/*
 	 * There's a horrible special case to handle copy-on-write
 	 * behaviour that some programs depend on. We mark the "original"
-	 * un-COW'ed pages by matching them up with "vma->vm_pgoff".
-	 * See vm_normal_page() for details.
+	 * un-COW'ed pages by matching them up with the anonymous page
+	 * offset. See vm_normal_page() for details.
 	 */
-	if (is_cow) {
-		if (addr != vm_start || end != vm_end)
-			return -EINVAL;
-		*vm_pgoff_p = pfn;
-	}
-
+	if (addr != vm_start || end != vm_end)
+		return -EINVAL;
 	return 0;
 }
 
@@ -3370,17 +3364,18 @@ int remap_pfn_range_prepare(struct vm_ar
 	const struct mmap_action *action = &desc->action;
 	const unsigned long start = action->remap.start;
 	const unsigned long end = start + action->remap.size;
-	const unsigned long pfn = action->remap.start_pfn;
 	const bool is_cow = vma_desc_is_cow_mapping(desc);
 	int err;
 
 	if (!range_in_vma_desc(desc, start, end))
 		return -EFAULT;
 
-	err = get_remap_pgoff(is_cow, start, end, desc->start, desc->end, pfn,
-			      &desc->pgoff);
-	if (err)
-		return err;
+	if (is_cow) {
+		err = check_cow_pfnmap_range(start, end, desc->start,
+					     desc->end);
+		if (err)
+			return err;
+	}
 
 	vma_desc_set_flags_mask(desc, VMA_REMAP_FLAGS);
 	return 0;
@@ -3394,11 +3389,13 @@ static int remap_pfn_range_prepare_vma(s
 	const bool is_cow = vma_is_cow_mapping(vma);
 	int err;
 
-	err = get_remap_pgoff(is_cow, addr, end, vma->vm_start, vma->vm_end,
-			      pfn, &vma->vm_pgoff);
-	if (err)
-		return err;
-
+	if (is_cow) {
+		err = check_cow_pfnmap_range(addr, end, vma->vm_start,
+					     vma->vm_end);
+		if (err)
+			return err;
+		vma_set_anon_pgoff(vma, pfn);
+	}
 	vma_set_flags_mask(vma, VMA_REMAP_FLAGS);
 	return 0;
 }
@@ -3436,6 +3433,8 @@ int remap_pfn_range_complete(struct vm_a
 	const unsigned long size = action->remap.size;
 	const pgprot_t prot = action->remap.pgprot;
 
+	if (vma_is_cow_mapping(vma))
+		vma_set_anon_pgoff(vma, pfn);
 	return do_remap_pfn_range(vma, start, pfn, size, prot);
 }
 
--- a/mm/vma.c~mm-memory-store-the-pfn-of-cow-pfnmap-mappings-in-the-anon-page-offset
+++ a/mm/vma.c
@@ -2006,10 +2006,10 @@ struct vm_area_struct *copy_vma(struct v
 	VMG_VMA_STATE(vmg, &vmi, NULL, vma, addr, addr + len);
 
 	/*
-	 * If a vma has not yet been faulted, update its anonymous pgoff to
-	 * match the new location to increase its chance of merging.
+	 * If a vma has not yet been faulted and can merge, update its anonymous
+	 * pgoff to match the new location to increase its chance of merging.
 	 */
-	if (!vma_has_anon_rmap(vma)) {
+	if (!vma_has_anon_rmap(vma) && vma_can_merge(vma)) {
 		anon_pgoff = addr >> PAGE_SHIFT;
 
 		if (vma_is_anonymous(vma)) {
--- a/mm/vma.h~mm-memory-store-the-pfn-of-cow-pfnmap-mappings-in-the-anon-page-offset
+++ a/mm/vma.h
@@ -290,8 +290,7 @@ static inline void assert_sane_pgoff(str
 		return;
 	/*
 	 * File-backed VMAs have arbitrary page offset (either page offset into
-	 * file or for pfnmap the PFN of the start of the range or drivers may
-	 * set arbitrary page offset).
+	 * file or drivers may set arbitrary page offset).
 	 */
 	if (!vma_is_anonymous(vma))
 		return;
--- a/tools/testing/vma/include/dup.h~mm-memory-store-the-pfn-of-cow-pfnmap-mappings-in-the-anon-page-offset
+++ a/tools/testing/vma/include/dup.h
@@ -1741,7 +1741,8 @@ static inline bool vma_flags_can_merge(c
 	 * mapping not embodied in any attribute of the VMA.
 	 *
 	 * Additionally, private (CoW) PFN maps encode the source PFN of the
-	 * range in vma->vm_pgoff, which may otherwise cause spurious merges.
+	 * range in the anonymous page offset, which may otherwise cause
+	 * spurious merges.
 	 */
 	if (!vma_flags_is_mm_backed(flags))
 		return false;
_

Patches currently in -mm which might be from david@kernel.org are

mm-mprotect-dont-skip-uffd-marker-install-when-racing-with-pte-table-reclaim.patch
mm-userfaultfd-prevent-poison-marker-loss.patch
mm-hugetlb-compare-against-persistent-count-when-freeing-lowmem-folios.patch
mm-hugetlb-preserve-reservations-when-shrinking-on-highmem.patch
mm-hugetlb-account-temporary-folios-separately.patch
mm-hugetlb-account-temporary-folios-separately-fix.patch
mm-hugetlb-serialize-page-cache-allocations-with-truncation.patch
mm-hugetlb-serialize-page-cache-allocations-with-truncation-fix.patch
mm-memfd-recheck-the-page-cache-before-allocating-a-hugetlb-folio.patch
mm-hugetlb-count-again-if-the-reserve-map-shrank.patch
mm-hugetlb-account-restored-reservations-before-freeing-folios.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush.patch
mm-userfaultfd-reject-dax-mappings.patch
uprobes-skip-mappings-not-managed-by-core-mm.patch
mm-memory-store-the-pfn-of-cow-pfnmap-mappings-in-the-anon-page-offset.patch

