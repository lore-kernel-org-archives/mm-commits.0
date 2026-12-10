Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942324;
	b=mpPcCDx4F0Sae09Y8xAWSgiEPBDzFfDzN/aoi7zwdcsLhxt8bS23mj4r84Ifas4A7hwQ
	 CbJGeeEgtvscsV0kZ39qu8WEJ8SzsbloS/QWHJvqRTeVEtdCy/HPWc38hudSQzWSaodTv
	 aKf+kKiyhOJ6WlrBXpFan3LzBbu5HzNe3M34L4JIcK8/M6eCG8J8Gf9EMC0mRzciJXHBu
	 HqB2Ba6ktS8QkVvDH5JanA0EPWcnKQo3goo7fpUAGb/y5vsCeXyWfbfyP5I5vAIBOvese
	 2V2jbPdlKYsItAhapKsMpR/ArvIicaBZsXCL1frD0D+I6hF2tAuamtnVFv947HbzfKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942324;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ulLC2nueSkxoX3wBAxg7B+0BZvM9/HAkxE7vWP7QeUE=;
	b=kNhWjbh5SWV+BeLoYCAn9uhci2nZfFV2QBgfzwfzvVTlofRXQDIa3yFstgMqQz8kgOM7
	 V6d6ngn/5omo3lRHVQHiAwRCehhBrCH6Q9gCKxQARNGwjCXmNcTVeasoYq/nbfpuLjFFx
	 j6fQmIVAlIh5KZfaUr+AOkw1JAUCYwJxxENQw8wKLi31fM74GUwn71XpZ8mZxaIFV0sBd
	 GcyK+kBNL2PEvHhJV6HOK1x91cHGbK0ykaM0n3M8wTuyqd66s8gDHURx+Ir0MOSkhmTPN
	 ECU8TkUC5L2SdWSa2Ey1mZzBwVdaUeoI/Ja9oUtSFuw5y86iB4BUqnvC9P+j+oibBDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=j4JAJ4Ut;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79858606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=j4JAJ4Ut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B4501F0092B;
	Thu, 10 Dec 2026 22:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942324;
	bh=ulLC2nueSkxoX3wBAxg7B+0BZvM9/HAkxE7vWP7QeUE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=j4JAJ4UtXnvUYRF7xVOGsj4k3VefpWqwiLId7+LakqwKaYbMES5wjHQuc/OMdUNFm
	 sPcqcIjC51RXTDDvmcG97mUaW2y4TSs81qp2a6qpd2jPqlpoZ1BCJsMtr53+AE8b7P
	 AFqOHAGShwPCYR/o1qKslp1pjpNvM/+f7pdr/y5o=
Date: Thu, 10 Dec 2026 14:38:43 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	shakeel.butt@linux.dev,liam@infradead.org,ljs@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261110-tame-vma-asserts-v1-1-be293ff499a7@kernel.org>
References: <20261110-tame-vma-asserts-v1-1-be293ff499a7@kernel.org>
Subject: [merged mm-stable] mm-only-assert-mmap-locks-if-config_debug_vm-or-lockdep-is-set.patch removed from -mm tree
Message-Id: <20261210223844.3B4501F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: only assert mmap locks if CONFIG_DEBUG_VM or lockdep is set
has been removed from the -mm tree.  Its filename was
     mm-only-assert-mmap-locks-if-config_debug_vm-or-lockdep-is-set.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: mm: only assert mmap locks if CONFIG_DEBUG_VM or lockdep is set
Date: Tue, 10 Nov 2026 16:57:43 +0000

Patch series "mm: only assert mmap and VMA locks if CONFIG_DEBUG_VM is
set".

Currently these asserts are all performed at runtime regardless of whether
or not the kernel is intended for debugging mm code (i.e. whether or not
CONFIG_DEBUG_VM is set).

These are explicitly programmatic checks - that is, checking basic
correctness in mm code which interacts with these locks.

The problem with this is that checks like this are generally asserted in mm
code using VM_WARN_ON_ONCE() and similar, and thus only checked if
CONFIG_DEBUG_VM is set.

So having some assertions which are unconditional and some not without it
being clear, creates something of an unintended two-tier system.

Since what is being asserted in these cases is exactly the same kind of
condition as those asserted in VM_WARN_ON_ONCE() assertions, simply
predicate them on CONFIG_DEBUG_VM.

Retain assertions for mmap lock asserts if CONFIG_LOCKDEP is specified in
order that expected lockdep assertions continue to function.

The VMA lock implementation already performs lockdep tracking regardless of
whether CONFIG_DEBUG_VM is set or not, so no changes are required there.


This patch (of 3):

For a long while we have asserted the mmap lock being held regardless of
whether or not the kernel is a debug build or not.

In general, given that these have been added as programmatic asserts that
nobody did something stupid, production kernels are simply wasting their
time checking for this.

It also means there is a two tier system - where some programmatic
asserts (e.g. VM_WARN_ON_ONCE()-checked conditions) are only checked for if
CONFIG_DEBUG_VM is enabled, whereas others are checked unconditionally.

If we genuinely want to unconditionally check for the mmap lock being held
at runtime, then that should be made clear in the code doing it.

Regardless, if CONFIG_LOCKDEP is enabled, ensure that the lockdep
assertions are performed.

Link: https://lore.kernel.org/20261110-tame-vma-asserts-v1-0-be293ff499a7@kernel.org
Link: https://patch.msgid.link/20261110-tame-vma-asserts-v1-1-be293ff499a7@kernel.org
Link: https://lore.kernel.org/linux-mm/20261110-vma-fixup-debug-asserts-v1-1-0b2e0680cd7e@kernel.org/ [0]
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>

 include/linux/mmap_lock.h |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/include/linux/mmap_lock.h~mm-only-assert-mmap-locks-if-config_debug_vm-or-lockdep-is-set
+++ a/include/linux/mmap_lock.h
@@ -75,12 +75,14 @@ static inline void __mmap_lock_trace_rel
 
 static inline void mmap_assert_locked(const struct mm_struct *mm)
 {
-	rwsem_assert_held(&mm->mmap_lock);
+	if (IS_ENABLED(CONFIG_DEBUG_VM) || IS_ENABLED(CONFIG_LOCKDEP))
+		rwsem_assert_held(&mm->mmap_lock);
 }
 
 static inline void mmap_assert_write_locked(const struct mm_struct *mm)
 {
-	rwsem_assert_held_write(&mm->mmap_lock);
+	if (IS_ENABLED(CONFIG_DEBUG_VM) || IS_ENABLED(CONFIG_LOCKDEP))
+		rwsem_assert_held_write(&mm->mmap_lock);
 }
 
 #ifdef CONFIG_LOCKDEP
_

Patches currently in -mm which might be from ljs@kernel.org are

coda-never-point-a-files-f_mapping-at-a-containers-mapping.patch
fs-proc-task_mmu-write-protect-only-with-ptrace-attach.patch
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

