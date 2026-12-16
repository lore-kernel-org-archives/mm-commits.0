Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381313;
	b=TXqz/SfbhoF3al+yG70G/xoUrTS0TuL3RHO3ihMJ5uhzTquOwfUW12pIcPFES8jLdpEe
	 Ji2CBDkvbXoxPFvGfJiGLN36KsqNOyofObJ27L1819RkF4ZOPrjMf9k1Cpp1IK5UGYunY
	 1F+i9wV6G7yGEwW8eHI/wRtRiK3no+6gcabYoGfLx9DYJDa3n723boNEiwWt2Z0C7IkGk
	 TfGAXTp8IMKmXkrQfscVi4SNy+As2KCve4NDhWL7YArrFhoesePKtLS9d9lm5bZosWJXU
	 TH0p++2iNxKtsfkYoKt+PIQP8PWr6x/04a3R3IwED8AQXPpP8xnAkAnv7gpBEzjSDkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381313;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=sekzZZqPr9DUcfQqiZ0mlTDslacP3ubZSOUM/bZ9OgA=;
	b=Qlh8pqhB/aG+T33gIu+dIHb/CEnMeYQVYYx6y3SQ5UcoMkuMmetKH09Q8qQS6Ip28vcM
	 Tcp8i8BFzS7H3RKMyWG6GiPRnLly/GMcFDdBk9RTwD8sEsR8CA3oHJniGxon5OdUz4DWj
	 I1+POY9oB9ep0kCNH4lxiNZGm7Q5y6LFMbylHXG3OODx1GDje56qU1g2db4+lJ+Nqjc7Q
	 4ewa5FSXmQOr15+94w98wDO8bScs8Ca63wGzku+k9s8O+JBd6ZnpBDD+lgRet+U8DpcEh
	 AvOfBHykpA5DXKf4N5tm5gYBXxo9bQbUtfK6Vov4CPV696ig9ISqB1SmIfmXg9MNDtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=V7ofMy+n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A4F606A324
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=V7ofMy+n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE03F1F00936;
	Wed, 16 Dec 2026 00:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381312;
	bh=sekzZZqPr9DUcfQqiZ0mlTDslacP3ubZSOUM/bZ9OgA=;
	h=Date:To:From:Subject;
	b=V7ofMy+nG0fwJ9Wmv9s/23rKUPRkjmn2MZb25ALg1O6EkUHe6+N4ooHLJ/s1brCqh
	 m8dH130jl9Xu3kmUCmAWLhJwBDJFLgKEnNlmxpUGng8tGaucfT4kDNegZWqk/SQ5Ra
	 9QWgqiybZmrgcyDBAQ69VLniQiqhBQxPFoL2Pvfw=
Date: Tue, 15 Dec 2026 16:35:12 -0800
To: mm-commits@vger.kernel.org,tsbogend@alpha.franken.de,surenb@google.com,
	lkp@intel.com,ljs@kernel.org,liam@infradead.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] mips-rename-unroll-to-avoid-clang-pragma-collision.patch removed from -mm tree
Message-Id: <20261216003512.CE03F1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mips: rename unroll() to avoid a Clang loop pragma collision
has been removed from the -mm tree.  Its filename was
     mips-rename-unroll-to-avoid-clang-pragma-collision.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: mips: rename unroll() to avoid a Clang loop pragma collision
Date: Sat, 12 Dec 2026 15:52:40 -0800

The mm/vma constant-folding change uses unrolled_full in
include/linux/mm.h.  With Clang this expands to a pragma containing "clang
loop unroll(full)".  When a MIPS translation unit has included
asm/unroll.h, Clang interprets unroll(full) as an invocation of the MIPS
unroll(times, fn, ...) macro and rejects it for having too few arguments.

Give the MIPS cache-operation helper a MIPS-specific name.  It has only
one caller, in r4kcache.h.  This leaves the loop pragma in place and does
not change the generated cache-operation sequence.

Fixes: 0337db80fce4 ("mm/vma: fix mk_vma_flags() failing to constant-fold")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261213001713.BWsSofH1-lkp@intel.com/
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Cc: Liam R. Howlett (Google) <liam@infradead.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>

 arch/mips/include/asm/r4kcache.h |    2 +-
 arch/mips/include/asm/unroll.h   |    2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

--- a/arch/mips/include/asm/r4kcache.h~mips-rename-unroll-to-avoid-clang-pragma-collision
+++ a/arch/mips/include/asm/r4kcache.h
@@ -194,7 +194,7 @@ static inline void invalidate_tcache_pag
 
 #define cache_unroll(times, insn, op, addr, lsize) do {			\
 	int i = 0;							\
-	unroll(times, _cache_op, insn, op, (addr) + (i++ * (lsize)));	\
+	mips_unroll(times, _cache_op, insn, op, (addr) + (i++ * (lsize)));	\
 } while (0)
 
 /* build blast_xxx, blast_xxx_page, blast_xxx_page_indexed */
--- a/arch/mips/include/asm/unroll.h~mips-rename-unroll-to-avoid-clang-pragma-collision
+++ a/arch/mips/include/asm/unroll.h
@@ -13,7 +13,7 @@
  * compiling our string functions. -funroll-all-loops leads to massive code
  * bloat, even if only applied to the string functions.
  */
-#define unroll(times, fn, ...) do {				\
+#define mips_unroll(times, fn, ...) do {			\
 	extern void bad_unroll(void)				\
 		__compiletime_error("Unsupported unroll");	\
 								\
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch
lib-test_xarray-fix-lockdep-splat-in-check_xa_root_offset.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

