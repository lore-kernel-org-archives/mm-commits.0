Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714996;
	b=lCStEMOZEeFipWOG3q1zWwhG9vrvpnvJsEXo5j7mX0Qi12307rqLc1TgB8au489NU19Q
	 Dh/oFLgO2BswATTK3IhoXBH0Q9zRWcwSuATma4x1eymw0qQ8zMiUDrLbluIPAieDaq3Jf
	 nvgFYgWPwzJzf1OL/FXw5d9siLK4rbpSSaQmR3yspAUJH9WDp2nkr6vdaC6oF68rS9Sif
	 RIjDiWWms/L0jbc5s3A4O/xSVZx4CZm8ev6zoLlHqS7wa0D7jXH0shLsgv717CPLMWwyf
	 9/wQ++Trl2c9E2fpj3ukIFjaf6rMP3OcEZAQkOF6C/ZB8dqKxHob4gim+qS8P+bWgcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714996;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=1nA4rRm3ZWYOvZVWLR0ozrPtxmdLV8qGTuAHiywLtL4=;
	b=Ua5Gs+w55N4qKpqmG5qDpFyFT5jkYYzrSonJ2EQufBzh/QFi6jW61nsXkgl3PKhqgoYf
	 t2rKaWzv1iXL5KcPAhbcgEFR2SNmMNjAJkY3tq6LU4jm2pX5JdRxxh2k+/CUI5Bi8TFS4
	 JriQyZGcK44nKcodTqCm4JT97ubkOe/jmIR2ruRUTGr3bH+4Gzg6zVGu/MM3WHeAsTEKA
	 +v5b4mgLHFbmLfzFV7NqJ6jYaSYyyTT9+Rxb7vklLrKn9VgRwAV/kwrkO0tnJBgiRu47W
	 m7E2Fh8uC98Liqhfy/eR7GKwcPC67jXiSaeCJm1N6NfELWtnsNDq5C5K8NPUHY6mEfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=khXeP5Gt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6876606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 07:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=khXeP5Gt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ABDA1F00936;
	Tue,  8 Dec 2026 07:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796714996;
	bh=1nA4rRm3ZWYOvZVWLR0ozrPtxmdLV8qGTuAHiywLtL4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=khXeP5Gtl6CrPPjSGiG/ZYnqM73+l4Mc6HeeTAsce1UIkwYfgQSynkmhYf9xrZHz7
	 mHsDPn0kTXeahcSehcbNqq0g/R3GGt3hCfGv9t/fA52bzQOEqlsLuwcBYii/xuTbmG
	 gQ4C0B/yb9gHFqBrKVsgJLVsaq6goFy2qFTkeZb4=
Date: Mon, 07 Dec 2026 23:29:56 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	shakeel.butt@linux.dev,rppt@kernel.org,pjw@kernel.org,pfalcato@suse.de,
	peterx@redhat.com,palmer@dabbelt.com,ndesaulniers@google.com,
	nathan@kernel.org,morbo@google.com,mhocko@suse.com,liam@infradead.org,
	justinstitt@google.com,jannh@google.com,david@kernel.org,
	aou@eecs.berkeley.edu,andrii.nakryiko@gmail.com,alex@ghiti.fr,ljs@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207-fix-gcc-vma-flags-folding-v1-2-fe21254695c2@kernel.org>
References: <20261207-fix-gcc-vma-flags-folding-v1-2-fe21254695c2@kernel.org>
Subject: + mm-vma-ensure-constant-folding-of-vma-flag-operations.patch added to mm-new branch
Message-Id: <20261208072956.6ABDA1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/vma: ensure constant-folding of VMA flag operations
has been added to the -mm mm-new branch.  Its filename is
     mm-vma-ensure-constant-folding-of-vma-flag-operations.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-vma-ensure-constant-folding-of-vma-flag-operations.patch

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
Subject: mm/vma: ensure constant-folding of VMA flag operations
Date: Mon, 07 Dec 2026 20:13:34 +0000

The intent of the new vma_flags_t API is to try to perform constant-folding
where vm_flags_t also would have done so.

That is, if the aggregate result of VMA flags API operations ultimately
result in a compile-time available constant value, the compiler should
generate code against that constant with no runtime impact.

However it turns out that GCC has issues with doing this in many cases,
and clang in some.

So introduce a helper to perform unroll-hinted iteration of VMA flag system
words, for_each_vma_flag_word(), and utilise this in every helper that
compilation tests have demonstrated issues with.

Additionally, ensure inlining on helpers which are sensitive to this with
__always_inline.

Extensive testing was done, ensuring both correctness and constant-folding
behaviour:

            | Folds, 1 word | Folds, 2 words | Full build  |      | Boot +
            | -O2  -Os  DBG | -O2  -Os  DBG  | def  allmod | Size | tests
============+===============+================+=============+======+========
x86-64      |  Y    Y    Y  |  Y    Y    Y   |  Y     Y    |  Y   |    Y
arm64       |  Y    Y    Y  |  Y    Y    Y   |  Y     d    |  Y   |    -
riscv64     |  Y    Y    Y  |  b    b    b   |  e     -    |  -   |    -
ppc64le     |  Y    Y    Y  |  Y    Y    Y   |  -     -    |  -   |    -
s390x       |  Y    Y    Y  |  c    c    c   |  -     -    |  -   |    -
loongarch64 |  a    Y    a  |  b    b    b   |  -     -    |  -   |    -
i386        |  Y    -    -  |  Y    -    -   |  Y     -    |  -   |    -

Y = folds / builds clean / tests pass with every compiler tested
    (GCC >= 11 and clang 23)
- = not tested
a = folds, but GCC 15.3 keeps one dead stack store when returning
    __VMA_UFFD_FLAGS from a function. Other compilers fold cleanly.
b = folds when inlined into the user, but GCC adds a stack frame and
    canary to any function returning a 2 word struct by value, and
    vma_flags_clear_all()/vma_overwrite_flags() become memset()
c = folds, but GCC 13.5 leaves an unused stack frame in functions
    returning a mk_vma_flags_from_masks() result; other compilers fold
    cleanly
d = build error in myri10ge only (GCC 16.2, the only compiler tried),
    the same build error occurs without this patch
e = builds clean, but the only config built was nommu_virt_defconfig

bloat-o-meter on vmlinux, this patch against the previous one in the
series:

  x86-64 defconfig, GCC 16.2           +72 bytes
  x86-64 defconfig, GCC 11.5            -3 bytes
  x86-64 defconfig, clang 23            -4 bytes
  arm64 defconfig, GCC 16.2            +37 bytes
  arm64 defconfig, clang 23             +7 bytes
  x86-64 debug, GCC 16.2               +66 bytes
  x86-64 debug, GCC 16.2, two words -25011 bytes

Going from one word to two costs 36,874 bytes without this patch and 11,863
bytes with it (x86-64 debug, GCC 16.2).

Also update the userland VMA tests to reflect the change.

Link: https://patch.msgid.link/20261207-fix-gcc-vma-flags-folding-v1-2-fe21254695c2@kernel.org
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Jann Horn <jannh@google.com>
Cc: Paul Walmsley <pjw@kernel.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>
Cc: Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>
Cc: Nathan Chancellor <nathan@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>
Cc: Bill Wendling <morbo@google.com>
Cc: Justin Stitt <justinstitt@google.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: Andrii Nakryiko <andrii.nakryiko@gmail.com>

 include/linux/mm.h              |  101 ++++++++++++++++++++----------
 include/linux/mm_types.h        |   13 +++
 include/linux/userfaultfd_k.h   |   24 +++----
 mm/vma.h                        |    2 
 tools/testing/vma/include/dup.h |   93 +++++++++++++++++++--------
 5 files changed, 161 insertions(+), 72 deletions(-)

--- a/include/linux/mm.h~mm-vma-ensure-constant-folding-of-vma-flag-operations
+++ a/include/linux/mm.h
@@ -971,8 +971,8 @@ static inline void vma_init(struct vm_ar
 }
 
 /* Use when VMA is not part of the VMA tree and needs no locking */
-static inline void vm_flags_init(struct vm_area_struct *vma,
-				 vm_flags_t flags)
+static __always_inline void vm_flags_init(struct vm_area_struct *vma,
+		vm_flags_t flags)
 {
 	VM_WARN_ON_ONCE(!pgtable_supports_soft_dirty() && (flags & VM_SOFTDIRTY));
 	vma_flags_clear_all(&vma->flags);
@@ -1011,8 +1011,8 @@ static inline void vm_flags_clear(struct
  * Use only if VMA is not part of the VMA tree or has no other users and
  * therefore needs no locking.
  */
-static inline void __vm_flags_mod(struct vm_area_struct *vma,
-				  vm_flags_t set, vm_flags_t clear)
+static __always_inline void __vm_flags_mod(struct vm_area_struct *vma,
+		vm_flags_t set, vm_flags_t clear)
 {
 	vm_flags_init(vma, (vma->vm_flags | set) & ~clear);
 }
@@ -1078,7 +1078,11 @@ static __always_inline int vma_flags_cou
 {
 	const unsigned long *bitmap = flags->__vma_flags;
 
-	return bitmap_weight(bitmap, NUM_VMA_FLAG_BITS);
+	int i, count = 0;
+
+	for_each_vma_flag_word(i)
+		count += hweight_long(bitmap[i]);
+	return count;
 }
 
 /*
@@ -1106,7 +1110,10 @@ static __always_inline vma_flags_t vma_f
 	const unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_and = to_and.__vma_flags;
 
-	bitmap_and(bitmap_dst, bitmap, bitmap_to_and, NUM_VMA_FLAG_BITS);
+	int i;
+
+	for_each_vma_flag_word(i)
+		bitmap_dst[i] = bitmap[i] & bitmap_to_and[i];
 	return dst;
 }
 
@@ -1127,7 +1134,12 @@ static __always_inline bool vma_flags_te
 	const unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_test = to_test.__vma_flags;
 
-	return bitmap_intersects(bitmap_to_test, bitmap, NUM_VMA_FLAG_BITS);
+	unsigned long acc = 0;
+	int i;
+
+	for_each_vma_flag_word(i)
+		acc |= bitmap[i] & bitmap_to_test[i];
+	return acc;
 }
 
 /*
@@ -1145,7 +1157,12 @@ static __always_inline bool vma_flags_te
 	const unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_test = to_test.__vma_flags;
 
-	return bitmap_subset(bitmap_to_test, bitmap, NUM_VMA_FLAG_BITS);
+	unsigned long acc = 0;
+	int i;
+
+	for_each_vma_flag_word(i)
+		acc |= bitmap_to_test[i] & ~bitmap[i];
+	return !acc;
 }
 
 /*
@@ -1171,7 +1188,17 @@ static __always_inline bool vma_flags_te
 static __always_inline bool vma_flags_test_single_mask(const vma_flags_t *flags,
 		vma_flags_t flagmask)
 {
-	VM_WARN_ON_ONCE(vma_flags_count(&flagmask) > 1);
+	unsigned long seen = 0;
+	bool many = false;
+	int i;
+
+	for_each_vma_flag_word(i) {
+		const unsigned long w = flagmask.__vma_flags[i];
+
+		many |= (w & (w - 1)) || (w && seen);
+		seen |= w;
+	}
+	VM_WARN_ON_ONCE(many);
 
 	return vma_flags_test_any_mask(flags, flagmask);
 }
@@ -1183,7 +1210,10 @@ static __always_inline void vma_flags_se
 	unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_set = to_set.__vma_flags;
 
-	bitmap_or(bitmap, bitmap, bitmap_to_set, NUM_VMA_FLAG_BITS);
+	int i;
+
+	for_each_vma_flag_word(i)
+		bitmap[i] |= bitmap_to_set[i];
 }
 
 /*
@@ -1200,6 +1230,7 @@ static __always_inline vma_flags_t __mk_
 	vma_flags_t flags = EMPTY_VMA_FLAGS;
 	size_t i;
 
+	unrolled_full
 	for (i = 0; i < count; i++)
 		vma_flags_set_mask(&flags, masks[i]);
 	return flags;
@@ -1225,7 +1256,10 @@ static __always_inline void vma_flags_cl
 	unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_clear = to_clear.__vma_flags;
 
-	bitmap_andnot(bitmap, bitmap, bitmap_to_clear, NUM_VMA_FLAG_BITS);
+	int i;
+
+	for_each_vma_flag_word(i)
+		bitmap[i] &= ~bitmap_to_clear[i];
 }
 
 /*
@@ -1248,7 +1282,10 @@ static __always_inline vma_flags_t vma_f
 	const unsigned long *bitmap = flags->__vma_flags;
 	unsigned long *bitmap_dst = dst.__vma_flags;
 
-	bitmap_xor(bitmap_dst, bitmap, bitmap_other, NUM_VMA_FLAG_BITS);
+	int i;
+
+	for_each_vma_flag_word(i)
+		bitmap_dst[i] = bitmap[i] ^ bitmap_other[i];
 	return dst;
 }
 
@@ -1422,7 +1459,7 @@ static __always_inline bool vma_test_ato
  * Overwrite the VMA's flags with new ones, preserving atomic VMA flags in the
  * process. The write is done once and once only.
  */
-static inline void vma_overwrite_flags(struct vm_area_struct *vma,
+static __always_inline void vma_overwrite_flags(struct vm_area_struct *vma,
 		vma_flags_t new_flags)
 {
 	vma_flags_t atomic;
@@ -1561,7 +1598,7 @@ static inline bool vma_is_initial_stack(
 		vma->vm_end >= vma->vm_mm->start_stack;
 }
 
-static inline bool vma_flags_can_grow(const vma_flags_t *flags)
+static __always_inline bool vma_flags_can_grow(const vma_flags_t *flags)
 {
 	if (vma_flags_test_single_mask(flags, VMA_GROWSUP))
 		return true;
@@ -1571,12 +1608,12 @@ static inline bool vma_flags_can_grow(co
 	return false;
 }
 
-static inline bool vma_can_grow(const struct vm_area_struct *vma)
+static __always_inline bool vma_can_grow(const struct vm_area_struct *vma)
 {
 	return vma_flags_can_grow(&vma->flags);
 }
 
-static inline bool vma_is_temporary_stack(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_temporary_stack(const struct vm_area_struct *vma)
 {
 	if (!vma_can_grow(vma))
 		return false;
@@ -1604,12 +1641,12 @@ static inline bool vma_is_accessible(con
 	return vma->vm_flags & VM_ACCESS_FLAGS;
 }
 
-static inline bool is_shared_maywrite(const vma_flags_t *flags)
+static __always_inline bool is_shared_maywrite(const vma_flags_t *flags)
 {
 	return vma_flags_test_all(flags, VMA_SHARED_BIT, VMA_MAYWRITE_BIT);
 }
 
-static inline bool vma_is_shared_maywrite(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_shared_maywrite(const struct vm_area_struct *vma)
 {
 	return is_shared_maywrite(&vma->flags);
 }
@@ -1621,7 +1658,7 @@ static inline bool vma_is_shared_maywrit
  *
  * Returns: true if the flags indicate a hugetlb mapping, false otherwise.
  */
-static inline bool vma_flags_is_hugetlb(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_hugetlb(const vma_flags_t *flags)
 {
 	return IS_ENABLED(CONFIG_HUGETLB_PAGE) &&
 	       vma_flags_test(flags, VMA_HUGETLB_BIT);
@@ -1633,7 +1670,7 @@ static inline bool vma_flags_is_hugetlb(
  *
  * Returns: true if @vma is a hugetlb mapping, false otherwise.
  */
-static inline bool vma_is_hugetlb(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_hugetlb(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_hugetlb(&vma->flags);
 }
@@ -1654,7 +1691,7 @@ static inline bool vma_is_hugetlb(const
  *
  * Returns: true if the flags indicate an mm-managed mapping.
  */
-static inline bool vma_flags_is_mm_managed(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_mm_managed(const vma_flags_t *flags)
 {
 	return !vma_flags_test_any(flags, VMA_PFNMAP_BIT, VMA_MIXEDMAP_BIT);
 }
@@ -1667,7 +1704,7 @@ static inline bool vma_flags_is_mm_manag
  *
  * Returns: true if the VMA is mm-managed.
  */
-static inline bool vma_is_mm_managed(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_mm_managed(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_mm_managed(&vma->flags);
 }
@@ -1683,7 +1720,7 @@ static inline bool vma_is_mm_managed(con
  *
  * Returns: true if the flags indicate a fixed mapping.
  */
-static inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags)
 {
 	/*
 	 * VMA_PFNMAP_BIT should imply VMA_DONTEXPAND_BIT, but some callers set
@@ -1701,7 +1738,7 @@ static inline bool vma_flags_is_fixed_ma
  *
  * Returns: true if the VMA maps a fixed mapping.
  */
-static inline bool vma_is_fixed_mapping(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_fixed_mapping(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_fixed_mapping(&vma->flags);
 }
@@ -1726,7 +1763,7 @@ static inline bool vma_is_fixed_mapping(
  *
  * Returns: true if the flags imply an mm-backed mapping, otherwise false.
  */
-static inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
 {
 	/* hugetlb is a fixed mapping, but core mm owns it entirely. */
 	if (vma_flags_is_hugetlb(flags))
@@ -1749,7 +1786,7 @@ static inline bool vma_flags_is_mm_backe
  *
  * Returns: true if the VMA is mm-backed, otherwise false.
  */
-static inline bool vma_is_mm_backed(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_mm_backed(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_mm_backed(&vma->flags);
 }
@@ -1760,7 +1797,7 @@ static inline bool vma_is_mm_backed(cons
  * @flags: The VMA flags to test.
  * Returns: true if the flags permit merging, false otherwise.
  */
-static inline bool vma_flags_can_merge(const vma_flags_t *flags)
+static __always_inline bool vma_flags_can_merge(const vma_flags_t *flags)
 {
 	/*
 	 * VMA merging assumes that a VMA's flags and fields completely describe
@@ -1786,7 +1823,7 @@ static inline bool vma_flags_can_merge(c
  * @vma: The VMA to test.
  * Returns: true if the flags permit merging, otherwise false.
  */
-static inline bool vma_can_merge(const struct vm_area_struct *vma)
+static __always_inline bool vma_can_merge(const struct vm_area_struct *vma)
 {
 	return vma_flags_can_merge(&vma->flags);
 }
@@ -2528,7 +2565,7 @@ void unpin_folios(struct folio **folios,
  *
  * Returns: true if the flags indicate a CoW mapping, otherwise false.
  */
-static inline bool vma_flags_is_cow_mapping(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_cow_mapping(const vma_flags_t *flags)
 {
 	return vma_flags_test(flags, VMA_MAYWRITE_BIT) &&
 		!vma_flags_test(flags, VMA_SHARED_BIT);
@@ -2542,7 +2579,7 @@ static inline bool vma_flags_is_cow_mapp
  *
  * Returns: true if the VMA is a CoW mapping, otherwise false.
  */
-static inline bool vma_is_cow_mapping(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_cow_mapping(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_cow_mapping(&vma->flags);
 }
@@ -2556,7 +2593,7 @@ static inline bool vma_is_cow_mapping(co
  * Returns: true if the VMA descriptor describes a CoW mapping, otherwise
  * false.
  */
-static inline bool vma_desc_is_cow_mapping(struct vm_area_desc *desc)
+static __always_inline bool vma_desc_is_cow_mapping(struct vm_area_desc *desc)
 {
 	return vma_flags_is_cow_mapping(&desc->vma_flags);
 }
@@ -2575,7 +2612,7 @@ static inline bool is_nommu_shared_mappi
 	return flags & (VM_MAYSHARE | VM_MAYOVERLAY);
 }
 
-static inline bool is_nommu_shared_vma_flags(const vma_flags_t *flags)
+static __always_inline bool is_nommu_shared_vma_flags(const vma_flags_t *flags)
 {
 	return vma_flags_test_any(flags, VMA_MAYSHARE_BIT, VMA_MAYOVERLAY_BIT);
 }
--- a/include/linux/mm_types.h~mm-vma-ensure-constant-folding-of-vma-flag-operations
+++ a/include/linux/mm_types.h
@@ -20,6 +20,7 @@
 #include <linux/seqlock.h>
 #include <linux/percpu_counter.h>
 #include <linux/types.h>
+#include <linux/unroll.h>
 #include <linux/futex_types.h>
 #include <linux/rseq_types.h>
 #include <linux/bitmap.h>
@@ -892,6 +893,11 @@ struct mmap_action {
  * accessed via vma_flags_xxx() helper functions.
  */
 #define NUM_VMA_FLAG_BITS BITS_PER_LONG
+#define NUM_VMA_FLAG_WORDS BITS_TO_LONGS(NUM_VMA_FLAG_BITS)
+/* Iterate over VMA flag system words, unrolled to permit constant-folding. */
+#define for_each_vma_flag_word(i) \
+	unrolled_full \
+	for (i = 0; i < NUM_VMA_FLAG_WORDS; i++)
 typedef struct {
 	DECLARE_BITMAP(__vma_flags, NUM_VMA_FLAG_BITS);
 } vma_flags_t;
@@ -903,7 +909,12 @@ static __always_inline bool vma_flags_em
 {
 	const unsigned long *bitmap = flags->__vma_flags;
 
-	return bitmap_empty(bitmap, NUM_VMA_FLAG_BITS);
+	unsigned long acc = 0;
+	int i;
+
+	for_each_vma_flag_word(i)
+		acc |= bitmap[i];
+	return !acc;
 }
 
 /*
--- a/include/linux/userfaultfd_k.h~mm-vma-ensure-constant-folding-of-vma-flag-operations
+++ a/include/linux/userfaultfd_k.h
@@ -187,29 +187,29 @@ static inline bool uffd_disable_huge_pmd
  * and pollute the tracked working set, so each page must be populated by its
  * own fault.
  */
-static inline bool uffd_disable_fault_around(struct vm_area_struct *vma)
+static __always_inline bool uffd_disable_fault_around(struct vm_area_struct *vma)
 {
 	return vma_test_any_mask(vma,
 		mk_vma_flags_from_masks(VMA_UFFD_WP, VMA_UFFD_RWP,
 					VMA_UFFD_MINOR));
 }
 
-static inline bool userfaultfd_missing(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_missing(struct vm_area_struct *vma)
 {
 	return vma_test_any_mask(vma, VMA_UFFD_MISSING);
 }
 
-static inline bool userfaultfd_wp(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_wp(struct vm_area_struct *vma)
 {
 	return vma_test_single_mask(vma, VMA_UFFD_WP);
 }
 
-static inline bool userfaultfd_minor(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_minor(struct vm_area_struct *vma)
 {
 	return vma_test_any_mask(vma, VMA_UFFD_MINOR);
 }
 
-static inline bool userfaultfd_rwp(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_rwp(struct vm_area_struct *vma)
 {
 	/*
 	 * Callers gate PAGE_NONE usage on this; PAGE_NONE is a BUILD_BUG()
@@ -249,7 +249,7 @@ static inline bool userfaultfd_huge_pmd_
 	return userfaultfd_rwp(vma) && pmd_uffd(pmd);
 }
 
-static inline bool userfaultfd_armed(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_armed(struct vm_area_struct *vma)
 {
 	return vma_test_any_mask(vma, __VMA_UFFD_FLAGS);
 }
@@ -344,22 +344,22 @@ static inline bool is_mergeable_vm_userf
 	return true;
 }
 
-static inline bool userfaultfd_missing(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_missing(struct vm_area_struct *vma)
 {
 	return false;
 }
 
-static inline bool userfaultfd_wp(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_wp(struct vm_area_struct *vma)
 {
 	return false;
 }
 
-static inline bool userfaultfd_minor(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_minor(struct vm_area_struct *vma)
 {
 	return false;
 }
 
-static inline bool userfaultfd_rwp(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_rwp(struct vm_area_struct *vma)
 {
 	return false;
 }
@@ -393,7 +393,7 @@ static inline bool userfaultfd_huge_pmd_
 	return false;
 }
 
-static inline bool userfaultfd_armed(struct vm_area_struct *vma)
+static __always_inline bool userfaultfd_armed(struct vm_area_struct *vma)
 {
 	return false;
 }
@@ -451,7 +451,7 @@ static inline void userfaultfd_unmap_abo
 {
 }
 
-static inline bool uffd_disable_fault_around(struct vm_area_struct *vma)
+static __always_inline bool uffd_disable_fault_around(struct vm_area_struct *vma)
 {
 	return false;
 }
--- a/mm/vma.h~mm-vma-ensure-constant-folding-of-vma-flag-operations
+++ a/mm/vma.h
@@ -647,7 +647,7 @@ static inline bool is_data_mapping(vm_fl
 	return (flags & (VM_WRITE | VM_SHARED | VM_STACK)) == VM_WRITE;
 }
 
-static inline bool is_data_mapping_vma_flags(const vma_flags_t *vma_flags)
+static __always_inline bool is_data_mapping_vma_flags(const vma_flags_t *vma_flags)
 {
 	return vma_flags_test(vma_flags, VMA_WRITE_BIT) &&
 		!vma_flags_test_any(vma_flags, VMA_SHARED_BIT, VMA_STACK_BIT);
--- a/tools/testing/vma/include/dup.h~mm-vma-ensure-constant-folding-of-vma-flag-operations
+++ a/tools/testing/vma/include/dup.h
@@ -445,6 +445,12 @@ struct vma_iterator {
 #define DECLARE_BITMAP(name, bits) \
 	unsigned long name[BITS_TO_LONGS(bits)]
 
+#define NUM_VMA_FLAG_WORDS BITS_TO_LONGS(NUM_VMA_FLAG_BITS)
+/* Iterate over VMA flag system words, unrolled to permit constant-folding. */
+#define for_each_vma_flag_word(i) \
+	unrolled_full \
+	for (i = 0; i < NUM_VMA_FLAG_WORDS; i++)
+
 #define EMPTY_VMA_FLAGS ((vma_flags_t){ })
 
 #define MAPCOUNT_ELF_CORE_MARGIN	(5)
@@ -454,7 +460,12 @@ static __always_inline bool vma_flags_em
 {
 	const unsigned long *bitmap = flags->__vma_flags;
 
-	return bitmap_empty(bitmap, NUM_VMA_FLAG_BITS);
+	unsigned long acc = 0;
+	int i;
+
+	for_each_vma_flag_word(i)
+		acc |= bitmap[i];
+	return !acc;
 }
 
 /* What action should be taken after an .mmap_prepare call is complete? */
@@ -890,8 +901,8 @@ static __always_inline void vma_flags_se
 }
 
 /* Use when VMA is not part of the VMA tree and needs no locking */
-static inline void vm_flags_init(struct vm_area_struct *vma,
-				 vm_flags_t flags)
+static __always_inline void vm_flags_init(struct vm_area_struct *vma,
+		vm_flags_t flags)
 {
 	vma_flags_clear_all(&vma->flags);
 	vma_flags_overwrite_word(&vma->flags, flags);
@@ -945,7 +956,11 @@ static __always_inline int vma_flags_cou
 {
 	const unsigned long *bitmap = flags->__vma_flags;
 
-	return bitmap_weight(bitmap, NUM_VMA_FLAG_BITS);
+	int i, count = 0;
+
+	for_each_vma_flag_word(i)
+		count += hweight_long(bitmap[i]);
+	return count;
 }
 
 static __always_inline bool vma_flags_test(const vma_flags_t *flags,
@@ -963,8 +978,10 @@ static __always_inline vma_flags_t vma_f
 	unsigned long *bitmap_dst = dst.__vma_flags;
 	const unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_and = to_and.__vma_flags;
+	int i;
 
-	bitmap_and(bitmap_dst, bitmap, bitmap_to_and, NUM_VMA_FLAG_BITS);
+	for_each_vma_flag_word(i)
+		bitmap_dst[i] = bitmap[i] & bitmap_to_and[i];
 	return dst;
 }
 
@@ -976,8 +993,12 @@ static __always_inline bool vma_flags_te
 {
 	const unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_test = to_test.__vma_flags;
+	unsigned long acc = 0;
+	int i;
 
-	return bitmap_intersects(bitmap_to_test, bitmap, NUM_VMA_FLAG_BITS);
+	for_each_vma_flag_word(i)
+		acc |= bitmap[i] & bitmap_to_test[i];
+	return acc;
 }
 
 #define vma_flags_test_any(flags, ...) \
@@ -988,8 +1009,12 @@ static __always_inline bool vma_flags_te
 {
 	const unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_test = to_test.__vma_flags;
+	unsigned long acc = 0;
+	int i;
 
-	return bitmap_subset(bitmap_to_test, bitmap, NUM_VMA_FLAG_BITS);
+	for_each_vma_flag_word(i)
+		acc |= bitmap_to_test[i] & ~bitmap[i];
+	return !acc;
 }
 
 #define vma_flags_test_all(flags, ...) \
@@ -998,7 +1023,17 @@ static __always_inline bool vma_flags_te
 static __always_inline bool vma_flags_test_single_mask(const vma_flags_t *flags,
 						vma_flags_t flagmask)
 {
-	VM_WARN_ON_ONCE(vma_flags_count(&flagmask) > 1);
+	unsigned long seen = 0;
+	bool many = false;
+	int i;
+
+	for_each_vma_flag_word(i) {
+		const unsigned long w = flagmask.__vma_flags[i];
+
+		many |= (w & (w - 1)) || (w && seen);
+		seen |= w;
+	}
+	VM_WARN_ON_ONCE(many);
 
 	return vma_flags_test_any_mask(flags, flagmask);
 }
@@ -1007,8 +1042,10 @@ static __always_inline void vma_flags_se
 {
 	unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_set = to_set.__vma_flags;
+	int i;
 
-	bitmap_or(bitmap, bitmap, bitmap_to_set, NUM_VMA_FLAG_BITS);
+	for_each_vma_flag_word(i)
+		bitmap[i] |= bitmap_to_set[i];
 }
 
 #define vma_flags_set(flags, ...) \
@@ -1018,8 +1055,10 @@ static __always_inline void vma_flags_cl
 {
 	unsigned long *bitmap = flags->__vma_flags;
 	const unsigned long *bitmap_to_clear = to_clear.__vma_flags;
+	int i;
 
-	bitmap_andnot(bitmap, bitmap, bitmap_to_clear, NUM_VMA_FLAG_BITS);
+	for_each_vma_flag_word(i)
+		bitmap[i] &= ~bitmap_to_clear[i];
 }
 
 #define vma_flags_clear(flags, ...) \
@@ -1032,8 +1071,10 @@ static __always_inline vma_flags_t vma_f
 	const unsigned long *bitmap_other = flags_other->__vma_flags;
 	const unsigned long *bitmap = flags->__vma_flags;
 	unsigned long *bitmap_dst = dst.__vma_flags;
+	int i;
 
-	bitmap_xor(bitmap_dst, bitmap, bitmap_other, NUM_VMA_FLAG_BITS);
+	for_each_vma_flag_word(i)
+		bitmap_dst[i] = bitmap[i] ^ bitmap_other[i];
 	return dst;
 }
 
@@ -1107,8 +1148,8 @@ static __always_inline void vma_clear_fl
  * Overwrite the VMA's flags with new ones, preserving atomic VMA flags in the
  * process. The write is done once and once only.
  */
-static inline void vma_overwrite_flags(struct vm_area_struct *vma,
-				       vma_flags_t new_flags)
+static __always_inline void vma_overwrite_flags(struct vm_area_struct *vma,
+		vma_flags_t new_flags)
 {
 	vma_flags_t atomic;
 
@@ -1175,23 +1216,23 @@ static __always_inline void vma_desc_cle
 #define vma_desc_clear_flags(desc, ...) \
 	vma_desc_clear_flags_mask(desc, mk_vma_flags(__VA_ARGS__))
 
-static inline bool is_shared_maywrite(const vma_flags_t *flags)
+static __always_inline bool is_shared_maywrite(const vma_flags_t *flags)
 {
 	return vma_flags_test_all(flags, VMA_SHARED_BIT, VMA_MAYWRITE_BIT);
 }
 
-static inline bool vma_is_shared_maywrite(struct vm_area_struct *vma)
+static __always_inline bool vma_is_shared_maywrite(struct vm_area_struct *vma)
 {
 	return is_shared_maywrite(&vma->flags);
 }
 
-static inline bool vma_flags_is_cow_mapping(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_cow_mapping(const vma_flags_t *flags)
 {
 	return vma_flags_test(flags, VMA_MAYWRITE_BIT) &&
 		!vma_flags_test(flags, VMA_SHARED_BIT);
 }
 
-static inline bool vma_is_cow_mapping(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_cow_mapping(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_cow_mapping(&vma->flags);
 }
@@ -1684,17 +1725,17 @@ static inline bool file_is_dev_zero(cons
 	return file && file->f_op == &zero_fops;
 }
 
-static inline bool vma_flags_is_mm_managed(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_mm_managed(const vma_flags_t *flags)
 {
 	return !vma_flags_test_any(flags, VMA_PFNMAP_BIT, VMA_MIXEDMAP_BIT);
 }
 
-static inline bool vma_is_mm_managed(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_mm_managed(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_mm_managed(&vma->flags);
 }
 
-static inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_fixed_mapping(const vma_flags_t *flags)
 {
 	/*
 	 * VMA_PFNMAP_BIT should imply VMA_DONTEXPAND_BIT, but some callers set
@@ -1703,18 +1744,18 @@ static inline bool vma_flags_is_fixed_ma
 	return vma_flags_test_any(flags, VMA_PFNMAP_BIT, VMA_DONTEXPAND_BIT);
 }
 
-static inline bool vma_is_fixed_mapping(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_fixed_mapping(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_fixed_mapping(&vma->flags);
 }
 
-static inline bool vma_flags_is_hugetlb(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_hugetlb(const vma_flags_t *flags)
 {
 	return IS_ENABLED(CONFIG_HUGETLB_PAGE) &&
 	       vma_flags_test(flags, VMA_HUGETLB_BIT);
 }
 
-static inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
+static __always_inline bool vma_flags_is_mm_backed(const vma_flags_t *flags)
 {
 	/* hugetlb is a fixed mapping, but core mm owns it entirely. */
 	if (vma_flags_is_hugetlb(flags))
@@ -1729,12 +1770,12 @@ static inline bool vma_flags_is_mm_backe
 	return vma_flags_is_mm_managed(flags) && !vma_flags_is_fixed_mapping(flags);
 }
 
-static inline bool vma_is_mm_backed(const struct vm_area_struct *vma)
+static __always_inline bool vma_is_mm_backed(const struct vm_area_struct *vma)
 {
 	return vma_flags_is_mm_backed(&vma->flags);
 }
 
-static inline bool vma_flags_can_merge(const vma_flags_t *flags)
+static __always_inline bool vma_flags_can_merge(const vma_flags_t *flags)
 {
 	/*
 	 * VMA merging assumes that a VMA's flags and fields completely describe
@@ -1755,7 +1796,7 @@ static inline bool vma_flags_can_merge(c
 	return !vma_flags_is_hugetlb(flags);
 }
 
-static inline bool vma_can_merge(const struct vm_area_struct *vma)
+static __always_inline bool vma_can_merge(const struct vm_area_struct *vma)
 {
 	return vma_flags_can_merge(&vma->flags);
 }
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-vma-predicate-vma_assert_stabilised-on-config_debug_vm.patch
mm-only-assert-mmap-locks-if-config_debug_vm-or-lockdep-is-set.patch
mm-only-assert-vma-locks-if-config_debug_vm-is-set.patch
mm-convert-warn_on_onces-to-vm_warn_on_once-in-vma-lock-code.patch
mm-madvise-zap-markers-from-guard-regions.patch
xen-privcmd-convert-mmap-hook-to-mmap_prepare.patch
kvm-ppc-book3s-convert-spapr-tce-mmap-hook-to-mmap_prepare.patch
mshv_vtl-convert-mmap-hooks-to-mmap_prepare.patch
x86-sgx-convert-vepc-mmap-hook-to-mmap_prepare.patch
udf-convert-mmap-hook-to-mmap_prepare.patch
xen-convert-xenstore-interface-mmap-hooks-to-mmap_prepare.patch
soc-aspeed-convert-lpc-and-p2a-control-mmap-hooks-to-mmap_prepare.patch
soc-qcom-rmtfs_mem-convert-mmap-hook-to-mmap_prepare.patch
tee-convert-shm-mmap-hook-to-mmap_prepare.patch
misc-bcm-vk-convert-mmap-hook-to-mmap_prepare.patch
ptp-vmclock-convert-mmap-hook-to-mmap_prepare.patch
vhost-vdpa-convert-mmap-hook-to-mmap_prepare.patch
mm-vma-error-out-on-invalid-bounds-in-unmapped_area_topdown.patch
mm-vma-lock-vmas-before-taking-mm_all_locks_mutex.patch
coda-never-point-a-files-f_mapping-at-a-containers-mapping.patch
fs-proc-task_mmu-write-protect-only-with-ptrace-attach.patch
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
mm-vma-fix-mk_vma_flags-failing-to-constant-fold.patch
mm-vma-ensure-constant-folding-of-vma-flag-operations.patch

