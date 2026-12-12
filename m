Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062452;
	b=Q0XjXs3nuo4J5X1fx5sJ5h/SFOhaAASAKyAGh+ar/RrhWLbDVJtNQ3AGfEZxVoEOkxQx
	 M4frblxbs2gtn1/n9626gxmave0HVl4qNB1wp9z9uwQUmo1CDc2PD7vLAsWhNof3sorCo
	 xvh2cLysp8CLSwolX+sB4+XCbJ2cqmQGaXmtaioy4n6SmoiA62gieMxEQ42z1mcFMbGb2
	 sE9f5bZFTCMI7uqFfKO45nzj4M8qqw9bd3Ot9rQySKZGoLTFcM9acy7qaRB2pjpFuHU/p
	 uoskSB+Hmjo+mk+CQOHUuKKPH8Ri39mYHhASpORrZVgTDuv6eceF6Ue5dlLjGWJetZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062452;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=MyA3z++HJ3NWotyvim+e9blCCWUlLm4vh0QMq69AQg4=;
	b=ZgANvxwcyxv532dx0ThWvef6Lt/rmR4MOknsnHyyfpffJfZ4hyWEjUJfSmYMedQpPS+8
	 6Agy7lAVut3scesvRs2pBgqJ7PVKB2kgYXbc73dEI1aNlLmJv7a4xanuqNGuCpwZgDtYK
	 RSN1EcNNwELPiW2bV2oYOgu0+EGq3J4ZqUdzGykK5acEaCOQEiStK5eTuFuKDRscybzjW
	 nnc3jKUa+G2aJIeSJSpOSzKwkMppXccTv2qMaIGNb+ctNBhxhL0o7cKrUySA17QPm1Tle
	 hRaP/HKGTblv0+Sq/iyQ5SpB8ywcUjjKOChRYXjwnNGjC/zqk15gabE66I3bWj1Ek8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OKernUl+;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BA9606A31A
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22BA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OKernUl+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797062452; x=1828598452;
  h=date:from:to:cc:subject:message-id;
  bh=MyA3z++HJ3NWotyvim+e9blCCWUlLm4vh0QMq69AQg4=;
  b=OKernUl+xxsIfzJ4XrGck9qMbSqzzovUV4E/aQ+46F4jkRgwgHKmT96D
   Gw/F0MEBrUJabh61oyfGaeOC2Ew5DQL8W3iDWok3V6hbRLN4RrupnCUCc
   a6f7U2Vf9AxruDzxNFpGxCx/i5dgrxgLz0cH2tfj1aS0OygHjUisXG56I
   ZbznGIcfM1fo+Kn6cFtFLjqg3WDjv4m+cBxxIxLwAkRZChbpv2H+xtWir
   GMQznobpx2mU9qojuZnOOl2j1qH08/wkdl0Lh3qc5d6DpFXkQP19GKJkC
   1TtFQrtnITXJxYig7uU3G4pShp/a0U9aahlyaWflvi2Km/rcDIu27az2o
   Q==;
X-CSE-ConnectionGUID: 6yidahTiTo6V9II+7R6t0w==
X-CSE-MsgGUID: JUrz0OHITwC71bQ6hOGamQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6121412"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6121412"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 00:00:52 -0800
X-CSE-ConnectionGUID: Yyoc+d7dRQC2Z6FhCv6Csw==
X-CSE-MsgGUID: C188YzdMTpSloV5oU4IAEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16079742"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 12 Dec 2026 00:00:50 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcI2B-00000000CLX-2NG4;
	Sat, 12 Dec 2026 08:00:47 +0000
Date: Sat, 12 Dec 2026 16:00:27 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 4c0a6ba4032362f1949e83fdf882d2d288379080
Message-ID: <20261212160027.4CGhWbRp-lkp@intel.com>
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
branch HEAD: 4c0a6ba4032362f1949e83fdf882d2d288379080  mm/hugetlb: use account_new_hugetlb_folio() in add_hugetlb_folio()

elapsed time: 1533m

configs tested: 562
configs skipped: 19

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       allnoconfig    gcc-16.2.0
alpha                      allyesconfig    gcc-16.2.0
alpha                         defconfig    gcc-16.2.0
alpha          randconfig-2000-20261211    gcc-8.5.0
alpha          randconfig-2001-20261211    gcc-8.5.0
alpha          randconfig-2200-20261211    gcc-8.5.0  smatch
alpha         randconfig-r2105-20261211    gcc-14.4.0 cocci
alpha         randconfig-r2109-20261211    clang-22   cocci
alpha         randconfig-r2109-20261211    gcc-8.5.0  cocci
alpha         randconfig-r2308-20261211    gcc-9.5.0  sparse
arc                        allmodconfig    clang-24
arc                        allmodconfig    gcc-16.2.0
arc                         allnoconfig    gcc-16.2.0
arc                    axs101_defconfig    gcc-16.2.0
arc                           defconfig    gcc-16.2.0
arc                   haps_hs_defconfig    gcc-16.2.0
arc            randconfig-2000-20261211    gcc-11.5.0
arc            randconfig-2000-20261211    gcc-8.5.0
arc            randconfig-2001-20261211    gcc-13.5.0
arc            randconfig-2001-20261211    gcc-8.5.0
arc            randconfig-2002-20261211    gcc-8.5.0
arc            randconfig-2003-20261211    gcc-8.5.0
arc            randconfig-2004-20261211    gcc-8.5.0
arc            randconfig-2005-20261211    gcc-8.5.0
arc            randconfig-2006-20261211    clang-19
arc            randconfig-2006-20261211    clang-24
arc            randconfig-2007-20261211    clang-19
arc            randconfig-2007-20261211    clang-24
arc            randconfig-2200-20261211    gcc-9.5.0  smatch
arc           randconfig-r2103-20261211    gcc-14.4.0 cocci
arc           randconfig-r2104-20261211    gcc-14.4.0 cocci
arc           randconfig-r2107-20261211    gcc-8.5.0  cocci
arc           randconfig-r2307-20261211    gcc-16.2.0 sparse
arc           randconfig-r2307-20261211    gcc-8.5.0  sparse
arc                  vdk_hs38_defconfig    clang-24
arm                         allnoconfig    gcc-16.2.0
arm                        allyesconfig    clang-24
arm                           defconfig    clang-24
arm                           defconfig    gcc-16.2.0
arm                    exynos_defconfig    clang-17
arm                integrator_defconfig    clang-24
arm                jornada720_defconfig    clang-24
arm                  keystone_defconfig    gcc-16.2.0
arm             milbeaut_m10v_defconfig    clang-17
arm                  mvebu_v7_defconfig    gcc-16.2.0
arm                     omap1_defconfig    gcc-16.2.0
arm                   orion5x_defconfig    clang-24
arm                    pxa168_defconfig    gcc-16.2.0
arm                      qcom_defconfig    gcc-16.2.0
arm            randconfig-2000-20261211    clang-19
arm            randconfig-2000-20261211    clang-21
arm            randconfig-2000-20261211    clang-24
arm            randconfig-2001-20261211    clang-17
arm            randconfig-2001-20261211    clang-21
arm            randconfig-2001-20261211    clang-24
arm            randconfig-2002-20261211    clang-21
arm            randconfig-2002-20261211    clang-24
arm            randconfig-2002-20261211    gcc-8.5.0
arm            randconfig-2003-20261211    clang-19
arm            randconfig-2003-20261211    clang-24
arm            randconfig-2004-20261211    clang-19
arm            randconfig-2004-20261211    clang-24
arm            randconfig-2005-20261211    clang-19
arm            randconfig-2005-20261211    clang-24
arm            randconfig-2006-20261211    clang-19
arm            randconfig-2006-20261211    clang-24
arm            randconfig-2200-20261211    gcc-8.5.0  smatch
arm           randconfig-r2102-20261211    gcc-8.5.0  cocci
arm           randconfig-r2108-20261211    gcc-8.5.0  cocci
arm           randconfig-r2311-20261211    gcc-9.5.0  sparse
arm              vt8500_v6_v7_defconfig    clang-24
arm64                      alldefconfig    clang-24
arm64                       allnoconfig    gcc-16.2.0
arm64                         defconfig    gcc-16.2.0
arm64          randconfig-2000-20261211    clang-21
arm64          randconfig-2000-20261211    clang-24
arm64          randconfig-2000-20261211    gcc-8.5.0
arm64          randconfig-2001-20261211    clang-21
arm64          randconfig-2001-20261211    clang-24
arm64          randconfig-2002-20261211    clang-17
arm64          randconfig-2002-20261211    clang-21
arm64          randconfig-2002-20261211    clang-24
arm64          randconfig-2003-20261211    gcc-8.5.0
arm64          randconfig-2003-20261211    gcc-9.5.0
arm64          randconfig-2004-20261211    clang-19
arm64          randconfig-2004-20261211    gcc-9.5.0
arm64          randconfig-2005-20261211    clang-24
arm64          randconfig-2005-20261211    gcc-9.5.0
arm64          randconfig-2006-20261211    gcc-12.5.0
arm64          randconfig-2006-20261211    gcc-9.5.0
arm64         randconfig-r2100-20261211    gcc-8.5.0  cocci
arm64         randconfig-r2302-20261211    gcc-12.5.0 sparse
arm64         randconfig-r2303-20261211    gcc-12.5.0 sparse
csky                       allmodconfig    gcc-16.2.0
csky                        allnoconfig    gcc-16.2.0
csky                          defconfig    gcc-16.2.0
csky           randconfig-2000-20261211    gcc-11.5.0
csky           randconfig-2001-20261211    gcc-11.5.0
csky           randconfig-2001-20261211    gcc-9.5.0
csky           randconfig-2002-20261211    gcc-11.5.0
csky           randconfig-2002-20261211    gcc-9.5.0
csky           randconfig-2003-20261211    gcc-9.5.0
csky           randconfig-2200-20261211    gcc-9.5.0  smatch
csky          randconfig-r2101-20261211    clang-20   cocci
csky          randconfig-r2102-20261211    gcc-14.4.0 cocci
csky          randconfig-r2102-20261211    gcc-8.5.0  cocci
csky          randconfig-r2104-20261211    gcc-14.4.0 cocci
csky          randconfig-r2105-20261211    gcc-12.5.0 cocci
csky          randconfig-r2106-20261211    gcc-12.5.0 cocci
csky          randconfig-r2106-20261211    gcc-8.5.0  cocci
csky          randconfig-r2110-20261211    gcc-13.5.0 cocci
csky          randconfig-r2300-20261211    gcc-16.2.0 sparse
hexagon                    allmodconfig    gcc-16.2.0
hexagon                     allnoconfig    gcc-16.2.0
hexagon                       defconfig    clang-24
hexagon                       defconfig    gcc-16.2.0
hexagon        randconfig-2000-20261211    clang-19
hexagon        randconfig-2000-20261211    gcc-11.5.0
hexagon        randconfig-2001-20261211    clang-24
hexagon        randconfig-2001-20261211    gcc-11.5.0
hexagon        randconfig-2002-20261211    clang-24
hexagon        randconfig-2003-20261211    clang-21
hexagon        randconfig-2003-20261211    clang-24
hexagon        randconfig-2200-20261211    clang-17   smatch
hexagon        randconfig-2200-20261211    clang-20   smatch
hexagon       randconfig-r2310-20261211    gcc-9.5.0  sparse
i386                       allmodconfig    clang-22
i386                        allnoconfig    gcc-16.2.0
i386                       allyesconfig    clang-22
i386                          defconfig    clang-22
i386                          defconfig    gcc-16.2.0
i386           randconfig-2000-20261211    clang-22
i386           randconfig-2001-20261211    clang-22
i386           randconfig-2001-20261211    gcc-14
i386           randconfig-2002-20261211    clang-22
i386           randconfig-2003-20261211    clang-22
i386           randconfig-2003-20261211    gcc-14
i386           randconfig-2004-20261211    clang-22
i386           randconfig-2004-20261211    gcc-14
i386           randconfig-2005-20261211    clang-22
i386           randconfig-2006-20261211    clang-22
i386           randconfig-2006-20261211    gcc-14
i386           randconfig-2007-20261211    clang-22
i386           randconfig-2007-20261211    gcc-14
i386           randconfig-2008-20261211    clang-22
i386           randconfig-2008-20261211    gcc-14
i386           randconfig-2009-20261211    gcc-14
i386           randconfig-2010-20261211    gcc-14
i386           randconfig-2011-20261211    gcc-14
i386           randconfig-2012-20261211    gcc-14
i386           randconfig-2100-20261211    clang-22   cocci
i386           randconfig-2100-20261211    clang-23   cocci
i386           randconfig-2100-20261211    gcc-14     cocci
i386           randconfig-2101-20261211    clang-22   cocci
i386           randconfig-2101-20261211    clang-23   cocci
i386           randconfig-2102-20261211    clang-22   cocci
i386           randconfig-2102-20261211    clang-23   cocci
i386           randconfig-2103-20261211    clang-22   cocci
i386           randconfig-2103-20261211    clang-23   cocci
i386           randconfig-2104-20261211    clang-22   cocci
i386           randconfig-2104-20261211    clang-23   cocci
i386           randconfig-2104-20261211    gcc-14     cocci
i386           randconfig-2105-20261211    clang-22   cocci
i386           randconfig-2105-20261211    clang-23   cocci
i386           randconfig-2200-20261211    clang-22   smatch
i386           randconfig-2300-20261211    clang-23   sparse
i386           randconfig-2300-20261211    gcc-14     sparse
i386           randconfig-2301-20261211    clang-23   sparse
i386           randconfig-2301-20261211    gcc-14     sparse
i386           randconfig-2302-20261211    gcc-14     sparse
i386          randconfig-r2105-20261211    clang-20   cocci
i386          randconfig-r2106-20261211    clang-22   cocci
i386          randconfig-r2110-20261211    gcc-12.5.0 cocci
i386          randconfig-r2304-20261211    gcc-14     sparse
i386          randconfig-r2305-20261211    gcc-12.5.0 sparse
i386          randconfig-r2307-20261211    clang-22   sparse
loongarch                   allnoconfig    gcc-16.2.0
loongarch                     defconfig    clang-24
loongarch          loongson64_defconfig    gcc-16.2.0
loongarch      randconfig-2000-20261211    gcc-9.5.0
loongarch      randconfig-2001-20261211    gcc-9.5.0
loongarch      randconfig-2002-20261211    clang-24
loongarch      randconfig-2002-20261211    gcc-16.2.0
loongarch      randconfig-2003-20261211    clang-24
loongarch      randconfig-2003-20261211    gcc-16.2.0
loongarch      randconfig-2200-20261211    clang-21   smatch
loongarch     randconfig-r2100-20261211    gcc-8.5.0  cocci
loongarch     randconfig-r2108-20261211    gcc-11.5.0 cocci
loongarch     randconfig-r2110-20261211    clang-22   cocci
loongarch     randconfig-r2110-20261211    gcc-8.5.0  cocci
loongarch     randconfig-r2302-20261211    clang-17   sparse
loongarch     randconfig-r2302-20261211    gcc-16.2.0 sparse
loongarch     randconfig-r2305-20261211    clang-17   sparse
m68k                       alldefconfig    gcc-16.2.0
m68k                       allmodconfig    gcc-16.2.0
m68k                        allnoconfig    gcc-16.2.0
m68k                       allyesconfig    clang-24
m68k                       allyesconfig    gcc-16.2.0
m68k                          defconfig    clang-24
m68k                 m5282evb_defconfig    gcc-16.2.0
m68k                      q40_defconfig    clang-24
m68k           randconfig-2000-20261211    gcc-8.5.0
m68k           randconfig-2001-20261211    gcc-8.5.0
m68k           randconfig-2200-20261211    gcc-16.2.0 smatch
m68k          randconfig-r2110-20261211    gcc-8.5.0  cocci
m68k          randconfig-r2304-20261211    gcc-16.2.0 sparse
m68k          randconfig-r2311-20261211    gcc-8.5.0  sparse
microblaze                 alldefconfig    gcc-16.2.0
microblaze                  allnoconfig    gcc-16.2.0
microblaze                 allyesconfig    gcc-16.2.0
microblaze                    defconfig    clang-24
microblaze     randconfig-2000-20261211    gcc-8.5.0
microblaze     randconfig-2001-20261211    gcc-8.5.0
microblaze     randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze    randconfig-r2107-20261211    gcc-11.5.0 cocci
microblaze    randconfig-r2108-20261211    gcc-8.5.0  cocci
microblaze    randconfig-r2111-20261211    clang-22   cocci
microblaze    randconfig-r2300-20261211    clang-17   sparse
mips                        allnoconfig    gcc-16.2.0
mips                       allyesconfig    gcc-16.2.0
mips               cu1000-neo_defconfig    clang-20
mips               cu1830-neo_defconfig    gcc-16.2.0
mips                    eyeq5_defconfig    clang-20
mips                    eyeq6_defconfig    clang-24
mips               eyeq6lplus_defconfig    clang-24
mips                     gcw0_defconfig    clang-24
mips                     gcw0_defconfig    gcc-16.2.0
mips                 lemote2f_defconfig    clang-24
mips                maltasmvp_defconfig    gcc-16.2.0
mips           randconfig-2000-20261211    gcc-13.5.0
mips           randconfig-2000-20261211    gcc-15.3.0
mips           randconfig-2001-20261211    gcc-15.3.0
mips           randconfig-2002-20261211    gcc-13.5.0
mips           randconfig-2002-20261211    gcc-15.3.0
mips           randconfig-2200-20261211    clang-18   smatch
mips           randconfig-2200-20261211    clang-24   smatch
mips          randconfig-r2100-20261211    gcc-14.4.0 cocci
mips          randconfig-r2100-20261211    gcc-8.5.0  cocci
mips          randconfig-r2101-20261211    gcc-8.5.0  cocci
mips          randconfig-r2307-20261211    gcc-8.5.0  sparse
mips          randconfig-r2308-20261211    gcc-10.5.0 sparse
mips          randconfig-r2310-20261211    gcc-9.5.0  sparse
mips          randconfig-r2311-20261211    gcc-15.3.0 sparse
mips                  vocore2_defconfig    clang-20
nios2                      allmodconfig    clang-20
nios2                       allnoconfig    clang-19
nios2                       allnoconfig    clang-24
nios2                         defconfig    clang-24
nios2          randconfig-2000-20261211    gcc-9.5.0
nios2          randconfig-2001-20261211    gcc-9.5.0
nios2          randconfig-2002-20261211    clang-24
nios2          randconfig-2002-20261211    gcc-8.5.0
nios2          randconfig-2003-20261211    clang-24
nios2          randconfig-2003-20261211    gcc-9.5.0
nios2          randconfig-2200-20261211    gcc-8.5.0  smatch
nios2         randconfig-r2101-20261211    gcc-14.4.0 cocci
nios2         randconfig-r2105-20261211    gcc-14.4.0 cocci
nios2         randconfig-r2300-20261211    gcc-12.5.0 sparse
nios2         randconfig-r2301-20261211    gcc-12.5.0 sparse
nios2         randconfig-r2303-20261211    gcc-9.5.0  sparse
nios2         randconfig-r2311-20261211    gcc-16.2.0 sparse
openrisc                   allmodconfig    clang-20
openrisc                    allnoconfig    clang-19
openrisc                    allnoconfig    clang-24
openrisc                      defconfig    gcc-16.2.0
openrisc       randconfig-2000-20261211    gcc-15.3.0
openrisc       randconfig-2001-20261211    gcc-15.3.0
openrisc       randconfig-2001-20261211    gcc-16.2.0
openrisc       randconfig-2002-20261211    gcc-15.3.0
openrisc       randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc      randconfig-r2107-20261211    clang-22   cocci
openrisc      randconfig-r2109-20261211    gcc-11.5.0 cocci
openrisc      randconfig-r2306-20261211    gcc-8.5.0  sparse
openrisc      randconfig-r2311-20261211    gcc-9.5.0  sparse
parisc                      allnoconfig    clang-19
parisc                      allnoconfig    clang-24
parisc                     allyesconfig    clang-17
parisc                     allyesconfig    clang-24
parisc                     allyesconfig    gcc-16.2.0
parisc                        defconfig    gcc-16.2.0
parisc         randconfig-2000-20261211    gcc-9.5.0
parisc         randconfig-2001-20261211    gcc-9.5.0
parisc         randconfig-2002-20261211    gcc-10.5.0
parisc         randconfig-2002-20261211    gcc-13.5.0
parisc         randconfig-2003-20261211    gcc-10.5.0
parisc         randconfig-2003-20261211    gcc-11.5.0
parisc         randconfig-2200-20261211    gcc-15.3.0 smatch
parisc        randconfig-r2111-20261211    gcc-15.3.0 cocci
parisc        randconfig-r2301-20261211    gcc-16.2.0 sparse
parisc        randconfig-r2307-20261211    gcc-9.5.0  sparse
parisc64                      defconfig    clang-24
powerpc                     allnoconfig    clang-19
powerpc                     allnoconfig    clang-24
powerpc                    g5_defconfig    clang-24
powerpc             microwatt_defconfig    clang-24
powerpc           mpc8315_rdb_defconfig    gcc-16.2.0
powerpc           mpc836x_rdk_defconfig    clang-24
powerpc        randconfig-2000-20261211    clang-24
powerpc        randconfig-2000-20261211    gcc-16.2.0
powerpc        randconfig-2001-20261211    clang-22
powerpc        randconfig-2001-20261211    gcc-16.2.0
powerpc        randconfig-2002-20261211    gcc-14.4.0
powerpc        randconfig-2002-20261211    gcc-16.2.0
powerpc        randconfig-2003-20261211    clang-17
powerpc        randconfig-2003-20261211    gcc-10.5.0
powerpc        randconfig-2004-20261211    gcc-10.5.0
powerpc        randconfig-2004-20261211    gcc-8.5.0
powerpc        randconfig-2200-20261211    clang-17   smatch
powerpc        randconfig-2200-20261211    clang-24   smatch
powerpc       randconfig-r2101-20261211    gcc-8.5.0  cocci
powerpc       randconfig-r2103-20261211    gcc-8.5.0  cocci
powerpc       randconfig-r2108-20261211    gcc-8.5.0  cocci
powerpc       randconfig-r2109-20261211    gcc-8.5.0  cocci
powerpc       randconfig-r2110-20261211    gcc-11.5.0 cocci
powerpc       randconfig-r2111-20261211    gcc-8.5.0  cocci
powerpc       randconfig-r2300-20261211    gcc-9.5.0  sparse
powerpc       randconfig-r2304-20261211    gcc-12.5.0 sparse
powerpc       randconfig-r2305-20261211    gcc-16.2.0 sparse
powerpc       randconfig-r2309-20261211    gcc-8.5.0  sparse
powerpc              socrates_defconfig    gcc-16.2.0
powerpc                  warp_defconfig    gcc-16.2.0
powerpc           xes_mpc85xx_defconfig    clang-20
powerpc64                  alldefconfig    clang-24
powerpc64      randconfig-2000-20261211    gcc-16.2.0
powerpc64      randconfig-2001-20261211    clang-24
powerpc64      randconfig-2001-20261211    gcc-16.2.0
powerpc64      randconfig-2002-20261211    gcc-16.2.0
powerpc64      randconfig-2003-20261211    gcc-10.5.0
powerpc64      randconfig-2004-20261211    gcc-10.5.0
powerpc64      randconfig-2004-20261211    gcc-8.5.0
powerpc64      randconfig-2200-20261211    clang-24   smatch
powerpc64     randconfig-r2103-20261211    clang-20   cocci
powerpc64     randconfig-r2107-20261211    gcc-12.5.0 cocci
powerpc64     randconfig-r2306-20261211    gcc-9.5.0  sparse
riscv                       allnoconfig    clang-19
riscv                       allnoconfig    clang-24
riscv                      allyesconfig    clang-24
riscv                         defconfig    clang-24
riscv                         defconfig    gcc-16.2.0
riscv       nommu_k210_sdcard_defconfig    gcc-16.2.0
riscv          randconfig-2000-20261211    clang-24
riscv          randconfig-2000-20261211    gcc-8.5.0
riscv          randconfig-2001-20261211    clang-24
riscv          randconfig-2002-20261211    clang-24
riscv          randconfig-2003-20261211    clang-24
riscv          randconfig-2004-20261211    clang-24
riscv          randconfig-2004-20261211    gcc-8.5.0
riscv          randconfig-2005-20261211    clang-24
riscv          randconfig-2006-20261211    clang-17
riscv          randconfig-2006-20261211    clang-24
riscv          randconfig-2007-20261211    clang-24
riscv          randconfig-2200-20261211    gcc-12.5.0 smatch
riscv         randconfig-r2107-20261211    gcc-8.5.0  cocci
riscv         randconfig-r2111-20261211    gcc-8.5.0  cocci
s390                       allmodconfig    clang-17
s390                       allmodconfig    clang-24
s390                        allnoconfig    clang-19
s390                        allnoconfig    clang-24
s390                          defconfig    clang-18
s390                          defconfig    gcc-16.2.0
s390           randconfig-2000-20261211    gcc-14.4.0
s390           randconfig-2000-20261211    gcc-8.5.0
s390           randconfig-2001-20261211    gcc-14.4.0
s390           randconfig-2001-20261211    gcc-16.2.0
s390           randconfig-2002-20261211    gcc-14.4.0
s390           randconfig-2003-20261211    gcc-14.4.0
s390           randconfig-2003-20261211    gcc-16.2.0
s390           randconfig-2004-20261211    clang-24
s390           randconfig-2004-20261211    gcc-14.4.0
s390           randconfig-2005-20261211    clang-17
s390           randconfig-2005-20261211    gcc-14.4.0
s390           randconfig-2006-20261211    clang-24
s390           randconfig-2006-20261211    gcc-8.5.0
s390           randconfig-2007-20261211    clang-24
s390           randconfig-2200-20261211    gcc-8.5.0  smatch
s390          randconfig-r2100-20261211    gcc-14.4.0 cocci
s390          randconfig-r2106-20261211    gcc-8.5.0  cocci
s390          randconfig-r2107-20261211    clang-19   cocci
s390          randconfig-r2301-20261211    gcc-9.5.0  sparse
s390          randconfig-r2310-20261211    gcc-8.5.0  sparse
sh                         allmodconfig    gcc-16.2.0
sh                          allnoconfig    clang-19
sh                          allnoconfig    clang-24
sh                         allyesconfig    clang-17
sh                         allyesconfig    clang-24
sh                         allyesconfig    gcc-16.2.0
sh                            defconfig    gcc-14
sh                            defconfig    gcc-16.2.0
sh          ecovec24-romimage_defconfig    clang-20
sh               magicpanelr2_defconfig    gcc-16.2.0
sh                    r7785rp_defconfig    clang-20
sh             randconfig-2000-20261211    gcc-15.3.0
sh             randconfig-2000-20261211    gcc-16.2.0
sh             randconfig-2001-20261211    gcc-16.2.0
sh             randconfig-2002-20261211    gcc-11.5.0
sh             randconfig-2002-20261211    gcc-16.2.0
sh             randconfig-2003-20261211    gcc-16.2.0
sh             randconfig-2003-20261211    gcc-9.5.0
sh             randconfig-2004-20261211    gcc-16.2.0
sh             randconfig-2005-20261211    gcc-16.2.0
sh             randconfig-2006-20261211    clang-24
sh             randconfig-2006-20261211    gcc-11.5.0
sh             randconfig-2007-20261211    clang-24
sh             randconfig-2007-20261211    gcc-13.5.0
sh             randconfig-2200-20261211    gcc-13.5.0 smatch
sh            randconfig-r2101-20261211    gcc-8.5.0  cocci
sh            randconfig-r2101-20261211    gcc-9.5.0  cocci
sh            randconfig-r2102-20261211    gcc-14.4.0 cocci
sh            randconfig-r2105-20261211    gcc-8.5.0  cocci
sh            randconfig-r2302-20261211    gcc-9.5.0  sparse
sh            randconfig-r2304-20261211    gcc-9.5.0  sparse
sh            randconfig-r2306-20261211    gcc-16.2.0 sparse
sh            randconfig-r2308-20261211    gcc-9.5.0  sparse
sh            randconfig-r2309-20261211    gcc-16.2.0 sparse
sh                    rsk7264_defconfig    clang-24
sh                    sdk7780_defconfig    gcc-16.2.0
sh                     se7722_defconfig    gcc-16.2.0
sh                       sh03_defconfig    clang-20
sh                       sh03_defconfig    gcc-16.2.0
sh                  sh7785lcr_defconfig    clang-24
sh                  sh7785lcr_defconfig    gcc-16.2.0
sparc                       allnoconfig    clang-19
sparc                       allnoconfig    clang-24
sparc                         defconfig    gcc-16.2.0
sparc          randconfig-2000-20261211    clang-24
sparc          randconfig-2000-20261211    gcc-15.3.0
sparc          randconfig-2001-20261211    clang-24
sparc          randconfig-2001-20261211    gcc-8.5.0
sparc          randconfig-2002-20261211    clang-24
sparc          randconfig-2003-20261211    clang-24
sparc          randconfig-2200-20261211    gcc-13.5.0 smatch
sparc         randconfig-r2100-20261211    gcc-15.3.0 cocci
sparc         randconfig-r2111-20261211    gcc-12.5.0 cocci
sparc         randconfig-r2303-20261211    gcc-16.2.0 sparse
sparc         randconfig-r2308-20261211    gcc-16.2.0 sparse
sparc         randconfig-r2310-20261211    gcc-16.2.0 sparse
sparc         randconfig-r2311-20261211    gcc-8.5.0  sparse
sparc64                    allmodconfig    clang-20
sparc64                       defconfig    clang-24
sparc64                       defconfig    gcc-14
sparc64        randconfig-2000-20261211    clang-24
sparc64        randconfig-2001-20261211    clang-24
sparc64        randconfig-2002-20261211    clang-24
sparc64        randconfig-2003-20261211    clang-24
sparc64        randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64       randconfig-r2102-20261211    clang-20   cocci
sparc64       randconfig-r2103-20261211    gcc-8.5.0  cocci
sparc64       randconfig-r2104-20261211    gcc-8.5.0  cocci
sparc64       randconfig-r2105-20261211    gcc-8.5.0  cocci
sparc64       randconfig-r2106-20261211    gcc-11.5.0 cocci
sparc64       randconfig-r2106-20261211    gcc-8.5.0  cocci
um                         alldefconfig    clang-20
um                         allmodconfig    clang-17
um                         allmodconfig    clang-24
um                          allnoconfig    clang-19
um                          allnoconfig    clang-24
um                         allyesconfig    gcc-16.2.0
um                            defconfig    clang-24
um                            defconfig    gcc-14
um                       i386_defconfig    gcc-14
um             randconfig-2000-20261211    clang-24
um             randconfig-2000-20261211    gcc-14
um             randconfig-2001-20261211    clang-24
um             randconfig-2001-20261211    gcc-14
um             randconfig-2002-20261211    clang-24
um             randconfig-2003-20261211    clang-24
um             randconfig-2200-20261211    gcc-14     smatch
um            randconfig-r2101-20261211    gcc-14.4.0 cocci
um            randconfig-r2102-20261211    gcc-14     cocci
um            randconfig-r2108-20261211    clang-22   cocci
um            randconfig-r2109-20261211    gcc-12.5.0 cocci
um            randconfig-r2301-20261211    clang-17   sparse
um            randconfig-r2308-20261211    gcc-8.5.0  sparse
um                     x86_64_defconfig    clang-24
um                     x86_64_defconfig    gcc-14
x86_64                      allnoconfig    clang-19
x86_64                      allnoconfig    clang-24
x86_64                        defconfig    gcc-14
x86_64                            kexec    clang-22
x86_64                            kexec    clang-23
x86_64         randconfig-2000-20261211    clang-23
x86_64         randconfig-2000-20261211    gcc-14
x86_64         randconfig-2001-20261211    gcc-14
x86_64         randconfig-2002-20261211    clang-23
x86_64         randconfig-2002-20261211    gcc-14
x86_64         randconfig-2003-20261211    clang-23
x86_64         randconfig-2003-20261211    gcc-14
x86_64         randconfig-2004-20261211    gcc-13
x86_64         randconfig-2004-20261211    gcc-14
x86_64         randconfig-2005-20261211    gcc-14
x86_64         randconfig-2006-20261211    clang-22
x86_64         randconfig-2006-20261211    clang-23
x86_64         randconfig-2007-20261211    clang-22
x86_64         randconfig-2007-20261211    clang-23
x86_64         randconfig-2008-20261211    clang-22
x86_64         randconfig-2008-20261211    clang-23
x86_64         randconfig-2008-20261211    gcc-14
x86_64         randconfig-2009-20261211    clang-22
x86_64         randconfig-2009-20261211    clang-23
x86_64         randconfig-2010-20261211    clang-22
x86_64         randconfig-2010-20261211    clang-23
x86_64         randconfig-2011-20261211    clang-22
x86_64         randconfig-2011-20261211    clang-23
x86_64         randconfig-2011-20261211    gcc-12
x86_64         randconfig-2100-20261211    gcc-14     cocci
x86_64         randconfig-2101-20261211    gcc-14     cocci
x86_64         randconfig-2102-20261211    gcc-14     cocci
x86_64         randconfig-2103-20261211    clang-22   cocci
x86_64         randconfig-2103-20261211    gcc-14     cocci
x86_64         randconfig-2104-20261211    gcc-14     cocci
x86_64         randconfig-2105-20261211    clang-22   cocci
x86_64         randconfig-2105-20261211    gcc-14     cocci
x86_64         randconfig-2200-20261211    gcc-14     smatch
x86_64         randconfig-2300-20261211    gcc-14     sparse
x86_64         randconfig-2301-20261211    clang-23   sparse
x86_64         randconfig-2301-20261211    gcc-14     sparse
x86_64         randconfig-2302-20261211    gcc-14     sparse
x86_64        randconfig-r2104-20261211    gcc-14     cocci
x86_64        randconfig-r2104-20261211    gcc-8.5.0  cocci
x86_64        randconfig-r2303-20261211    clang-17   sparse
x86_64        randconfig-r2307-20261211    gcc-9.5.0  sparse
x86_64        randconfig-r2309-20261211    clang-22   sparse
x86_64                         rhel-9.4    clang-22
x86_64                         rhel-9.4    clang-23
x86_64                     rhel-9.4-bpf    clang-22
x86_64                     rhel-9.4-bpf    clang-23
x86_64                     rhel-9.4-bpf    gcc-14
x86_64                    rhel-9.4-func    clang-22
x86_64                    rhel-9.4-func    clang-23
x86_64              rhel-9.4-kselftests    clang-22
x86_64              rhel-9.4-kselftests    clang-23
x86_64                   rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-kunit    gcc-14
x86_64                     rhel-9.4-ltp    clang-22
x86_64                     rhel-9.4-ltp    clang-23
x86_64                     rhel-9.4-ltp    gcc-14
x86_64                    rhel-9.4-rust    clang-22
x86_64                    rhel-9.4-rust    clang-22
x86_64                    rhel-9.4-rust    clang-23
xtensa                     alldefconfig    gcc-16.2.0
xtensa                      allnoconfig    clang-19
xtensa                      allnoconfig    clang-24
xtensa                     allyesconfig    clang-20
xtensa                 common_defconfig    gcc-16.2.0
xtensa            nommu_kc705_defconfig    gcc-16.2.0
xtensa         randconfig-2000-20261211    gcc-11.5.0
xtensa         randconfig-2000-20261211    gcc-8.5.0
xtensa         randconfig-2001-20261211    gcc-11.5.0
xtensa         randconfig-2002-20261211    clang-24
xtensa         randconfig-2003-20261211    clang-24
xtensa         randconfig-2200-20261211    gcc-8.5.0  smatch
xtensa        randconfig-r2100-20261211    clang-20   cocci
xtensa        randconfig-r2103-20261211    gcc-8.5.0  cocci
xtensa        randconfig-r2104-20261211    clang-20   cocci
xtensa        randconfig-r2108-20261211    gcc-12.5.0 cocci
xtensa        randconfig-r2109-20261211    gcc-10.5.0 cocci
xtensa        randconfig-r2111-20261211    gcc-11.5.0 cocci
xtensa        randconfig-r2300-20261211    gcc-10.5.0 sparse
xtensa        randconfig-r2304-20261211    clang-17   sparse
xtensa        randconfig-r2306-20261211    gcc-14.4.0 sparse
xtensa              smp_lx200_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
