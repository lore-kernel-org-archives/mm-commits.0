Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120004;
	b=gYrRLFF2ybUUS9EvVmyuxplrzbpYTfxEvHajlpZZkA0Ycj5M3QAFs5uIHZtU92YAN0vT
	 VUl501d1wCC7cZb8pJygn4wH6Ny5JiFzhOqlJqzXY/eP54aUVXFvK7J5WguCyBHnx8ow4
	 uYpldusPlBREWH88pgd85+1Rr2XFQs6iZ72oDHSpPkfYHnDHlEntuF1bi3900dCe6ezFf
	 J9WZyjBkoweJa2XIEU7hO/GJ8N58Mf2B4cS1kwet70XhF7e6ufKyX9PISYgIgX8ak/jF9
	 kGrq9Ket7gT8IgqSgCrPnCIUC2BztcfOmmHYw377TXgcR2wLY0H5tuRPQtAbfUO/Mng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120004;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sZsrmRY+uil1I4eY9ulpIaxgFAGhanGOKKhXIvNHwNQ=;
	b=Es8GycagnKOvmpEJxabTQoiWGwM3W1VrVYdaJt6kwN1SRV3GsHEMCXhAZOU8CirS1z+f
	 eAhrjfRGJiLFDhLYEge9rDIIYTOmeN8uu8Hj5AYU9ozmQU9EAuWQ8QW6qm2ErtrBzhqUG
	 vIqa7ReMenKVab6wLLuRHvowwXrBmDO4EeWq9rHRsOn2YEQmqdC7p6WgXnjGVcVUv3n2b
	 Rv8C9c2xI/CSsQPKygRI//vEda9MnBg583laRD9e0/luiHY3hh6Va9zfueyhe1aXjPDO5
	 Nh7iFN259+yjbXmchfGhyWc+BXE98v+nJM0+7O9woppQ5vTg15wT0ZVNfnAT0bDmn3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PXx4YTPD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23F0606A31A;
	Sun, 13 Dec 2026 00:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PXx4YTPD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16CCB1F01562;
	Sun, 13 Dec 2026 00:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797120003;
	bh=sZsrmRY+uil1I4eY9ulpIaxgFAGhanGOKKhXIvNHwNQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PXx4YTPDVu4tgzKxc1KYUJW8z4KlUQqqGErbXMen1/mhpuq9wMm3NUB4JlKn/x0EQ
	 gHKH6CajSmAmZX1htk6WbrgTPj2HEKir/8opnOV+gqqMmG2cJJTV0hsrnPiq3i41U7
	 qQ6rF4MO0TqQLCG4bMS5v9anP+fyfkU/NKutSw3A=
Date: Sat, 12 Dec 2026 16:00:02 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: kernel test robot <lkp@intel.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, oe-kbuild-all@lists.linux.dev,
 David Hildenbrand <david@kernel.org>, Linux Memory Management List
 <linux-mm@kvack.org>, mm-commits@vger.kernel.org,
 "Liam R. Howlett (Google)" <liam@infradead.org>, Thomas Bogendoerfer
 <tsbogend@alpha.franken.de>
Subject: Re: [akpm-mm:mm-unstable 20/170] include/linux/mm.h:1047:2: error:
 too few arguments provided to function-like macro invocation
Message-Id: <20261212160002.4473643405b8b7618ddac49e@linux-foundation.org>
In-Reply-To: <20261213001713.BWsSofH1-lkp@intel.com>
References: <20261213001713.BWsSofH1-lkp@intel.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 00:21:32 +0100 kernel test robot <lkp@intel.com> wrote:

> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
> head:   9598e09f9bf4e5985ec8d079b505fb1de7b47ef0
> commit: 0337db80fce487a8bfc2bc5fec807995ba3efbda [20/170] mm/vma: fix mk_vma_flags() failing to constant-fold
> config: mips-randconfig-r2309-20261212 (https://download.01.org/0day-ci/archive/20261213/20261213001713.BWsSofH1-lkp@intel.com/config)
> compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
> sparse: v0.6.5-rc1-360-g56b9aef7
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213001713.BWsSofH1-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261213001713.BWsSofH1-lkp@intel.com/
> 
> All errors (new ones prefixed by >>):
> 
>    In file included from arch/mips/txx9/generic/setup.c:39:
>    In file included from arch/mips/include/asm/txx9/pci.h:9:
>    In file included from include/linux/pci.h:2308:
>    In file included from arch/mips/include/asm/pci.h:9:
> >> include/linux/mm.h:1047:2: error: too few arguments provided to function-like macro invocation
>     1047 |         unrolled_full
>          |         ^

bah, mips already had an unroll[_full].

I'll slip this in immediately ahead of Lorenzo's collision-causing
2-patch series "mm/vma: ensure VMA flag operations are
constant-folded".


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

