Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117732;
	b=qo73s+vmprrDLCAGjlNYU/XG7K0PFiQl6JbXJoE/FwoT+pqh57opk9su/VsR78vNlGD2
	 N8XmZ+HrDQoCE7x4TYIr/bdKIv97tB6EPETRrEQCDcUz08X1W7La0vre5naHO2BzhtiJO
	 DZ2u7yCKshgsgHoTa4hj8WLRCrjAXjJYKrXd4Pl+cVT/FE1wUr/KpFnAfGu1FsIGavw3k
	 f27Gd48BHK3k7iyYMGv7ICjFX3zUZZ45EFKMA19l1VES2NClHkf95O0/FxQXjcwOh6AcY
	 6WARKBKqg+j3T1zUgv8J6k1zlH+qQppXcCJJsFuTNQPleoX35jHzAT+DqJAvTIeevMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117732;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=pxB+2XNrXvKqeWw9YVRPFEyiZLrpdGHk1/HpVx3+oFM=;
	b=zarcyONPtWhSaldjCvB8/JJmUYlYUcW492IfN5407FDRZ0lsTqwvkJNJf0YYRtU0O5bE
	 GQ3yzDEqGhFwd8wh4OdIy/+eIcgtLhiVB7/cvkttlBKoaaJCYVVUdX8ukekNhkuPeRUav
	 pWXPK8+Er9V6xxIAU+2NIm5KLke0puktPWoy7OjVmhxk+oRyEgBLCrP5gEzCa8siFw5GT
	 WKNewPfZWvlFBg64h6ykLu0ds+YUjcHbdeB8dPK3EX7KsTs3GCZTQtYikebS5M4curwmj
	 2kNOhkSvTPwJmGbEUAkZ3/erYjxrtNxhuDTLiQVFh6/+UO7mPXahG0yuJA8g41vxrFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fJEXKhFe;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6568B606A31A
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 23:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6568B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fJEXKhFe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797117732; x=1828653732;
  h=date:from:to:cc:subject:message-id;
  bh=pxB+2XNrXvKqeWw9YVRPFEyiZLrpdGHk1/HpVx3+oFM=;
  b=fJEXKhFe9/y2hkKxU2zxZ2+8ipD8Q9Q+0l6lCHTCp7EaBy1yX4kmPkKE
   Sv0sy0Oz//pCMd2hYK4MJ/Zgk9qe0HTvLCxk87ggLPicMMrc+6lhW2VIO
   4hE3H8xcTyuhDh1rJB++MRA51s1SfRzWnj/6P6bB83XDvxik9Shpxd3GQ
   SpXU8F7RBvqTU84lWXbn84NGyDCwD/apgNLzqmxwpQ1OmhNXiUaeLQx54
   m5zN+fUTpWAEkkgkrOmQ0hgv6RMfeQsV7b9ldJ072BoQZR6IQqq1BMHoM
   rCki5OP0KcgenJCsyohNDsP34SafeNLqZ+7QE7OuGsA9Nv/Xk+5jvT9Ke
   Q==;
X-CSE-ConnectionGUID: I/mqGPutTRS+JYpLVVu7nQ==
X-CSE-MsgGUID: BNWUd4pdTmSSOM56C8Eoaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6187731"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6187731"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 15:22:11 -0800
X-CSE-ConnectionGUID: tHesbKDgR5eXB+vfk88hsQ==
X-CSE-MsgGUID: y9oDxJnGQFW+ADAZJOlphw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16423876"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 12 Dec 2026 15:22:09 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcWPm-000000002Gd-2BNy;
	Sat, 12 Dec 2026 23:22:06 +0000
Date: Sun, 13 Dec 2026 00:21:32 +0100
From: kernel test robot <lkp@intel.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org,
 "Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [akpm-mm:mm-unstable 20/170] include/linux/mm.h:1047:2:
 error: too few arguments provided to function-like macro invocation
Message-ID: <20261213001713.BWsSofH1-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
head:   9598e09f9bf4e5985ec8d079b505fb1de7b47ef0
commit: 0337db80fce487a8bfc2bc5fec807995ba3efbda [20/170] mm/vma: fix mk_vma_flags() failing to constant-fold
config: mips-randconfig-r2309-20261212 (https://download.01.org/0day-ci/archive/20261213/20261213001713.BWsSofH1-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213001713.BWsSofH1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213001713.BWsSofH1-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/mips/txx9/generic/setup.c:39:
   In file included from arch/mips/include/asm/txx9/pci.h:9:
   In file included from include/linux/pci.h:2308:
   In file included from arch/mips/include/asm/pci.h:9:
>> include/linux/mm.h:1047:2: error: too few arguments provided to function-like macro invocation
    1047 |         unrolled_full
         |         ^
   include/linux/unroll.h:48:2: note: expanded from macro 'unrolled_full'
      48 |         __pick_unrolled(clang loop unroll(full), GCC unroll 65534)
         |         ^
   include/linux/unroll.h:13:32: note: expanded from macro '__pick_unrolled'
      13 | #define __pick_unrolled(x, y)           _Pragma(#x)
         |                                         ^
   <scratch space>:91:24: note: expanded from here
      91 |  clang loop unroll(full)
         |                        ^
   arch/mips/include/asm/unroll.h:16:9: note: macro 'unroll' defined here
      16 | #define unroll(times, fn, ...) do {                             \
         |         ^
   In file included from arch/mips/txx9/generic/setup.c:39:
   In file included from arch/mips/include/asm/txx9/pci.h:9:
   In file included from include/linux/pci.h:2308:
   In file included from arch/mips/include/asm/pci.h:9:
>> include/linux/mm.h:1047:2: error: expected '('
    1047 |         unrolled_full
         |         ^
   include/linux/unroll.h:48:2: note: expanded from macro 'unrolled_full'
      48 |         __pick_unrolled(clang loop unroll(full), GCC unroll 65534)
         |         ^
   include/linux/unroll.h:13:32: note: expanded from macro '__pick_unrolled'
      13 | #define __pick_unrolled(x, y)           _Pragma(#x)
         |                                         ^
   <scratch space>:91:25: note: expanded from here
      91 |  clang loop unroll(full)
         |                         ^
   arch/mips/txx9/generic/setup.c:418:21: warning: cast from 'void (*)(void) __attribute__((noreturn))' to 'void (*)(char *)' converts to incompatible function type [-Wcast-function-type-strict]
     418 |         _machine_restart = (void (*)(char *))txx9_machine_halt;
         |                            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   1 warning and 2 errors generated.


vim +1047 include/linux/mm.h

  1040	
  1041	static __always_inline vma_flags_t __mk_vma_flags(vma_flags_t flags,
  1042			size_t count, const vma_flag_t *bits)
  1043	{
  1044		int i;
  1045	
  1046		/* Unroll so the compiler can constant-fold. */
> 1047		unrolled_full
  1048		for (i = 0; i < count; i++)
  1049			vma_flags_set_flag(&flags, bits[i]);
  1050		return flags;
  1051	}
  1052	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
