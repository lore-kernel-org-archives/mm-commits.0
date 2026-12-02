Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183272;
	b=wMhIe92x9IT2s6JoEwlTxVaoAtsnrS0V/+OKSts26ILCe4Tgj2IAgJQgp/VExzH54Kvn
	 fx47S71uJD6zVXS6wrB48079l4Jqj5LZ+tVzDxTqZx17FpTYpGrF/mMjGcGwf2gjW/PqT
	 SvRj9/2xs4rKwBthD96F7AOPFrDfLrwMGivBy1ph/6/ynYch97fFKQ57uM3acKZh37bld
	 xrmd2ax/1BkyH+w2INGr9unlBnBI8rels666yJfjmuhAIFq55Dl8HaV/ZVOXHk29a4/RN
	 ECVy+q6KE+PqxQm1A83QA+HriUONPTPNwXN5wnzABpzHAI0x0baeg+IUWzku0XzguhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183272;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=aNzZbAhg5yASizPQyZRAFtgO6OOgDAMvGVCK81rZH9k=;
	b=Gr8DMDJpZQMkDna1HWMYg8wT192GwbDTZ/oN6x+XD0NVpL2LgHvGzaoEnbcn8UKKDY8K
	 KNAv8flEaYciOZPSDFPezRnkLRfDF45e66cMLmCE6wX6jbi6c0i2NoqlqpUVX+NLtjtXA
	 lQLJ6PSLmJ3fm+h6vvFyjX5xYCjt73ibFcOINtvKIF8mX22MRq7JL8dob8AJ9/QepMxjQ
	 oGMhnxtRbj6fl9E/ju4HVdTSHO9srI2cIfWTpbf8VbcTmoJNrf2GhitqCj0u9DFFENNGz
	 zJD7fQfEB6TKJ1YZO3r7KXUgEqC5dyJW+KnQ3ELJ+wgVG5N4NpyEx6R9uyP4LiF3S/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YCaafboX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78843606A322
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 03:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YCaafboX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1F311F000C1;
	Wed,  2 Dec 2026 03:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796183272;
	bh=aNzZbAhg5yASizPQyZRAFtgO6OOgDAMvGVCK81rZH9k=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=YCaafboXFZT7gDo2MsNs3O/xR8Blj1Xg3WN+2S31jpHYEakosd5obH+jqZ32RPXtK
	 NFHrvmk5p6leo4ToToU+Ec35qNwvbu39R3OH93jX1agVbxnSWNH/NgoqSVK8ojTRnx
	 d4qVv50GOicLN4SX5BtHUmuERoOzxHoW8CJyhD30=
Date: Tue, 01 Dec 2026 19:47:51 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	sj@kernel.org,shakeel.butt@linux.dev,pfalcato@suse.de,mawupeng1@huawei.com,
	liam@infradead.org,jannh@google.com,dingf3ng@gmail.com,david@kernel.org,
	ljs@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261120-msync-enomem-fix-v1-1-80282c8c5beb@kernel.org>
References: <20261120-msync-enomem-fix-v1-1-80282c8c5beb@kernel.org>
Subject: [merged mm-hotfixes-stable] mm-msync-return-enomem-if-page-aligned-length-overflows.patch removed from -mm tree
Message-Id: <20261202034751.F1F311F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/msync: return -ENOMEM if page-aligned length overflows
has been removed from the -mm tree.  Its filename was
     mm-msync-return-enomem-if-page-aligned-length-overflows.patch

This patch was dropped because it was merged into the mm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: mm/msync: return -ENOMEM if page-aligned length overflows
Date: Fri, 20 Nov 2026 10:59:56 +0000

Currently the msync() system call will simply return 0 if you provide a
length parameter which, when page-aligned (rounding up) overflows (i.e.
SIZE_MAX - n, where n is in the range [0, PAGE_SIZE - 1).)

This requires broken input, and nobody has complained about this, but for
correctness this should really return -ENOMEM, so do so.

Also, since error is assigned within the following loop, remove the
unnecessary assignments prior to it.

Link: https://patch.msgid.link/20261120-msync-enomem-fix-v1-1-80282c8c5beb@kernel.org
Link: https://lore.kernel.org/linux-mm/20230321074035.1526157-5-mawupeng1@huawei.com/
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Ding Feng <dingf3ng@gmail.com>
Closes: https://lore.kernel.org/linux-mm/20261120051413.46167-1-dingf3ng@gmail.com/
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Wupeng Ma <mawupeng1@huawei.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Jann Horn <jannh@google.com>

 mm/msync.c |   10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

--- a/mm/msync.c~mm-msync-return-enomem-if-page-aligned-length-overflows
+++ a/mm/msync.c
@@ -46,14 +46,12 @@ SYSCALL_DEFINE3(msync, unsigned long, st
 		goto out;
 	if ((flags & MS_ASYNC) && (flags & MS_SYNC))
 		goto out;
-	error = -ENOMEM;
+	if (!len)
+		return 0;
 	len = (len + ~PAGE_MASK) & PAGE_MASK;
 	end = start + len;
-	if (end < start)
-		goto out;
-	error = 0;
-	if (end == start)
-		goto out;
+	if (end <= start)
+		return -ENOMEM;
 	/*
 	 * If the interval [start,end) covers some unmapped address ranges,
 	 * just ignore them, but return -ENOMEM at the end. Besides, if the
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-vma-predicate-vma_assert_stabilised-on-config_debug_vm.patch
mm-only-assert-mmap-locks-if-config_debug_vm-or-lockdep-is-set.patch
mm-only-assert-vma-locks-if-config_debug_vm-is-set.patch
mm-convert-warn_on_onces-to-vm_warn_on_once-in-vma-lock-code.patch
mm-madvise-zap-markers-from-guard-regions.patch
mm-mmap-free-gathered-pages-before-mmf_oom_skip.patch
percpu-fix-contig-hints-that-are-too-low.patch
percpu-search-the-whole-reserved-chunk.patch
xen-privcmd-convert-mmap-hook-to-mmap_prepare.patch
kvm-ppc-book3s-convert-spapr-tce-mmap-hook-to-mmap_prepare.patch
mshv_vtl-convert-mmap-hooks-to-mmap_prepare.patch
x86-sgx-convert-vepc-mmap-hook-to-mmap_prepare.patch
udf-convert-mmap-hook-to-mmap_prepare.patch
selinuxfs-convert-mmap-hooks-to-mmap_prepare.patch
xen-convert-xenstore-interface-mmap-hooks-to-mmap_prepare.patch
soc-aspeed-convert-lpc-and-p2a-control-mmap-hooks-to-mmap_prepare.patch
soc-qcom-rmtfs_mem-convert-mmap-hook-to-mmap_prepare.patch
tee-convert-shm-mmap-hook-to-mmap_prepare.patch
misc-bcm-vk-convert-mmap-hook-to-mmap_prepare.patch
ptp-vmclock-convert-mmap-hook-to-mmap_prepare.patch
vhost-vdpa-convert-mmap-hook-to-mmap_prepare.patch
mm-vma-error-out-on-invalid-bounds-in-unmapped_area_topdown.patch
mm-vma-lock-vmas-before-taking-mm_all_locks_mutex.patch
mm-filemap-convert-fault-and-readahead-logic-to-use-vma_flags_t.patch
mm-madvise-convert-madvise_vma_behavior-to-use-vma_flags_t.patch
mm-convert-miscellaneous-vma-flag-tests-to-use-vma_flags_t.patch
fs-proc-task_mmu-convert-vma-flag-tests-to-use-vma_flags_t.patch
fs-coredump-convert-vma_dump_size-to-use-vma_flags_t.patch
uprobes-convert-vma-flag-tests-to-use-vma_flags_t.patch
perf-convert-vma-flag-tests-to-use-vma_flags_t.patch
selinux-convert-vma-flag-tests-to-use-vma_flags_t.patch
apparmor-convert-vma-flag-tests-to-use-vma_flags_t.patch
ima-convert-vma-flag-tests-to-use-vma_flags_t.patch
ipe-convert-vma-flag-tests-to-use-vma_flags_t.patch
coda-never-point-a-files-f_mapping-at-a-containers-mapping.patch
fs-proc-task_mmu-write-protect-only-with-ptrace-attach.patch

