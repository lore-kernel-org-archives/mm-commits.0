Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575431;
	b=NTKKgp+c/dcOHY/IS4U84x/J1ZJmdIM27pBYs6KgvIPM+pPVHEgDqGfjX9rWuhPTay2Q
	 vcDRvKrJ93F32xy3iZgYto7LV2b/whoP2IWRcFVMhggc2A7MH+nkufe9XRQwjIRwnCMWw
	 xfsT+9UnfvZHhdGOrye09ZDgdnhzpY+9oUrW6bvngpbpJlWBBILoXrjOMS1H+kEabT0os
	 LMxhgyEmrV+snOA1QhVeijvxKrIH8uBE9Actyf1FOGcTqZDY6Y0yytbtrKHdTUsN9T/Cb
	 DHm4Hvse+H3WNSroV1RawBwF8vQGNP/rdcQTICxW3u0/9FDhlBeo8MliEUwST+bKIMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575431;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=q89lRtcic7oqzFmY5A7LDO6PAMVOIZMQLQfuVEHNhVc=;
	b=BeZw9RwKr6CYTOd6ZG9usZs0hP27TVGpGhNbXibXa4d80pWoEffrbuT61/nbph8qvjsY
	 tbtTSB1kNrUK7TUTqGI9mdxVHNfJlJ4fvb3FI/0tqmrYf/BeBSXQ+K5NxsMpmpiL9Ke4m
	 7Oyy4l0dUY7kxx2Aq48urujLI10dQ0LyRvLqHItrMjqpylHLHXW+bcZ3e5OuYDFCduFEo
	 4UJ0gS/+ATi1fyKh4ID2A7bvHh3U7Fp/Q7+BjKKne2yOohZd1AWU7Ja/nmelw/e9AljNt
	 f1iuffsSWjgZ7UZ8EMIZSRA1e6pvvuKImrem6QwPm9Rkphhp7Ao+3vfcam3HhfGtOPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EpI4A8Xq;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE5C606A33D
	for <mm-commits@vger.kernel.org>; Fri, 18 Dec 2026 06:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE5C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EpI4A8Xq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797575431; x=1829111431;
  h=date:from:to:cc:subject:message-id;
  bh=q89lRtcic7oqzFmY5A7LDO6PAMVOIZMQLQfuVEHNhVc=;
  b=EpI4A8Xq53eLwboVaBqdY2it5fZRGXmtk6BJibcxXNFVrv5+uHTZsDA0
   b9bxXn1pXbux2h4p+g5dA1ldEzIM6AqpC1TdzFQWWeHVSZ1FTWQpFhcPC
   kXyhYM9mrGrAyC42XIGx9LU1FyVLujiLAJjlOky+JfdmxnlQE71M8M6iQ
   D3x+uz38mL389Gz2snk7NqO9NXkOD5N2ncRbkrvnliEPGvxi01vCDZvgH
   lwzd6UhNPR/7SJGmqSJC5oAwjE3TlnTlGx2xymZb854tipPi3MbNC0iPN
   8VTjEwIcY4f6KIyXsT5/iWSxofKOi5E4HmBmG/njJxP9AVqoFBa3pU/os
   w==;
X-CSE-ConnectionGUID: QHUMyMHNQJqGH7YWAbQ7qg==
X-CSE-MsgGUID: tTiH2ojgQACogUZIN3jn0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6643594"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6643594"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 22:30:28 -0800
X-CSE-ConnectionGUID: UfT/mDoGQ5umxUyqfjKXWg==
X-CSE-MsgGUID: Yyhpa3HnSBmLMpxJtEYdWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17987145"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa005.fm.intel.com with ESMTP; 17 Dec 2026 22:30:25 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeRTy-00000000PiJ-0Poc;
	Fri, 18 Dec 2026 06:30:22 +0000
Date: Fri, 18 Dec 2026 14:29:58 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 14b95caa99603d7d1c5554485075c7363a5d50f8
Message-ID: <20261218142958.jfzMn397-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-new
branch HEAD: 14b95caa99603d7d1c5554485075c7363a5d50f8  mm/mincore: use correct swap entry for large swapped out shmem folios

elapsed time: 1715m

configs tested: 518
configs skipped: 8

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261216    gcc-10.5.0
alpha        randconfig-2000-20261216    gcc-8.5.0
alpha        randconfig-2000-20261217    gcc-8.5.0
alpha        randconfig-2001-20261216    gcc-10.5.0
alpha        randconfig-2001-20261217    gcc-8.5.0
alpha        randconfig-2200-20261216    gcc-14.4.0 smatch
alpha        randconfig-2200-20261217    gcc-15.3.0 smatch
alpha       randconfig-r2101-20261216    gcc-14.4.0 cocci
alpha       randconfig-r2302-20261216    gcc-14     sparse
arc                      allmodconfig    gcc-16.2.0
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    gcc-16.2.0
arc                  axs101_defconfig    gcc-11.5.0
arc                         defconfig    gcc-16.2.0
arc                nsim_700_defconfig    gcc-16.2.0
arc                nsimosci_defconfig    gcc-16.2.0
arc          randconfig-2000-20261216    gcc-12.5.0
arc          randconfig-2000-20261216    gcc-14.4.0
arc          randconfig-2000-20261217    gcc-11.5.0
arc          randconfig-2001-20261216    gcc-14.4.0
arc          randconfig-2001-20261217    gcc-11.5.0
arc          randconfig-2002-20261216    gcc-14.4.0
arc          randconfig-2002-20261216    gcc-16.2.0
arc          randconfig-2002-20261217    gcc-11.5.0
arc          randconfig-2003-20261216    gcc-10.5.0
arc          randconfig-2003-20261216    gcc-14.4.0
arc          randconfig-2003-20261217    gcc-11.5.0
arc          randconfig-2004-20261216    gcc-14.4.0
arc          randconfig-2004-20261216    gcc-16.2.0
arc          randconfig-2004-20261217    gcc-11.5.0
arc          randconfig-2005-20261216    gcc-14.4.0
arc          randconfig-2005-20261217    gcc-11.5.0
arc          randconfig-2006-20261217    clang-24
arc          randconfig-2007-20261217    clang-24
arc          randconfig-2200-20261216    gcc-10.5.0 smatch
arc          randconfig-2200-20261217    gcc-8.5.0  smatch
arc         randconfig-r2102-20261216    gcc-8.5.0  cocci
arc            vdk_hs38_smp_defconfig    gcc-11.5.0
arm                       allnoconfig    clang-21
arm                      allyesconfig    gcc-16.2.0
arm                  collie_defconfig    gcc-16.2.0
arm                         defconfig    clang-20
arm          randconfig-2000-20261216    clang-21
arm          randconfig-2000-20261216    gcc-8.5.0
arm          randconfig-2000-20261217    clang-17
arm          randconfig-2001-20261216    clang-24
arm          randconfig-2001-20261216    gcc-8.5.0
arm          randconfig-2001-20261217    clang-17
arm          randconfig-2002-20261216    clang-24
arm          randconfig-2002-20261216    gcc-8.5.0
arm          randconfig-2002-20261217    clang-17
arm          randconfig-2003-20261217    clang-24
arm          randconfig-2004-20261217    clang-24
arm          randconfig-2005-20261217    clang-24
arm          randconfig-2006-20261217    clang-24
arm          randconfig-2200-20261216    gcc-16.2.0 smatch
arm          randconfig-2200-20261217    gcc-13.5.0 smatch
arm         randconfig-r2105-20261216    gcc-9.5.0  cocci
arm         randconfig-r2301-20261217    clang-24   sparse
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261216    clang-22
arm64        randconfig-2000-20261216    gcc-8.5.0
arm64        randconfig-2000-20261217    clang-17
arm64        randconfig-2001-20261216    gcc-8.5.0
arm64        randconfig-2001-20261217    clang-17
arm64        randconfig-2002-20261216    clang-18
arm64        randconfig-2002-20261216    gcc-8.5.0
arm64        randconfig-2002-20261217    clang-17
arm64        randconfig-2003-20261216    gcc-14.4.0
arm64        randconfig-2003-20261217    gcc-16.2.0
arm64        randconfig-2004-20261216    gcc-14.4.0
arm64        randconfig-2004-20261217    gcc-16.2.0
arm64        randconfig-2005-20261216    gcc-14.4.0
arm64        randconfig-2005-20261217    gcc-16.2.0
arm64        randconfig-2006-20261216    gcc-14.4.0
arm64        randconfig-2006-20261217    gcc-16.2.0
arm64        randconfig-2200-20261216    gcc-13.5.0 smatch
arm64        randconfig-2200-20261217    gcc-12.5.0 smatch
arm64       randconfig-r2101-20261216    gcc-9.5.0  cocci
arm64       randconfig-r2105-20261216    clang-24   cocci
arm64       randconfig-r2302-20261217    clang-24   sparse
arm64       randconfig-r2305-20261217    clang-24   sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261216    gcc-12.5.0
csky         randconfig-2000-20261217    gcc-13.5.0
csky         randconfig-2001-20261216    gcc-12.5.0
csky         randconfig-2001-20261216    gcc-16.2.0
csky         randconfig-2001-20261217    gcc-13.5.0
csky         randconfig-2002-20261216    gcc-14.4.0
csky         randconfig-2002-20261217    gcc-16.2.0
csky         randconfig-2003-20261216    gcc-14.4.0
csky         randconfig-2003-20261217    gcc-16.2.0
csky         randconfig-2200-20261217    gcc-11.5.0 smatch
csky        randconfig-r2102-20261216    gcc-9.5.0  cocci
csky        randconfig-r2110-20261216    gcc-16.2.0 cocci
csky        randconfig-r2311-20261217    gcc-8.5.0  sparse
hexagon                  allmodconfig    clang-17
hexagon                   allnoconfig    clang-19
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261216    clang-24
hexagon      randconfig-2000-20261216    gcc-12.5.0
hexagon      randconfig-2000-20261217    gcc-13.5.0
hexagon      randconfig-2001-20261216    clang-17
hexagon      randconfig-2001-20261216    gcc-12.5.0
hexagon      randconfig-2001-20261217    gcc-13.5.0
hexagon      randconfig-2002-20261216    clang-24
hexagon      randconfig-2002-20261217    clang-24
hexagon      randconfig-2003-20261216    clang-24
hexagon      randconfig-2003-20261217    clang-24
hexagon      randconfig-2200-20261217    clang-24   smatch
hexagon     randconfig-r2102-20261217    gcc-8.5.0  cocci
hexagon     randconfig-r2310-20261216    gcc-15.3.0 sparse
i386                      allnoconfig    gcc-14
i386                        defconfig    clang-23
i386         randconfig-1000-20261218    gcc-14
i386         randconfig-1001-20261218    clang-23
i386         randconfig-1002-20261218    clang-23
i386         randconfig-1003-20261218    clang-23
i386         randconfig-2000-20261216    clang-23
i386         randconfig-2000-20261216    gcc-14
i386         randconfig-2000-20261217    gcc-14
i386         randconfig-2001-20261216    gcc-14
i386         randconfig-2001-20261217    gcc-14
i386         randconfig-2002-20261216    gcc-14
i386         randconfig-2002-20261217    gcc-14
i386         randconfig-2003-20261216    clang-23
i386         randconfig-2003-20261216    gcc-14
i386         randconfig-2003-20261217    gcc-14
i386         randconfig-2004-20261216    gcc-14
i386         randconfig-2004-20261217    gcc-14
i386         randconfig-2005-20261216    gcc-14
i386         randconfig-2005-20261217    gcc-14
i386         randconfig-2006-20261216    clang-23
i386         randconfig-2006-20261216    gcc-14
i386         randconfig-2006-20261217    gcc-14
i386         randconfig-2007-20261216    clang-23
i386         randconfig-2007-20261216    gcc-14
i386         randconfig-2007-20261217    gcc-14
i386         randconfig-2008-20261216    clang-23
i386         randconfig-2008-20261216    gcc-14
i386         randconfig-2008-20261217    gcc-14
i386         randconfig-2009-20261216    clang-23
i386         randconfig-2009-20261217    gcc-14
i386         randconfig-2010-20261216    clang-23
i386         randconfig-2010-20261217    gcc-14
i386         randconfig-2011-20261216    clang-23
i386         randconfig-2011-20261217    gcc-14
i386         randconfig-2012-20261216    clang-23
i386         randconfig-2012-20261217    gcc-14
i386         randconfig-2100-20261216    clang-23   cocci
i386         randconfig-2100-20261217    gcc-14     cocci
i386         randconfig-2101-20261216    clang-23   cocci
i386         randconfig-2101-20261216    gcc-14     cocci
i386         randconfig-2101-20261217    gcc-14     cocci
i386         randconfig-2102-20261216    clang-23   cocci
i386         randconfig-2102-20261217    gcc-14     cocci
i386         randconfig-2103-20261216    clang-23   cocci
i386         randconfig-2103-20261216    gcc-14     cocci
i386         randconfig-2103-20261217    gcc-14     cocci
i386         randconfig-2104-20261216    clang-23   cocci
i386         randconfig-2104-20261217    gcc-14     cocci
i386         randconfig-2105-20261216    clang-23   cocci
i386         randconfig-2105-20261217    gcc-14     cocci
i386         randconfig-2200-20261216    gcc-14     smatch
i386         randconfig-2200-20261217    gcc-14     smatch
i386         randconfig-2300-20261216    clang-23   sparse
i386         randconfig-2300-20261216    gcc-14     sparse
i386         randconfig-2300-20261217    gcc-14     sparse
i386         randconfig-2301-20261216    gcc-13     sparse
i386         randconfig-2301-20261216    gcc-14     sparse
i386         randconfig-2301-20261217    gcc-14     sparse
i386         randconfig-2302-20261216    gcc-14     sparse
i386         randconfig-2302-20261217    gcc-14     sparse
i386        randconfig-r2100-20261216    gcc-14     cocci
i386        randconfig-r2101-20261217    gcc-8.5.0  cocci
i386        randconfig-r2303-20261217    clang-24   sparse
i386        randconfig-r2306-20261217    gcc-8.5.0  sparse
i386        randconfig-r2308-20261216    gcc-15.3.0 sparse
i386        randconfig-r2308-20261217    gcc-8.5.0  sparse
i386        randconfig-r2309-20261216    clang-23   sparse
i386        randconfig-r2311-20261216    clang-23   sparse
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    clang-24
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261216    gcc-10.5.0
loongarch    randconfig-2000-20261217    gcc-8.5.0
loongarch    randconfig-2001-20261216    gcc-10.5.0
loongarch    randconfig-2001-20261217    gcc-8.5.0
loongarch    randconfig-2002-20261216    clang-24
loongarch    randconfig-2002-20261217    clang-24
loongarch    randconfig-2003-20261216    clang-24
loongarch    randconfig-2003-20261217    clang-24
loongarch    randconfig-2200-20261216    gcc-13.5.0 smatch
loongarch    randconfig-2200-20261217    gcc-16.2.0 smatch
loongarch   randconfig-r2105-20261217    gcc-8.5.0  cocci
loongarch   randconfig-r2106-20261217    gcc-8.5.0  cocci
loongarch   randconfig-r2306-20261216    gcc-16.2.0 sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    gcc-16.2.0
m68k                        defconfig    clang-22
m68k              m54418evb_defconfig    gcc-11.5.0
m68k         randconfig-2000-20261216    gcc-10.5.0
m68k         randconfig-2000-20261216    gcc-8.5.0
m68k         randconfig-2000-20261217    gcc-8.5.0
m68k         randconfig-2001-20261216    gcc-10.5.0
m68k         randconfig-2001-20261216    gcc-8.5.0
m68k         randconfig-2001-20261217    gcc-8.5.0
m68k         randconfig-2200-20261216    gcc-11.5.0 smatch
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261216    gcc-10.5.0
microblaze   randconfig-2000-20261216    gcc-16.2.0
microblaze   randconfig-2000-20261217    gcc-8.5.0
microblaze   randconfig-2001-20261216    gcc-10.5.0
microblaze   randconfig-2001-20261217    gcc-8.5.0
microblaze   randconfig-2200-20261216    gcc-8.5.0  smatch
microblaze   randconfig-2200-20261217    gcc-15.3.0 smatch
microblaze  randconfig-r2109-20261217    gcc-8.5.0  cocci
microblaze  randconfig-r2310-20261216    gcc-9.5.0  sparse
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips         randconfig-2000-20261216    gcc-10.5.0
mips         randconfig-2000-20261217    gcc-9.5.0
mips         randconfig-2001-20261216    clang-24
mips         randconfig-2001-20261217    gcc-9.5.0
mips         randconfig-2002-20261216    clang-17
mips         randconfig-2002-20261217    gcc-9.5.0
mips         randconfig-2200-20261216    clang-23   smatch
mips         randconfig-2200-20261217    clang-24   smatch
mips        randconfig-r2104-20261216    gcc-15.3.0 cocci
mips        randconfig-r2307-20261216    gcc-8.5.0  sparse
mips                  rm200_defconfig    gcc-16.2.0
nios2                    alldefconfig    gcc-11.5.0
nios2                    allmodconfig    gcc-11.5.0
nios2                     allnoconfig    gcc-11.5.0
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261216    gcc-10.5.0
nios2        randconfig-2000-20261217    gcc-8.5.0
nios2        randconfig-2001-20261216    gcc-10.5.0
nios2        randconfig-2001-20261217    gcc-8.5.0
nios2        randconfig-2002-20261216    clang-24
nios2        randconfig-2002-20261217    clang-24
nios2        randconfig-2003-20261216    clang-24
nios2        randconfig-2003-20261217    clang-24
nios2        randconfig-2200-20261217    gcc-8.5.0  smatch
nios2       randconfig-r2108-20261217    gcc-8.5.0  cocci
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261216    gcc-12.5.0
openrisc     randconfig-2000-20261217    gcc-9.5.0
openrisc     randconfig-2001-20261216    gcc-16.2.0
openrisc     randconfig-2001-20261217    gcc-9.5.0
openrisc     randconfig-2002-20261216    gcc-16.2.0
openrisc     randconfig-2002-20261217    gcc-9.5.0
openrisc     randconfig-2200-20261216    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261217    gcc-15.3.0 smatch
openrisc    randconfig-r2107-20261216    gcc-16.2.0 cocci
openrisc    randconfig-r2306-20261216    gcc-15.3.0 sparse
openrisc    randconfig-r2307-20261217    gcc-8.5.0  sparse
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc        generic-32bit_defconfig    clang-17
parisc       randconfig-2000-20261216    gcc-10.5.0
parisc       randconfig-2000-20261217    gcc-8.5.0
parisc       randconfig-2001-20261216    gcc-10.5.0
parisc       randconfig-2001-20261217    gcc-8.5.0
parisc       randconfig-2002-20261216    gcc-14.4.0
parisc       randconfig-2002-20261217    clang-24
parisc       randconfig-2003-20261216    gcc-12.5.0
parisc       randconfig-2003-20261217    clang-24
parisc       randconfig-2200-20261216    gcc-8.5.0  smatch
parisc       randconfig-2200-20261217    gcc-13.5.0 smatch
parisc64                    defconfig    clang-22
powerpc            adder875_defconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc           currituck_defconfig    gcc-11.5.0
powerpc               eiger_defconfig    clang-17
powerpc              mgcoge_defconfig    clang-17
powerpc                 ps3_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261217    clang-17
powerpc      randconfig-2001-20261217    clang-17
powerpc      randconfig-2002-20261217    clang-17
powerpc      randconfig-2003-20261216    gcc-11.5.0
powerpc      randconfig-2003-20261217    clang-24
powerpc      randconfig-2004-20261216    clang-17
powerpc      randconfig-2004-20261217    clang-24
powerpc      randconfig-2200-20261216    clang-24   smatch
powerpc      randconfig-2200-20261217    clang-21   smatch
powerpc     randconfig-r2108-20261216    clang-18   cocci
powerpc             tqm8541_defconfig    gcc-11.5.0
powerpc              tqm8xx_defconfig    clang-17
powerpc64    randconfig-2000-20261217    clang-17
powerpc64    randconfig-2001-20261217    clang-17
powerpc64    randconfig-2002-20261217    clang-17
powerpc64    randconfig-2003-20261216    gcc-13.5.0
powerpc64    randconfig-2003-20261217    clang-24
powerpc64    randconfig-2004-20261216    clang-24
powerpc64    randconfig-2004-20261217    clang-24
powerpc64    randconfig-2200-20261216    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261217    clang-17   smatch
powerpc64   randconfig-r2103-20261217    gcc-8.5.0  cocci
powerpc64   randconfig-r2307-20261216    gcc-15.3.0 sparse
riscv                     allnoconfig    gcc-16.2.0
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261216    gcc-15.3.0
riscv        randconfig-2000-20261216    gcc-8.5.0
riscv        randconfig-2000-20261217    gcc-8.5.0
riscv        randconfig-2001-20261216    gcc-15.3.0
riscv        randconfig-2001-20261217    gcc-8.5.0
riscv        randconfig-2002-20261216    gcc-13.5.0
riscv        randconfig-2002-20261216    gcc-15.3.0
riscv        randconfig-2002-20261217    gcc-8.5.0
riscv        randconfig-2003-20261216    gcc-15.3.0
riscv        randconfig-2003-20261217    gcc-8.5.0
riscv        randconfig-2004-20261216    gcc-13.5.0
riscv        randconfig-2004-20261216    gcc-15.3.0
riscv        randconfig-2004-20261217    gcc-8.5.0
riscv        randconfig-2005-20261216    clang-17
riscv        randconfig-2005-20261216    gcc-15.3.0
riscv        randconfig-2005-20261217    gcc-8.5.0
riscv        randconfig-2006-20261216    gcc-8.5.0
riscv        randconfig-2006-20261217    clang-21
riscv        randconfig-2007-20261216    gcc-8.5.0
riscv        randconfig-2007-20261217    clang-21
riscv        randconfig-2200-20261216    gcc-8.5.0  smatch
riscv        randconfig-2200-20261217    clang-21   smatch
riscv       randconfig-r2104-20261217    gcc-8.5.0  cocci
s390                     allmodconfig    clang-24
s390                      allnoconfig    clang-19
s390                        defconfig    clang-17
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261217    gcc-8.5.0
s390         randconfig-2001-20261217    gcc-8.5.0
s390         randconfig-2002-20261217    gcc-8.5.0
s390         randconfig-2003-20261217    gcc-8.5.0
s390         randconfig-2004-20261217    gcc-8.5.0
s390         randconfig-2005-20261217    gcc-8.5.0
s390         randconfig-2006-20261216    gcc-8.5.0
s390         randconfig-2006-20261217    clang-21
s390         randconfig-2007-20261216    gcc-8.5.0
s390         randconfig-2007-20261217    clang-21
s390         randconfig-2200-20261216    gcc-11.5.0 smatch
s390        randconfig-r2103-20261216    gcc-15.3.0 cocci
s390        randconfig-r2111-20261216    gcc-16.2.0 cocci
s390        randconfig-r2309-20261217    gcc-8.5.0  sparse
sh                       allmodconfig    gcc-16.2.0
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    gcc-16.2.0
sh                          defconfig    gcc-16.2.0
sh                  landisk_defconfig    clang-17
sh           randconfig-2000-20261216    gcc-12.5.0
sh           randconfig-2000-20261217    gcc-9.5.0
sh           randconfig-2001-20261216    gcc-10.5.0
sh           randconfig-2001-20261217    gcc-9.5.0
sh           randconfig-2002-20261216    gcc-16.2.0
sh           randconfig-2002-20261217    gcc-9.5.0
sh           randconfig-2003-20261216    gcc-14.4.0
sh           randconfig-2003-20261217    gcc-9.5.0
sh           randconfig-2004-20261216    gcc-16.2.0
sh           randconfig-2004-20261217    gcc-9.5.0
sh           randconfig-2005-20261216    gcc-14.4.0
sh           randconfig-2005-20261217    gcc-9.5.0
sh           randconfig-2006-20261216    gcc-8.5.0
sh           randconfig-2006-20261217    clang-21
sh           randconfig-2007-20261216    gcc-8.5.0
sh           randconfig-2007-20261217    clang-21
sh           randconfig-2200-20261217    gcc-16.2.0 smatch
sh          randconfig-r2104-20261216    gcc-9.5.0  cocci
sh          randconfig-r2303-20261216    gcc-14     sparse
sh              rts7751r2d1_defconfig    gcc-11.5.0
sh                    titan_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261216    clang-24
sparc        randconfig-2000-20261216    gcc-8.5.0
sparc        randconfig-2000-20261217    clang-24
sparc        randconfig-2001-20261216    clang-24
sparc        randconfig-2001-20261216    gcc-8.5.0
sparc        randconfig-2001-20261217    clang-24
sparc        randconfig-2002-20261217    gcc-14
sparc        randconfig-2003-20261217    gcc-14
sparc        randconfig-2200-20261216    gcc-16.2.0 smatch
sparc        randconfig-2200-20261217    gcc-11.5.0 smatch
sparc       randconfig-r2103-20261216    gcc-9.5.0  cocci
sparc       randconfig-r2304-20261217    clang-24   sparse
sparc       randconfig-r2310-20261217    gcc-8.5.0  sparse
sparc       randconfig-r2311-20261216    gcc-15.3.0 sparse
sparc64                  allmodconfig    clang-24
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261216    clang-24
sparc64      randconfig-2000-20261217    clang-24
sparc64      randconfig-2001-20261216    clang-24
sparc64      randconfig-2001-20261216    gcc-8.5.0
sparc64      randconfig-2001-20261217    clang-24
sparc64      randconfig-2002-20261217    gcc-14
sparc64      randconfig-2003-20261217    gcc-14
sparc64      randconfig-2200-20261216    gcc-15.3.0 smatch
sparc64      randconfig-2200-20261217    gcc-14.4.0 smatch
sparc64     randconfig-r2300-20261217    clang-24   sparse
sparc64     randconfig-r2309-20261216    gcc-15.3.0 sparse
um                       allmodconfig    clang-24
um                        allnoconfig    clang-17
um                       allyesconfig    gcc-14
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261216    clang-21
um           randconfig-2000-20261216    clang-24
um           randconfig-2000-20261217    clang-24
um           randconfig-2001-20261216    clang-24
um           randconfig-2001-20261217    clang-24
um           randconfig-2002-20261217    gcc-14
um           randconfig-2003-20261217    gcc-14
um           randconfig-2200-20261216    clang-24   smatch
um           randconfig-2200-20261217    gcc-14     smatch
um          randconfig-r2100-20261216    gcc-9.5.0  cocci
um          randconfig-r2110-20261217    gcc-8.5.0  cocci
um          randconfig-r2300-20261216    gcc-14     sparse
um          randconfig-r2308-20261216    clang-18   sparse
um                   x86_64_defconfig    clang-24
x86_64                    allnoconfig    clang-23
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261216    clang-23
x86_64       randconfig-2000-20261216    gcc-14
x86_64       randconfig-2000-20261217    clang-23
x86_64       randconfig-2001-20261216    gcc-14
x86_64       randconfig-2001-20261217    clang-23
x86_64       randconfig-2002-20261216    gcc-14
x86_64       randconfig-2002-20261217    clang-23
x86_64       randconfig-2003-20261216    gcc-14
x86_64       randconfig-2003-20261217    clang-23
x86_64       randconfig-2004-20261216    clang-23
x86_64       randconfig-2004-20261216    gcc-14
x86_64       randconfig-2004-20261217    clang-23
x86_64       randconfig-2005-20261216    clang-23
x86_64       randconfig-2005-20261216    gcc-14
x86_64       randconfig-2005-20261217    clang-23
x86_64       randconfig-2006-20261216    clang-23
x86_64       randconfig-2006-20261216    gcc-14
x86_64       randconfig-2006-20261217    gcc-14
x86_64       randconfig-2007-20261216    clang-23
x86_64       randconfig-2007-20261217    gcc-14
x86_64       randconfig-2008-20261216    clang-23
x86_64       randconfig-2008-20261216    gcc-12
x86_64       randconfig-2008-20261217    gcc-14
x86_64       randconfig-2009-20261216    clang-23
x86_64       randconfig-2009-20261216    gcc-14
x86_64       randconfig-2009-20261217    gcc-14
x86_64       randconfig-2010-20261216    clang-23
x86_64       randconfig-2010-20261217    gcc-14
x86_64       randconfig-2011-20261216    clang-23
x86_64       randconfig-2011-20261216    gcc-14
x86_64       randconfig-2011-20261217    gcc-14
x86_64       randconfig-2100-20261216    clang-23   cocci
x86_64       randconfig-2100-20261216    gcc-13     cocci
x86_64       randconfig-2100-20261217    gcc-12     cocci
x86_64       randconfig-2101-20261216    clang-23   cocci
x86_64       randconfig-2101-20261216    gcc-13     cocci
x86_64       randconfig-2101-20261217    gcc-12     cocci
x86_64       randconfig-2102-20261216    clang-23   cocci
x86_64       randconfig-2102-20261216    gcc-13     cocci
x86_64       randconfig-2102-20261217    gcc-12     cocci
x86_64       randconfig-2103-20261216    clang-23   cocci
x86_64       randconfig-2103-20261216    gcc-13     cocci
x86_64       randconfig-2103-20261217    gcc-12     cocci
x86_64       randconfig-2104-20261216    gcc-13     cocci
x86_64       randconfig-2104-20261217    gcc-12     cocci
x86_64       randconfig-2105-20261216    clang-23   cocci
x86_64       randconfig-2105-20261216    gcc-13     cocci
x86_64       randconfig-2105-20261217    gcc-12     cocci
x86_64       randconfig-2200-20261216    clang-23   smatch
x86_64       randconfig-2200-20261217    clang-23   smatch
x86_64       randconfig-2300-20261216    clang-23   sparse
x86_64       randconfig-2300-20261216    gcc-14     sparse
x86_64       randconfig-2300-20261217    gcc-14     sparse
x86_64       randconfig-2301-20261216    clang-23   sparse
x86_64       randconfig-2301-20261216    gcc-14     sparse
x86_64       randconfig-2301-20261217    gcc-14     sparse
x86_64       randconfig-2302-20261216    clang-23   sparse
x86_64       randconfig-2302-20261216    gcc-14     sparse
x86_64       randconfig-2302-20261217    gcc-14     sparse
x86_64      randconfig-r2100-20261217    gcc-8.5.0  cocci
x86_64      randconfig-r2107-20261217    gcc-8.5.0  cocci
x86_64      randconfig-r2109-20261216    gcc-14     cocci
x86_64      randconfig-r2111-20261217    gcc-8.5.0  cocci
x86_64      randconfig-r2304-20261216    gcc-14     sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa               common_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261216    gcc-10.5.0
xtensa       randconfig-2000-20261216    gcc-12.5.0
xtensa       randconfig-2000-20261217    gcc-13.5.0
xtensa       randconfig-2001-20261216    gcc-12.5.0
xtensa       randconfig-2001-20261216    gcc-8.5.0
xtensa       randconfig-2001-20261217    gcc-13.5.0
xtensa       randconfig-2002-20261217    gcc-14
xtensa       randconfig-2003-20261217    gcc-14
xtensa       randconfig-2200-20261216    gcc-16.2.0 smatch
xtensa      randconfig-r2106-20261216    gcc-11.5.0 cocci
xtensa      randconfig-r2301-20261216    gcc-14     sparse
xtensa      randconfig-r2305-20261216    gcc-14     sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
