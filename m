Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714993;
	b=lZABMhnca8zEGo8IFKvjVQYZLKgKDDgQJgM/AfAskLbOqDewpuD5BtfhkicbT72qXPOc
	 mojK4R+yRh1IUWZjzOxW59/W1Vn4SauAfmGJscAnRtgAVKFNLgYgNZxQtgQqKcUVOl50a
	 Fqkzec874KV06WZEnKgYWgdB74p/1aRbgPHV/lBpuY/LLoBYUwkk0/i5ngg+Fx23IjMXG
	 T80aJbexSPtRAHBsxeu4Mp56YoL7GfDO2+OTp9rpyIXW6H9tvK/F04podo3Zh91uwO1wO
	 ih7HGf8rlk8ugw/mHoTl93gPxuR1AHJrdDkbifnCZcyEyzn9Qz7QjETTB8Fp5mcviFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714993;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=M0YsrHq4YB67LtPbxh3Ufg9kEi7AiDOcacPRC4Qywoo=;
	b=nmoF5bbAK7XFls2EO3rr7PRlnc8XQ2irlj629G0DkB0tjr6rn3KEOH2eF+fllyN7jFxi
	 352PQ6rwJ6F+XLvollyP/kBi/3FpGbZKD/85kwnS21cndKUjdo8J7Z+oAYRfwWR6CrLWG
	 AU9x58/A48XJTJ9ihSh1Zzkh1hAsbtO5tR4VVQx1aavRFpXzJeu7C/45Re2hpIqjv4vea
	 /X1urWPSYEsx5Z0bgso221SqEeV0tJF/ixXXJskM1rXMGn+aO3W/DUrXnF9HjaSdN1827
	 iMtaBlM6SBO78OWY+8kY5NbCijXwI2QfipqMLj76PqTSylzUDHurHfh85x2mlj9sPrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=X8IpVx36;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941CF606A32F
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 07:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=X8IpVx36
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0492C1F00A06;
	Tue,  8 Dec 2026 07:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796714993;
	bh=M0YsrHq4YB67LtPbxh3Ufg9kEi7AiDOcacPRC4Qywoo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=X8IpVx36BgDk/EXeJa815HIL4h7sru6j9BzS49HSbQLNRD/LJxJJtdzcNz3LwMiGk
	 EP448U0moi0S0Nl4kl02q4iHlBSxC5ibm60j2idSa+WX3hRkuruwaSHVedy7gT8B+D
	 zVxZhyifOyXkLkDKu4ufR+SkFck5cV1rVDBsWrxQ=
Date: Mon, 07 Dec 2026 23:29:52 -0800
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
Subject: + mm-vma-fix-mk_vma_flags-failing-to-constant-fold.patch added to mm-new branch
Message-Id: <20261208072953.0492C1F00A06@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/vma: fix mk_vma_flags() failing to constant-fold
has been added to the -mm mm-new branch.  Its filename is
     mm-vma-fix-mk_vma_flags-failing-to-constant-fold.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-vma-fix-mk_vma_flags-failing-to-constant-fold.patch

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

