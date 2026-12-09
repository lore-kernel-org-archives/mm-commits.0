Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794980;
	b=CbQvAePef2jsGKfIUneg5uq+tMmC7HCjZ0JWKWM+BT78/YvHIL68aN3yjodSZ12HHkq7
	 cYsQhOo+IcR8esHPuAmIIkfKgVJKsiWYXJbxY6Q8EfspME9dN8nKkr38UwvlOjO/WpVDl
	 xWNHHpBrFCl7zgDqQ5hnkZSjQj4IN/3mWeYpSsSt4G8Ufpvkoe/2P23eCEMjQr7l12GTZ
	 6svY7VRJqqi5FDbcwFZ5fk2AHWecketnlnMRgn+uhLddDRa5QwKB0T0lUgV7znUSuIKLj
	 Q7GLkiHFUqKWWiSdp/jk8ExMJjrdXz6EtfFIe2meUa5Ylwgih3pNNl+da9Jaw+rkgqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794980;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=LK4p/VpimXtONVi9J3o4HEgoHEVE5pq/PXf2vvbeg2I=;
	b=vJnQP9g3bafN8EfCGVGIhfVWqW/KYUsQZvJ+QhbZJL9kUPHfzC9oeQm4Q69/tmQsTX1v
	 wj5/T6z2DZcOIg3PePiwV55pl2ak8cmeSrYcnpdvCj1/oFVbn5EL3N4DnpKKoysp5tGXY
	 EIBnGZ9LNMyEsX43kFFdMaASeSgOt57kXVPFBOB6dlLWNRHxNe7NUwhMUwNQxo5+S1J8R
	 nCYAvEPrxrRHcrrAOzO0RnktEHSbo4E9O3Or4YGQGbs6nBqyAs3g/+iS/KYFd/XaeL5hA
	 hFhrmV1Aru8xxi033EJrwgNhu9S0iep1+S65MdJZrZtbu95UTRMy0vdW+TqDB3TClmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jg4sAnsw;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5526606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5526606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jg4sAnsw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796794980; x=1828330980;
  h=date:from:to:cc:subject:message-id;
  bh=U7+tAOB8zvA1F3xl3ZoOqwwzeO62RDAvMcKEJ0BSwXA=;
  b=jg4sAnswFazzOS5f9OYBeFb0XBTa9mPAgurMFBliUIqXfu3+yzdZ83uy
   guEEqbTtuJGOpqZ9FC30d9A7ePHdIQrU0etpez+bfZWvW/3JK3ivC/Lgv
   hwoC44gWOF8XO30oP0Enghh+0EEBPx8nLBapdgRmaL04x4CUTlwm/QugB
   ihH0Rs4O8ZmdbDdpUm9klRpRIFxNtEjnLPz6+3hIGZZl+ELN+ITuZqcjI
   G+daAlCAH9cEcJOfA2olDljzx+Jaj9RBHrQ5rXI6+bb0bWKt1finjfwj1
   vkSeI3EB0PnFDrQDXBzoBQ5MX4mIWR4yYn6Nx7vtq5S5Wj3ws/BbQW7GM
   A==;
X-CSE-ConnectionGUID: 03Tx+BZdTVWBBAS53FTNgA==
X-CSE-MsgGUID: SpVzlhSVRKisN/QoPeO5Jw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="74342"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="74342"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:43:00 -0800
X-CSE-ConnectionGUID: d/yN9vkwSE+/6gY5x7FSrA==
X-CSE-MsgGUID: zRL5amfTRFmgqyikWYwAhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6677772"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 08 Dec 2026 21:42:56 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbAS5-000000001zL-3jrw;
	Wed, 09 Dec 2026 05:42:53 +0000
Date: Wed, 09 Dec 2026 13:42:48 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 fb7215802075673f30f2aefe28ccf4e0dfcf94d4
Message-ID: <20261209134248.BcUtjsHY-lkp@intel.com>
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
branch HEAD: fb7215802075673f30f2aefe28ccf4e0dfcf94d4  selftests/mm: check mprotect return values in soft-dirty test

elapsed time: 830m

configs tested: 453
configs skipped: 15

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261208    gcc-8.5.0
alpha                 randconfig-2001-20261208    gcc-8.5.0
alpha                 randconfig-2200-20261208    gcc-9.5.0  smatch
alpha                randconfig-r2101-20261208    gcc-8.5.0  cocci
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                          haps_hs_defconfig    gcc-16.2.0
arc                             hsdk_defconfig    gcc-16.2.0
arc                   randconfig-2000-20261208    gcc-8.5.0
arc                   randconfig-2001-20261208    gcc-8.5.0
arc                   randconfig-2001-20261208    gcc-9.5.0
arc                   randconfig-2002-20261208    gcc-15.3.0
arc                   randconfig-2002-20261208    gcc-8.5.0
arc                   randconfig-2003-20261208    gcc-8.5.0
arc                   randconfig-2004-20261208    gcc-11.5.0
arc                   randconfig-2004-20261208    gcc-8.5.0
arc                   randconfig-2005-20261208    gcc-13.5.0
arc                   randconfig-2005-20261208    gcc-8.5.0
arc                   randconfig-2006-20261208    gcc-15.3.0
arc                   randconfig-2007-20261208    gcc-15.3.0
arc                   randconfig-2007-20261208    gcc-8.5.0
arc                   randconfig-2200-20261208    gcc-9.5.0  smatch
arc                  randconfig-r2100-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2104-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2105-20261208    gcc-8.5.0  cocci
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-2000-20261208    gcc-15.3.0
arm                   randconfig-2000-20261208    gcc-8.5.0
arm                   randconfig-2001-20261208    gcc-15.3.0
arm                   randconfig-2002-20261208    clang-20
arm                   randconfig-2002-20261208    gcc-15.3.0
arm                   randconfig-2003-20261208    gcc-15.3.0
arm                   randconfig-2003-20261208    gcc-8.5.0
arm                   randconfig-2004-20261208    gcc-10.5.0
arm                   randconfig-2004-20261208    gcc-15.3.0
arm                   randconfig-2005-20261208    gcc-15.3.0
arm                   randconfig-2006-20261208    gcc-13.5.0
arm                   randconfig-2006-20261208    gcc-15.3.0
arm                   randconfig-2200-20261208    gcc-8.5.0  smatch
arm                  randconfig-r2102-20261208    gcc-12.5.0 cocci
arm                  randconfig-r2103-20261208    gcc-8.5.0  cocci
arm                  randconfig-r2107-20261208    clang-24   cocci
arm                  randconfig-r2308-20261208    clang-24   sparse
arm                         realview_defconfig    clang-17
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261208    clang-21
arm64                 randconfig-2000-20261208    gcc-15.3.0
arm64                 randconfig-2001-20261208    clang-22
arm64                 randconfig-2001-20261208    gcc-15.3.0
arm64                 randconfig-2002-20261208    clang-24
arm64                 randconfig-2002-20261208    gcc-15.3.0
arm64                 randconfig-2003-20261208    gcc-10.5.0
arm64                 randconfig-2004-20261208    clang-24
arm64                 randconfig-2004-20261208    gcc-10.5.0
arm64                 randconfig-2005-20261208    clang-17
arm64                 randconfig-2005-20261208    gcc-10.5.0
arm64                 randconfig-2006-20261208    clang-24
arm64                 randconfig-2006-20261208    gcc-10.5.0
arm64                 randconfig-2200-20261208    gcc-10.5.0 smatch
arm64                randconfig-r2101-20261208    gcc-8.5.0  cocci
arm64                randconfig-r2107-20261208    clang-24   cocci
arm64                randconfig-r2109-20261208    clang-24   cocci
arm64                randconfig-r2304-20261208    clang-17   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261208    clang-24
csky                  randconfig-2000-20261208    gcc-15.3.0
csky                  randconfig-2001-20261208    clang-24
csky                  randconfig-2001-20261208    gcc-13.5.0
csky                  randconfig-2002-20261208    gcc-10.5.0
csky                  randconfig-2002-20261208    gcc-15.3.0
csky                  randconfig-2003-20261208    gcc-10.5.0
csky                  randconfig-2003-20261208    gcc-9.5.0
csky                  randconfig-2200-20261208    gcc-13.5.0 smatch
csky                 randconfig-r2311-20261208    gcc-13.5.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    clang-24
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261208    clang-24
hexagon               randconfig-2001-20261208    clang-24
hexagon               randconfig-2002-20261208    clang-24
hexagon               randconfig-2002-20261208    gcc-9.5.0
hexagon               randconfig-2003-20261208    clang-24
hexagon               randconfig-2003-20261208    gcc-9.5.0
hexagon               randconfig-2200-20261208    clang-24   smatch
hexagon              randconfig-r2105-20261208    gcc-8.5.0  cocci
hexagon              randconfig-r2110-20261208    clang-24   cocci
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261209    clang-22
i386        buildonly-randconfig-1001-20261209    clang-22
i386        buildonly-randconfig-1002-20261209    clang-22
i386        buildonly-randconfig-1003-20261209    clang-22
i386        buildonly-randconfig-1004-20261209    clang-22
i386        buildonly-randconfig-1005-20261209    clang-22
i386                                 defconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261208    clang-22
i386                  randconfig-2000-20261208    gcc-14
i386                  randconfig-2001-20261208    gcc-14
i386                  randconfig-2002-20261208    gcc-14
i386                  randconfig-2003-20261208    clang-22
i386                  randconfig-2003-20261208    gcc-14
i386                  randconfig-2004-20261208    gcc-14
i386                  randconfig-2005-20261208    gcc-14
i386                  randconfig-2006-20261208    clang-22
i386                  randconfig-2006-20261208    gcc-14
i386                  randconfig-2007-20261208    clang-22
i386                  randconfig-2007-20261208    gcc-14
i386                  randconfig-2008-20261208    gcc-14
i386                  randconfig-2009-20261208    clang-22
i386                  randconfig-2009-20261208    gcc-14
i386                  randconfig-2010-20261208    gcc-14
i386                  randconfig-2011-20261208    gcc-14
i386                  randconfig-2012-20261208    gcc-14
i386                  randconfig-2100-20261208    clang-22   cocci
i386                  randconfig-2100-20261208    clang-23   cocci
i386                  randconfig-2100-20261208    gcc-14     cocci
i386                  randconfig-2101-20261208    clang-22   cocci
i386                  randconfig-2101-20261208    clang-23   cocci
i386                  randconfig-2102-20261208    clang-22   cocci
i386                  randconfig-2102-20261208    clang-23   cocci
i386                  randconfig-2102-20261208    gcc-14     cocci
i386                  randconfig-2103-20261208    clang-22   cocci
i386                  randconfig-2103-20261208    clang-23   cocci
i386                  randconfig-2103-20261208    gcc-14     cocci
i386                  randconfig-2104-20261208    clang-22   cocci
i386                  randconfig-2104-20261208    clang-23   cocci
i386                  randconfig-2104-20261208    gcc-14     cocci
i386                  randconfig-2105-20261208    clang-22   cocci
i386                  randconfig-2105-20261208    clang-23   cocci
i386                  randconfig-2105-20261208    gcc-14     cocci
i386                  randconfig-2200-20261208    clang-22   smatch
i386                  randconfig-2200-20261208    clang-23   smatch
i386                  randconfig-2300-20261208    clang-22   sparse
i386                  randconfig-2300-20261208    gcc-12     sparse
i386                  randconfig-2301-20261208    clang-22   sparse
i386                  randconfig-2301-20261208    gcc-14     sparse
i386                  randconfig-2302-20261208    clang-22   sparse
i386                  randconfig-2302-20261208    gcc-14     sparse
i386                 randconfig-r2301-20261208    gcc-14     sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch                 loongson32_defconfig    gcc-16.2.0
loongarch             randconfig-2000-20261208    clang-24
loongarch             randconfig-2000-20261208    gcc-16.2.0
loongarch             randconfig-2001-20261208    gcc-16.2.0
loongarch             randconfig-2002-20261208    clang-18
loongarch             randconfig-2002-20261208    gcc-9.5.0
loongarch             randconfig-2003-20261208    gcc-16.2.0
loongarch             randconfig-2003-20261208    gcc-9.5.0
loongarch             randconfig-2200-20261208    clang-21   smatch
loongarch            randconfig-r2107-20261208    gcc-16.2.0 cocci
loongarch            randconfig-r2310-20261208    gcc-11.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                                 defconfig    gcc-16.2.0
m68k                           multi_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261208    gcc-8.5.0
m68k                  randconfig-2001-20261208    gcc-12.5.0
m68k                  randconfig-2001-20261208    gcc-8.5.0
m68k                  randconfig-2200-20261208    gcc-8.5.0  smatch
m68k                 randconfig-r2303-20261208    gcc-11.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze                           defconfig    gcc-16.2.0
microblaze            randconfig-2000-20261208    gcc-8.5.0
microblaze            randconfig-2001-20261208    gcc-8.5.0
microblaze            randconfig-2200-20261208    gcc-9.5.0  smatch
microblaze           randconfig-r2102-20261208    gcc-8.5.0  cocci
microblaze           randconfig-r2105-20261208    gcc-13.5.0 cocci
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                         bcm47xx_defconfig    gcc-16.2.0
mips                       bmips_stb_defconfig    clang-17
mips                  randconfig-2000-20261208    clang-22
mips                  randconfig-2000-20261208    gcc-15.3.0
mips                  randconfig-2001-20261208    gcc-15.3.0
mips                  randconfig-2002-20261208    clang-24
mips                  randconfig-2002-20261208    gcc-15.3.0
mips                  randconfig-2200-20261208    clang-17   smatch
mips                 randconfig-r2103-20261208    clang-18   cocci
mips                 randconfig-r2110-20261208    clang-22   cocci
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                                defconfig    gcc-11.5.0
nios2                 randconfig-2000-20261208    gcc-16.2.0
nios2                 randconfig-2000-20261208    gcc-8.5.0
nios2                 randconfig-2001-20261208    gcc-11.5.0
nios2                 randconfig-2001-20261208    gcc-16.2.0
nios2                 randconfig-2002-20261208    gcc-11.5.0
nios2                 randconfig-2002-20261208    gcc-9.5.0
nios2                 randconfig-2003-20261208    gcc-9.5.0
nios2                 randconfig-2200-20261208    gcc-11.5.0 smatch
nios2                randconfig-r2306-20261208    gcc-11.5.0 sparse
nios2                randconfig-r2311-20261208    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc          de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261208    gcc-15.3.0
openrisc              randconfig-2001-20261208    gcc-13.5.0
openrisc              randconfig-2001-20261208    gcc-15.3.0
openrisc              randconfig-2002-20261208    gcc-15.3.0
openrisc              randconfig-2200-20261208    gcc-13.5.0 smatch
openrisc             randconfig-r2309-20261208    gcc-11.5.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-8.5.0
parisc                randconfig-2001-20261208    gcc-11.5.0
parisc                randconfig-2001-20261208    gcc-16.2.0
parisc                randconfig-2002-20261208    gcc-13.5.0
parisc                randconfig-2003-20261208    gcc-13.5.0
parisc                randconfig-2003-20261208    gcc-8.5.0
parisc                randconfig-2200-20261208    gcc-8.5.0  smatch
parisc               randconfig-r2104-20261208    gcc-10.5.0 cocci
parisc               randconfig-r2302-20261208    gcc-16.2.0 sparse
parisc64                             defconfig    clang-24
parisc64                             defconfig    gcc-16.2.0
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       bamboo_defconfig    gcc-16.2.0
powerpc                    bluestone_defconfig    clang-24
powerpc                  mpc836x_rdk_defconfig    clang-24
powerpc                  mpc837x_rdb_defconfig    gcc-16.2.0
powerpc                      rainier_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261208    clang-24
powerpc               randconfig-2000-20261208    gcc-10.5.0
powerpc               randconfig-2001-20261208    clang-22
powerpc               randconfig-2001-20261208    clang-24
powerpc               randconfig-2002-20261208    clang-24
powerpc               randconfig-2003-20261208    clang-24
powerpc               randconfig-2003-20261208    gcc-13.5.0
powerpc               randconfig-2004-20261208    clang-24
powerpc               randconfig-2004-20261208    gcc-13.5.0
powerpc               randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc              randconfig-r2111-20261208    clang-24   cocci
powerpc                       tqm8xx_defconfig    clang-20
powerpc64             randconfig-2000-20261208    clang-24
powerpc64             randconfig-2001-20261208    clang-19
powerpc64             randconfig-2001-20261208    clang-24
powerpc64             randconfig-2002-20261208    clang-24
powerpc64             randconfig-2003-20261208    clang-24
powerpc64             randconfig-2003-20261208    gcc-13.5.0
powerpc64             randconfig-2004-20261208    clang-24
powerpc64             randconfig-2004-20261208    gcc-13.5.0
powerpc64             randconfig-2200-20261208    gcc-10.5.0 smatch
powerpc64            randconfig-r2100-20261208    gcc-8.5.0  cocci
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261208    clang-24
riscv                 randconfig-2001-20261208    clang-24
riscv                 randconfig-2001-20261208    gcc-8.5.0
riscv                 randconfig-2002-20261208    clang-24
riscv                 randconfig-2003-20261208    clang-17
riscv                 randconfig-2003-20261208    clang-24
riscv                 randconfig-2004-20261208    clang-24
riscv                 randconfig-2005-20261208    clang-24
riscv                 randconfig-2006-20261208    gcc-10.5.0
riscv                 randconfig-2006-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261208    gcc-12.5.0
riscv                 randconfig-2200-20261208    gcc-12.5.0 smatch
riscv                randconfig-r2106-20261208    clang-22   cocci
riscv                randconfig-r2108-20261208    clang-24   cocci
riscv                randconfig-r2110-20261208    clang-24   cocci
riscv                randconfig-r2307-20261208    gcc-16.2.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-18
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261208    clang-17
s390                  randconfig-2001-20261208    clang-17
s390                  randconfig-2001-20261208    clang-24
s390                  randconfig-2002-20261208    clang-17
s390                  randconfig-2003-20261208    clang-17
s390                  randconfig-2004-20261208    clang-17
s390                  randconfig-2005-20261208    clang-17
s390                  randconfig-2005-20261208    clang-22
s390                  randconfig-2006-20261208    clang-21
s390                  randconfig-2006-20261208    gcc-11.5.0
s390                  randconfig-2007-20261208    gcc-11.5.0
s390                  randconfig-2007-20261208    gcc-8.5.0
s390                  randconfig-2200-20261208    clang-24   smatch
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                                   defconfig    gcc-16.2.0
sh                           kfr2r09_defconfig    gcc-16.2.0
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261208    gcc-11.5.0
sh                    randconfig-2001-20261208    gcc-11.5.0
sh                    randconfig-2001-20261208    gcc-9.5.0
sh                    randconfig-2002-20261208    gcc-11.5.0
sh                    randconfig-2003-20261208    gcc-11.5.0
sh                    randconfig-2003-20261208    gcc-16.2.0
sh                    randconfig-2004-20261208    gcc-11.5.0
sh                    randconfig-2004-20261208    gcc-15.3.0
sh                    randconfig-2005-20261208    gcc-11.5.0
sh                    randconfig-2005-20261208    gcc-13.5.0
sh                    randconfig-2006-20261208    gcc-11.5.0
sh                    randconfig-2007-20261208    gcc-11.5.0
sh                    randconfig-2007-20261208    gcc-9.5.0
sh                    randconfig-2200-20261208    gcc-13.5.0 smatch
sh                   randconfig-r2100-20261208    gcc-15.3.0 cocci
sh                   randconfig-r2111-20261208    clang-24   cocci
sh                            se7724_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261208    clang-20
sparc                 randconfig-2000-20261208    gcc-15.3.0
sparc                 randconfig-2001-20261208    clang-20
sparc                 randconfig-2001-20261208    gcc-13.5.0
sparc                 randconfig-2002-20261208    gcc-11.5.0
sparc                 randconfig-2003-20261208    gcc-11.5.0
sparc                 randconfig-2003-20261208    gcc-8.5.0
sparc                 randconfig-2200-20261208    gcc-16.2.0 smatch
sparc                randconfig-r2307-20261208    gcc-11.5.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    clang-24
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261208    clang-20
sparc64               randconfig-2000-20261208    gcc-8.5.0
sparc64               randconfig-2001-20261208    clang-20
sparc64               randconfig-2001-20261208    gcc-16.2.0
sparc64               randconfig-2002-20261208    gcc-10.5.0
sparc64               randconfig-2002-20261208    gcc-11.5.0
sparc64               randconfig-2003-20261208    gcc-11.5.0
sparc64               randconfig-2003-20261208    gcc-8.5.0
sparc64               randconfig-2200-20261208    clang-24   smatch
sparc64              randconfig-r2109-20261208    gcc-16.2.0 cocci
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    clang-24
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261208    clang-20
um                    randconfig-2000-20261208    clang-24
um                    randconfig-2001-20261208    clang-20
um                    randconfig-2002-20261208    gcc-11.5.0
um                    randconfig-2002-20261208    gcc-14
um                    randconfig-2003-20261208    clang-24
um                    randconfig-2003-20261208    gcc-11.5.0
um                    randconfig-2200-20261208    gcc-14     smatch
um                   randconfig-r2101-20261208    gcc-8.5.0  cocci
um                   randconfig-r2102-20261208    gcc-8.5.0  cocci
um                   randconfig-r2104-20261208    gcc-8.5.0  cocci
um                   randconfig-r2108-20261208    clang-24   cocci
um                   randconfig-r2108-20261208    gcc-14     cocci
um                   randconfig-r2111-20261208    gcc-14     cocci
um                   randconfig-r2300-20261208    gcc-14     sparse
um                            x86_64_defconfig    clang-24
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                                   kexec    clang-23
x86_64                randconfig-2000-20261208    clang-22
x86_64                randconfig-2000-20261208    gcc-14
x86_64                randconfig-2001-20261208    clang-22
x86_64                randconfig-2001-20261208    gcc-14
x86_64                randconfig-2002-20261208    clang-22
x86_64                randconfig-2003-20261208    clang-22
x86_64                randconfig-2004-20261208    clang-22
x86_64                randconfig-2005-20261208    clang-22
x86_64                randconfig-2006-20261208    clang-22
x86_64                randconfig-2006-20261208    clang-23
x86_64                randconfig-2007-20261208    clang-22
x86_64                randconfig-2007-20261208    clang-23
x86_64                randconfig-2008-20261208    clang-22
x86_64                randconfig-2008-20261208    clang-23
x86_64                randconfig-2009-20261208    clang-22
x86_64                randconfig-2009-20261208    clang-23
x86_64                randconfig-2010-20261208    clang-23
x86_64                randconfig-2010-20261208    gcc-14
x86_64                randconfig-2011-20261208    clang-22
x86_64                randconfig-2011-20261208    clang-23
x86_64                randconfig-2100-20261208    gcc-14     cocci
x86_64                randconfig-2101-20261208    clang-22   cocci
x86_64                randconfig-2101-20261208    gcc-14     cocci
x86_64                randconfig-2102-20261208    gcc-14     cocci
x86_64                randconfig-2103-20261208    clang-22   cocci
x86_64                randconfig-2103-20261208    gcc-14     cocci
x86_64                randconfig-2104-20261208    gcc-14     cocci
x86_64                randconfig-2105-20261208    gcc-14     cocci
x86_64                randconfig-2200-20261208    gcc-14     smatch
x86_64                randconfig-2300-20261208    clang-22   sparse
x86_64                randconfig-2301-20261208    clang-22   sparse
x86_64                randconfig-2301-20261208    gcc-14     sparse
x86_64                randconfig-2302-20261208    clang-22   sparse
x86_64               randconfig-r2106-20261208    clang-24   cocci
x86_64               randconfig-r2310-20261208    gcc-14     sparse
x86_64                                rhel-9.4    clang-22
x86_64                                rhel-9.4    clang-23
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                           rhel-9.4-func    clang-23
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                     rhel-9.4-kselftests    clang-23
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                   nommu_kc705_defconfig    clang-17
xtensa                randconfig-2000-20261208    clang-24
xtensa                randconfig-2000-20261208    gcc-8.5.0
xtensa                randconfig-2001-20261208    clang-24
xtensa                randconfig-2001-20261208    gcc-8.5.0
xtensa                randconfig-2002-20261208    gcc-11.5.0
xtensa                randconfig-2002-20261208    gcc-13.5.0
xtensa                randconfig-2003-20261208    gcc-11.5.0
xtensa                randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa               randconfig-r2103-20261208    gcc-8.5.0  cocci
xtensa               randconfig-r2106-20261208    clang-24   cocci
xtensa               randconfig-r2109-20261208    clang-24   cocci
xtensa               randconfig-r2306-20261208    gcc-11.5.0 sparse
xtensa               randconfig-r2308-20261208    gcc-11.5.0 sparse
xtensa               randconfig-r2309-20261208    gcc-12.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
