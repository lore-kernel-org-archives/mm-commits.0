Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942323;
	b=UZqVXzf31oOjS7W5GKsQR57d190+aoYtG5FkpWm+TsLQsocutUW4IfWn9M94zBhL1qlv
	 iQpU78f5Qa2YqoJKgXJah4yfEaAI5w7H+m4LzTW6U/Lgeik5gt16owzrsCA9GpuPfjt8l
	 rw9buqtwaLaMlrnLwlQr8ZatscH9ucr2Z5wKwKtMjGxxVcQIdc4bOEs3PqmP9gFn28Jhg
	 dYe4LSVJFKvDmOA1NeN+fO40LnLBsA7Dj1ypzGQLZyWfisBOdP4RTz1EVfA0b22kUrBWG
	 1awugex2l9LzD6k9TIMlb5cmDKi0Jzu1JgHoOYQ/PbdbubAp24sXhOrYg62E2CfJ47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942323;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Xm+py/2k0xtu2pgmabnafybw4GpZMg5v72VeKx3Dnfg=;
	b=gOdXxEG3QCK7qViQprKTz0VpUP6JqyVJV9sPDLD3AKnM0WBKke0q1ft67B7aU+UfFtWV
	 oh3NWVA0jxvMz1VTOv3IFaY5JqfawSlr9ptrdo4HWkcHgLE+IHy9I2OxFIj8Pt4bjAIKo
	 xXoTi5PFwwX940H/btorEhJaqLCVliod3tXpxGTUqlMDSKgkAcUPRghjAH7NCsnSXpRkG
	 qraeD7L0i2mkrH6pC3AvtkunbyyS8MFuii61t7eAavXxZiFWPuCTOxa0//RJquLT/jm13
	 7r0K4+npl9bCOHJrQZr6dS0IbhnCHUn1+USdpsSlM762Bls18WfEeH7r3JhydldUkLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ypNuFhtd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F27606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ypNuFhtd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBBD01F0092B;
	Thu, 10 Dec 2026 22:38:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942323;
	bh=Xm+py/2k0xtu2pgmabnafybw4GpZMg5v72VeKx3Dnfg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ypNuFhtdvSK9W1vY9nQVd19haUagSg3fnk2u28X44ndOMYtdlBHbRuOdpiAgDD3L0
	 3ncL7agcneqn0RPK1PCcnBcebb9r0pl8BHOkdBUIJWEahM5Q0QhD54ks2q8zy2u+3O
	 CczoHThopgUA9AT9TnGR9xCRwyoH040yD2/9pOXo=
Date: Thu, 10 Dec 2026 14:38:42 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	shakeel.butt@linux.dev,san55@wisc.edu,pfalcato@suse.de,liam@infradead.org,
	lance.yang@linux.dev,kas@kernel.org,jannh@google.com,david@kernel.org,
	ljs@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261110-vma-fixup-debug-asserts-v1-1-0b2e0680cd7e@kernel.org>
References: <20261110-vma-fixup-debug-asserts-v1-1-0b2e0680cd7e@kernel.org>
Subject: [merged mm-stable] mm-vma-predicate-vma_assert_stabilised-on-config_debug_vm.patch removed from -mm tree
Message-Id: <20261210223842.EBBD01F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vma: predicate vma_assert_stabilised() on CONFIG_DEBUG_VM
has been removed from the -mm tree.  Its filename was
     mm-vma-predicate-vma_assert_stabilised-on-config_debug_vm.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: mm/vma: predicate vma_assert_stabilised() on CONFIG_DEBUG_VM
Date: Tue, 10 Nov 2026 15:10:40 +0000

I introduced commit 17fd82c3abe0 ("mm/vma: add and use
vma_assert_stabilised()") with the intent of picking up programmatic bugs
when debugging mm code, but kept the general practice of asserting even
when CONFIG_DEBUG_VM is not set in line with existing code.

However, it turns out doing so can cause performance regressions,
especially when asserted in vma_has_anon_rmap() which is referenced in a
number of hotpaths.

Since the intent was always a debug-only assertion, explicitly check for
CONFIG_DEBUG_VM and do not assert if it isn't set.

Really all of the assert paths need to be predicated on this, but start
with this one only, out of caution.

Additionally, since a detached VMA is trivially stabilised (nothing to
stabilise against), check for this case at the outset, and update
vma_has_anon_rmap() to not explicitly need to check for this.

This also, importantly, avoids reading any VMA fields if CONFIG_DEBUG_VM is
not set.

Target the commit which introduced vma_has_anon_rmap() for the fix, as this
is where the issue started manifesting in practice.

Link: https://patch.msgid.link/20261110-vma-fixup-debug-asserts-v1-1-0b2e0680cd7e@kernel.org
Fixes: 38564710f443 ("mm: implement and use vma_has_anon_rmap(), silence KCSAN")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Seunghyun An <san55@wisc.edu>
Closes: https://lore.kernel.org/linux-mm/20261110000002.1834454-1-san55@wisc.edu/
Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Tested-by: Seunghyun An <san55@wisc.edu>=0A=
  Link: https://lore.kernel.org/MN2PR06MB6639D846B30A3357B01BC61DD2722@MN2PR06MB6639.namprd06.prod.outlook.com
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Jann Horn <jannh@google.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: David Hildenbrand <david@kernel.org>
Cc: Kiryl Shutsemau <kas@kernel.org>

 include/linux/mmap_lock.h |   19 ++++++++++++++-----
 mm/vma.h                  |    3 +--
 2 files changed, 15 insertions(+), 7 deletions(-)

--- a/include/linux/mmap_lock.h~mm-vma-predicate-vma_assert_stabilised-on-config_debug_vm
+++ a/include/linux/mmap_lock.h
@@ -408,6 +408,11 @@ static inline void vma_assert_locked(con
 	vma_assert_write_locked(vma);
 }
 
+static inline bool vma_is_attached(const struct vm_area_struct *vma)
+{
+	return refcount_read(&vma->vm_refcnt);
+}
+
 /**
  * vma_assert_stabilised() - assert that this VMA cannot be changed from
  * underneath us either by having a VMA or mmap lock held.
@@ -418,9 +423,18 @@ static inline void vma_assert_locked(con
  *
  * With lockdep disabled we may sometimes race with other threads acquiring the
  * mmap read lock simultaneous with our VMA read lock.
+ *
+ * Assert only if CONFIG_DEBUG_VM is set.
  */
 static inline void vma_assert_stabilised(const struct vm_area_struct *vma)
 {
+	if (!IS_ENABLED(CONFIG_DEBUG_VM))
+		return;
+
+	/* Detached VMAs are trivially stabilised. */
+	if (!vma_is_attached(vma))
+		return;
+
 	/*
 	 * If another thread owns an mmap lock, it may go away at any time, and
 	 * thus is no guarantee of stability.
@@ -454,11 +468,6 @@ static inline void vma_assert_stabilised
 	vma_assert_locked(vma);
 }
 
-static inline bool vma_is_attached(const struct vm_area_struct *vma)
-{
-	return refcount_read(&vma->vm_refcnt);
-}
-
 /*
  * WARNING: to avoid racing with vma_mark_attached()/vma_mark_detached(), these
  * assertions should be made either under mmap_write_lock or when the object
--- a/mm/vma.h~mm-vma-predicate-vma_assert_stabilised-on-config_debug_vm
+++ a/mm/vma.h
@@ -278,8 +278,7 @@ static inline pgoff_t vmg_end_pgoff(cons
  */
 static inline bool vma_has_anon_rmap(const struct vm_area_struct *vma)
 {
-	if (vma_is_attached(vma))
-		vma_assert_stabilised(vma);
+	vma_assert_stabilised(vma);
 	/* KCSAN gets confused about the optimistic check. Silence it. */
 	return data_race(vma->anon_vma);
 }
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

