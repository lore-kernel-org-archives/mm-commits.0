Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305143;
	b=cxTX90gXWNFzzbm/uiRXbW1ZxDJRzI1jwKeDWboTc0Zdhc5DRuSX+NMNibid78DlRek6
	 Ku8/h8lJA8CON3r5lYOwls4vNUFubqPByxHiOYxQMSz7n1uiV2UmMJOmh3t9JxWrDfrPx
	 AgvILrEJVoGQ0QIKyYOh7lPSqqHBeHfC3lmKCjWzEgAZvqi/lC8pLIJDHP+HIMPzG9d0R
	 B7em2UGu2ZULdAOMa066norLL9oRN+kv9+b3SldOLF/MxLqqi177mHs9jlNr+W06Fvi4o
	 LKQpglvyJFecFp4HPRvKbJpSvn6LMMb2r1+f+y0qyvp4+RDOkDART2HSZ8AANGm5yuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305143;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=u77dv1oGpTpFWSaT7S2gh6y00lDH3K7IxK8VaWCHTi8=;
	b=U05a0Xb6ugBMYVUIO+22DmhuU1gJ3D/9hULQS5LidSWI1FkUrqS6d8dqgrnODAAx7Prn
	 FddnxwsxCcECTHEjCPhhL7OnTz7GLDyZ1tKxReSoQMc4WH+s/YC1AY3JlvNf52Vg4ps7f
	 ZM2xcFx7l5TwqULLOv3uVe0eGX8N1sClCuXn1F7JaPWhtarmiPd2nn5S7yrZrOAPSNva8
	 SlDHhlMDgMQErPL87Xo7F+GzEB2No735hBh56kNIiNc73uYTicUponDE0FgLq9F40X/20
	 9cLb0gEI90SBad4kImNNZYOxLrjjXS5ow4r1Pw5uKgF/ESz3k7qIhcQ+aOUMf4mL05g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OkDam0vs;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33999606A337
	for <mm-commits@vger.kernel.org>; Thu,  3 Dec 2026 13:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33999606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OkDam0vs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796305143; x=1827841143;
  h=date:from:to:cc:subject:message-id;
  bh=u77dv1oGpTpFWSaT7S2gh6y00lDH3K7IxK8VaWCHTi8=;
  b=OkDam0vs9i1UR/F+C0PELjTgJUXrCxCwcLzj0doL/UOnQuF0P9PpJL4p
   EO+lq3u36lIgdu4gy46JE/LkLwvcEGpID7lJiHJ9Izug5Pr3OsJLPZO0p
   zMQJX59DXFYqw7uSHNFjFnnC2mWPatSbU0ZivP7jI2anIT9LDVCLDyXj4
   q9WY6C5mj8kYDvRB3bsK4aKnh1zi5Aeh5DkUzrlGSngtWvPTQY6/rahIH
   kXjJczj0PojVAbWtkzew0cUpViI6QJY7abF8gbHaKii0lFU9Ori2sHYDf
   aEhVy4VFDnODDQjc1IMMs2kCoYnNa4YZVi/UovgV+1dmJzgEgZqhPUMFx
   w==;
X-CSE-ConnectionGUID: zuoZjKNmQOWI5GDAgHtayw==
X-CSE-MsgGUID: ++6rEwoQSymxw0PH16hrQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5237547"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5237547"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:39:02 -0800
X-CSE-ConnectionGUID: IYYBUQkrQeyLx+wM1l4ZrA==
X-CSE-MsgGUID: NulIBjPqQriM0d0anY5OLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13744537"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 03 Dec 2026 05:39:00 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ71V-00000001hkn-48o7;
	Thu, 03 Dec 2026 13:38:57 +0000
Date: Thu, 03 Dec 2026 21:38:28 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 1a7610248a3802e38124ce66b07eef12277be9a0
Message-ID: <20261203213828.x8MUy8g6-lkp@intel.com>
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
branch HEAD: 1a7610248a3802e38124ce66b07eef12277be9a0  mm/zsmalloc: remove shrinker

elapsed time: 766m

configs tested: 448
configs skipped: 6

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261202    gcc-11.5.0
alpha                 randconfig-2000-20261202    gcc-8.5.0
alpha                 randconfig-2000-20261203    gcc-8.5.0
alpha                 randconfig-2001-20261202    gcc-11.5.0
alpha                 randconfig-2001-20261203    gcc-8.5.0
alpha                 randconfig-2200-20261202    gcc-8.5.0  smatch
alpha                 randconfig-2200-20261203    gcc-8.5.0  smatch
alpha                randconfig-r2100-20261202    gcc-8.5.0  cocci
alpha                randconfig-r2104-20261202    gcc-8.5.0  cocci
alpha                randconfig-r2108-20261202    gcc-16.2.0 cocci
alpha                randconfig-r2303-20261202    gcc-8.5.0  sparse
alpha                randconfig-r2307-20261202    gcc-9.5.0  sparse
alpha                randconfig-r2311-20261202    gcc-14.4.0 sparse
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                               allyesconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261203    gcc-8.5.0
arc                   randconfig-1001-20261203    gcc-8.5.0
arc                   randconfig-2000-20261202    gcc-8.5.0
arc                   randconfig-2000-20261203    gcc-12.5.0
arc                   randconfig-2001-20261202    gcc-15.3.0
arc                   randconfig-2001-20261202    gcc-8.5.0
arc                   randconfig-2001-20261203    gcc-12.5.0
arc                   randconfig-2002-20261202    gcc-8.5.0
arc                   randconfig-2002-20261203    gcc-12.5.0
arc                   randconfig-2003-20261202    gcc-11.5.0
arc                   randconfig-2003-20261202    gcc-8.5.0
arc                   randconfig-2003-20261203    gcc-12.5.0
arc                   randconfig-2004-20261202    gcc-8.5.0
arc                   randconfig-2004-20261202    gcc-9.5.0
arc                   randconfig-2004-20261203    gcc-12.5.0
arc                   randconfig-2005-20261202    gcc-8.5.0
arc                   randconfig-2005-20261203    gcc-12.5.0
arc                   randconfig-2200-20261202    gcc-8.5.0  smatch
arc                   randconfig-2200-20261203    gcc-8.5.0  smatch
arc                  randconfig-r2102-20261202    gcc-10.5.0 cocci
arc                  randconfig-r2109-20261202    gcc-16.2.0 cocci
arc                  randconfig-r2110-20261202    gcc-14.4.0 cocci
arc                  randconfig-r2111-20261202    gcc-8.5.0  cocci
arc                  randconfig-r2303-20261202    clang-18   sparse
arc                  randconfig-r2306-20261202    gcc-16.2.0 sparse
arm                                allnoconfig    clang-17
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                               allyesconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                          orion5x_defconfig    clang-21
arm                   randconfig-1000-20261203    gcc-8.5.0
arm                   randconfig-1001-20261203    gcc-8.5.0
arm                   randconfig-1002-20261203    gcc-8.5.0
arm                   randconfig-1003-20261203    gcc-8.5.0
arm                   randconfig-2000-20261202    gcc-13.5.0
arm                   randconfig-2000-20261202    gcc-8.5.0
arm                   randconfig-2001-20261202    gcc-13.5.0
arm                   randconfig-2002-20261202    clang-24
arm                   randconfig-2002-20261202    gcc-13.5.0
arm                   randconfig-2200-20261202    gcc-8.5.0  smatch
arm                   randconfig-2200-20261203    clang-24   smatch
arm                  randconfig-r2104-20261202    gcc-8.5.0  cocci
arm                  randconfig-r2106-20261202    gcc-16.2.0 cocci
arm                  randconfig-r2106-20261203    gcc-13.5.0 cocci
arm                  randconfig-r2301-20261202    gcc-8.5.0  sparse
arm                  randconfig-r2307-20261202    gcc-9.5.0  sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261202    clang-24
arm64                 randconfig-2000-20261202    gcc-13.5.0
arm64                 randconfig-2001-20261202    gcc-12.5.0
arm64                 randconfig-2001-20261202    gcc-13.5.0
arm64                 randconfig-2002-20261202    clang-24
arm64                 randconfig-2002-20261202    gcc-13.5.0
arm64                 randconfig-2200-20261202    clang-19   smatch
arm64                randconfig-r2107-20261202    clang-18   cocci
arm64                randconfig-r2305-20261202    gcc-8.5.0  sparse
arm64                randconfig-r2310-20261202    gcc-9.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261202    clang-24
csky                  randconfig-2000-20261202    gcc-9.5.0
csky                  randconfig-2001-20261202    clang-24
csky                  randconfig-2001-20261202    gcc-15.3.0
csky                  randconfig-2200-20261202    gcc-16.2.0 smatch
csky                  randconfig-2200-20261203    gcc-10.5.0 smatch
csky                 randconfig-r2103-20261202    gcc-14.4.0 cocci
csky                 randconfig-r2107-20261202    gcc-16.2.0 cocci
csky                 randconfig-r2303-20261202    gcc-16.2.0 sparse
csky                 randconfig-r2310-20261202    gcc-16.2.0 sparse
csky                 randconfig-r2311-20261202    gcc-8.5.0  sparse
hexagon                           allmodconfig    clang-24
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    clang-24
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261203    gcc-11.5.0
hexagon               randconfig-1001-20261203    gcc-11.5.0
hexagon               randconfig-2000-20261202    clang-17
hexagon               randconfig-2000-20261202    clang-24
hexagon               randconfig-2001-20261202    clang-24
hexagon               randconfig-2200-20261202    clang-17   smatch
hexagon               randconfig-2200-20261203    clang-17   smatch
hexagon              randconfig-r2100-20261202    gcc-14.4.0 cocci
hexagon              randconfig-r2102-20261202    gcc-8.5.0  cocci
hexagon              randconfig-r2105-20261202    gcc-14.4.0 cocci
i386                              allmodconfig    clang-22
i386                              allmodconfig    gcc-14
i386                               allnoconfig    gcc-14
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                              allyesconfig    gcc-14
i386        buildonly-randconfig-1000-20261203    clang-22
i386        buildonly-randconfig-1001-20261203    clang-22
i386        buildonly-randconfig-1002-20261203    clang-22
i386        buildonly-randconfig-1003-20261203    clang-22
i386        buildonly-randconfig-1004-20261203    clang-22
i386        buildonly-randconfig-1005-20261203    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261202    gcc-13
i386                  randconfig-2000-20261202    gcc-14
i386                  randconfig-2001-20261202    clang-22
i386                  randconfig-2001-20261202    gcc-14
i386                  randconfig-2002-20261202    gcc-14
i386                  randconfig-2003-20261202    gcc-14
i386                  randconfig-2004-20261202    gcc-14
i386                  randconfig-2005-20261202    clang-22
i386                  randconfig-2005-20261202    gcc-14
i386                  randconfig-2100-20261202    clang-22   cocci
i386                  randconfig-2100-20261202    gcc-14     cocci
i386                  randconfig-2101-20261202    clang-22   cocci
i386                  randconfig-2102-20261202    clang-22   cocci
i386                  randconfig-2102-20261202    gcc-14     cocci
i386                  randconfig-2103-20261202    clang-22   cocci
i386                  randconfig-2104-20261202    clang-22   cocci
i386                  randconfig-2104-20261202    gcc-14     cocci
i386                  randconfig-2105-20261202    clang-22   cocci
i386                  randconfig-2105-20261202    gcc-14     cocci
i386                  randconfig-2200-20261202    clang-22   smatch
i386                  randconfig-2300-20261202    gcc-14     sparse
i386                  randconfig-2301-20261202    clang-22   sparse
i386                  randconfig-2301-20261202    gcc-14     sparse
i386                  randconfig-2302-20261202    clang-22   sparse
i386                  randconfig-2302-20261202    gcc-14     sparse
i386                 randconfig-r2105-20261202    gcc-8.5.0  cocci
i386                 randconfig-r2111-20261203    gcc-13.5.0 cocci
i386                 randconfig-r2308-20261202    gcc-14     sparse
i386                 randconfig-r2309-20261202    gcc-9.5.0  sparse
loongarch                         allmodconfig    clang-19
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    clang-20
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261203    gcc-11.5.0
loongarch             randconfig-1001-20261203    gcc-11.5.0
loongarch             randconfig-2000-20261202    clang-24
loongarch             randconfig-2001-20261202    clang-24
loongarch             randconfig-2200-20261202    clang-18   smatch
loongarch             randconfig-2200-20261203    clang-24   smatch
loongarch            randconfig-r2108-20261202    gcc-16.2.0 cocci
loongarch            randconfig-r2309-20261202    clang-18   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                        m5249evb_defconfig    gcc-11.5.0
m68k                  randconfig-2000-20261202    gcc-11.5.0
m68k                  randconfig-2000-20261202    gcc-8.5.0
m68k                  randconfig-2000-20261203    gcc-8.5.0
m68k                  randconfig-2001-20261202    gcc-11.5.0
m68k                  randconfig-2001-20261202    gcc-14.4.0
m68k                  randconfig-2001-20261203    gcc-8.5.0
m68k                  randconfig-2200-20261202    gcc-8.5.0  smatch
m68k                 randconfig-r2103-20261202    gcc-8.5.0  cocci
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261202    gcc-11.5.0
microblaze            randconfig-2000-20261202    gcc-9.5.0
microblaze            randconfig-2000-20261203    gcc-8.5.0
microblaze            randconfig-2001-20261202    gcc-11.5.0
microblaze            randconfig-2001-20261202    gcc-15.3.0
microblaze            randconfig-2001-20261203    gcc-8.5.0
microblaze            randconfig-2200-20261203    gcc-8.5.0  smatch
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                         bcm47xx_defconfig    gcc-11.5.0
mips                         bcm63xx_defconfig    gcc-11.5.0
mips                            ci20_defconfig    clang-21
mips                      cu1000-neo_defconfig    clang-21
mips                            ip30_defconfig    gcc-11.5.0
mips                  randconfig-2000-20261202    clang-17
mips                  randconfig-2000-20261202    gcc-13.5.0
mips                  randconfig-2000-20261203    gcc-16.2.0
mips                  randconfig-2001-20261202    gcc-13.5.0
mips                  randconfig-2001-20261202    gcc-8.5.0
mips                  randconfig-2001-20261203    gcc-16.2.0
mips                  randconfig-2002-20261202    clang-17
mips                  randconfig-2002-20261202    gcc-13.5.0
mips                  randconfig-2002-20261203    gcc-16.2.0
mips                  randconfig-2200-20261202    gcc-8.5.0  smatch
mips                 randconfig-r2109-20261203    gcc-13.5.0 cocci
mips                           rm200_defconfig    clang-21
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261203    gcc-11.5.0
nios2                 randconfig-1001-20261203    gcc-11.5.0
nios2                 randconfig-2000-20261202    clang-24
nios2                 randconfig-2000-20261202    gcc-11.5.0
nios2                 randconfig-2001-20261202    clang-24
nios2                 randconfig-2001-20261202    gcc-11.5.0
nios2                 randconfig-2200-20261202    gcc-11.5.0 smatch
nios2                randconfig-r2106-20261202    gcc-14.4.0 cocci
nios2                randconfig-r2304-20261202    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261202    gcc-13.5.0
openrisc              randconfig-2000-20261203    gcc-16.2.0
openrisc              randconfig-2001-20261202    gcc-13.5.0
openrisc              randconfig-2001-20261202    gcc-16.2.0
openrisc              randconfig-2001-20261203    gcc-16.2.0
openrisc              randconfig-2002-20261202    gcc-13.5.0
openrisc              randconfig-2002-20261202    gcc-9.5.0
openrisc              randconfig-2002-20261203    gcc-16.2.0
openrisc              randconfig-2200-20261202    gcc-15.3.0 smatch
openrisc             randconfig-r2300-20261202    clang-18   sparse
openrisc             randconfig-r2301-20261202    gcc-10.5.0 sparse
openrisc             randconfig-r2308-20261202    gcc-9.5.0  sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                            allyesconfig    gcc-16.2.0
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261203    gcc-8.5.0
parisc                randconfig-1001-20261203    gcc-8.5.0
parisc                randconfig-2000-20261202    clang-24
parisc                randconfig-2000-20261202    gcc-11.5.0
parisc                randconfig-2001-20261202    clang-24
parisc                randconfig-2001-20261202    gcc-9.5.0
parisc                randconfig-2200-20261202    gcc-9.5.0  smatch
parisc               randconfig-r2109-20261202    gcc-14.4.0 cocci
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                  linkstation_defconfig    gcc-11.5.0
powerpc                  mpc8313_rdb_defconfig    gcc-11.5.0
powerpc               randconfig-1000-20261203    gcc-8.5.0
powerpc               randconfig-1001-20261203    gcc-8.5.0
powerpc               randconfig-2000-20261202    gcc-8.5.0
powerpc               randconfig-2001-20261202    gcc-14.4.0
powerpc               randconfig-2001-20261202    gcc-8.5.0
powerpc               randconfig-2002-20261202    clang-21
powerpc               randconfig-2002-20261202    gcc-8.5.0
powerpc               randconfig-2200-20261202    clang-18   smatch
powerpc              randconfig-r2104-20261202    gcc-14.4.0 cocci
powerpc              randconfig-r2106-20261202    clang-24   cocci
powerpc              randconfig-r2304-20261202    gcc-8.5.0  sparse
powerpc              randconfig-r2306-20261202    gcc-8.5.0  sparse
powerpc              randconfig-r2307-20261202    gcc-8.5.0  sparse
powerpc                     socrates_defconfig    clang-21
powerpc64             randconfig-1000-20261203    gcc-8.5.0
powerpc64             randconfig-1001-20261203    gcc-8.5.0
powerpc64             randconfig-2000-20261202    gcc-8.5.0
powerpc64             randconfig-2001-20261202    clang-17
powerpc64             randconfig-2001-20261202    gcc-8.5.0
powerpc64             randconfig-2002-20261202    clang-24
powerpc64             randconfig-2002-20261202    gcc-8.5.0
powerpc64             randconfig-2200-20261202    clang-17   smatch
powerpc64            randconfig-r2109-20261202    clang-19   cocci
powerpc64            randconfig-r2111-20261202    gcc-16.2.0 cocci
powerpc64            randconfig-r2302-20261202    clang-24   sparse
powerpc64            randconfig-r2306-20261202    gcc-9.5.0  sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261203    gcc-13.5.0
riscv                 randconfig-1001-20261203    gcc-13.5.0
riscv                 randconfig-2000-20261202    clang-21
riscv                 randconfig-2000-20261202    clang-24
riscv                 randconfig-2001-20261202    clang-24
riscv                 randconfig-2002-20261202    clang-24
riscv                 randconfig-2002-20261202    gcc-16.2.0
riscv                 randconfig-2003-20261202    clang-24
riscv                 randconfig-2003-20261202    gcc-10.5.0
riscv                 randconfig-2004-20261202    clang-24
riscv                 randconfig-2005-20261202    clang-24
riscv                 randconfig-2005-20261202    gcc-10.5.0
riscv                 randconfig-2200-20261202    gcc-14.4.0 smatch
riscv                randconfig-r2110-20261202    gcc-16.2.0 cocci
riscv                randconfig-r2302-20261202    clang-18   sparse
s390                              allmodconfig    clang-17
s390                              allmodconfig    clang-24
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261203    gcc-13.5.0
s390                  randconfig-1001-20261203    gcc-13.5.0
s390                  randconfig-2000-20261202    clang-21
s390                  randconfig-2000-20261202    gcc-16.2.0
s390                  randconfig-2001-20261202    clang-20
s390                  randconfig-2001-20261202    clang-21
s390                  randconfig-2002-20261202    clang-21
s390                  randconfig-2002-20261202    gcc-16.2.0
s390                  randconfig-2003-20261202    clang-21
s390                  randconfig-2004-20261202    clang-21
s390                  randconfig-2004-20261202    gcc-8.5.0
s390                  randconfig-2005-20261202    clang-21
s390                  randconfig-2005-20261202    gcc-10.5.0
s390                  randconfig-2200-20261202    gcc-10.5.0 smatch
s390                  randconfig-2200-20261203    clang-17   smatch
s390                 randconfig-r2102-20261202    gcc-14.4.0 cocci
s390                 randconfig-r2107-20261202    gcc-14.4.0 cocci
s390                 randconfig-r2300-20261202    clang-17   sparse
s390                 randconfig-r2300-20261202    gcc-8.5.0  sparse
s390                 randconfig-r2301-20261202    clang-18   sparse
s390                 randconfig-r2305-20261202    gcc-16.2.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                allyesconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                         edosk7760_defconfig    clang-21
sh                    randconfig-1000-20261203    gcc-13.5.0
sh                    randconfig-1001-20261203    gcc-13.5.0
sh                    randconfig-2000-20261202    gcc-16.2.0
sh                    randconfig-2001-20261202    gcc-11.5.0
sh                    randconfig-2001-20261202    gcc-16.2.0
sh                    randconfig-2002-20261202    gcc-16.2.0
sh                    randconfig-2002-20261202    gcc-9.5.0
sh                    randconfig-2003-20261202    gcc-15.3.0
sh                    randconfig-2003-20261202    gcc-16.2.0
sh                    randconfig-2004-20261202    gcc-16.2.0
sh                    randconfig-2004-20261202    gcc-9.5.0
sh                    randconfig-2005-20261202    gcc-11.5.0
sh                    randconfig-2005-20261202    gcc-16.2.0
sh                    randconfig-2200-20261202    gcc-15.3.0 smatch
sh                   randconfig-r2105-20261202    gcc-16.2.0 cocci
sh                   randconfig-r2108-20261202    gcc-14.4.0 cocci
sh                   randconfig-r2308-20261202    gcc-8.5.0  sparse
sh                            se7206_defconfig    gcc-11.5.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261202    gcc-14
sparc                 randconfig-2000-20261202    gcc-16.2.0
sparc                 randconfig-2000-20261203    clang-24
sparc                 randconfig-2001-20261202    gcc-14
sparc                 randconfig-2001-20261202    gcc-8.5.0
sparc                 randconfig-2001-20261203    clang-24
sparc                 randconfig-2200-20261202    gcc-11.5.0 smatch
sparc                 randconfig-2200-20261203    gcc-14.4.0 smatch
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261202    clang-24
sparc64               randconfig-2000-20261202    gcc-14
sparc64               randconfig-2000-20261203    clang-24
sparc64               randconfig-2001-20261202    clang-22
sparc64               randconfig-2001-20261202    gcc-14
sparc64               randconfig-2001-20261203    clang-24
sparc64               randconfig-2200-20261202    gcc-8.5.0  smatch
sparc64              randconfig-r2108-20261203    gcc-13.5.0 cocci
sparc64              randconfig-r2110-20261203    gcc-13.5.0 cocci
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-14
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261202    gcc-14
um                    randconfig-2000-20261203    clang-24
um                    randconfig-2001-20261202    gcc-14
um                    randconfig-2001-20261203    clang-24
um                    randconfig-2200-20261202    gcc-12     smatch
um                    randconfig-2200-20261203    clang-18   smatch
um                   randconfig-r2101-20261202    gcc-14.4.0 cocci
um                   randconfig-r2111-20261202    gcc-14.4.0 cocci
um                   randconfig-r2304-20261202    clang-18   sparse
um                   randconfig-r2305-20261202    clang-18   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261203    gcc-13
x86_64      buildonly-randconfig-1001-20261203    gcc-13
x86_64      buildonly-randconfig-1002-20261203    gcc-13
x86_64      buildonly-randconfig-1003-20261203    gcc-13
x86_64      buildonly-randconfig-1004-20261203    gcc-13
x86_64      buildonly-randconfig-1005-20261203    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261202    clang-22
x86_64                randconfig-2001-20261202    clang-22
x86_64                randconfig-2002-20261202    clang-22
x86_64                randconfig-2003-20261202    clang-22
x86_64                randconfig-2004-20261202    clang-22
x86_64                randconfig-2005-20261202    clang-22
x86_64                randconfig-2100-20261202    clang-22   cocci
x86_64                randconfig-2101-20261202    clang-22   cocci
x86_64                randconfig-2101-20261202    gcc-14     cocci
x86_64                randconfig-2102-20261202    clang-22   cocci
x86_64                randconfig-2102-20261202    gcc-14     cocci
x86_64                randconfig-2103-20261202    clang-22   cocci
x86_64                randconfig-2103-20261202    gcc-14     cocci
x86_64                randconfig-2104-20261202    clang-22   cocci
x86_64                randconfig-2105-20261202    clang-22   cocci
x86_64                randconfig-2200-20261202    clang-22   smatch
x86_64                randconfig-2200-20261203    gcc-14     smatch
x86_64                randconfig-2300-20261202    gcc-14     sparse
x86_64                randconfig-2301-20261202    gcc-14     sparse
x86_64                randconfig-2302-20261202    gcc-14     sparse
x86_64               randconfig-r2100-20261202    clang-22   cocci
x86_64               randconfig-r2101-20261202    clang-22   cocci
x86_64               randconfig-r2107-20261203    gcc-13.5.0 cocci
x86_64               randconfig-r2110-20261202    clang-22   cocci
x86_64               randconfig-r2302-20261202    gcc-8.5.0  sparse
x86_64               randconfig-r2309-20261202    gcc-8.5.0  sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-2000-20261202    clang-24
xtensa                randconfig-2000-20261202    gcc-8.5.0
xtensa                randconfig-2001-20261202    clang-24
xtensa                randconfig-2001-20261202    gcc-13.5.0
xtensa                randconfig-2200-20261202    gcc-9.5.0  smatch
xtensa                randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa               randconfig-r2101-20261202    gcc-8.5.0  cocci
xtensa               randconfig-r2310-20261202    gcc-8.5.0  sparse
xtensa               randconfig-r2311-20261202    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
