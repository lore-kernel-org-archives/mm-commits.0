Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996031;
	b=IF4Eb4NSJPQKuyUi94etcG8PxWgs4CwvIS87GRyFRM8OxkYoHNB9qBUGwKHVwfPur25x
	 7AknYNWk1mUjKbK0/d3nRxQmD5ocwrxH4ayrH03SF4yAl6bpdN4v3PhR9Da0Q6HqthAbY
	 8vaRSd2u3RgHb96jlWpRKiMN0lPb0qwMzjKdzrVHadaLCV9h84TtcwHaIsdvEKf3m5iK6
	 uVdROAnXlrO/GT+IJenL3bsH6vH9R/fqrHqZYcJ6hacCZSNELPgFgF0OrCxD29MHmpjzJ
	 jCi9kXqZGkXjMzTtc4+zFPmK2lsZ//cQ7sHTMDTjeJbxamTLFQ8BI+vaLwg11t3A6/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996031;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Yeng1O7BjUd8nAiYGvtBiZGFUX/wnjvKe4rHcx8MI2g=;
	b=IRb3k/mBRV4qOOwfxC/eUoYZ9Hqr0bkTgswEvYqWmCy3LwZ7fud8/ZYE/uk9UfRzslCY
	 uGEsaOYipfh+P2iuqix5vf7XArV2FAB37Txn4Xpj+FpvtjSqN+w6yYjJtxS8LSt8XlUvs
	 UECun5UTJDSAp/rUBAhpJPYUvRlPWd4U34Ceyc9AtUcfESFHyJmTzkPiev4nyoRMuTV75
	 GOM4BrPmn8rVIJTQBwjCvPP82dg4rAeCj+y+4qcccH2zs0O4K723E0EN4oNOB99afGz8x
	 eaY5lqmVe+6lQe54ikYy/9+5xVrTaFQW1Usbxs4xQy6pXzK656hANHa1K/9+6aIEbiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RLTKbl0S;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41577606A31C
	for <mm-commits@vger.kernel.org>; Sun, 29 Nov 2026 23:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41577606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RLTKbl0S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795996030; x=1827532030;
  h=date:from:to:cc:subject:message-id;
  bh=PDteHDNU7/TD8BAUB28WvH4gNNphMBv8VKyh69WyjEY=;
  b=RLTKbl0SxtT7TRUDhouhGHTDCkg/OWZi59jFsvJuQhtgzGuZUcRmnnUZ
   lIx5J1pVgmva/OMhL1pYzA4PcmKpy83GA+ktg9tXmnKMXFrFVsufJdKMQ
   UlTu3SCgGIaidUya7dpVs8d1uricSeyKqKsZLDfWoUPqj6zPmybfnf9ik
   XQT/wm06aSpc/2ZuJvLW/YTKwMVUL/QfWYQgX7DwSaLvRvJuS3GIGMNeA
   4ZOQaFfsl76HbRLGNZ4LVVoiF01M34H1zkJZNnhKYgTkUKF/7gT9+COBP
   kcDy2lQQOncMf7YXaXiaN7L+agQJXftkwJ99LzpY4PvGlb3NfwrdABJ03
   A==;
X-CSE-ConnectionGUID: SupdmTV7RjareUtZ1ZaUHA==
X-CSE-MsgGUID: IifpUnlfTEaKdXqTloVE6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4726977"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4726977"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 15:47:09 -0800
X-CSE-ConnectionGUID: ReZxGswDQK+VAPA0NfzYYg==
X-CSE-MsgGUID: GJKYCRlgRcydX7+IhPHdqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12792188"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 29 Nov 2026 15:47:07 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXobo-00000001ZhJ-36ag;
	Sun, 29 Nov 2026 23:47:04 +0000
Date: Mon, 30 Nov 2026 07:46:46 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 23cd682622886800b912219e307cf46a99f69c10
Message-ID: <20261130074646.8NIDB4SE-lkp@intel.com>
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
branch HEAD: 23cd682622886800b912219e307cf46a99f69c10  tmpfs: reset the memory policy on remount with mpol=default

elapsed time: 1055m

configs tested: 506
configs skipped: 4

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261128    gcc-13.5.0
alpha                 randconfig-2001-20261128    gcc-13.5.0
alpha                 randconfig-2001-20261128    gcc-8.5.0
alpha                 randconfig-2200-20261128    gcc-11.5.0 smatch
alpha                randconfig-r2105-20261128    gcc-8.5.0  cocci
alpha                randconfig-r2106-20261128    gcc-10.5.0 cocci
alpha                randconfig-r2301-20261128    clang-20   sparse
alpha                randconfig-r2301-20261128    clang-22   sparse
alpha                randconfig-r2302-20261128    gcc-11.5.0 sparse
alpha                randconfig-r2304-20261128    clang-22   sparse
alpha                randconfig-r2305-20261128    gcc-8.5.0  sparse
alpha                randconfig-r2308-20261128    gcc-15.3.0 sparse
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261129    gcc-11.5.0
arc                   randconfig-1000-20261129    gcc-15.3.0
arc                   randconfig-1001-20261129    gcc-11.5.0
arc                   randconfig-1001-20261129    gcc-13.5.0
arc                   randconfig-2000-20261128    gcc-15.3.0
arc                   randconfig-2000-20261128    gcc-9.5.0
arc                   randconfig-2001-20261128    gcc-11.5.0
arc                   randconfig-2001-20261128    gcc-15.3.0
arc                   randconfig-2002-20261128    gcc-13.5.0
arc                   randconfig-2002-20261128    gcc-15.3.0
arc                   randconfig-2003-20261128    gcc-11.5.0
arc                   randconfig-2003-20261128    gcc-15.3.0
arc                   randconfig-2004-20261128    gcc-13.5.0
arc                   randconfig-2004-20261128    gcc-15.3.0
arc                   randconfig-2005-20261128    gcc-15.3.0
arc                   randconfig-2200-20261128    gcc-15.3.0 smatch
arc                  randconfig-r2100-20261128    gcc-16.2.0 cocci
arc                  randconfig-r2105-20261128    gcc-16.2.0 cocci
arc                  randconfig-r2110-20261128    gcc-12.5.0 cocci
arc                  randconfig-r2307-20261128    clang-24   sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                               allyesconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                           ep93xx_defconfig    clang-24
arm                         neponset_defconfig    gcc-16.2.0
arm                   randconfig-1000-20261129    clang-17
arm                   randconfig-1000-20261129    gcc-11.5.0
arm                   randconfig-1001-20261129    gcc-11.5.0
arm                   randconfig-1002-20261129    gcc-10.5.0
arm                   randconfig-1002-20261129    gcc-11.5.0
arm                   randconfig-1003-20261129    gcc-11.5.0
arm                   randconfig-2000-20261128    clang-21
arm                   randconfig-2000-20261128    clang-24
arm                   randconfig-2001-20261128    clang-24
arm                   randconfig-2002-20261128    clang-24
arm                   randconfig-2002-20261128    gcc-11.5.0
arm                   randconfig-2200-20261128    clang-24   smatch
arm                  randconfig-r2108-20261128    gcc-13.5.0 cocci
arm                  randconfig-r2304-20261128    gcc-12.5.0 sparse
arm                  randconfig-r2309-20261128    clang-24   sparse
arm                  randconfig-r2311-20261128    gcc-13.5.0 sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261129    clang-20
arm64                 randconfig-1001-20261129    clang-20
arm64                 randconfig-1002-20261129    clang-20
arm64                 randconfig-1003-20261129    clang-20
arm64                 randconfig-2000-20261128    clang-24
arm64                 randconfig-2000-20261128    gcc-10.5.0
arm64                 randconfig-2001-20261128    clang-24
arm64                 randconfig-2001-20261128    gcc-16.2.0
arm64                 randconfig-2002-20261128    clang-24
arm64                 randconfig-2200-20261128    clang-24   smatch
arm64                randconfig-r2100-20261128    gcc-8.5.0  cocci
arm64                randconfig-r2104-20261128    gcc-15.3.0 cocci
arm64                randconfig-r2106-20261128    clang-24   cocci
arm64                randconfig-r2300-20261128    clang-22   sparse
arm64                randconfig-r2300-20261128    gcc-10.5.0 sparse
arm64                randconfig-r2303-20261128    gcc-10.5.0 sparse
arm64                randconfig-r2303-20261128    gcc-8.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261129    clang-20
csky                  randconfig-1001-20261129    clang-20
csky                  randconfig-2000-20261128    gcc-16.2.0
csky                  randconfig-2000-20261128    gcc-9.5.0
csky                  randconfig-2001-20261128    gcc-16.2.0
csky                  randconfig-2200-20261128    gcc-11.5.0 smatch
csky                 randconfig-r2101-20261128    gcc-16.2.0 cocci
csky                 randconfig-r2110-20261128    gcc-13.5.0 cocci
csky                 randconfig-r2300-20261128    gcc-8.5.0  sparse
csky                 randconfig-r2302-20261128    gcc-8.5.0  sparse
csky                 randconfig-r2308-20261128    gcc-14     sparse
csky                 randconfig-r2311-20261128    clang-24   sparse
hexagon                           allmodconfig    clang-24
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261129    gcc-8.5.0
hexagon               randconfig-1001-20261129    gcc-8.5.0
hexagon               randconfig-2000-20261128    clang-24
hexagon               randconfig-2000-20261128    gcc-16.2.0
hexagon               randconfig-2001-20261128    clang-17
hexagon               randconfig-2001-20261128    gcc-16.2.0
hexagon               randconfig-2200-20261128    clang-24   smatch
hexagon              randconfig-r2100-20261128    gcc-15.3.0 cocci
hexagon              randconfig-r2102-20261128    gcc-16.2.0 cocci
hexagon              randconfig-r2102-20261128    gcc-8.5.0  cocci
hexagon              randconfig-r2109-20261128    clang-24   cocci
hexagon              randconfig-r2306-20261128    gcc-14     sparse
i386                              allmodconfig    clang-22
i386                              allmodconfig    gcc-14
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                              allyesconfig    gcc-14
i386        buildonly-randconfig-1000-20261130    clang-22
i386        buildonly-randconfig-1001-20261130    gcc-14
i386        buildonly-randconfig-1002-20261130    gcc-14
i386        buildonly-randconfig-1003-20261130    gcc-14
i386        buildonly-randconfig-1004-20261130    clang-22
i386        buildonly-randconfig-1005-20261130    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261129    clang-22
i386                  randconfig-1000-20261130    gcc-13
i386                  randconfig-1001-20261129    clang-22
i386                  randconfig-1001-20261130    gcc-13
i386                  randconfig-1002-20261129    clang-22
i386                  randconfig-1002-20261130    gcc-13
i386                  randconfig-1003-20261129    clang-22
i386                  randconfig-1003-20261130    gcc-13
i386                  randconfig-1004-20261129    clang-22
i386                  randconfig-1004-20261130    gcc-13
i386                  randconfig-1005-20261129    clang-22
i386                  randconfig-1005-20261130    gcc-13
i386                  randconfig-1006-20261129    clang-22
i386                  randconfig-1006-20261130    gcc-13
i386                  randconfig-2000-20261128    clang-22
i386                  randconfig-2000-20261128    gcc-14
i386                  randconfig-2001-20261128    clang-22
i386                  randconfig-2001-20261128    gcc-14
i386                  randconfig-2002-20261128    clang-22
i386                  randconfig-2003-20261128    clang-22
i386                  randconfig-2004-20261128    clang-22
i386                  randconfig-2004-20261128    gcc-14
i386                  randconfig-2005-20261128    clang-22
i386                  randconfig-2100-20261128    gcc-14     cocci
i386                  randconfig-2101-20261128    gcc-14     cocci
i386                  randconfig-2102-20261128    clang-22   cocci
i386                  randconfig-2102-20261128    gcc-14     cocci
i386                  randconfig-2103-20261128    gcc-14     cocci
i386                  randconfig-2104-20261128    gcc-14     cocci
i386                  randconfig-2105-20261128    gcc-14     cocci
i386                  randconfig-2200-20261128    gcc-14     smatch
i386                  randconfig-2300-20261128    clang-22   sparse
i386                  randconfig-2300-20261128    gcc-14     sparse
i386                  randconfig-2301-20261128    gcc-14     sparse
i386                  randconfig-2302-20261128    gcc-14     sparse
i386                 randconfig-r2100-20261128    clang-22   cocci
i386                 randconfig-r2102-20261128    clang-22   cocci
i386                 randconfig-r2300-20261128    gcc-8.5.0  sparse
i386                 randconfig-r2303-20261128    clang-22   sparse
i386                 randconfig-r2305-20261128    clang-22   sparse
i386                 randconfig-r2308-20261128    gcc-14     sparse
i386                 randconfig-r2310-20261128    gcc-14     sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261129    gcc-8.5.0
loongarch             randconfig-1001-20261129    gcc-8.5.0
loongarch             randconfig-2000-20261128    clang-18
loongarch             randconfig-2001-20261128    clang-18
loongarch             randconfig-2001-20261128    clang-19
loongarch             randconfig-2200-20261128    clang-22   smatch
loongarch            randconfig-r2103-20261128    gcc-16.2.0 cocci
loongarch            randconfig-r2105-20261128    gcc-8.5.0  cocci
loongarch            randconfig-r2107-20261128    clang-18   cocci
loongarch            randconfig-r2111-20261128    gcc-12.5.0 cocci
loongarch            randconfig-r2306-20261128    gcc-16.2.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261128    gcc-13.5.0
m68k                  randconfig-2000-20261128    gcc-16.2.0
m68k                  randconfig-2001-20261128    gcc-13.5.0
m68k                  randconfig-2001-20261128    gcc-8.5.0
m68k                  randconfig-2200-20261128    gcc-8.5.0  smatch
m68k                 randconfig-r2101-20261128    gcc-11.5.0 cocci
m68k                 randconfig-r2103-20261128    gcc-15.3.0 cocci
m68k                 randconfig-r2304-20261128    gcc-8.5.0  sparse
m68k                 randconfig-r2306-20261128    clang-24   sparse
m68k                 randconfig-r2307-20261128    gcc-15.3.0 sparse
m68k                 randconfig-r2308-20261128    gcc-8.5.0  sparse
m68k                 randconfig-r2309-20261128    gcc-13.5.0 sparse
m68k                 randconfig-r2310-20261128    gcc-16.2.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261128    gcc-13.5.0
microblaze            randconfig-2000-20261128    gcc-8.5.0
microblaze            randconfig-2001-20261128    gcc-11.5.0
microblaze            randconfig-2001-20261128    gcc-13.5.0
microblaze            randconfig-2200-20261128    gcc-11.5.0 smatch
microblaze           randconfig-r2102-20261128    gcc-15.3.0 cocci
microblaze           randconfig-r2103-20261128    gcc-8.5.0  cocci
microblaze           randconfig-r2104-20261128    gcc-16.2.0 cocci
microblaze           randconfig-r2106-20261128    gcc-13.5.0 cocci
microblaze           randconfig-r2301-20261128    gcc-10.5.0 sparse
microblaze           randconfig-r2302-20261128    gcc-10.5.0 sparse
microblaze           randconfig-r2304-20261128    gcc-8.5.0  sparse
microblaze           randconfig-r2305-20261128    clang-20   sparse
microblaze           randconfig-r2306-20261128    gcc-15.3.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                       pic32mzda_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261128    gcc-15.3.0
mips                  randconfig-2000-20261128    gcc-16.2.0
mips                  randconfig-2001-20261128    gcc-13.5.0
mips                  randconfig-2001-20261128    gcc-16.2.0
mips                  randconfig-2002-20261128    gcc-15.3.0
mips                  randconfig-2002-20261128    gcc-16.2.0
mips                  randconfig-2200-20261128    clang-17   smatch
mips                 randconfig-r2102-20261128    gcc-8.5.0  cocci
mips                 randconfig-r2107-20261128    gcc-12.5.0 cocci
mips                 randconfig-r2109-20261128    gcc-12.5.0 cocci
mips                 randconfig-r2300-20261128    clang-24   sparse
mips                 randconfig-r2301-20261128    gcc-8.5.0  sparse
mips                 randconfig-r2308-20261128    clang-24   sparse
mips                 randconfig-r2309-20261128    gcc-14     sparse
nios2                             allmodconfig    clang-20
nios2                             allmodconfig    gcc-11.5.0
nios2                              allnoconfig    clang-24
nios2                              allnoconfig    gcc-11.5.0
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261129    gcc-8.5.0
nios2                 randconfig-1001-20261129    gcc-8.5.0
nios2                 randconfig-2000-20261128    clang-18
nios2                 randconfig-2000-20261128    gcc-11.5.0
nios2                 randconfig-2001-20261128    clang-18
nios2                 randconfig-2001-20261128    gcc-11.5.0
nios2                 randconfig-2200-20261128    gcc-8.5.0  smatch
nios2                randconfig-r2100-20261128    gcc-8.5.0  cocci
nios2                randconfig-r2101-20261128    gcc-8.5.0  cocci
nios2                randconfig-r2106-20261128    gcc-12.5.0 cocci
nios2                randconfig-r2108-20261128    gcc-12.5.0 cocci
nios2                randconfig-r2111-20261128    gcc-11.5.0 cocci
nios2                randconfig-r2301-20261128    gcc-8.5.0  sparse
nios2                randconfig-r2305-20261128    gcc-11.5.0 sparse
nios2                randconfig-r2310-20261128    gcc-14     sparse
nios2                randconfig-r2310-20261128    gcc-15.3.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                          allmodconfig    gcc-16.2.0
openrisc                           allnoconfig    clang-24
openrisc                           allnoconfig    gcc-16.2.0
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261128    gcc-13.5.0
openrisc              randconfig-2000-20261128    gcc-16.2.0
openrisc              randconfig-2001-20261128    gcc-16.2.0
openrisc              randconfig-2002-20261128    gcc-16.2.0
openrisc              randconfig-2200-20261128    gcc-11.5.0 smatch
openrisc             randconfig-r2100-20261128    gcc-8.5.0  cocci
openrisc             randconfig-r2109-20261128    gcc-12.5.0 cocci
openrisc             randconfig-r2111-20261128    gcc-10.5.0 cocci
openrisc             randconfig-r2300-20261128    clang-20   sparse
openrisc             randconfig-r2305-20261128    gcc-8.5.0  sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                             allnoconfig    gcc-16.2.0
parisc                            allyesconfig    clang-17
parisc                            allyesconfig    gcc-16.2.0
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261129    gcc-14.4.0
parisc                randconfig-1000-20261130    gcc-11.5.0
parisc                randconfig-1001-20261129    gcc-14.4.0
parisc                randconfig-1001-20261130    gcc-11.5.0
parisc                randconfig-2000-20261128    clang-18
parisc                randconfig-2000-20261128    gcc-8.5.0
parisc                randconfig-2001-20261128    clang-18
parisc                randconfig-2001-20261128    gcc-9.5.0
parisc                randconfig-2200-20261128    gcc-9.5.0  smatch
parisc               randconfig-r2104-20261128    gcc-8.5.0  cocci
parisc               randconfig-r2110-20261128    gcc-10.5.0 cocci
parisc               randconfig-r2110-20261128    gcc-12.5.0 cocci
parisc               randconfig-r2304-20261128    clang-20   sparse
parisc               randconfig-r2311-20261128    gcc-15.3.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                            allnoconfig    gcc-16.2.0
powerpc                    lite5200b_defconfig    clang-24
powerpc               randconfig-1000-20261129    gcc-14.4.0
powerpc               randconfig-1000-20261130    gcc-11.5.0
powerpc               randconfig-1001-20261129    gcc-14.4.0
powerpc               randconfig-1001-20261130    gcc-11.5.0
powerpc               randconfig-2000-20261128    clang-24
powerpc               randconfig-2001-20261128    clang-24
powerpc               randconfig-2002-20261128    clang-24
powerpc               randconfig-2200-20261128    clang-24   smatch
powerpc              randconfig-r2101-20261128    gcc-8.5.0  cocci
powerpc              randconfig-r2307-20261128    gcc-14     sparse
powerpc              randconfig-r2310-20261128    clang-24   sparse
powerpc64             randconfig-1000-20261129    gcc-14.4.0
powerpc64             randconfig-1000-20261130    gcc-11.5.0
powerpc64             randconfig-1001-20261129    gcc-14.4.0
powerpc64             randconfig-1001-20261130    gcc-11.5.0
powerpc64             randconfig-2000-20261128    clang-24
powerpc64             randconfig-2000-20261128    gcc-8.5.0
powerpc64             randconfig-2001-20261128    clang-24
powerpc64             randconfig-2001-20261128    gcc-8.5.0
powerpc64             randconfig-2002-20261128    clang-24
powerpc64             randconfig-2002-20261128    gcc-10.5.0
powerpc64             randconfig-2200-20261128    clang-22   smatch
powerpc64            randconfig-r2101-20261128    gcc-8.5.0  cocci
powerpc64            randconfig-r2103-20261128    clang-24   cocci
powerpc64            randconfig-r2104-20261128    gcc-12.5.0 cocci
powerpc64            randconfig-r2107-20261128    gcc-10.5.0 cocci
powerpc64            randconfig-r2110-20261128    clang-24   cocci
powerpc64            randconfig-r2303-20261128    gcc-8.5.0  sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                              allnoconfig    gcc-16.2.0
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261129    gcc-14.4.0
riscv                 randconfig-1001-20261129    clang-17
riscv                 randconfig-2000-20261128    clang-24
riscv                 randconfig-2001-20261128    clang-24
riscv                 randconfig-2002-20261128    clang-24
riscv                 randconfig-2003-20261128    clang-24
riscv                 randconfig-2004-20261128    clang-24
riscv                 randconfig-2005-20261128    clang-24
riscv                 randconfig-2200-20261128    clang-24   smatch
riscv                randconfig-r2105-20261128    gcc-15.3.0 cocci
riscv                randconfig-r2303-20261128    clang-20   sparse
riscv                randconfig-r2311-20261128    gcc-14     sparse
s390                              allmodconfig    clang-17
s390                              allmodconfig    clang-24
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261129    clang-24
s390                  randconfig-1001-20261129    clang-24
s390                  randconfig-2000-20261128    clang-17
s390                  randconfig-2001-20261128    clang-17
s390                  randconfig-2001-20261128    clang-24
s390                  randconfig-2002-20261128    clang-17
s390                  randconfig-2003-20261128    clang-17
s390                  randconfig-2003-20261128    gcc-10.5.0
s390                  randconfig-2004-20261128    clang-17
s390                  randconfig-2004-20261128    clang-24
s390                  randconfig-2005-20261128    clang-17
s390                  randconfig-2005-20261128    clang-21
s390                  randconfig-2200-20261128    clang-24   smatch
s390                 randconfig-r2104-20261128    gcc-8.5.0  cocci
s390                 randconfig-r2106-20261128    gcc-12.5.0 cocci
s390                 randconfig-r2109-20261128    gcc-10.5.0 cocci
s390                 randconfig-r2305-20261128    gcc-10.5.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                 allnoconfig    gcc-16.2.0
sh                                allyesconfig    clang-17
sh                                allyesconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                           lboxre2_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261129    gcc-15.3.0
sh                    randconfig-1001-20261129    gcc-9.5.0
sh                    randconfig-2000-20261128    gcc-13.5.0
sh                    randconfig-2000-20261128    gcc-15.3.0
sh                    randconfig-2001-20261128    gcc-15.3.0
sh                    randconfig-2002-20261128    gcc-15.3.0
sh                    randconfig-2002-20261128    gcc-16.2.0
sh                    randconfig-2003-20261128    gcc-15.3.0
sh                    randconfig-2004-20261128    gcc-13.5.0
sh                    randconfig-2004-20261128    gcc-15.3.0
sh                    randconfig-2005-20261128    gcc-15.3.0
sh                    randconfig-2005-20261128    gcc-16.2.0
sh                    randconfig-2200-20261128    gcc-11.5.0 smatch
sh                   randconfig-r2101-20261128    gcc-15.3.0 cocci
sh                   randconfig-r2306-20261128    gcc-14     sparse
sh                   randconfig-r2307-20261128    gcc-14     sparse
sh                            se7750_defconfig    gcc-16.2.0
sh                         sh7757lcr_defconfig    gcc-16.2.0
sh                              shx3_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                              allnoconfig    gcc-16.2.0
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261129    gcc-14
sparc                 randconfig-1001-20261129    gcc-14
sparc                 randconfig-2000-20261128    gcc-10.5.0
sparc                 randconfig-2000-20261128    gcc-13.5.0
sparc                 randconfig-2001-20261128    gcc-10.5.0
sparc                 randconfig-2001-20261128    gcc-11.5.0
sparc                 randconfig-2200-20261128    gcc-8.5.0  smatch
sparc                randconfig-r2302-20261128    gcc-8.5.0  sparse
sparc                randconfig-r2304-20261128    gcc-10.5.0 sparse
sparc                randconfig-r2307-20261128    gcc-13.5.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261129    gcc-14
sparc64               randconfig-1001-20261129    gcc-14
sparc64               randconfig-2000-20261128    gcc-10.5.0
sparc64               randconfig-2000-20261128    gcc-16.2.0
sparc64               randconfig-2001-20261128    gcc-10.5.0
sparc64               randconfig-2200-20261128    clang-24   smatch
sparc64              randconfig-r2103-20261128    gcc-8.5.0  cocci
sparc64              randconfig-r2104-20261128    gcc-8.5.0  cocci
sparc64              randconfig-r2108-20261128    gcc-10.5.0 cocci
sparc64              randconfig-r2108-20261128    gcc-16.2.0 cocci
sparc64              randconfig-r2111-20261128    gcc-13.5.0 cocci
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-14
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261129    gcc-14
um                    randconfig-1001-20261129    gcc-14
um                    randconfig-2000-20261128    gcc-10.5.0
um                    randconfig-2000-20261128    gcc-14
um                    randconfig-2001-20261128    gcc-10.5.0
um                    randconfig-2001-20261128    gcc-14
um                    randconfig-2200-20261128    gcc-12     smatch
um                   randconfig-r2107-20261128    gcc-13.5.0 cocci
um                   randconfig-r2111-20261128    gcc-12.5.0 cocci
um                   randconfig-r2301-20261128    clang-17   sparse
um                   randconfig-r2302-20261128    clang-20   sparse
um                   randconfig-r2302-20261128    clang-22   sparse
um                   randconfig-r2303-20261128    gcc-14     sparse
um                   randconfig-r2309-20261128    gcc-15.3.0 sparse
um                   randconfig-r2311-20261128    gcc-14     sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261129    gcc-14
x86_64      buildonly-randconfig-1001-20261129    gcc-14
x86_64      buildonly-randconfig-1002-20261129    gcc-14
x86_64      buildonly-randconfig-1003-20261129    gcc-14
x86_64      buildonly-randconfig-1004-20261129    gcc-14
x86_64      buildonly-randconfig-1005-20261129    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261129    clang-22
x86_64                randconfig-1001-20261129    clang-22
x86_64                randconfig-1002-20261129    clang-22
x86_64                randconfig-1003-20261129    clang-22
x86_64                randconfig-1004-20261129    clang-22
x86_64                randconfig-1005-20261129    clang-22
x86_64                randconfig-2000-20261128    clang-22
x86_64                randconfig-2000-20261128    gcc-14
x86_64                randconfig-2001-20261128    clang-22
x86_64                randconfig-2001-20261128    gcc-14
x86_64                randconfig-2002-20261128    gcc-14
x86_64                randconfig-2003-20261128    clang-22
x86_64                randconfig-2003-20261128    gcc-14
x86_64                randconfig-2004-20261128    gcc-14
x86_64                randconfig-2005-20261128    clang-22
x86_64                randconfig-2005-20261128    gcc-14
x86_64                randconfig-2100-20261128    clang-22   cocci
x86_64                randconfig-2100-20261128    gcc-12     cocci
x86_64                randconfig-2101-20261128    clang-22   cocci
x86_64                randconfig-2102-20261128    clang-22   cocci
x86_64                randconfig-2103-20261128    clang-22   cocci
x86_64                randconfig-2104-20261128    clang-22   cocci
x86_64                randconfig-2104-20261128    gcc-14     cocci
x86_64                randconfig-2105-20261128    clang-22   cocci
x86_64                randconfig-2200-20261128    clang-22   smatch
x86_64                randconfig-2300-20261128    gcc-14     sparse
x86_64                randconfig-2301-20261128    gcc-14     sparse
x86_64                randconfig-2302-20261128    clang-22   sparse
x86_64                randconfig-2302-20261128    gcc-14     sparse
x86_64               randconfig-r2102-20261128    gcc-8.5.0  cocci
x86_64               randconfig-r2107-20261128    gcc-12.5.0 cocci
x86_64               randconfig-r2108-20261128    gcc-12.5.0 cocci
x86_64               randconfig-r2309-20261128    gcc-14     sparse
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
xtensa                             allnoconfig    gcc-16.2.0
xtensa                            allyesconfig    clang-20
xtensa                            allyesconfig    gcc-16.2.0
xtensa                randconfig-1000-20261129    gcc-14
xtensa                randconfig-1001-20261129    gcc-14
xtensa                randconfig-2000-20261128    gcc-16.2.0
xtensa                randconfig-2000-20261128    gcc-8.5.0
xtensa                randconfig-2001-20261128    gcc-13.5.0
xtensa                randconfig-2001-20261128    gcc-16.2.0
xtensa                randconfig-2200-20261128    gcc-8.5.0  smatch
xtensa               randconfig-r2105-20261128    gcc-8.5.0  cocci
xtensa               randconfig-r2109-20261128    gcc-13.5.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
