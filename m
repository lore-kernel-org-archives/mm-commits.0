Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120013;
	b=2HA2imS+nC7Dr0EcWQRwdeVXjV0vjuHXA+Ixpdlx7qPjOek0jXwhx/LEHNCGWj9wXGkz
	 8LcZxVEPkuBgYOfgsslj45oU2YRzA6dFU0NA6rmQtjTwoG8+HzKsz4bfI/kqR7RmB4Iu5
	 iZ9V5vFKJ3d7TISIfETOWH3XcmNCL6sGU3EtW5227zcb0cSM1iw14iuAxRjYhkyCDGWOG
	 oqldNgICfH69brs9AJof8Ze41ljYZ491Ih3DzHkoHvfkfw1JQYD+JijQSouLFhQ36+tQS
	 cY8nnFD0Z/BbTfvF6bJ40xhpWGl1q9o4dgPhhvDUocP+OuJUfe0RJ9DuTJ7ysjmFJ1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120013;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=zweXIUTmZcXlngW8jI3+AzH4wk+ivWfjCKb/Z5tFoto=;
	b=G8DRRTWAFwf5ayCUzAVK6AP/6io+uIIs9trvZKkjEHN6ZkJB2qIe25GmD7uKxSz40RJ3
	 fMeT/Ou6jOnocYinTnrOW0paw4xX00VL5iF/yujVFqNpuR3tBjb4KgS032eyTY9Vb0zeH
	 CmB4pl49jMsax6cJVnMi63axb67e+ZE36oIAATICYwkj9X6ABCAwg/y2INAzF9XiIEgJK
	 Ff50CMp5c6bTPNF7E909dJXczRHKa6v+y63YlBG9dFvPuDE2LXttE88LCs+uqNgde0AC+
	 TcCTxdgRHRQTD7EnuqqSkqb7CcZNrUn1KoUDvPYAj8zC9DpgeRhylij7GSsBHRjCWQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HL+8yglq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E548F606A31D
	for <mm-commits@vger.kernel.org>; Sun, 13 Dec 2026 00:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HL+8yglq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FA841F01563;
	Sun, 13 Dec 2026 00:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797120012;
	bh=zweXIUTmZcXlngW8jI3+AzH4wk+ivWfjCKb/Z5tFoto=;
	h=Date:To:From:Subject;
	b=HL+8yglqEnZcf7iTzgv/KvxRXw2qPbPv/kYyhaxJ6ZzpQlCMAqQ2DR+Jq/mbky5GC
	 d3F8ApSMUFDnpTwgJMeyl8BX4UQrGMDUl7aHjtCE7TjDBCRwY880x+PJIWW6h+PJz5
	 nPJMAjzgsrmd+YXcs3QOF27tiVm/LwMUaE/Ajj0A=
Date: Sat, 12 Dec 2026 16:00:12 -0800
To: mm-commits@vger.kernel.org,tsbogend@alpha.franken.de,surenb@google.com,
	lkp@intel.com,ljs@kernel.org,liam@infradead.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: + mips-rename-unroll-to-avoid-clang-pragma-collision.patch added to mm-unstable branch
Message-Id: <20261213000012.9FA841F01563@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mips: rename unroll() to avoid a Clang loop pragma collision
has been added to the -mm mm-unstable branch.  Its filename is
     mips-rename-unroll-to-avoid-clang-pragma-collision.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mips-rename-unroll-to-avoid-clang-pragma-collision.patch

This patch will later appear in the mm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
Cc: Lorenzo Stoakes (ARM) <ljs@kernel.org>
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

mips-rename-unroll-to-avoid-clang-pragma-collision.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
mm-migrate-let-movable_ops-be-unregistered-while-pages-are-isolated.patch
mm-mempolicy-fix-the-interleave-position-after-a-bulk-allocation.patch
mm-mempolicy-mbind-dont-test-pages-against-a-relative-nodemask.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

