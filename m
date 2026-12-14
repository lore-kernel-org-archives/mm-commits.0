Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249649;
	b=DNjIqbugyYowSwyT6BYdcLZMiSVq4kcYIN6fwR/Xc8EXWMXWZRVzHR55mF0HtM//Wubu
	 SqP2lFjgGMO6I3icFRKKwDiPtKYbDupyZQIaL14xxprz24K6e5GoTOQN0rsfcEq3+rNfM
	 w8XWJs2mdDtnj6I+2+QIc4BPuz4eKDnG2Hl2PzLs6jyLnv8iQS+aTPhIvPXBxrDazB3xi
	 zBxzm+393iltUxL3Aca0c9eNKAf/x5vVLWc9oEzidzsWMG2y6KSWA4T/HVIj3zAmJnZ8N
	 WgIeG5bWeHueKA4wznsfJ381uktldEOGeAzp0XsABkwXw2rsTUdMJ2ghc77zletMNjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249649;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9AO+L/LM7vmNGosJa5dkwGZixF4yZtwZrIQV7dGCGrY=;
	b=iY6kdgjeJMinfksuuOvzV1UlYEOI+kJL7Ba4URcgp7gPXo6AA6mN6XkduZ5ocIEjdxNZ
	 JI6pnrtID+R+iF38tOXk2X4iUJKG7CHeBOVs15OuCCOe6PiCOOFzmNp06PJ4ulB6yu1mI
	 pg0Xiuhe8BQGRInzMVFuCw/D0P31ERJXoTlmE534sLfdTboYzTUJ3MI8wctXK00FVJKqD
	 fTo74mnWR84szvAa/aiKNeEUA5q63DLg0oqPmbmn/qfvxHTXgC3qOqIjq0BHkH9O86NIz
	 gcanYCGj6UI9Wk0ke2OWGwa5TxqnmEL8IR5acWSeOZTyIb7l6sondxJ25zWGNHQ8DHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyLnGYmy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0C8606A31D;
	Mon, 14 Dec 2026 12:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyLnGYmy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86C191F00936;
	Mon, 14 Dec 2026 12:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797249649;
	bh=9AO+L/LM7vmNGosJa5dkwGZixF4yZtwZrIQV7dGCGrY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OyLnGYmyILzujeds03vBQDmF9des/Xz5BlwVVGNV0B5cxmly4lhElJYz9TKnV2hvQ
	 4CTioyaneq9veWQSg/sD13fOX4T1ZmF5JPMxnmle9BMZY8gjNmZ0oigV40Z/CvMuLu
	 EiGYYFTem8t6c8+t/Pb39E6CnajnAkHxifH3H+22rBuIWjl9jBsoWQc0FEV8djjrWK
	 tohIFkYIFEzMDIF4idXAlscwge2PaSv+NWBrPWMUMz42zK8/nQIo4eAhfPLoSxGGd9
	 uDUedRw5wcwCe6N2pvWspq53gMKUjSlnFBAb2cftp5ucmxHpK7TfXX8r9jEYkq2Vk8
	 dIjsvrYPEdEGw==
Date: Mon, 14 Dec 2026 12:00:45 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: kernel test robot <lkp@intel.com>, oe-kbuild-all@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Linux Memory Management List <linux-mm@kvack.org>, 
	mm-commits@vger.kernel.org, "Liam R. Howlett (Google)" <liam@infradead.org>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Subject: Re: [akpm-mm:mm-unstable 20/170] include/linux/mm.h:1047:2: error:
 too few arguments provided to function-like macro invocation
Message-ID: <ax_ZTYsurypxpHOv@gremlin>
References: <20261213001713.BWsSofH1-lkp@intel.com>
 <20261212160002.4473643405b8b7618ddac49e@linux-foundation.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212160002.4473643405b8b7618ddac49e@linux-foundation.org>

On Sat, Dec 12, 2026 at 04:00:02PM -0800, Andrew Morton wrote:
> On Sun, 13 Dec 2026 00:21:32 +0100 kernel test robot <lkp@intel.com> wrote:
>
> > tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
> > head:   9598e09f9bf4e5985ec8d079b505fb1de7b47ef0
> > commit: 0337db80fce487a8bfc2bc5fec807995ba3efbda [20/170] mm/vma: fix mk_vma_flags() failing to constant-fold
> > config: mips-randconfig-r2309-20261212 (https://download.01.org/0day-ci/archive/20261213/20261213001713.BWsSofH1-lkp@intel.com/config)
> > compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
> > sparse: v0.6.5-rc1-360-g56b9aef7
> > reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213001713.BWsSofH1-lkp@intel.com/reproduce)
> >
> > If you fix the issue in a separate patch/commit (i.e. not just a new version of
> > the same patch/commit), kindly add following tags
> > | Reported-by: kernel test robot <lkp@intel.com>
> > | Closes: https://lore.kernel.org/oe-kbuild-all/20261213001713.BWsSofH1-lkp@intel.com/
> >
> > All errors (new ones prefixed by >>):
> >
> >    In file included from arch/mips/txx9/generic/setup.c:39:
> >    In file included from arch/mips/include/asm/txx9/pci.h:9:
> >    In file included from include/linux/pci.h:2308:
> >    In file included from arch/mips/include/asm/pci.h:9:
> > >> include/linux/mm.h:1047:2: error: too few arguments provided to function-like macro invocation
> >     1047 |         unrolled_full
> >          |         ^
>
> bah, mips already had an unroll[_full].

Ugh, damn!

>
> I'll slip this in immediately ahead of Lorenzo's collision-causing
> 2-patch series "mm/vma: ensure VMA flag operations are
> constant-folded".
>
>
> From: Andrew Morton <akpm@linux-foundation.org>
> Subject: mips: rename unroll() to avoid a Clang loop pragma collision
> Date: Sat, 12 Dec 2026 15:52:40 -0800
>
> The mm/vma constant-folding change uses unrolled_full in
> include/linux/mm.h.  With Clang this expands to a pragma containing "clang
> loop unroll(full)".  When a MIPS translation unit has included
> asm/unroll.h, Clang interprets unroll(full) as an invocation of the MIPS
> unroll(times, fn, ...) macro and rejects it for having too few arguments.
>
> Give the MIPS cache-operation helper a MIPS-specific name.  It has only
> one caller, in r4kcache.h.  This leaves the loop pragma in place and does
> not change the generated cache-operation sequence.
>
> Fixes: 0337db80fce4 ("mm/vma: fix mk_vma_flags() failing to constant-fold")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

Thanks, LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261213001713.BWsSofH1-lkp@intel.com/
> Cc: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Cc: Liam R. Howlett (Google) <liam@infradead.org>
> Cc: Suren Baghdasaryan <surenb@google.com>
> Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
>
>  arch/mips/include/asm/r4kcache.h |    2 +-
>  arch/mips/include/asm/unroll.h   |    2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>
> --- a/arch/mips/include/asm/r4kcache.h~mips-rename-unroll-to-avoid-clang-pragma-collision
> +++ a/arch/mips/include/asm/r4kcache.h
> @@ -194,7 +194,7 @@ static inline void invalidate_tcache_pag
>
>  #define cache_unroll(times, insn, op, addr, lsize) do {			\
>  	int i = 0;							\
> -	unroll(times, _cache_op, insn, op, (addr) + (i++ * (lsize)));	\
> +	mips_unroll(times, _cache_op, insn, op, (addr) + (i++ * (lsize)));	\
>  } while (0)
>
>  /* build blast_xxx, blast_xxx_page, blast_xxx_page_indexed */
> --- a/arch/mips/include/asm/unroll.h~mips-rename-unroll-to-avoid-clang-pragma-collision
> +++ a/arch/mips/include/asm/unroll.h
> @@ -13,7 +13,7 @@
>   * compiling our string functions. -funroll-all-loops leads to massive code
>   * bloat, even if only applied to the string functions.
>   */
> -#define unroll(times, fn, ...) do {				\
> +#define mips_unroll(times, fn, ...) do {			\
>  	extern void bad_unroll(void)				\
>  		__compiletime_error("Unsupported unroll");	\
>  								\
> _
>

--
Cheers, Lorenzo
