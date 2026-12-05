Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796500241;
	b=ndZfaHNxRxOceYoWCJXpOIcA3Ia5Zgk63uY6+dK3iyrN4xb9kuH0IA6EnFUwFxQ5D19P
	 qwHB9kDUrzGU6nUHvjxtF/9wdBZeHBjGUbd+t+aRG9Ou8cbJpi7jUndH4nl1jYKPgdZEL
	 aVB50aGSw7LndKVOoPUqwZXspJXxaKXj/UrPWpDwQCJ3ebnPzBxrv50kQmtsgYJPiZS9l
	 jWZfjgR1dfPZpVacPLL1IgBoYX09lw43MJnmN2l+C4xqv/3hKGsJd21lcfi43RD8sNACe
	 cLn61chF9aPlFiM52jhh/xxiMYXVOpxXr+bVxRUvEgroMxguL+K7YHAKTnw1QnMWYxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500241;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=L9tg8I9vkQ0qLLgE5UqNvvFPUUlTayTsPX5BZwYvQC0=;
	b=CgGuM/XN6WOAaSj7L38BVy0QSm5rQFUyYZitaX/CC5DFvAznkiEDeuVTX/Rf1retOzry
	 bQbzaipIjzeZUgCfIF1cK9/02CJOIicXtPZpK9XQ1T61+7sdkBvdXrfmg+7s+C9z4iIUd
	 8f3lgRLsgyRBc4OVcrHgoX0k9gi+sERKklWWmtLVy1ybTBOZetFZP0CO4Qp/V6e4nlcLv
	 mskjGxXYBJq+8sasggPN2GoTN2Abv2OLzCysha2EHcktea9/EpDuuGyGX1Dsh6KujUgjp
	 kpgTK9U+q4cdvKLKa8xD6SaV8gxBD7COWmNFngA/w4alo1DqJjUo1T7rf35VKbnOBBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AEryB50Z;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F674606A334
	for <mm-commits@vger.kernel.org>; Sat,  5 Dec 2026 19:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F674606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AEryB50Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796500241; x=1828036241;
  h=date:from:to:cc:subject:message-id;
  bh=L9tg8I9vkQ0qLLgE5UqNvvFPUUlTayTsPX5BZwYvQC0=;
  b=AEryB50ZkweaRI20+6oVO9JfY6l60kMnBmpM9XPMVXRVh9Mv2Ew4PFxH
   QQYNq/SgqRdziwJI1Ys2xb0eLEKC1EZF+oYmgLEr3O45Nc+cCywCWK/FU
   FOoy4QwRmVV9k4z61OZCSshXOAamP85s1qSu/h+RCHZnIw+OvGSZRKO0K
   z56D3mDEusokAqw4l1pWM4RoZjHVL92pxkWgY0pBlzZwNqSAJSgI2QyaL
   q4PutcLDAj/kVY65NZBZIv26TuAGCd+piyd3UDUyP7xRTkvoetDTXdQaw
   SzSKnZdQDaqACAdegoRYOkj/B6I+1/uw/MitupW0lmyLluyqwfARHwjVW
   g==;
X-CSE-ConnectionGUID: DOe7dM1YTfW0/aK4Shwqkw==
X-CSE-MsgGUID: ByC49A3rTHyGT6hh/DD8EQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5360436"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5360436"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:50:39 -0800
X-CSE-ConnectionGUID: CZYOP+ROQOGphDY2tvgHrg==
X-CSE-MsgGUID: t57r/Gt5SMeyZseq4RNGeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14128321"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 05 Dec 2026 11:50:37 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZvmE-00000001mrV-49Vz;
	Sat, 05 Dec 2026 19:50:34 +0000
Date: Sun, 06 Dec 2026 03:49:50 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 d0d65ff2e433e741c23715e8359c4a248d432179
Message-ID: <20261206034950.QVDxVaQh-lkp@intel.com>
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
branch HEAD: d0d65ff2e433e741c23715e8359c4a248d432179  selftests/mm: free the test context when uffd_test_ctx_init() fails

elapsed time: 797m

configs tested: 528
configs skipped: 31

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261204    gcc-8.5.0
alpha                 randconfig-2001-20261204    gcc-8.5.0
alpha                 randconfig-2200-20261204    gcc-8.5.0  smatch
alpha                randconfig-r2100-20261204    gcc-8.5.0  cocci
alpha                randconfig-r2102-20261204    gcc-14     cocci
alpha                randconfig-r2107-20261204    gcc-16.2.0 cocci
alpha                randconfig-r2109-20261204    clang-20   cocci
alpha                randconfig-r2300-20261204    gcc-11.5.0 sparse
alpha                randconfig-r2300-20261204    gcc-16.2.0 sparse
alpha                randconfig-r2304-20261204    gcc-16.2.0 sparse
alpha                randconfig-r2311-20261204    gcc-12.5.0 sparse
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                               allyesconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                      nsimosci_hs_defconfig    gcc-16.2.0
arc                   randconfig-1000-20261205    gcc-15.3.0
arc                   randconfig-1001-20261205    gcc-15.3.0
arc                   randconfig-2000-20261204    gcc-15.3.0
arc                   randconfig-2001-20261204    gcc-15.3.0
arc                   randconfig-2001-20261204    gcc-8.5.0
arc                   randconfig-2002-20261204    gcc-15.3.0
arc                   randconfig-2003-20261204    gcc-15.3.0
arc                   randconfig-2003-20261204    gcc-9.5.0
arc                   randconfig-2004-20261204    gcc-15.3.0
arc                   randconfig-2004-20261204    gcc-8.5.0
arc                   randconfig-2005-20261204    gcc-15.3.0
arc                   randconfig-2005-20261204    gcc-9.5.0
arc                   randconfig-2200-20261204    gcc-8.5.0  smatch
arc                  randconfig-r2109-20261204    gcc-16.2.0 cocci
arc                  randconfig-r2110-20261204    clang-20   cocci
arc                  randconfig-r2300-20261204    gcc-10.5.0 sparse
arc                  randconfig-r2307-20261204    gcc-8.5.0  sparse
arc                  randconfig-r2308-20261204    clang-17   sparse
arc                  randconfig-r2309-20261204    clang-20   sparse
arc                     vdk_hs38_smp_defconfig    clang-24
arm                                allnoconfig    clang-17
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                      davinci_all_defconfig    clang-24
arm                      davinci_all_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                             mmp2_defconfig    gcc-16.2.0
arm                         multi_v7_defconfig    gcc-16.2.0
arm                           pxa168_defconfig    gcc-16.2.0
arm                              pxa_defconfig    gcc-16.2.0
arm                             qcom_defconfig    clang-24
arm                   randconfig-1000-20261205    gcc-15.3.0
arm                   randconfig-1001-20261205    gcc-15.3.0
arm                   randconfig-1002-20261205    gcc-15.3.0
arm                   randconfig-1003-20261205    gcc-15.3.0
arm                   randconfig-2000-20261204    gcc-13.5.0
arm                   randconfig-2000-20261204    gcc-15.3.0
arm                   randconfig-2001-20261204    gcc-15.3.0
arm                   randconfig-2002-20261204    gcc-15.3.0
arm                   randconfig-2002-20261204    gcc-8.5.0
arm                   randconfig-2200-20261204    gcc-8.5.0  smatch
arm                  randconfig-r2100-20261204    clang-24   cocci
arm                  randconfig-r2101-20261204    gcc-14.4.0 cocci
arm                  randconfig-r2101-20261204    gcc-8.5.0  cocci
arm                  randconfig-r2102-20261204    gcc-8.5.0  cocci
arm                  randconfig-r2110-20261204    gcc-16.2.0 cocci
arm                  randconfig-r2301-20261204    gcc-16.2.0 sparse
arm                  randconfig-r2309-20261204    clang-24   sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261205    clang-17
arm64                 randconfig-1001-20261205    clang-17
arm64                 randconfig-1002-20261205    clang-17
arm64                 randconfig-1003-20261205    clang-17
arm64                 randconfig-2000-20261204    clang-24
arm64                 randconfig-2000-20261204    gcc-15.3.0
arm64                 randconfig-2001-20261204    clang-24
arm64                 randconfig-2001-20261204    gcc-15.3.0
arm64                 randconfig-2002-20261204    clang-20
arm64                 randconfig-2002-20261204    gcc-15.3.0
arm64                 randconfig-2200-20261204    gcc-14.4.0 smatch
arm64                randconfig-r2100-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2103-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2104-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2105-20261204    clang-24   cocci
arm64                randconfig-r2107-20261204    gcc-14     cocci
arm64                randconfig-r2108-20261204    gcc-16.2.0 cocci
arm64                randconfig-r2109-20261204    gcc-14     cocci
arm64                randconfig-r2109-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2302-20261204    gcc-16.2.0 sparse
arm64                randconfig-r2304-20261204    gcc-16.2.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261205    clang-17
csky                  randconfig-1001-20261205    clang-17
csky                  randconfig-2000-20261204    clang-24
csky                  randconfig-2000-20261204    gcc-11.5.0
csky                  randconfig-2001-20261204    clang-24
csky                  randconfig-2001-20261204    gcc-9.5.0
csky                  randconfig-2200-20261204    gcc-16.2.0 smatch
csky                 randconfig-r2103-20261204    gcc-10.5.0 cocci
csky                 randconfig-r2105-20261204    gcc-14     cocci
csky                 randconfig-r2107-20261204    clang-20   cocci
csky                 randconfig-r2305-20261204    gcc-16.2.0 sparse
csky                 randconfig-r2306-20261204    clang-24   sparse
csky                 randconfig-r2308-20261204    gcc-8.5.0  sparse
hexagon                           allmodconfig    clang-24
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    clang-24
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261205    gcc-8.5.0
hexagon               randconfig-1001-20261205    gcc-8.5.0
hexagon               randconfig-2000-20261204    clang-24
hexagon               randconfig-2001-20261204    clang-24
hexagon               randconfig-2200-20261204    clang-17   smatch
hexagon              randconfig-r2104-20261204    clang-24   cocci
hexagon              randconfig-r2106-20261204    gcc-16.2.0 cocci
hexagon              randconfig-r2111-20261204    gcc-14     cocci
hexagon              randconfig-r2303-20261204    gcc-8.5.0  sparse
hexagon              randconfig-r2306-20261204    clang-17   sparse
hexagon              randconfig-r2308-20261204    clang-24   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-14
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261205    gcc-14
i386                  randconfig-1000-20261206    gcc-12
i386                  randconfig-1001-20261205    gcc-14
i386                  randconfig-1001-20261206    gcc-12
i386                  randconfig-1002-20261205    gcc-14
i386                  randconfig-1002-20261206    gcc-12
i386                  randconfig-1003-20261205    gcc-14
i386                  randconfig-1003-20261206    gcc-12
i386                  randconfig-1004-20261205    gcc-14
i386                  randconfig-1004-20261206    gcc-12
i386                  randconfig-1005-20261205    gcc-14
i386                  randconfig-1005-20261206    gcc-12
i386                  randconfig-1006-20261205    gcc-14
i386                  randconfig-1006-20261206    gcc-12
i386                  randconfig-2000-20261204    gcc-14
i386                  randconfig-2001-20261204    gcc-14
i386                  randconfig-2002-20261204    clang-22
i386                  randconfig-2002-20261204    gcc-14
i386                  randconfig-2003-20261204    gcc-14
i386                  randconfig-2004-20261204    gcc-14
i386                  randconfig-2005-20261204    gcc-13
i386                  randconfig-2005-20261204    gcc-14
i386                  randconfig-2100-20261204    clang-22   cocci
i386                  randconfig-2100-20261204    gcc-14     cocci
i386                  randconfig-2101-20261204    gcc-14     cocci
i386                  randconfig-2102-20261204    gcc-14     cocci
i386                  randconfig-2103-20261204    gcc-14     cocci
i386                  randconfig-2104-20261204    clang-22   cocci
i386                  randconfig-2104-20261204    gcc-14     cocci
i386                  randconfig-2105-20261204    gcc-12     cocci
i386                  randconfig-2105-20261204    gcc-14     cocci
i386                  randconfig-2200-20261204    gcc-14     smatch
i386                  randconfig-2300-20261204    gcc-14     sparse
i386                  randconfig-2301-20261204    clang-22   sparse
i386                  randconfig-2301-20261204    gcc-14     sparse
i386                  randconfig-2302-20261204    gcc-14     sparse
i386                 randconfig-r2101-20261204    gcc-14     cocci
i386                 randconfig-r2108-20261204    gcc-14     cocci
i386                 randconfig-r2110-20261204    gcc-14     cocci
i386                 randconfig-r2302-20261204    gcc-11.5.0 sparse
loongarch                         allmodconfig    clang-19
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    clang-20
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261205    gcc-8.5.0
loongarch             randconfig-1001-20261205    gcc-8.5.0
loongarch             randconfig-2000-20261204    clang-24
loongarch             randconfig-2001-20261204    clang-24
loongarch             randconfig-2200-20261204    clang-18   smatch
loongarch            randconfig-r2106-20261204    clang-20   cocci
loongarch            randconfig-r2106-20261204    gcc-14     cocci
loongarch            randconfig-r2106-20261204    gcc-8.5.0  cocci
loongarch            randconfig-r2301-20261204    gcc-16.2.0 sparse
loongarch            randconfig-r2302-20261204    clang-20   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                          amcore_defconfig    clang-24
m68k                                 defconfig    clang-24
m68k                                 defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261204    gcc-8.5.0
m68k                  randconfig-2001-20261204    gcc-8.5.0
m68k                  randconfig-2200-20261204    gcc-16.2.0 smatch
m68k                 randconfig-r2104-20261204    gcc-14.4.0 cocci
m68k                 randconfig-r2104-20261204    gcc-8.5.0  cocci
m68k                 randconfig-r2303-20261204    gcc-11.5.0 sparse
m68k                 randconfig-r2304-20261204    gcc-11.5.0 sparse
m68k                 randconfig-r2305-20261204    gcc-8.5.0  sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze                           defconfig    gcc-16.2.0
microblaze            randconfig-2000-20261204    gcc-15.3.0
microblaze            randconfig-2000-20261204    gcc-8.5.0
microblaze            randconfig-2001-20261204    gcc-8.5.0
microblaze            randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze           randconfig-r2101-20261204    clang-24   cocci
microblaze           randconfig-r2105-20261204    gcc-8.5.0  cocci
microblaze           randconfig-r2108-20261204    gcc-14     cocci
microblaze           randconfig-r2109-20261204    gcc-16.2.0 cocci
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           ath25_defconfig    gcc-16.2.0
mips                          cobalt_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261204    clang-20
mips                  randconfig-2000-20261204    gcc-15.3.0
mips                  randconfig-2001-20261204    gcc-11.5.0
mips                  randconfig-2001-20261204    gcc-15.3.0
mips                  randconfig-2002-20261204    gcc-13.5.0
mips                  randconfig-2002-20261204    gcc-15.3.0
mips                  randconfig-2200-20261204    gcc-11.5.0 smatch
mips                 randconfig-r2103-20261204    clang-24   cocci
mips                 randconfig-r2105-20261204    gcc-14.4.0 cocci
mips                 randconfig-r2304-20261204    clang-24   sparse
mips                 randconfig-r2305-20261204    gcc-8.5.0  sparse
mips                 randconfig-r2306-20261204    gcc-8.5.0  sparse
nios2                          10m50_defconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                             allmodconfig    gcc-11.5.0
nios2                              allnoconfig    clang-24
nios2                              allnoconfig    gcc-11.5.0
nios2                                defconfig    clang-24
nios2                                defconfig    gcc-11.5.0
nios2                 randconfig-1000-20261205    gcc-8.5.0
nios2                 randconfig-1001-20261205    gcc-8.5.0
nios2                 randconfig-2000-20261204    clang-24
nios2                 randconfig-2001-20261204    clang-24
nios2                 randconfig-2200-20261204    gcc-8.5.0  smatch
nios2                randconfig-r2102-20261204    gcc-10.5.0 cocci
nios2                randconfig-r2110-20261204    gcc-8.5.0  cocci
nios2                randconfig-r2301-20261204    gcc-11.5.0 sparse
nios2                randconfig-r2309-20261204    gcc-8.5.0  sparse
openrisc                          allmodconfig    clang-20
openrisc                          allmodconfig    gcc-16.2.0
openrisc                           allnoconfig    clang-24
openrisc                           allnoconfig    gcc-16.2.0
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261204    gcc-15.3.0
openrisc              randconfig-2001-20261204    gcc-13.5.0
openrisc              randconfig-2001-20261204    gcc-15.3.0
openrisc              randconfig-2002-20261204    gcc-15.3.0
openrisc              randconfig-2002-20261204    gcc-16.2.0
openrisc             randconfig-r2106-20261204    gcc-16.2.0 cocci
openrisc             randconfig-r2111-20261204    gcc-16.2.0 cocci
openrisc             randconfig-r2308-20261204    clang-17   sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                             allnoconfig    gcc-16.2.0
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261206    gcc-12.5.0
parisc                randconfig-1001-20261206    gcc-14.4.0
parisc                randconfig-2000-20261204    clang-24
parisc                randconfig-2001-20261204    clang-24
parisc                randconfig-2200-20261204    gcc-11.5.0 smatch
parisc               randconfig-r2102-20261204    clang-24   cocci
parisc               randconfig-r2104-20261204    gcc-8.5.0  cocci
parisc               randconfig-r2105-20261204    clang-24   cocci
parisc               randconfig-r2107-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2109-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2303-20261204    gcc-10.5.0 sparse
parisc               randconfig-r2303-20261204    gcc-16.2.0 sparse
parisc               randconfig-r2309-20261204    clang-17   sparse
parisc64                             defconfig    clang-24
parisc64                             defconfig    gcc-16.2.0
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                            allnoconfig    gcc-16.2.0
powerpc                  canyonlands_defconfig    gcc-16.2.0
powerpc                      ep8248e_defconfig    clang-24
powerpc                      ep8248e_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    clang-24
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261206    gcc-8.5.0
powerpc               randconfig-2000-20261204    clang-17
powerpc               randconfig-2000-20261204    gcc-14.4.0
powerpc               randconfig-2001-20261204    clang-17
powerpc               randconfig-2002-20261204    clang-17
powerpc               randconfig-2002-20261204    clang-18
powerpc               randconfig-2200-20261204    clang-24   smatch
powerpc              randconfig-r2100-20261204    gcc-8.5.0  cocci
powerpc              randconfig-r2104-20261204    gcc-14     cocci
powerpc              randconfig-r2106-20261204    gcc-16.2.0 cocci
powerpc              randconfig-r2107-20261204    gcc-16.2.0 cocci
powerpc              randconfig-r2109-20261204    clang-24   cocci
powerpc              randconfig-r2301-20261204    gcc-16.2.0 sparse
powerpc              randconfig-r2303-20261204    clang-24   sparse
powerpc              randconfig-r2304-20261204    gcc-10.5.0 sparse
powerpc              randconfig-r2304-20261204    gcc-16.2.0 sparse
powerpc              randconfig-r2306-20261204    clang-24   sparse
powerpc                      tqm8540_defconfig    gcc-16.2.0
powerpc                      tqm8548_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261206    clang-24
powerpc64             randconfig-1001-20261206    gcc-15.3.0
powerpc64             randconfig-2000-20261204    clang-17
powerpc64             randconfig-2001-20261204    clang-17
powerpc64             randconfig-2001-20261204    gcc-8.5.0
powerpc64             randconfig-2002-20261204    clang-17
powerpc64             randconfig-2002-20261204    gcc-12.5.0
powerpc64             randconfig-2200-20261204    gcc-10.5.0 smatch
powerpc64            randconfig-r2101-20261204    gcc-8.5.0  cocci
powerpc64            randconfig-r2304-20261204    clang-24   sparse
powerpc64            randconfig-r2307-20261204    clang-17   sparse
powerpc64            randconfig-r2311-20261204    clang-17   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                              allnoconfig    gcc-16.2.0
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261205    gcc-15.3.0
riscv                 randconfig-1001-20261205    gcc-15.3.0
riscv                 randconfig-2000-20261204    clang-17
riscv                 randconfig-2000-20261204    clang-24
riscv                 randconfig-2001-20261204    clang-17
riscv                 randconfig-2001-20261204    gcc-8.5.0
riscv                 randconfig-2002-20261204    clang-17
riscv                 randconfig-2002-20261204    clang-24
riscv                 randconfig-2003-20261204    clang-17
riscv                 randconfig-2003-20261204    gcc-8.5.0
riscv                 randconfig-2004-20261204    clang-17
riscv                 randconfig-2005-20261204    clang-17
riscv                 randconfig-2005-20261204    clang-24
riscv                 randconfig-2200-20261204    gcc-8.5.0  smatch
riscv                randconfig-r2101-20261204    gcc-10.5.0 cocci
riscv                randconfig-r2102-20261204    clang-21   cocci
riscv                randconfig-r2103-20261204    clang-24   cocci
riscv                randconfig-r2103-20261204    gcc-14     cocci
riscv                randconfig-r2103-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2105-20261204    gcc-10.5.0 cocci
riscv                randconfig-r2105-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2111-20261204    gcc-16.2.0 cocci
riscv                randconfig-r2111-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2300-20261204    clang-24   sparse
riscv                randconfig-r2301-20261204    gcc-8.5.0  sparse
riscv                randconfig-r2305-20261204    clang-24   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261205    gcc-15.3.0
s390                  randconfig-1001-20261205    gcc-15.3.0
s390                  randconfig-2000-20261204    gcc-8.5.0
s390                  randconfig-2001-20261204    gcc-8.5.0
s390                  randconfig-2002-20261204    gcc-8.5.0
s390                  randconfig-2003-20261204    gcc-8.5.0
s390                  randconfig-2004-20261204    gcc-8.5.0
s390                  randconfig-2005-20261204    gcc-8.5.0
s390                  randconfig-2200-20261204    gcc-8.5.0  smatch
s390                 randconfig-r2101-20261204    clang-24   cocci
s390                 randconfig-r2101-20261204    gcc-8.5.0  cocci
s390                 randconfig-r2110-20261204    clang-17   cocci
s390                 randconfig-r2303-20261204    gcc-16.2.0 sparse
s390                 randconfig-r2305-20261204    gcc-10.5.0 sparse
s390                 randconfig-r2307-20261204    clang-24   sparse
s390                 randconfig-r2308-20261204    clang-24   sparse
s390                 randconfig-r2311-20261204    clang-24   sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                 allnoconfig    gcc-16.2.0
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                                   defconfig    gcc-16.2.0
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                           r7785rp_defconfig    clang-24
sh                    randconfig-1000-20261205    gcc-15.3.0
sh                    randconfig-1001-20261205    gcc-15.3.0
sh                    randconfig-2000-20261204    gcc-11.5.0
sh                    randconfig-2001-20261204    gcc-11.5.0
sh                    randconfig-2002-20261204    gcc-11.5.0
sh                    randconfig-2003-20261204    gcc-11.5.0
sh                    randconfig-2004-20261204    gcc-11.5.0
sh                    randconfig-2005-20261204    gcc-11.5.0
sh                    randconfig-2200-20261204    gcc-9.5.0  smatch
sh                   randconfig-r2100-20261204    gcc-14     cocci
sh                   randconfig-r2103-20261204    gcc-14.4.0 cocci
sh                   randconfig-r2106-20261204    gcc-16.2.0 cocci
sh                   randconfig-r2107-20261204    gcc-13.5.0 cocci
sh                   randconfig-r2111-20261204    clang-20   cocci
sh                   randconfig-r2309-20261204    gcc-15.3.0 sparse
sh                           rsk7201_defconfig    gcc-16.2.0
sh                            se7750_defconfig    clang-24
sparc                              allnoconfig    clang-24
sparc                              allnoconfig    gcc-16.2.0
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261205    clang-24
sparc                 randconfig-1001-20261205    clang-24
sparc                 randconfig-2000-20261204    gcc-14
sparc                 randconfig-2000-20261204    gcc-8.5.0
sparc                 randconfig-2001-20261204    gcc-14
sparc                 randconfig-2001-20261204    gcc-8.5.0
sparc                 randconfig-2200-20261204    gcc-16.2.0 smatch
sparc                randconfig-r2110-20261204    gcc-16.2.0 cocci
sparc                randconfig-r2111-20261204    gcc-8.5.0  cocci
sparc                randconfig-r2302-20261204    gcc-8.5.0  sparse
sparc                randconfig-r2310-20261204    clang-24   sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    clang-24
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261205    clang-24
sparc64               randconfig-1001-20261205    clang-24
sparc64               randconfig-2000-20261204    clang-24
sparc64               randconfig-2000-20261204    gcc-14
sparc64               randconfig-2001-20261204    clang-24
sparc64               randconfig-2001-20261204    gcc-14
sparc64               randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64              randconfig-r2100-20261204    clang-24   cocci
sparc64              randconfig-r2100-20261204    gcc-14.4.0 cocci
sparc64              randconfig-r2102-20261204    gcc-14.4.0 cocci
sparc64              randconfig-r2104-20261204    clang-24   cocci
sparc64              randconfig-r2105-20261204    clang-24   cocci
sparc64              randconfig-r2108-20261204    clang-20   cocci
sparc64              randconfig-r2108-20261204    gcc-16.2.0 cocci
sparc64              randconfig-r2303-20261204    gcc-10.5.0 sparse
sparc64              randconfig-r2307-20261204    clang-20   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-14
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    clang-24
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261205    clang-24
um                    randconfig-1001-20261205    clang-24
um                    randconfig-2000-20261204    gcc-14
um                    randconfig-2001-20261204    gcc-14
um                    randconfig-2200-20261204    clang-21   smatch
um                   randconfig-r2104-20261204    gcc-10.5.0 cocci
um                   randconfig-r2108-20261204    gcc-16.2.0 cocci
um                   randconfig-r2307-20261204    clang-24   sparse
um                   randconfig-r2309-20261204    clang-24   sparse
um                            x86_64_defconfig    clang-24
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261205    clang-22
x86_64      buildonly-randconfig-1000-20261205    gcc-14
x86_64      buildonly-randconfig-1001-20261205    clang-22
x86_64      buildonly-randconfig-1001-20261205    gcc-14
x86_64      buildonly-randconfig-1002-20261205    clang-22
x86_64      buildonly-randconfig-1002-20261205    gcc-14
x86_64      buildonly-randconfig-1003-20261205    gcc-14
x86_64      buildonly-randconfig-1004-20261205    clang-22
x86_64      buildonly-randconfig-1004-20261205    gcc-14
x86_64      buildonly-randconfig-1005-20261205    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261205    gcc-14
x86_64                randconfig-1000-20261206    gcc-14
x86_64                randconfig-1001-20261205    gcc-14
x86_64                randconfig-1001-20261206    gcc-14
x86_64                randconfig-1002-20261205    gcc-14
x86_64                randconfig-1002-20261206    gcc-14
x86_64                randconfig-1003-20261205    gcc-14
x86_64                randconfig-1003-20261206    gcc-14
x86_64                randconfig-1004-20261205    gcc-14
x86_64                randconfig-1004-20261206    gcc-14
x86_64                randconfig-1005-20261205    gcc-14
x86_64                randconfig-1005-20261206    gcc-14
x86_64                randconfig-2000-20261204    gcc-14
x86_64                randconfig-2001-20261204    gcc-14
x86_64                randconfig-2002-20261204    gcc-14
x86_64                randconfig-2003-20261204    gcc-14
x86_64                randconfig-2004-20261204    gcc-14
x86_64                randconfig-2005-20261204    gcc-14
x86_64                randconfig-2100-20261204    gcc-14     cocci
x86_64                randconfig-2101-20261204    gcc-14     cocci
x86_64                randconfig-2102-20261204    clang-22   cocci
x86_64                randconfig-2102-20261204    gcc-14     cocci
x86_64                randconfig-2103-20261204    clang-22   cocci
x86_64                randconfig-2103-20261204    gcc-14     cocci
x86_64                randconfig-2104-20261204    clang-22   cocci
x86_64                randconfig-2104-20261204    gcc-14     cocci
x86_64                randconfig-2105-20261204    gcc-14     cocci
x86_64                randconfig-2200-20261204    clang-22   smatch
x86_64                randconfig-2300-20261204    gcc-14     sparse
x86_64                randconfig-2301-20261204    gcc-14     sparse
x86_64                randconfig-2302-20261204    gcc-14     sparse
x86_64               randconfig-r2103-20261204    gcc-14     cocci
x86_64               randconfig-r2110-20261204    gcc-16.2.0 cocci
x86_64               randconfig-r2301-20261204    gcc-10.5.0 sparse
x86_64               randconfig-r2302-20261204    gcc-10.5.0 sparse
x86_64               randconfig-r2302-20261204    gcc-16.2.0 sparse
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
xtensa                randconfig-1000-20261205    clang-24
xtensa                randconfig-1001-20261205    clang-24
xtensa                randconfig-2000-20261204    clang-24
xtensa                randconfig-2000-20261204    gcc-8.5.0
xtensa                randconfig-2001-20261204    clang-24
xtensa                randconfig-2001-20261204    gcc-8.5.0
xtensa                randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa               randconfig-r2100-20261204    gcc-10.5.0 cocci
xtensa               randconfig-r2102-20261204    clang-24   cocci
xtensa               randconfig-r2107-20261204    gcc-8.5.0  cocci
xtensa               randconfig-r2108-20261204    gcc-8.5.0  cocci
xtensa               randconfig-r2300-20261204    gcc-8.5.0  sparse
xtensa               randconfig-r2305-20261204    gcc-16.2.0 sparse
xtensa               randconfig-r2307-20261204    clang-17   sparse
xtensa               randconfig-r2310-20261204    clang-17   sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
