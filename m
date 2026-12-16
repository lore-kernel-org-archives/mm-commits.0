Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381314;
	b=NgrYGZuo71HCNC7cxrpOpiewA0kH2xdm+Y8ls8FbKB1AE0gCSJn++b+189PqxF3F9lNj
	 OkBJsJ47jxEjgCgyHUs65mNOsBsWy9/oWZ7feHOnbg3pD4YuJ8J7MF9Y5v1vN29KSFYU2
	 3I64nD2uGwwJxFnloIhbabP1wYTQvvr9ullkVJLwhdExkb6EWywhqUj5qiXFTkfkbV8EJ
	 SBR1dhrSQD9RyC2s6nycJcCrWZP1ehPkEnTiPddnP1vzXeAz8xjqmPmR4WIvLJvs9HcZs
	 3LvzSbH6jcdK7aZFBPbVuRP8YQ1Y1EOyW5i6Vjyz/aPMIOIHMfmk1OkGGlMGZ3kvZPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381314;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=jCtZ337R0ErJ+nF7Y8llnzwcmwPnl3Jy/+vcJtk6m8s=;
	b=DhgABMxx35ggJN3jnrX3B8Lg9bb/uipqh10iei6xRmgbi6tUOabP38tOl1ARnQDAB0ov
	 Okj8z8YQvDPhX10MMh69x/xD06Gb62vH0YTPwbNzY8/W4qFMEvaZhQb9q0wCh+jzQGYzv
	 vF6Z9RXdVdUfcQQu8WY+Bndn8W4Cy8YnKVIfdNPn542huANDjo8OsKi5KkVxId2FuoEYA
	 zkE/EBq3/PlUSOs2Co2rG7IzpbFCREvzJxYdMkp7hxNv3fp92WSKkYdtTJTzMJ+LD6v+N
	 2ZY6hr+zhUgCkU5TSFHO55gqsokGkNQXDDYT2Y9Izc0ymzgTSofKy4bJOM8s5sdH0ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Q26Qv+kq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66130606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Q26Qv+kq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22A161F01565;
	Wed, 16 Dec 2026 00:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381314;
	bh=jCtZ337R0ErJ+nF7Y8llnzwcmwPnl3Jy/+vcJtk6m8s=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Q26Qv+kq46yeYaMkhAbqulqFrTmgEWmg3VXcNr60wMiI3sn1iGHmwyY3ztHSUVz8H
	 euhBUJTiWbk6YupC7jKHz3w4KT20K7YbqQ9VJ8KP+zxYOVODWXPJIgT7o0IfJmSn9N
	 I7QlVmxeHwwlag9fzdG8Gal3dip3IxE8Ep/hgKr4=
Date: Tue, 15 Dec 2026 16:35:13 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	shakeel.butt@linux.dev,rppt@kernel.org,pjw@kernel.org,pfalcato@suse.de,
	peterx@redhat.com,palmer@dabbelt.com,ndesaulniers@google.com,
	nathan@kernel.org,morbo@google.com,mhocko@suse.com,liam@infradead.org,
	justinstitt@google.com,jannh@google.com,david@kernel.org,
	aou@eecs.berkeley.edu,andrii.nakryiko@gmail.com,alex@ghiti.fr,ljs@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
References: <20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org>
Subject: [merged mm-stable] mm-vma-fix-mk_vma_flags-failing-to-constant-fold.patch removed from -mm tree
Message-Id: <20261216003514.22A161F01565@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vma: fix mk_vma_flags() failing to constant-fold
has been removed from the -mm tree.  Its filename was
     mm-vma-fix-mk_vma_flags-failing-to-constant-fold.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: mm/vma: fix mk_vma_flags() failing to constant-fold
Date: Mon, 07 Dec 2026 20:13:33 +0000

Patch series "mm/vma: ensure VMA flag operations are constant-folded".

The vma_flags_t helpers are intended to generate the same code as the
vm_flags_t bitwise operations they replace, that is, operations on
compile-time constant flags should result in constants in the generated
code.

Andrii reported [0] that GCC does not do this for mk_vma_flags(), instead
constructing the flags on the stack at runtime. clang does the same in some
cases.

Patch 1 fixes this, and patch 2 does the same for every other VMA flag
helper found to have the same problem, also ensuring that they fold should
vma_flags_t ever grow beyond a single system word.

Patch 1 has a Fixes tag but intentionally no Cc: stable - the generated
code is larger and slower than intended but is correct, and there is no
measured user-visible impact, so this does not meet the bar for stable.

With the series applied:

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
a = folds, but GCC 15.3 leaves a dead stack store in one case
b = folds only where inlined into the user
c = folds, but GCC 13.5 leaves an unused stack frame in some cases
d = build error in myri10ge only, which also occurs without this series
e = builds clean, but only nommu_virt_defconfig was built

See patch 2 for details of each.

An x86-64 defconfig vmlinux shrinks by around 5 KB with GCC 16.2 and 8 KB
with GCC 11.5, with clang and arm64 changing by less than 500 bytes.


This patch (of 2):

The intent of the new VMA flags helpers is that they are equivalent to the
legacy VMA flags interface, i.e. when establishing a constant flag mask,
that the compiler generate a constant value in the assembly.

This, however, is unfortunately broken in some versions of GCC where
arch___set_bit() does a memory clobber which can result in generated
instructions.

Additionally, GCC does not reliably unroll the loop in __mk_vma_flags(),
which prevents constant-folding regardless of architecture.

clang is also affected, though to a lesser degree, primarily when
CONFIG_CC_OPTIMIZE_FOR_SIZE is set.

Force both the loop unrolling in __mk_vma_flags() and the use of the
generic bit setting API in vma_flags_set_flag() to ensure GCC does the
right thing under these circumstances.

After this patch:

            | Folds         | Full build  |      | Boot +
            | -O2  -Os  DBG | def  allmod | Size | tests
============+===============+=============+======+========
x86-64      |  Y    Y    Y  |  Y     Y    |  Y   |    Y
arm64       |  Y    Y    Y  |  Y     a    |  Y   |    -
riscv64     |  Y    Y    Y  |  -     -    |  -   |    -
ppc64le     |  Y    Y    Y  |  -     -    |  -   |    -
s390x       |  Y    Y    Y  |  -     -    |  -   |    -
loongarch64 |  Y    Y    Y  |  -     -    |  -   |    -
i386        |  Y    -    -  |  Y     -    |  -   |    -

Y = mk_vma_flags()/append_vma_flags() of constant bits folds / builds
    clean / tests pass with every compiler tested (GCC >= 11 and clang 23)
- = not tested
a = build error in myri10ge only (GCC 16.2, the only compiler tried),
    the same build error occurs without this patch

bloat-o-meter on defconfig vmlinux:

  x86-64, GCC 11.5  -8254 bytes
  x86-64, GCC 15.3  -4986 bytes
  x86-64, GCC 16.2  -5106 bytes
  x86-64, clang 23   -454 bytes
  arm64, GCC 16.2    +104 bytes
  arm64, clang 23     +29 bytes

Also update the userland VMA tests to reflect the change.

Link: https://lore.kernel.org/20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org
Link: https://patch.msgid.link/20261207-fix-gcc-vma-flags-folding-v1-1-fe21254695c2@kernel.org
Link: https://lore.kernel.org/all/CAEf4BzaZCcCUi4Gb7euH=cB1Oqy06hiw7nF5L72VA0fh_HUjHQ@mail.gmail.com/ [0]
Fixes: 1c628004e0de ("mm: add mk_vma_flags() bitmap flag macro helper")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Reported-by: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Closes: https://lore.kernel.org/all/CAEf4BzaZCcCUi4Gb7euH=cB1Oqy06hiw7nF5L72VA0fh_HUjHQ@mail.gmail.com/
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Acked-by: Suren Baghdasaryan <surenb@google.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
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

 include/linux/mm.h                |    6 +++++-
 tools/testing/vma/include/dup.h   |    5 ++++-
 tools/testing/vma/include/stubs.h |    3 +++
 3 files changed, 12 insertions(+), 2 deletions(-)

--- a/include/linux/mm.h~mm-vma-fix-mk_vma_flags-failing-to-constant-fold
+++ a/include/linux/mm.h
@@ -31,6 +31,7 @@
 #include <linux/pgtable.h>
 #include <linux/kasan.h>
 #include <linux/memremap.h>
+#include <linux/unroll.h>
 #include <linux/slab.h>
 #include <linux/cacheinfo.h>
 #include <linux/rcuwait.h>
@@ -1033,7 +1034,8 @@ static __always_inline void vma_flags_se
 {
 	unsigned long *bitmap = flags->__vma_flags;
 
-	__set_bit((__force int)bit, bitmap);
+	/* x86 arch___set_bit() is inline asm, preventing constant-folding. */
+	generic___set_bit((__force int)bit, bitmap);
 }
 
 static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
@@ -1041,6 +1043,8 @@ static __always_inline vma_flags_t __mk_
 {
 	int i;
 
+	/* Unroll so the compiler can constant-fold. */
+	unrolled_full
 	for (i = 0; i < count; i++)
 		vma_flags_set_flag(&flags, bits[i]);
 	return flags;
--- a/tools/testing/vma/include/dup.h~mm-vma-fix-mk_vma_flags-failing-to-constant-fold
+++ a/tools/testing/vma/include/dup.h
@@ -885,7 +885,8 @@ static __always_inline void vma_flags_se
 {
 	unsigned long *bitmap = ACCESS_PRIVATE(flags, __vma_flags);
 
-	__set_bit((__force int)bit, bitmap);
+	/* x86 arch___set_bit() is inline asm, preventing constant-folding. */
+	generic___set_bit((__force int)bit, bitmap);
 }
 
 /* Use when VMA is not part of the VMA tree and needs no locking */
@@ -927,6 +928,8 @@ static __always_inline vma_flags_t __mk_
 {
 	int i;
 
+	/* Unroll so the compiler can constant-fold. */
+	unrolled_full
 	for (i = 0; i < count; i++)
 		vma_flags_set_flag(&flags, bits[i]);
 	return flags;
--- a/tools/testing/vma/include/stubs.h~mm-vma-fix-mk_vma_flags-failing-to-constant-fold
+++ a/tools/testing/vma/include/stubs.h
@@ -31,6 +31,9 @@ struct unmap_desc;
 
 #define data_race(expr) expr
 
+#define unrolled_full
+#define generic___set_bit ___set_bit
+
 #define ASSERT_EXCLUSIVE_WRITER(x)
 
 struct vm_userfaultfd_ctx {};
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-mlock-cap-mlock_count-at-1-for-batched-mlocks.patch
mm-madvise-dont-hold-zapped-pages-over-a-uffd-wait.patch
mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch

