Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942537;
	b=46zsFFMiZ5G2WkGN2Jw/X5LWbpxcU5GosJkL4wXeA1dZ37XIHubquQr/HU3TUoW8KN5v
	 dt5vhoao76v8m0tS3ODwqAcobFeBo0A/RknYZEW2x/fSPu4f2RV4z6xbJt+i+wUzhjLLs
	 7MRXNPsr1VRvDfQ0PPJ81Rn/vBba/EdI749oaC4IOv0fnVzEkNBAzOvL5ymcBCOv5hTUp
	 d6pLE0JGPeqno1ooTWavUGBhPoNkNXjIIU+/I2OQqc0cAPj3c7wAuAKqXGbkqRHwKaxLT
	 hK6qqPXv5Xkt0Hk17x7Bq5LiJzt1B8VbPPbkkiJxURK5mSOVU8ax+noK5c6kfLuIuuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942537;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=UJRXn+nrFOZ3wZIpICkuCdJoB54wGKnHgKBwMV2dSIA=;
	b=Df/KMOP7nSV1Vq66IYwvFSw/I56IZ1+dKhJ0MV7/q84BG+eZw2dHsTWouZSDt2Y3gLZq
	 Fm8w6MYvMAQH2RA48EBzwAyEJYZEGicqoyEKBZ5T3F94aKBMWr8fN//jGPiVSMez8vuby
	 0IbSXPEBv91CZhxM2wA9NaNIW3MZJwmQ758hOvzcOCEFqkJqWmtTdvsCoP+vDQNLU5J0r
	 tgkAQj0IPo9qGD6y7Lev4YZvSgPJbd0vfVbq27RVoOl0GTwm4zhhqFQng4pw6wFpyjIvp
	 AFs51/A8UUknd+05ff7JK3nd4fbPMlH/0hwOkVVBcKPK6F3bdKtsIlW+tA/9LTUSXGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0sjrjde2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9750606A32E;
	Thu, 10 Dec 2026 22:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0sjrjde2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78BE61F0092B;
	Thu, 10 Dec 2026 22:42:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942537;
	bh=UJRXn+nrFOZ3wZIpICkuCdJoB54wGKnHgKBwMV2dSIA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0sjrjde2mkF0Ye7gs3kNur1C82gqDwgZVsqU+1Gatokz4AAMVOrlwUJo5+bR+Dtuy
	 jRXE8RYlTZUjFayAboqNVlk+Wvl8rOHg+8BFtSaA2ZcGGgHFcfZCQhmBJNSrc7oS8e
	 kXueH/aUHh9Mwt9llkrWk7aI81k0EYMJ7AMG5DM8=
Date: Thu, 10 Dec 2026 14:42:17 -0800
To: mm-commits@vger.kernel.org,xu.xin@linux.dev,willy@infradead.org,
	vbabka@kernel.org,surenb@google.com,stable@vger.kernel.org,
	shakeel.butt@linux.dev,rppt@kernel.org,pfalcato@suse.de,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,kees@kernel.org,josef@toxicpanda.com,
	joey.gouly@arm.com,jannh@google.com,hughd@google.com,gourry@gourry.net,
	david@kernel.org,chengming.zhou@linux.dev,catalin.marinas@arm.com,
	bunk@stusta.de,azpijr@gmail.com,a.p.zijlstra@chello.nl,aaw@google.com,
	mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261121-some-more-ai-fixes-v1-5-236e925d9b64@kernel.org>
References: <20261121-some-more-ai-fixes-v1-5-236e925d9b64@kernel.org>
Subject: [merged mm-stable] mm-mremap-apply-the-mmap-offset-limits-on-expansion.patch removed from -mm tree
Message-Id: <20261210224217.78BE61F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mremap: apply the mmap() offset limits on expansion
has been removed from the -mm tree.  Its filename was
     mm-mremap-apply-the-mmap-offset-limits-on-expansion.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/mremap: apply the mmap() offset limits on expansion
Date: Sat, 21 Nov 2026 16:02:31 +0000

Commit be83bbf80682 ("mmap: introduce sane default mmap limits") made
do_mmap() reject file mappings which extend beyond the maximum offset the
file can support, via file_mmap_ok().

However mremap() can expand a file mapping and only checks that the page
offset does not wrap, so a mapping can be grown past the limit that mmap()
would have enforced.

Fault handlers rely on that limit. For instance dax_iomap_pte_fault()
converts vmf->pgoff into a loff_t, which overflows for such an offset and
defeats its i_size check.

Fix the issue by applying file_mmap_ok() to the expanded range in
check_prep_vma(), failing the mremap() with -EINVAL if it exceeds the
limit.

This means that mremap() now refuses expansions it previously permitted,
however no file can have data at these offsets, and mmap() already refuses
the equivalent mapping.

[ljs@kernel.org: fixed up commit msg]
Link: https://patch.msgid.link/20261121-some-more-ai-fixes-v1-5-236e925d9b64@kernel.org
Fixes: be83bbf80682 ("mmap: introduce sane default mmap limits")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
  Link: https://lore.kernel.org/179536260304.412063.8485838901368834162.b4-reply@b4
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Kees Cook <kees@kernel.org>
Cc: Peter Zijlstra <a.p.zijlstra@chello.nl>
Cc: Ollie Wild <aaw@google.com>
Cc: Adrian Bunk <bunk@stusta.de>
Cc: Xu Xin <xu.xin@linux.dev>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Hugh Dickins <hughd@google.com>
Cc: Joey Gouly <joey.gouly@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Josef Bacik <josef@toxicpanda.com>
Cc: <stable@vger.kernel.org>

 mm/internal.h |    2 ++
 mm/mmap.c     |    4 ++--
 mm/mremap.c   |    6 ++++++
 3 files changed, 10 insertions(+), 2 deletions(-)

--- a/mm/internal.h~mm-mremap-apply-the-mmap-offset-limits-on-expansion
+++ a/mm/internal.h
@@ -951,6 +951,8 @@ extern long faultin_page_range(struct mm
 		unsigned long end, bool write, int *locked);
 bool mlock_future_ok(const struct mm_struct *mm, bool is_vma_locked,
 		unsigned long bytes);
+bool file_mmap_ok(struct file *file, struct inode *inode, unsigned long pgoff,
+		  unsigned long len);
 
 /*
  * NOTE: This function can't tell whether the folio is "fully mapped" in the
--- a/mm/mmap.c~mm-mremap-apply-the-mmap-offset-limits-on-expansion
+++ a/mm/mmap.c
@@ -264,8 +264,8 @@ static inline u64 file_mmap_size_max(str
 	return ULONG_MAX;
 }
 
-static inline bool file_mmap_ok(struct file *file, struct inode *inode,
-				unsigned long pgoff, unsigned long len)
+bool file_mmap_ok(struct file *file, struct inode *inode, unsigned long pgoff,
+		  unsigned long len)
 {
 	u64 maxsize = file_mmap_size_max(file, inode);
 
--- a/mm/mremap.c~mm-mremap-apply-the-mmap-offset-limits-on-expansion
+++ a/mm/mremap.c
@@ -1747,6 +1747,7 @@ static int check_prep_vma(struct vma_rem
 	struct mm_struct *mm = current->mm;
 	unsigned long addr = vrm->addr;
 	unsigned long old_len, new_len, pgoff;
+	struct file *file;
 
 	if (!vma)
 		return -EFAULT;
@@ -1826,6 +1827,11 @@ static int check_prep_vma(struct vma_rem
 	if (vma_is_fixed_mapping(vma))
 		return -EFAULT;
 
+	/* The expanded range must obey the same offset limits as mmap(). */
+	file = vma->vm_file;
+	if (file && !file_mmap_ok(file, file_inode(file), pgoff, new_len))
+		return -EINVAL;
+
 	if (!mlock_future_ok(mm, vma_test(vma, VMA_LOCKED_BIT), vrm->delta))
 		return -EAGAIN;
 
_

Patches currently in -mm which might be from mason@kernel.org are

kfence-use-a-nofault-store-to-zero-the-guard-page.patch
mm-filemap-update-the-folio-order-range-atomically.patch
mm-userfaultfd-account-memory-allocated-for-unmap-events.patch
mm-userfaultfd-drop-fork-context-reference-outside-event_wqhlock.patch
mm-madvise-dont-declare-oom-for-madv_willneed-swapin.patch
mm-mprotect-fix-unpaired-notifier-start-at-address-0.patch
mm-list_lru-fix-xarray-node-leak-at-destroy.patch
mm-list_lru-charge-per-memcg-lists-and-xarray-nodes.patch
mm-cachestat-count-each-page-only-once.patch
mm-cachestat-restart-the-walk-after-each-entry.patch
percpu-queue-the-balance-work-on-an-unbound-workqueue.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault.patch
mm-mglru-count-all-generations-as-evictable.patch
mm-mglru-test-pg_lru-before-taking-a-folio-reference.patch
mm-mglru-report-root-reclaim-to-memorypressure_level.patch
mm-hugetlb-fix-truncated-copy-result-in-uffdio_copy.patch
hugetlbfs-fix-deadlock-between-hole-punching-and-memory-failure.patch
hugetlbfs-recheck-the-vma-range-after-the-lock-wait.patch
mm-hugetlb-dont-zap-non-present-entries-when-unmapping-a-folio.patch
hugetlbfs-seal-shm_hugetlb-files-against-growth.patch
mm-hugetlb-unshare-pmds-of-a-split-vma-if-allocating-its-lock-fails.patch
mm-hugetlb_cgroup-track-in-use-folios-per-cgroup.patch
mm-hugetlb-resolve-protnone-faults-without-a-uffd-bit.patch
mm-execmem-make-sure-freed-memory-is-removed-from-busy_areas.patch
mm-make-mm_count-an-atomic_long_t.patch

