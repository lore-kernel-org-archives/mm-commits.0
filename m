Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180198;
	b=YB3n3SBcxNxhf7S14lH9KBaYxqlbmd8Y2kfX3bUGZmyQVb3znA6BUBiXz7Re2s3VJDVO
	 Dyw2uCtPqrQ3ZCsR9H0HxcwyQbubYUiE9yLGg4yB3rU9SWIZDYIbkBog90cECVPkpYb3m
	 88McujAXMwIDFza9hK8HnfLQi71UAVxmNX0rDU00IxWVevu9VYhgBiZWwaPZGPIXeYxac
	 kYyvXkl3nBeIDAK/wgbYC7SaIeWyq6f/RKF86apHNQuxr6ZrGY2uguiJp/Bac47l1TCEV
	 G6yC0X424quXj1hMa7+VF1B6pS86wN+10aYjFV6ii5kUpEt1JdYnQnbwX3G0L16vgUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180198;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OtG4J4iKsHzUQQDhF3O0OMA2ZUQGNvHAyGA+m8DJYWA=;
	b=WjYbLITM/ZBqsbMlKXaIMGamoviod4nCaGdUg8LBvevAAsYIkkkgXzA1+aofp0LvXEku
	 6EL5ctdjwKL/rb3MhOJ2yvGnkQB99GlrJVIGYpg1zjUFEJ0MyZpkAfWcIj4FYzikIKySh
	 MttRC5nQZPE9JseD2/hriHZrKu61Sgf832VMLu7hK5jFlYxU/jm6TjVeAOVSF53Oc8jUk
	 mba1NlOwkMdQrAQkkp35CWVFNBsTf11lxQF/0DJkylm5zfQBTQ/vSFYr3zmzTPD/Ct4c7
	 E6r7gMChnZooVIJ0ri9+YJzX52fZjYTbUptAuGump5iUEu/nbEZ6bCTXD/xvW/HQhpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="V4U6s/lM";
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C97F606A31A
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 02:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C97F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V4U6s/lM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796180197; x=1827716197;
  h=date:from:to:cc:subject:message-id;
  bh=OtG4J4iKsHzUQQDhF3O0OMA2ZUQGNvHAyGA+m8DJYWA=;
  b=V4U6s/lM0yyaPsZ4GzUOXljxP5b3GyS3cMMAoCuR4WYzCSU4NVb9bQdq
   ckfsnWZgEuqOfS25A1fKzjiRguQo2EeOXqfZIDa2GfuutKOp3X3nrEfnZ
   IAvNUfydub5CgwNuUOsEZLiPHtQe5eoAzQzPBDRXfhVzPxVvpIaI90SMk
   7CL/wr/u6LLC0SaoAwvhqIwQUbK3+Ocq7+lDY4fEfMs8Ft3tyPqcknNtD
   bjIbu+ddFPdFnegdgJOJ4RK4qXh/OY0QuDB/XR7aaaIOfwWjZFs4nE6wl
   pEua4eEFT3FHXL5VBr0bNjhdWgyK0Um+ztB1M0kAj4kQo5vsl8gL7nbMB
   A==;
X-CSE-ConnectionGUID: e5Gw/cEdTUKlzEZitMFpEA==
X-CSE-MsgGUID: Afrn7eQ3QGat/ncF8L8VCw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5089444"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5089444"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 18:56:36 -0800
X-CSE-ConnectionGUID: 9Edj+CMwRJS2sfXNWB9cdQ==
X-CSE-MsgGUID: aOxDIK4HQPqzdSRFv9cFgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13694451"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 01 Dec 2026 18:56:35 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYaWF-00000001eM1-3E4F;
	Wed, 02 Dec 2026 02:56:31 +0000
Date: Wed, 02 Dec 2026 10:56:31 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 872ceec1e3caf227655a58f7407a9c8493dcf56f
Message-ID: <20261202105631.Y4F9FxtN-lkp@intel.com>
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
branch HEAD: 872ceec1e3caf227655a58f7407a9c8493dcf56f  zram: publish streams under lock in zcomp_cpu_up_prepare()

elapsed time: 925m

configs tested: 542
configs skipped: 11

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261201    gcc-14.4.0
alpha                 randconfig-2000-20261201    gcc-8.5.0
alpha                 randconfig-2001-20261201    gcc-8.5.0
alpha                 randconfig-2200-20261201    gcc-16.2.0 smatch
alpha                randconfig-r2100-20261201    gcc-12.5.0 cocci
alpha                randconfig-r2101-20261201    clang-24   cocci
alpha                randconfig-r2103-20261201    gcc-15.3.0 cocci
alpha                randconfig-r2103-20261201    gcc-16.2.0 cocci
alpha                randconfig-r2104-20261201    clang-24   cocci
alpha                randconfig-r2105-20261201    gcc-13.5.0 cocci
alpha                randconfig-r2107-20261201    gcc-8.5.0  cocci
alpha                randconfig-r2300-20261201    gcc-13.5.0 sparse
alpha                randconfig-r2305-20261201    clang-24   sparse
alpha                randconfig-r2306-20261201    gcc-8.5.0  sparse
alpha                randconfig-r2307-20261201    gcc-8.5.0  sparse
alpha                randconfig-r2309-20261201    clang-17   sparse
alpha                randconfig-r2310-20261201    clang-17   sparse
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-2000-20261201    gcc-8.5.0
arc                   randconfig-2001-20261201    gcc-8.5.0
arc                   randconfig-2002-20261201    gcc-10.5.0
arc                   randconfig-2002-20261201    gcc-8.5.0
arc                   randconfig-2003-20261201    gcc-16.2.0
arc                   randconfig-2003-20261201    gcc-8.5.0
arc                   randconfig-2004-20261201    gcc-10.5.0
arc                   randconfig-2004-20261201    gcc-8.5.0
arc                   randconfig-2005-20261201    gcc-16.2.0
arc                   randconfig-2005-20261201    gcc-8.5.0
arc                   randconfig-2200-20261201    gcc-16.2.0 smatch
arc                  randconfig-r2105-20261201    clang-24   cocci
arc                  randconfig-r2107-20261201    gcc-16.2.0 cocci
arc                  randconfig-r2300-20261201    gcc-15.3.0 sparse
arc                  randconfig-r2311-20261201    gcc-10.5.0 sparse
arm                                allnoconfig    clang-17
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    gcc-16.2.0
arm                                  defconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-2000-20261201    gcc-10.5.0
arm                   randconfig-2001-20261201    gcc-10.5.0
arm                   randconfig-2002-20261201    gcc-10.5.0
arm                   randconfig-2200-20261201    clang-24   smatch
arm                  randconfig-r2100-20261201    gcc-13.5.0 cocci
arm                  randconfig-r2101-20261201    gcc-12.5.0 cocci
arm                  randconfig-r2103-20261201    clang-24   cocci
arm                  randconfig-r2106-20261201    gcc-13.5.0 cocci
arm                  randconfig-r2110-20261201    gcc-8.5.0  cocci
arm                  randconfig-r2303-20261201    gcc-10.5.0 sparse
arm                  randconfig-r2304-20261201    gcc-8.5.0  sparse
arm                  randconfig-r2306-20261201    gcc-14.4.0 sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261202    clang-20
arm64                 randconfig-1001-20261202    clang-20
arm64                 randconfig-1002-20261202    clang-20
arm64                 randconfig-1003-20261202    clang-20
arm64                 randconfig-2000-20261201    gcc-10.5.0
arm64                 randconfig-2001-20261201    gcc-10.5.0
arm64                 randconfig-2002-20261201    gcc-10.5.0
arm64                 randconfig-2200-20261201    gcc-8.5.0  smatch
arm64                randconfig-r2103-20261201    gcc-13.5.0 cocci
arm64                randconfig-r2103-20261201    gcc-16.2.0 cocci
arm64                randconfig-r2105-20261201    clang-24   cocci
arm64                randconfig-r2105-20261201    gcc-12.5.0 cocci
arm64                randconfig-r2109-20261201    gcc-16.2.0 cocci
arm64                randconfig-r2109-20261201    gcc-9.5.0  cocci
arm64                randconfig-r2302-20261201    gcc-13.5.0 sparse
arm64                randconfig-r2304-20261201    gcc-14     sparse
arm64                randconfig-r2306-20261201    clang-24   sparse
arm64                randconfig-r2307-20261201    gcc-15.3.0 sparse
arm64                randconfig-r2308-20261201    gcc-10.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261202    clang-20
csky                  randconfig-1001-20261202    clang-20
csky                  randconfig-2000-20261201    clang-22
csky                  randconfig-2000-20261201    gcc-16.2.0
csky                  randconfig-2001-20261201    clang-22
csky                  randconfig-2001-20261201    gcc-16.2.0
csky                  randconfig-2200-20261201    gcc-16.2.0 smatch
csky                 randconfig-r2101-20261201    gcc-13.5.0 cocci
csky                 randconfig-r2103-20261201    gcc-16.2.0 cocci
csky                 randconfig-r2107-20261201    gcc-9.5.0  cocci
csky                 randconfig-r2109-20261201    gcc-8.5.0  cocci
csky                 randconfig-r2109-20261201    gcc-9.5.0  cocci
csky                 randconfig-r2111-20261201    gcc-8.5.0  cocci
csky                 randconfig-r2300-20261201    clang-24   sparse
csky                 randconfig-r2302-20261201    clang-24   sparse
csky                 randconfig-r2302-20261201    gcc-15.3.0 sparse
hexagon                           allmodconfig    clang-24
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    clang-24
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    clang-24
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261201    clang-24
hexagon               randconfig-1001-20261201    clang-17
hexagon               randconfig-2000-20261201    clang-18
hexagon               randconfig-2000-20261201    clang-22
hexagon               randconfig-2001-20261201    clang-22
hexagon               randconfig-2200-20261201    clang-24   smatch
hexagon              randconfig-r2108-20261201    gcc-9.5.0  cocci
hexagon              randconfig-r2111-20261201    gcc-9.5.0  cocci
hexagon              randconfig-r2302-20261201    gcc-10.5.0 sparse
hexagon              randconfig-r2308-20261201    gcc-8.5.0  sparse
hexagon              randconfig-r2309-20261201    gcc-10.5.0 sparse
hexagon              randconfig-r2310-20261201    gcc-8.5.0  sparse
i386                              allmodconfig    gcc-14
i386                               allnoconfig    gcc-14
i386                               allnoconfig    gcc-16.2.0
i386                                 defconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261202    gcc-14
i386                  randconfig-1001-20261202    gcc-14
i386                  randconfig-1002-20261202    gcc-14
i386                  randconfig-1003-20261202    gcc-14
i386                  randconfig-1004-20261202    gcc-14
i386                  randconfig-1005-20261202    gcc-14
i386                  randconfig-1006-20261202    gcc-14
i386                  randconfig-2000-20261201    gcc-14
i386                  randconfig-2001-20261201    gcc-14
i386                  randconfig-2002-20261201    gcc-14
i386                  randconfig-2003-20261201    gcc-14
i386                  randconfig-2004-20261201    gcc-14
i386                  randconfig-2005-20261201    gcc-14
i386                  randconfig-2100-20261201    gcc-14     cocci
i386                  randconfig-2101-20261201    gcc-14     cocci
i386                  randconfig-2102-20261201    gcc-14     cocci
i386                  randconfig-2103-20261201    gcc-14     cocci
i386                  randconfig-2104-20261201    gcc-14     cocci
i386                  randconfig-2105-20261201    gcc-14     cocci
i386                  randconfig-2300-20261201    clang-22   sparse
i386                  randconfig-2301-20261201    clang-22   sparse
i386                  randconfig-2302-20261201    clang-22   sparse
i386                 randconfig-r2102-20261201    clang-24   cocci
i386                 randconfig-r2102-20261201    gcc-14     cocci
i386                 randconfig-r2104-20261201    gcc-13.5.0 cocci
i386                 randconfig-r2300-20261201    gcc-16.2.0 sparse
i386                 randconfig-r2303-20261201    gcc-8.5.0  sparse
i386                 randconfig-r2305-20261201    gcc-10.5.0 sparse
i386                 randconfig-r2305-20261201    gcc-14     sparse
i386                 randconfig-r2307-20261201    clang-24   sparse
i386                 randconfig-r2309-20261201    clang-22   sparse
i386                 randconfig-r2309-20261201    gcc-8.5.0  sparse
loongarch                         allmodconfig    clang-19
loongarch                          allnoconfig    clang-20
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261201    clang-21
loongarch             randconfig-1001-20261201    clang-24
loongarch             randconfig-2000-20261201    gcc-13.5.0
loongarch             randconfig-2000-20261201    gcc-16.2.0
loongarch             randconfig-2001-20261201    gcc-16.2.0
loongarch             randconfig-2200-20261201    clang-19   smatch
loongarch            randconfig-r2100-20261201    gcc-11.5.0 cocci
loongarch            randconfig-r2100-20261201    gcc-15.3.0 cocci
loongarch            randconfig-r2110-20261201    gcc-8.5.0  cocci
loongarch            randconfig-r2111-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2301-20261201    gcc-13.5.0 sparse
loongarch            randconfig-r2302-20261201    gcc-16.2.0 sparse
loongarch            randconfig-r2307-20261201    gcc-10.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261201    gcc-15.3.0
m68k                  randconfig-2000-20261201    gcc-8.5.0
m68k                  randconfig-2001-20261201    gcc-8.5.0
m68k                  randconfig-2200-20261201    gcc-9.5.0  smatch
m68k                 randconfig-r2102-20261201    gcc-16.2.0 cocci
m68k                 randconfig-r2103-20261201    clang-24   cocci
m68k                 randconfig-r2109-20261201    gcc-8.5.0  cocci
m68k                 randconfig-r2110-20261201    gcc-16.2.0 cocci
m68k                 randconfig-r2303-20261201    gcc-10.5.0 sparse
m68k                 randconfig-r2307-20261201    gcc-14.4.0 sparse
m68k                 randconfig-r2310-20261201    gcc-15.3.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261201    gcc-10.5.0
microblaze            randconfig-2000-20261201    gcc-8.5.0
microblaze            randconfig-2001-20261201    gcc-8.5.0
microblaze            randconfig-2200-20261201    gcc-12.5.0 smatch
microblaze           randconfig-r2101-20261201    gcc-14     cocci
microblaze           randconfig-r2101-20261201    gcc-16.2.0 cocci
microblaze           randconfig-r2102-20261201    gcc-15.3.0 cocci
microblaze           randconfig-r2107-20261201    gcc-16.2.0 cocci
microblaze           randconfig-r2110-20261201    gcc-9.5.0  cocci
microblaze           randconfig-r2300-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2301-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2302-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2306-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2306-20261201    gcc-15.3.0 sparse
microblaze           randconfig-r2306-20261201    gcc-8.5.0  sparse
microblaze           randconfig-r2310-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2311-20261201    gcc-8.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261201    gcc-16.2.0
mips                  randconfig-2001-20261201    gcc-16.2.0
mips                  randconfig-2002-20261201    gcc-16.2.0
mips                  randconfig-2200-20261201    clang-24   smatch
mips                 randconfig-r2106-20261201    gcc-9.5.0  cocci
mips                 randconfig-r2108-20261201    gcc-16.2.0 cocci
mips                 randconfig-r2111-20261201    gcc-16.2.0 cocci
mips                 randconfig-r2300-20261201    gcc-15.3.0 sparse
mips                 randconfig-r2304-20261201    clang-24   sparse
mips                 randconfig-r2306-20261201    clang-17   sparse
mips                 randconfig-r2310-20261201    gcc-8.5.0  sparse
nios2                             allmodconfig    clang-20
nios2                             allmodconfig    gcc-11.5.0
nios2                              allnoconfig    clang-24
nios2                              allnoconfig    gcc-11.5.0
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261201    gcc-9.5.0
nios2                 randconfig-1001-20261201    gcc-11.5.0
nios2                 randconfig-2000-20261201    gcc-11.5.0
nios2                 randconfig-2000-20261201    gcc-16.2.0
nios2                 randconfig-2001-20261201    gcc-16.2.0
nios2                 randconfig-2001-20261201    gcc-8.5.0
nios2                 randconfig-2200-20261201    gcc-8.5.0  smatch
nios2                randconfig-r2100-20261201    clang-24   cocci
nios2                randconfig-r2101-20261201    gcc-16.2.0 cocci
nios2                randconfig-r2104-20261201    gcc-11.5.0 cocci
nios2                randconfig-r2104-20261201    gcc-14     cocci
nios2                randconfig-r2104-20261201    gcc-15.3.0 cocci
nios2                randconfig-r2107-20261201    gcc-13.5.0 cocci
nios2                randconfig-r2108-20261201    gcc-8.5.0  cocci
nios2                randconfig-r2111-20261201    gcc-8.5.0  cocci
nios2                randconfig-r2304-20261201    gcc-10.5.0 sparse
nios2                randconfig-r2307-20261201    gcc-11.5.0 sparse
nios2                randconfig-r2310-20261201    gcc-8.5.0  sparse
openrisc                          allmodconfig    clang-20
openrisc                          allmodconfig    gcc-16.2.0
openrisc                           allnoconfig    clang-24
openrisc                           allnoconfig    gcc-16.2.0
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261201    gcc-16.2.0
openrisc              randconfig-2001-20261201    gcc-16.2.0
openrisc              randconfig-2002-20261201    gcc-16.2.0
openrisc              randconfig-2200-20261201    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261201    gcc-13.5.0 cocci
openrisc             randconfig-r2102-20261201    clang-24   cocci
openrisc             randconfig-r2102-20261201    gcc-12.5.0 cocci
openrisc             randconfig-r2104-20261201    gcc-16.2.0 cocci
openrisc             randconfig-r2105-20261201    gcc-11.5.0 cocci
openrisc             randconfig-r2105-20261201    gcc-13.5.0 cocci
openrisc             randconfig-r2106-20261201    gcc-9.5.0  cocci
openrisc             randconfig-r2109-20261201    gcc-16.2.0 cocci
openrisc             randconfig-r2110-20261201    gcc-16.2.0 cocci
openrisc             randconfig-r2111-20261201    gcc-9.5.0  cocci
openrisc             randconfig-r2302-20261201    gcc-14     sparse
openrisc             randconfig-r2302-20261201    gcc-15.3.0 sparse
openrisc             randconfig-r2308-20261201    clang-17   sparse
openrisc             randconfig-r2309-20261201    clang-24   sparse
openrisc             randconfig-r2310-20261201    gcc-14.4.0 sparse
openrisc             randconfig-r2311-20261201    clang-24   sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                             allnoconfig    gcc-16.2.0
parisc                            allyesconfig    clang-17
parisc                            allyesconfig    gcc-16.2.0
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261202    gcc-11.5.0
parisc                randconfig-1001-20261202    gcc-11.5.0
parisc                randconfig-2000-20261201    gcc-16.2.0
parisc                randconfig-2001-20261201    gcc-16.2.0
parisc                randconfig-2001-20261201    gcc-8.5.0
parisc                randconfig-2200-20261201    gcc-10.5.0 smatch
parisc               randconfig-r2100-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2101-20261201    clang-24   cocci
parisc               randconfig-r2101-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2102-20261201    gcc-16.2.0 cocci
parisc               randconfig-r2108-20261201    gcc-8.5.0  cocci
parisc               randconfig-r2303-20261201    gcc-15.3.0 sparse
parisc               randconfig-r2305-20261201    gcc-10.5.0 sparse
parisc               randconfig-r2305-20261201    gcc-13.5.0 sparse
parisc               randconfig-r2306-20261201    gcc-8.5.0  sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                            allnoconfig    gcc-16.2.0
powerpc               randconfig-1000-20261202    gcc-11.5.0
powerpc               randconfig-1001-20261202    gcc-11.5.0
powerpc               randconfig-2000-20261201    clang-24
powerpc               randconfig-2000-20261201    gcc-8.5.0
powerpc               randconfig-2001-20261201    clang-24
powerpc               randconfig-2001-20261201    gcc-8.5.0
powerpc               randconfig-2002-20261201    clang-19
powerpc               randconfig-2002-20261201    clang-24
powerpc               randconfig-2200-20261201    gcc-13.5.0 smatch
powerpc              randconfig-r2103-20261201    gcc-13.5.0 cocci
powerpc              randconfig-r2106-20261201    gcc-8.5.0  cocci
powerpc              randconfig-r2110-20261201    gcc-8.5.0  cocci
powerpc              randconfig-r2301-20261201    clang-24   sparse
powerpc              randconfig-r2305-20261201    gcc-15.3.0 sparse
powerpc              randconfig-r2310-20261201    clang-24   sparse
powerpc              randconfig-r2311-20261201    gcc-8.5.0  sparse
powerpc64             randconfig-1000-20261202    gcc-11.5.0
powerpc64             randconfig-1001-20261202    gcc-11.5.0
powerpc64             randconfig-2000-20261201    clang-24
powerpc64             randconfig-2001-20261201    clang-24
powerpc64             randconfig-2001-20261201    gcc-11.5.0
powerpc64             randconfig-2002-20261201    clang-24
powerpc64             randconfig-2002-20261201    gcc-10.5.0
powerpc64             randconfig-2200-20261201    gcc-15.3.0 smatch
powerpc64            randconfig-r2100-20261201    clang-24   cocci
powerpc64            randconfig-r2108-20261201    gcc-8.5.0  cocci
powerpc64            randconfig-r2109-20261201    gcc-8.5.0  cocci
powerpc64            randconfig-r2303-20261201    clang-24   sparse
powerpc64            randconfig-r2304-20261201    gcc-10.5.0 sparse
powerpc64            randconfig-r2307-20261201    gcc-8.5.0  sparse
powerpc64            randconfig-r2308-20261201    gcc-8.5.0  sparse
powerpc64            randconfig-r2311-20261201    gcc-15.3.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                              allnoconfig    gcc-16.2.0
riscv                             allyesconfig    clang-24
riscv                                defconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261201    gcc-16.2.0
riscv                 randconfig-1001-20261201    gcc-14.4.0
riscv                 randconfig-2000-20261201    gcc-8.5.0
riscv                 randconfig-2001-20261201    gcc-8.5.0
riscv                 randconfig-2002-20261201    gcc-8.5.0
riscv                 randconfig-2003-20261201    gcc-8.5.0
riscv                 randconfig-2004-20261201    gcc-8.5.0
riscv                 randconfig-2005-20261201    gcc-8.5.0
riscv                 randconfig-2200-20261201    gcc-8.5.0  smatch
riscv                randconfig-r2102-20261201    gcc-13.5.0 cocci
riscv                randconfig-r2104-20261201    gcc-13.5.0 cocci
riscv                randconfig-r2104-20261201    gcc-16.2.0 cocci
riscv                randconfig-r2108-20261201    gcc-13.5.0 cocci
riscv                randconfig-r2301-20261201    gcc-8.5.0  sparse
riscv                randconfig-r2303-20261201    gcc-13.5.0 sparse
riscv                randconfig-r2305-20261201    gcc-8.5.0  sparse
riscv                randconfig-r2308-20261201    gcc-11.5.0 sparse
riscv                randconfig-r2308-20261201    gcc-14.4.0 sparse
riscv                randconfig-r2309-20261201    gcc-14.4.0 sparse
riscv                randconfig-r2309-20261201    gcc-8.5.0  sparse
riscv                randconfig-r2310-20261201    clang-24   sparse
s390                              allmodconfig    clang-17
s390                              allmodconfig    clang-24
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-18
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261201    clang-24
s390                  randconfig-1001-20261201    clang-17
s390                  randconfig-2000-20261201    clang-24
s390                  randconfig-2000-20261201    gcc-8.5.0
s390                  randconfig-2001-20261201    clang-24
s390                  randconfig-2001-20261201    gcc-13.5.0
s390                  randconfig-2002-20261201    clang-24
s390                  randconfig-2002-20261201    gcc-8.5.0
s390                  randconfig-2003-20261201    clang-24
s390                  randconfig-2004-20261201    clang-17
s390                  randconfig-2004-20261201    clang-24
s390                  randconfig-2005-20261201    clang-18
s390                  randconfig-2005-20261201    clang-24
s390                  randconfig-2200-20261201    clang-19   smatch
s390                 randconfig-r2100-20261201    gcc-16.2.0 cocci
s390                 randconfig-r2104-20261201    gcc-12.5.0 cocci
s390                 randconfig-r2105-20261201    gcc-15.3.0 cocci
s390                 randconfig-r2105-20261201    gcc-16.2.0 cocci
s390                 randconfig-r2107-20261201    gcc-8.5.0  cocci
s390                 randconfig-r2108-20261201    gcc-16.2.0 cocci
s390                 randconfig-r2108-20261201    gcc-9.5.0  cocci
s390                 randconfig-r2110-20261201    gcc-9.5.0  cocci
s390                 randconfig-r2301-20261201    gcc-15.3.0 sparse
s390                 randconfig-r2302-20261201    gcc-8.5.0  sparse
s390                 randconfig-r2303-20261201    gcc-16.2.0 sparse
s390                 randconfig-r2304-20261201    gcc-13.5.0 sparse
s390                 randconfig-r2304-20261201    gcc-15.3.0 sparse
s390                 randconfig-r2306-20261201    gcc-11.5.0 sparse
s390                 randconfig-r2306-20261201    gcc-8.5.0  sparse
s390                 randconfig-r2308-20261201    gcc-8.5.0  sparse
s390                 randconfig-r2309-20261201    gcc-11.5.0 sparse
s390                 randconfig-r2309-20261201    gcc-8.5.0  sparse
s390                 randconfig-r2310-20261201    gcc-11.5.0 sparse
s390                 randconfig-r2311-20261201    clang-17   sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                 allnoconfig    gcc-16.2.0
sh                                allyesconfig    clang-17
sh                                allyesconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                                   defconfig    gcc-16.2.0
sh                    randconfig-1000-20261201    gcc-16.2.0
sh                    randconfig-1001-20261201    gcc-16.2.0
sh                    randconfig-2000-20261201    gcc-14.4.0
sh                    randconfig-2001-20261201    gcc-14.4.0
sh                    randconfig-2001-20261201    gcc-16.2.0
sh                    randconfig-2002-20261201    gcc-10.5.0
sh                    randconfig-2002-20261201    gcc-14.4.0
sh                    randconfig-2003-20261201    gcc-14.4.0
sh                    randconfig-2003-20261201    gcc-16.2.0
sh                    randconfig-2004-20261201    gcc-14.4.0
sh                    randconfig-2004-20261201    gcc-16.2.0
sh                    randconfig-2005-20261201    gcc-14.4.0
sh                    randconfig-2005-20261201    gcc-16.2.0
sh                    randconfig-2200-20261201    gcc-16.2.0 smatch
sh                   randconfig-r2103-20261201    gcc-11.5.0 cocci
sh                   randconfig-r2103-20261201    gcc-14     cocci
sh                   randconfig-r2104-20261201    clang-24   cocci
sh                   randconfig-r2105-20261201    gcc-16.2.0 cocci
sh                   randconfig-r2106-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2107-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2108-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2110-20261201    gcc-13.5.0 cocci
sh                   randconfig-r2111-20261201    gcc-8.5.0  cocci
sparc                              allnoconfig    clang-24
sparc                              allnoconfig    gcc-16.2.0
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261202    gcc-16.2.0
sparc                 randconfig-1001-20261202    gcc-8.5.0
sparc                 randconfig-2000-20261201    gcc-13
sparc                 randconfig-2000-20261201    gcc-8.5.0
sparc                 randconfig-2001-20261201    gcc-13
sparc                 randconfig-2001-20261201    gcc-16.2.0
sparc                 randconfig-2200-20261201    gcc-8.5.0  smatch
sparc                randconfig-r2101-20261201    gcc-11.5.0 cocci
sparc                randconfig-r2103-20261201    gcc-12.5.0 cocci
sparc                randconfig-r2106-20261201    gcc-16.2.0 cocci
sparc                randconfig-r2300-20261201    gcc-8.5.0  sparse
sparc                randconfig-r2301-20261201    gcc-15.3.0 sparse
sparc                randconfig-r2305-20261201    gcc-16.2.0 sparse
sparc                randconfig-r2307-20261201    gcc-8.5.0  sparse
sparc                randconfig-r2310-20261201    gcc-8.5.0  sparse
sparc                randconfig-r2311-20261201    gcc-14.4.0 sparse
sparc                randconfig-r2311-20261201    gcc-8.5.0  sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    clang-24
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261202    clang-21
sparc64               randconfig-1001-20261202    gcc-9.5.0
sparc64               randconfig-2000-20261201    gcc-11.5.0
sparc64               randconfig-2000-20261201    gcc-13
sparc64               randconfig-2001-20261201    clang-24
sparc64               randconfig-2001-20261201    gcc-13
sparc64               randconfig-2200-20261201    gcc-9.5.0  smatch
sparc64              randconfig-r2100-20261201    gcc-14     cocci
sparc64              randconfig-r2102-20261201    gcc-11.5.0 cocci
sparc64              randconfig-r2110-20261201    gcc-9.5.0  cocci
sparc64              randconfig-r2301-20261201    gcc-14     sparse
sparc64              randconfig-r2304-20261201    gcc-15.3.0 sparse
sparc64              randconfig-r2304-20261201    gcc-16.2.0 sparse
sparc64              randconfig-r2307-20261201    clang-17   sparse
sparc64              randconfig-r2308-20261201    gcc-15.3.0 sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-14
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    clang-24
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261202    clang-24
um                    randconfig-1001-20261202    gcc-13
um                    randconfig-2000-20261201    clang-17
um                    randconfig-2000-20261201    gcc-13
um                    randconfig-2001-20261201    gcc-13
um                    randconfig-2200-20261201    gcc-14     smatch
um                   randconfig-r2101-20261201    gcc-13.5.0 cocci
um                   randconfig-r2106-20261201    gcc-8.5.0  cocci
um                   randconfig-r2109-20261201    gcc-13.5.0 cocci
um                   randconfig-r2111-20261201    gcc-13.5.0 cocci
um                   randconfig-r2111-20261201    gcc-9.5.0  cocci
um                   randconfig-r2300-20261201    gcc-10.5.0 sparse
um                   randconfig-r2303-20261201    gcc-14     sparse
um                            x86_64_defconfig    clang-24
um                            x86_64_defconfig    gcc-14
x86_64                             allnoconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64      buildonly-randconfig-1000-20261202    gcc-14
x86_64      buildonly-randconfig-1001-20261202    gcc-14
x86_64      buildonly-randconfig-1002-20261202    gcc-14
x86_64      buildonly-randconfig-1003-20261202    gcc-14
x86_64      buildonly-randconfig-1004-20261202    gcc-14
x86_64      buildonly-randconfig-1005-20261202    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261201    gcc-14
x86_64                randconfig-2001-20261201    gcc-14
x86_64                randconfig-2002-20261201    gcc-14
x86_64                randconfig-2003-20261201    gcc-14
x86_64                randconfig-2004-20261201    gcc-14
x86_64                randconfig-2005-20261201    gcc-14
x86_64                randconfig-2100-20261201    clang-22   cocci
x86_64                randconfig-2101-20261201    clang-22   cocci
x86_64                randconfig-2102-20261201    clang-22   cocci
x86_64                randconfig-2103-20261201    clang-22   cocci
x86_64                randconfig-2104-20261201    clang-22   cocci
x86_64                randconfig-2105-20261201    clang-22   cocci
x86_64                randconfig-2200-20261201    gcc-14     smatch
x86_64                randconfig-2300-20261201    clang-22   sparse
x86_64                randconfig-2301-20261201    clang-22   sparse
x86_64                randconfig-2302-20261201    clang-22   sparse
x86_64               randconfig-r2100-20261201    gcc-16.2.0 cocci
x86_64               randconfig-r2105-20261201    gcc-14     cocci
x86_64               randconfig-r2300-20261201    gcc-14     sparse
x86_64               randconfig-r2303-20261201    gcc-15.3.0 sparse
x86_64               randconfig-r2308-20261201    clang-24   sparse
x86_64               randconfig-r2309-20261201    gcc-15.3.0 sparse
x86_64               randconfig-r2311-20261201    gcc-11.5.0 sparse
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
xtensa                randconfig-1000-20261202    gcc-16.2.0
xtensa                randconfig-1001-20261202    gcc-14.4.0
xtensa                randconfig-2000-20261201    clang-22
xtensa                randconfig-2000-20261201    gcc-12.5.0
xtensa                randconfig-2001-20261201    clang-22
xtensa                randconfig-2200-20261201    gcc-10.5.0 smatch
xtensa               randconfig-r2101-20261201    gcc-15.3.0 cocci
xtensa               randconfig-r2102-20261201    gcc-13.5.0 cocci
xtensa               randconfig-r2102-20261201    gcc-16.2.0 cocci
xtensa               randconfig-r2104-20261201    gcc-16.2.0 cocci
xtensa               randconfig-r2301-20261201    gcc-16.2.0 sparse
xtensa               randconfig-r2305-20261201    gcc-15.3.0 sparse
xtensa               randconfig-r2309-20261201    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
