Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798578447;
	b=i42DJWXyFwfdwgmct0VCN3TSfEV/qqCECxCtFy3Yofxtv/1wjI7r4yseczMHphAtimaL
	 BDwaW1lsyotfDxxe6MRht9UW32YeziQYCyqbOkdlcArLwws5/TcyqkRlkfwXmPzSjZPDZ
	 5jQfkB3SYzidPPU4oks/0q7C6hqcCXuWGflGsf8tz7OAlzkJDkQksd86GMXriC9W+t/hR
	 6x0AxCnzKYz1Kdt31Id5nB96HnO9mQesxuSnu9uFR5GRvn7c1rZh9ieZHOvbLcIIGP7DC
	 6n9dqOKbc1QNffzJAdpCO02ztC/2OnYbAI+vTocESbyoePAXdi75KjDDQHnyKzMCTIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578447;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=d0yEVNmjROrXUcCS3UrrJAxlbwVd/E26J3dsRa2tySQ=;
	b=u7ZSO5tQ0m9QLz7fCGqpPJN7EjCbIivZr8FEnq/cGGkjCkPkhoP/4sj7JjRDuvRSitIV
	 8oQp3YjkH2dxbjgJHJ4NwkRpxejf2yLRzjE6CqlfF4PkiAxkJwbzAnAqOrISh3LxNLGgk
	 dmzlSoQQEJkwhNC0A8D4NXQqlgNuN/5oywPxdXtwYdOwyNRTEfBSZaafiCzI+SFyDqWVo
	 L6k3R8d97tXnpkgVEFrYUlMS3Omfhh16Z0aksd/2NomemhgmrCzQVqV7o6RZcLpMOAa0h
	 CO+FdKXiJMQxITA3V03Le4ftDyCaHUiK9VE3Dm997vWPzvTf/AF6VbxB81IVsNIpWBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Oh1WcJKp;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F094C606A31F
	for <mm-commits@vger.kernel.org>; Tue, 29 Dec 2026 21:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F094C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Oh1WcJKp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798578445; x=1830114445;
  h=date:from:to:cc:subject:message-id;
  bh=d0yEVNmjROrXUcCS3UrrJAxlbwVd/E26J3dsRa2tySQ=;
  b=Oh1WcJKpGggfw0J5k1p68FLoN+bviQ4u9kqZL4Cd0rYPqfB+FPH9ftBP
   wlk1l6y5ijrrbuh9zf4xd5V8Gg1mKBgXTLAT/nVRylHQuO1oQWs5F9ZmJ
   BGGcl9jb7LUZOEoZe11yL+T85ws9NkeSFBjxnHqKyt79nRzC/gdSc/Zhg
   gc6W5fNjpH2XkZpt7npHPANLMU2pIwkqKXjGrfNkOumTiFkshuOrxwgyi
   wrqnzPncETEnTVxh4T+4GsV6GuJQHe9g0nd2jYklZuCLSzTi/+KuzdbsL
   Pprlf1mlo4PQad6KVpUBBTflSTqQEdlptPH7eGRz5JvZOsKlzbNUlor95
   A==;
X-CSE-ConnectionGUID: 29/pDNjBR1mKIkIt6PfUfQ==
X-CSE-MsgGUID: doFxziTAQm2HgdkKltM1sQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7471938"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7471938"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 13:07:24 -0800
X-CSE-ConnectionGUID: QCFoFeslR1iWCBR2E3dDPg==
X-CSE-MsgGUID: tje3McTGT1GUM/n9hP4djA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20611587"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 29 Dec 2026 13:07:23 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiePg-00000000IHS-1Tsx;
	Tue, 29 Dec 2026 21:07:20 +0000
Date: Wed, 30 Dec 2026 05:07:10 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS WITH UNVERIFIED WARNING
 1d13ac1521613f14596217d28de93389b3cd2924
Message-ID: <20261230050710.QxLSqJYc-lkp@intel.com>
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
branch HEAD: 1d13ac1521613f14596217d28de93389b3cd2924  selftests/mm: remove the test cgroups when a hugetlb cgroup test exits early

Unverified Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261229000811.lyrmUaAE-lkp@intel.com

    mm/util.c:1176:12-13: WARNING opportunity for max()

Warning ids grouped by kconfigs:

recent_errors
|-- i386-randconfig-2100-20261228
|   `-- mm-util.c:WARNING-opportunity-for-max()
|-- i386-randconfig-2101-20261228
|   `-- mm-util.c:WARNING-opportunity-for-max()
|-- i386-randconfig-2102-20261228
|   `-- mm-util.c:WARNING-opportunity-for-max()
|-- i386-randconfig-2103-20261228
|   `-- mm-util.c:WARNING-opportunity-for-max()
|-- i386-randconfig-2104-20261228
|   `-- mm-util.c:WARNING-opportunity-for-max()
|-- i386-randconfig-2105-20261228
|   `-- mm-util.c:WARNING-opportunity-for-max()
|-- m68k-randconfig-r2103-20261228
|   `-- mm-util.c:WARNING-opportunity-for-max()
|-- x86_64-randconfig-2101-20261228
|   `-- mm-util.c:WARNING-opportunity-for-max()
|-- x86_64-randconfig-2102-20261228
|   `-- mm-util.c:WARNING-opportunity-for-max()
|-- x86_64-randconfig-2103-20261228
|   `-- mm-util.c:WARNING-opportunity-for-max()
|-- x86_64-randconfig-2104-20261228
|   `-- mm-util.c:WARNING-opportunity-for-max()
|-- x86_64-randconfig-r2101-20261228
|   `-- mm-util.c:WARNING-opportunity-for-max()
|-- xtensa-randconfig-r2105-20261228
|   `-- mm-util.c:WARNING-opportunity-for-max()
`-- xtensa-randconfig-r2106-20261228
    `-- mm-util.c:WARNING-opportunity-for-max()

elapsed time: 1460m

configs tested: 612
configs skipped: 9

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261228    gcc-12.5.0
alpha        randconfig-2000-20261229    gcc-11.5.0
alpha        randconfig-2001-20261228    gcc-10.5.0
alpha        randconfig-2001-20261229    gcc-11.5.0
alpha        randconfig-2200-20261228    gcc-8.5.0  smatch
alpha        randconfig-2200-20261229    gcc-11.5.0 smatch
alpha       randconfig-r2107-20261229    gcc-8.5.0  cocci
alpha       randconfig-r2110-20261228    gcc-15.3.0 cocci
alpha       randconfig-r2110-20261229    gcc-11.5.0 cocci
alpha       randconfig-r2110-20261229    gcc-8.5.0  cocci
arc                      allmodconfig    gcc-16.2.0
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261228    gcc-8.5.0
arc          randconfig-2000-20261229    gcc-11.5.0
arc          randconfig-2001-20261228    gcc-14.4.0
arc          randconfig-2001-20261229    gcc-11.5.0
arc          randconfig-2002-20261228    gcc-12.5.0
arc          randconfig-2002-20261229    gcc-11.5.0
arc          randconfig-2003-20261228    gcc-14.4.0
arc          randconfig-2003-20261229    gcc-11.5.0
arc          randconfig-2004-20261228    gcc-16.2.0
arc          randconfig-2004-20261229    gcc-11.5.0
arc          randconfig-2005-20261228    gcc-8.5.0
arc          randconfig-2005-20261229    gcc-11.5.0
arc          randconfig-2006-20261228    gcc-12.5.0
arc          randconfig-2006-20261229    gcc-8.5.0
arc          randconfig-2007-20261228    gcc-8.5.0
arc          randconfig-2007-20261229    gcc-8.5.0
arc          randconfig-2200-20261228    gcc-8.5.0  smatch
arc          randconfig-2200-20261229    gcc-11.5.0 smatch
arc         randconfig-r2100-20261229    clang-19   cocci
arc         randconfig-r2102-20261229    gcc-14.4.0 cocci
arc         randconfig-r2110-20261229    gcc-8.5.0  cocci
arc         randconfig-r2304-20261229    gcc-8.5.0  sparse
arc         randconfig-r2307-20261228    gcc-8.5.0  sparse
arm                       allnoconfig    clang-21
arm                      allyesconfig    gcc-16.2.0
arm                 axm55xx_defconfig    clang-21
arm                         defconfig    clang-20
arm                  ep93xx_defconfig    gcc-16.2.0
arm                  exynos_defconfig    clang-21
arm                  exynos_defconfig    gcc-16.2.0
arm                  gemini_defconfig    clang-19
arm               imx_v4_v5_defconfig    gcc-16.2.0
arm                     mxs_defconfig    clang-19
arm                     mxs_defconfig    gcc-16.2.0
arm                  pxa168_defconfig    gcc-16.2.0
arm          randconfig-2000-20261228    clang-24
arm          randconfig-2000-20261229    clang-17
arm          randconfig-2001-20261228    clang-17
arm          randconfig-2001-20261229    clang-17
arm          randconfig-2002-20261228    clang-17
arm          randconfig-2002-20261229    clang-17
arm          randconfig-2003-20261228    clang-24
arm          randconfig-2003-20261229    gcc-8.5.0
arm          randconfig-2004-20261228    gcc-10.5.0
arm          randconfig-2004-20261229    gcc-8.5.0
arm          randconfig-2005-20261228    clang-23
arm          randconfig-2005-20261229    gcc-8.5.0
arm          randconfig-2006-20261228    clang-21
arm          randconfig-2006-20261229    gcc-8.5.0
arm          randconfig-2200-20261228    gcc-12.5.0 smatch
arm          randconfig-2200-20261229    gcc-8.5.0  smatch
arm         randconfig-r2104-20261229    gcc-8.5.0  cocci
arm         randconfig-r2107-20261229    gcc-11.5.0 cocci
arm         randconfig-r2303-20261229    gcc-14     sparse
arm         randconfig-r2303-20261229    gcc-8.5.0  sparse
arm         randconfig-r2304-20261229    gcc-12.5.0 sparse
arm         randconfig-r2308-20261229    gcc-14     sparse
arm         randconfig-r2308-20261229    gcc-8.5.0  sparse
arm         randconfig-r2310-20261229    gcc-8.5.0  sparse
arm                   sama7_defconfig    clang-19
arm            vt8500_v6_v7_defconfig    clang-24
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261228    gcc-15.3.0
arm64        randconfig-2000-20261229    clang-17
arm64        randconfig-2001-20261228    clang-20
arm64        randconfig-2001-20261229    clang-17
arm64        randconfig-2002-20261228    gcc-8.5.0
arm64        randconfig-2002-20261229    clang-17
arm64        randconfig-2003-20261228    gcc-8.5.0
arm64        randconfig-2003-20261229    gcc-15.3.0
arm64        randconfig-2004-20261228    gcc-11.5.0
arm64        randconfig-2004-20261229    gcc-15.3.0
arm64        randconfig-2005-20261228    clang-20
arm64        randconfig-2005-20261229    gcc-15.3.0
arm64        randconfig-2006-20261228    clang-22
arm64        randconfig-2006-20261229    gcc-15.3.0
arm64        randconfig-2200-20261228    clang-24   smatch
arm64        randconfig-2200-20261229    clang-23   smatch
arm64       randconfig-r2101-20261229    gcc-8.5.0  cocci
arm64       randconfig-r2103-20261229    gcc-12.5.0 cocci
arm64       randconfig-r2105-20261229    gcc-8.5.0  cocci
arm64       randconfig-r2108-20261229    gcc-8.5.0  cocci
arm64       randconfig-r2305-20261229    gcc-12.5.0 sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261228    gcc-12.5.0
csky         randconfig-2000-20261229    gcc-9.5.0
csky         randconfig-2001-20261228    gcc-10.5.0
csky         randconfig-2001-20261229    gcc-9.5.0
csky         randconfig-2002-20261228    gcc-12.5.0
csky         randconfig-2002-20261229    gcc-15.3.0
csky         randconfig-2003-20261228    gcc-10.5.0
csky         randconfig-2003-20261229    gcc-15.3.0
csky         randconfig-2200-20261228    gcc-16.2.0 smatch
csky         randconfig-2200-20261229    gcc-15.3.0 smatch
csky        randconfig-r2100-20261229    gcc-8.5.0  cocci
csky        randconfig-r2102-20261229    gcc-8.5.0  cocci
csky        randconfig-r2104-20261229    gcc-12.5.0 cocci
csky        randconfig-r2106-20261229    gcc-8.5.0  cocci
csky        randconfig-r2300-20261228    gcc-11.5.0 sparse
csky        randconfig-r2307-20261229    gcc-15.3.0 sparse
csky        randconfig-r2309-20261229    gcc-8.5.0  sparse
hexagon                  alldefconfig    gcc-16.2.0
hexagon                  allmodconfig    clang-17
hexagon                   allnoconfig    clang-19
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261228    clang-24
hexagon      randconfig-2000-20261229    gcc-9.5.0
hexagon      randconfig-2001-20261228    clang-24
hexagon      randconfig-2001-20261229    gcc-9.5.0
hexagon      randconfig-2002-20261228    clang-24
hexagon      randconfig-2002-20261229    gcc-11.5.0
hexagon      randconfig-2003-20261228    clang-22
hexagon      randconfig-2003-20261229    gcc-11.5.0
hexagon      randconfig-2200-20261228    clang-17   smatch
hexagon      randconfig-2200-20261229    clang-17   smatch
hexagon     randconfig-r2102-20261229    clang-24   cocci
hexagon     randconfig-r2111-20261229    gcc-8.5.0  cocci
hexagon     randconfig-r2306-20261228    clang-18   sparse
hexagon     randconfig-r2306-20261229    gcc-8.5.0  sparse
hexagon     randconfig-r2307-20261229    gcc-8.5.0  sparse
i386                     alldefconfig    gcc-14
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-14
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-23
i386         randconfig-1000-20261229    gcc-14
i386         randconfig-1001-20261229    gcc-14
i386         randconfig-1002-20261229    clang-23
i386         randconfig-1003-20261229    gcc-14
i386         randconfig-2000-20261228    gcc-14
i386         randconfig-2000-20261229    clang-23
i386         randconfig-2001-20261228    clang-23
i386         randconfig-2001-20261229    clang-23
i386         randconfig-2002-20261228    gcc-14
i386         randconfig-2002-20261229    clang-23
i386         randconfig-2003-20261228    gcc-14
i386         randconfig-2003-20261229    clang-23
i386         randconfig-2004-20261228    gcc-12
i386         randconfig-2004-20261229    clang-23
i386         randconfig-2005-20261228    clang-23
i386         randconfig-2005-20261229    clang-23
i386         randconfig-2006-20261228    gcc-14
i386         randconfig-2006-20261229    clang-23
i386         randconfig-2007-20261228    gcc-14
i386         randconfig-2007-20261229    clang-23
i386         randconfig-2008-20261228    clang-23
i386         randconfig-2008-20261229    clang-23
i386         randconfig-2009-20261228    clang-23
i386         randconfig-2009-20261229    clang-23
i386         randconfig-2010-20261228    clang-23
i386         randconfig-2010-20261229    clang-23
i386         randconfig-2011-20261228    clang-23
i386         randconfig-2011-20261229    clang-23
i386         randconfig-2012-20261228    clang-23
i386         randconfig-2012-20261229    clang-23
i386         randconfig-2100-20261228    gcc-14     cocci
i386         randconfig-2100-20261229    clang-23   cocci
i386         randconfig-2101-20261228    clang-23   cocci
i386         randconfig-2101-20261229    clang-23   cocci
i386         randconfig-2102-20261228    gcc-13     cocci
i386         randconfig-2102-20261229    clang-23   cocci
i386         randconfig-2103-20261228    clang-23   cocci
i386         randconfig-2103-20261229    clang-23   cocci
i386         randconfig-2104-20261228    clang-23   cocci
i386         randconfig-2104-20261229    clang-23   cocci
i386         randconfig-2105-20261228    clang-23   cocci
i386         randconfig-2105-20261229    clang-23   cocci
i386         randconfig-2200-20261228    gcc-14     smatch
i386         randconfig-2200-20261229    clang-23   smatch
i386         randconfig-2300-20261228    clang-23   sparse
i386         randconfig-2300-20261229    gcc-12     sparse
i386         randconfig-2301-20261228    clang-23   sparse
i386         randconfig-2301-20261229    gcc-12     sparse
i386         randconfig-2302-20261228    gcc-14     sparse
i386         randconfig-2302-20261229    gcc-12     sparse
i386        randconfig-r2104-20261229    clang-24   cocci
i386        randconfig-r2105-20261229    clang-24   cocci
i386        randconfig-r2108-20261229    gcc-8.5.0  cocci
i386        randconfig-r2300-20261229    gcc-8.5.0  sparse
i386        randconfig-r2302-20261229    gcc-12.5.0 sparse
i386        randconfig-r2307-20261229    gcc-8.5.0  sparse
i386        randconfig-r2309-20261229    gcc-8.5.0  sparse
i386        randconfig-r2309-20261229    gcc-9.5.0  sparse
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    clang-24
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261228    clang-18
loongarch    randconfig-2000-20261229    gcc-8.5.0
loongarch    randconfig-2001-20261228    clang-24
loongarch    randconfig-2001-20261229    gcc-8.5.0
loongarch    randconfig-2002-20261228    gcc-15.3.0
loongarch    randconfig-2002-20261229    gcc-11.5.0
loongarch    randconfig-2003-20261228    clang-24
loongarch    randconfig-2003-20261229    gcc-11.5.0
loongarch    randconfig-2200-20261228    gcc-13.5.0 smatch
loongarch    randconfig-2200-20261229    clang-19   smatch
loongarch   randconfig-r2100-20261229    gcc-12.5.0 cocci
loongarch   randconfig-r2109-20261229    gcc-8.5.0  cocci
loongarch   randconfig-r2305-20261229    gcc-8.5.0  sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    gcc-16.2.0
m68k                  atari_defconfig    gcc-16.2.0
m68k               bvme6000_defconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k               m5275evb_defconfig    gcc-16.2.0
m68k                m5307c3_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261228    gcc-13.5.0
m68k         randconfig-2000-20261229    gcc-11.5.0
m68k         randconfig-2001-20261228    gcc-11.5.0
m68k         randconfig-2001-20261229    gcc-11.5.0
m68k         randconfig-2200-20261228    gcc-8.5.0  smatch
m68k         randconfig-2200-20261229    gcc-14.4.0 smatch
m68k        randconfig-r2103-20261228    gcc-14.4.0 cocci
m68k        randconfig-r2107-20261229    gcc-8.5.0  cocci
m68k        randconfig-r2109-20261229    gcc-8.5.0  cocci
m68k        randconfig-r2111-20261229    gcc-8.5.0  cocci
m68k        randconfig-r2302-20261228    gcc-14.4.0 sparse
m68k        randconfig-r2311-20261229    gcc-8.5.0  sparse
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261228    gcc-8.5.0
microblaze   randconfig-2000-20261229    gcc-11.5.0
microblaze   randconfig-2001-20261228    gcc-14.4.0
microblaze   randconfig-2001-20261229    gcc-11.5.0
microblaze   randconfig-2200-20261228    gcc-10.5.0 smatch
microblaze   randconfig-2200-20261229    gcc-15.3.0 smatch
microblaze  randconfig-r2102-20261229    gcc-12.5.0 cocci
microblaze  randconfig-r2105-20261229    clang-19   cocci
microblaze  randconfig-r2302-20261229    gcc-12.5.0 sparse
microblaze  randconfig-r2303-20261228    gcc-16.2.0 sparse
microblaze  randconfig-r2309-20261229    gcc-14     sparse
microblaze  randconfig-r2310-20261229    gcc-9.5.0  sparse
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips                  ath25_defconfig    gcc-16.2.0
mips          cavium_octeon_defconfig    gcc-16.2.0
mips          decstation_64_defconfig    clang-24
mips                   ip27_defconfig    clang-24
mips               lemote2f_defconfig    gcc-16.2.0
mips                maltaup_defconfig    gcc-16.2.0
mips                qi_lb60_defconfig    gcc-16.2.0
mips         randconfig-2000-20261228    clang-24
mips         randconfig-2000-20261229    gcc-13.5.0
mips         randconfig-2001-20261228    gcc-16.2.0
mips         randconfig-2001-20261229    gcc-13.5.0
mips         randconfig-2002-20261228    clang-17
mips         randconfig-2002-20261229    gcc-13.5.0
mips         randconfig-2200-20261228    clang-19   smatch
mips         randconfig-2200-20261229    gcc-9.5.0  smatch
mips        randconfig-r2100-20261229    clang-24   cocci
mips        randconfig-r2101-20261229    gcc-12.5.0 cocci
mips        randconfig-r2107-20261229    gcc-8.5.0  cocci
mips        randconfig-r2109-20261229    gcc-11.5.0 cocci
mips        randconfig-r2301-20261229    gcc-12.5.0 sparse
mips        randconfig-r2310-20261229    gcc-14     sparse
nios2                 3c120_defconfig    clang-19
nios2                     allnoconfig    gcc-11.5.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261228    gcc-8.5.0
nios2        randconfig-2000-20261229    gcc-8.5.0
nios2        randconfig-2001-20261228    gcc-10.5.0
nios2        randconfig-2001-20261229    gcc-8.5.0
nios2        randconfig-2002-20261228    gcc-11.5.0
nios2        randconfig-2002-20261229    gcc-11.5.0
nios2        randconfig-2003-20261228    gcc-8.5.0
nios2        randconfig-2003-20261229    gcc-11.5.0
nios2        randconfig-2200-20261228    gcc-10.5.0 smatch
nios2        randconfig-2200-20261229    gcc-11.5.0 smatch
nios2       randconfig-r2102-20261228    gcc-11.5.0 cocci
nios2       randconfig-r2108-20261229    gcc-8.5.0  cocci
nios2       randconfig-r2109-20261228    gcc-11.5.0 cocci
nios2       randconfig-r2111-20261229    gcc-11.5.0 cocci
nios2       randconfig-r2302-20261229    gcc-8.5.0  sparse
nios2       randconfig-r2308-20261229    gcc-9.5.0  sparse
nios2       randconfig-r2310-20261228    gcc-8.5.0  sparse
nios2       randconfig-r2311-20261229    gcc-14     sparse
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc            or1ksim_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261228    gcc-16.2.0
openrisc     randconfig-2000-20261229    gcc-13.5.0
openrisc     randconfig-2001-20261228    gcc-16.2.0
openrisc     randconfig-2001-20261229    gcc-13.5.0
openrisc     randconfig-2002-20261228    gcc-16.2.0
openrisc     randconfig-2002-20261229    gcc-13.5.0
openrisc     randconfig-2200-20261228    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261229    gcc-16.2.0 smatch
openrisc    randconfig-r2101-20261229    clang-19   cocci
openrisc    randconfig-r2103-20261229    gcc-14.4.0 cocci
openrisc    randconfig-r2105-20261229    gcc-12.5.0 cocci
openrisc    randconfig-r2301-20261229    gcc-14     sparse
openrisc    randconfig-r2306-20261229    gcc-14     sparse
openrisc    randconfig-r2306-20261229    gcc-9.5.0  sparse
openrisc    randconfig-r2311-20261229    gcc-9.5.0  sparse
openrisc               virt_defconfig    gcc-16.2.0
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261228    gcc-14.4.0
parisc       randconfig-2000-20261229    gcc-8.5.0
parisc       randconfig-2001-20261228    gcc-8.5.0
parisc       randconfig-2001-20261229    gcc-8.5.0
parisc       randconfig-2002-20261228    gcc-10.5.0
parisc       randconfig-2002-20261229    clang-17
parisc       randconfig-2003-20261228    gcc-8.5.0
parisc       randconfig-2003-20261229    clang-17
parisc       randconfig-2200-20261228    gcc-8.5.0  smatch
parisc       randconfig-2200-20261229    gcc-9.5.0  smatch
parisc      randconfig-r2105-20261229    gcc-14.4.0 cocci
parisc      randconfig-r2106-20261229    gcc-8.5.0  cocci
parisc      randconfig-r2107-20261228    gcc-11.5.0 cocci
parisc      randconfig-r2109-20261229    gcc-8.5.0  cocci
parisc      randconfig-r2111-20261228    gcc-16.2.0 cocci
parisc      randconfig-r2300-20261229    gcc-14     sparse
parisc      randconfig-r2303-20261229    gcc-12.5.0 sparse
parisc      randconfig-r2306-20261229    gcc-15.3.0 sparse
parisc64                    defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc                cell_defconfig    gcc-16.2.0
powerpc              chrp32_defconfig    gcc-16.2.0
powerpc               eiger_defconfig    gcc-16.2.0
powerpc            ge_imp3a_defconfig    clang-24
powerpc          iss476-smp_defconfig    clang-24
powerpc              katmai_defconfig    clang-24
powerpc              katmai_defconfig    gcc-16.2.0
powerpc         mpc832x_rdb_defconfig    clang-19
powerpc             ppa8548_defconfig    clang-19
powerpc             rainier_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261228    clang-20
powerpc      randconfig-2000-20261229    gcc-8.5.0
powerpc      randconfig-2001-20261228    gcc-11.5.0
powerpc      randconfig-2001-20261229    gcc-8.5.0
powerpc      randconfig-2002-20261228    clang-24
powerpc      randconfig-2002-20261229    gcc-8.5.0
powerpc      randconfig-2003-20261228    gcc-11.5.0
powerpc      randconfig-2003-20261229    clang-17
powerpc      randconfig-2004-20261228    clang-20
powerpc      randconfig-2004-20261229    clang-17
powerpc      randconfig-2200-20261228    clang-22   smatch
powerpc      randconfig-2200-20261229    clang-24   smatch
powerpc     randconfig-r2102-20261229    clang-19   cocci
powerpc     randconfig-r2103-20261229    gcc-8.5.0  cocci
powerpc     randconfig-r2104-20261229    clang-19   cocci
powerpc     randconfig-r2106-20261229    gcc-8.5.0  cocci
powerpc             redwood_defconfig    gcc-16.2.0
powerpc             sequoia_defconfig    clang-24
powerpc             taishan_defconfig    clang-24
powerpc             tqm8541_defconfig    clang-24
powerpc             tqm8555_defconfig    clang-19
powerpc64    randconfig-2000-20261228    gcc-8.5.0
powerpc64    randconfig-2000-20261229    gcc-8.5.0
powerpc64    randconfig-2001-20261228    gcc-10.5.0
powerpc64    randconfig-2001-20261229    gcc-8.5.0
powerpc64    randconfig-2002-20261228    clang-24
powerpc64    randconfig-2002-20261229    gcc-8.5.0
powerpc64    randconfig-2003-20261228    gcc-10.5.0
powerpc64    randconfig-2003-20261229    clang-17
powerpc64    randconfig-2004-20261228    gcc-8.5.0
powerpc64    randconfig-2004-20261229    clang-17
powerpc64    randconfig-2200-20261228    clang-24   smatch
powerpc64    randconfig-2200-20261229    clang-24   smatch
powerpc64   randconfig-r2100-20261229    gcc-14.4.0 cocci
powerpc64   randconfig-r2101-20261229    clang-24   cocci
powerpc64   randconfig-r2301-20261228    clang-24   sparse
riscv                     allnoconfig    gcc-16.2.0
riscv                    allyesconfig    clang-24
riscv                       defconfig    clang-19
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261228    gcc-13.5.0
riscv        randconfig-2000-20261229    gcc-10.5.0
riscv        randconfig-2001-20261228    gcc-15.3.0
riscv        randconfig-2001-20261229    gcc-10.5.0
riscv        randconfig-2002-20261228    clang-24
riscv        randconfig-2002-20261229    gcc-10.5.0
riscv        randconfig-2003-20261228    gcc-15.3.0
riscv        randconfig-2003-20261229    gcc-10.5.0
riscv        randconfig-2004-20261228    clang-24
riscv        randconfig-2004-20261229    gcc-10.5.0
riscv        randconfig-2005-20261228    gcc-11.5.0
riscv        randconfig-2005-20261229    gcc-10.5.0
riscv        randconfig-2006-20261228    clang-24
riscv        randconfig-2006-20261229    gcc-11.5.0
riscv        randconfig-2007-20261228    gcc-11.5.0
riscv        randconfig-2007-20261229    gcc-11.5.0
riscv        randconfig-2200-20261228    clang-17   smatch
riscv        randconfig-2200-20261229    clang-24   smatch
riscv       randconfig-r2103-20261229    clang-19   cocci
riscv       randconfig-r2104-20261228    clang-17   cocci
riscv       randconfig-r2305-20261229    gcc-12.5.0 sparse
riscv       randconfig-r2308-20261229    gcc-8.5.0  sparse
riscv       randconfig-r2309-20261229    gcc-15.3.0 sparse
riscv       randconfig-r2310-20261229    gcc-8.5.0  sparse
riscv       randconfig-r2311-20261229    gcc-15.3.0 sparse
s390                     allmodconfig    clang-24
s390                      allnoconfig    clang-19
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    clang-23
s390         randconfig-2000-20261228    clang-20
s390         randconfig-2000-20261229    gcc-10.5.0
s390         randconfig-2001-20261228    gcc-11.5.0
s390         randconfig-2001-20261229    gcc-10.5.0
s390         randconfig-2002-20261228    gcc-9.5.0
s390         randconfig-2002-20261229    gcc-10.5.0
s390         randconfig-2003-20261228    clang-24
s390         randconfig-2003-20261229    gcc-10.5.0
s390         randconfig-2004-20261228    clang-20
s390         randconfig-2004-20261229    gcc-10.5.0
s390         randconfig-2005-20261228    gcc-15.3.0
s390         randconfig-2005-20261229    gcc-10.5.0
s390         randconfig-2006-20261228    gcc-8.5.0
s390         randconfig-2006-20261229    gcc-11.5.0
s390         randconfig-2007-20261228    gcc-15.3.0
s390         randconfig-2007-20261229    gcc-11.5.0
s390         randconfig-2200-20261228    clang-24   smatch
s390         randconfig-2200-20261229    gcc-8.5.0  smatch
s390        randconfig-r2103-20261229    clang-24   cocci
s390        randconfig-r2111-20261229    gcc-8.5.0  cocci
s390        randconfig-r2304-20261228    clang-18   sparse
s390        randconfig-r2305-20261229    gcc-14     sparse
sh                       allmodconfig    gcc-16.2.0
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    gcc-16.2.0
sh                          defconfig    gcc-16.2.0
sh                  polaris_defconfig    gcc-16.2.0
sh           randconfig-2000-20261228    gcc-16.2.0
sh           randconfig-2000-20261229    gcc-15.3.0
sh           randconfig-2001-20261228    gcc-16.2.0
sh           randconfig-2001-20261229    gcc-15.3.0
sh           randconfig-2002-20261228    gcc-16.2.0
sh           randconfig-2002-20261229    gcc-15.3.0
sh           randconfig-2003-20261228    gcc-16.2.0
sh           randconfig-2003-20261229    gcc-15.3.0
sh           randconfig-2004-20261228    gcc-16.2.0
sh           randconfig-2004-20261229    gcc-15.3.0
sh           randconfig-2005-20261228    gcc-16.2.0
sh           randconfig-2005-20261229    gcc-15.3.0
sh           randconfig-2006-20261228    gcc-12.5.0
sh           randconfig-2006-20261229    gcc-11.5.0
sh           randconfig-2007-20261228    gcc-10.5.0
sh           randconfig-2007-20261229    gcc-11.5.0
sh           randconfig-2200-20261229    gcc-11.5.0 smatch
sh          randconfig-r2307-20261229    gcc-9.5.0  sparse
sh          randconfig-r2309-20261228    gcc-12.5.0 sparse
sh           secureedge5410_defconfig    gcc-16.2.0
sh           sh7724_generic_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261228    gcc-8.5.0
sparc        randconfig-2000-20261229    clang-17
sparc        randconfig-2001-20261228    gcc-8.5.0
sparc        randconfig-2001-20261229    clang-17
sparc        randconfig-2002-20261228    gcc-8.5.0
sparc        randconfig-2002-20261229    gcc-8.5.0
sparc        randconfig-2003-20261228    gcc-8.5.0
sparc        randconfig-2003-20261229    gcc-8.5.0
sparc        randconfig-2200-20261228    gcc-16.2.0 smatch
sparc        randconfig-2200-20261229    gcc-11.5.0 smatch
sparc       randconfig-r2106-20261229    gcc-8.5.0  cocci
sparc       randconfig-r2108-20261228    gcc-16.2.0 cocci
sparc       randconfig-r2301-20261229    gcc-12.5.0 sparse
sparc       randconfig-r2301-20261229    gcc-8.5.0  sparse
sparc       randconfig-r2306-20261229    gcc-8.5.0  sparse
sparc       randconfig-r2308-20261228    gcc-16.2.0 sparse
sparc       randconfig-r2308-20261229    gcc-15.3.0 sparse
sparc       randconfig-r2311-20261228    gcc-11.5.0 sparse
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261228    clang-20
sparc64      randconfig-2000-20261229    clang-17
sparc64      randconfig-2001-20261228    gcc-8.5.0
sparc64      randconfig-2001-20261229    clang-17
sparc64      randconfig-2002-20261228    clang-20
sparc64      randconfig-2002-20261229    gcc-8.5.0
sparc64      randconfig-2003-20261228    clang-24
sparc64      randconfig-2003-20261229    gcc-8.5.0
sparc64      randconfig-2200-20261228    clang-24   smatch
sparc64      randconfig-2200-20261229    gcc-14.4.0 smatch
sparc64     randconfig-r2100-20261228    clang-24   cocci
sparc64     randconfig-r2101-20261229    gcc-14.4.0 cocci
sparc64     randconfig-r2107-20261229    gcc-8.5.0  cocci
sparc64     randconfig-r2108-20261229    gcc-8.5.0  cocci
sparc64     randconfig-r2110-20261229    gcc-8.5.0  cocci
sparc64     randconfig-r2303-20261229    gcc-12.5.0 sparse
sparc64     randconfig-r2311-20261229    gcc-8.5.0  sparse
um                       allmodconfig    clang-24
um                        allnoconfig    clang-17
um                       allyesconfig    gcc-14
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261229    clang-17
um           randconfig-2001-20261228    gcc-14
um           randconfig-2001-20261229    clang-17
um           randconfig-2002-20261228    gcc-14
um           randconfig-2002-20261229    gcc-8.5.0
um           randconfig-2003-20261228    gcc-14
um           randconfig-2003-20261229    gcc-8.5.0
um           randconfig-2200-20261228    gcc-14     smatch
um           randconfig-2200-20261229    gcc-14     smatch
um          randconfig-r2304-20261229    gcc-14     sparse
um          randconfig-r2307-20261229    gcc-14     sparse
um                   x86_64_defconfig    clang-24
x86_64                   allmodconfig    clang-23
x86_64                   allmodconfig    gcc-14
x86_64                    allnoconfig    clang-23
x86_64                   allyesconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    gcc-14
x86_64       randconfig-1000-20261229    gcc-14
x86_64       randconfig-1001-20261229    clang-23
x86_64       randconfig-1002-20261229    gcc-14
x86_64       randconfig-1003-20261229    gcc-14
x86_64       randconfig-2000-20261228    clang-23
x86_64       randconfig-2000-20261229    clang-23
x86_64       randconfig-2001-20261228    clang-23
x86_64       randconfig-2001-20261229    clang-23
x86_64       randconfig-2002-20261228    clang-23
x86_64       randconfig-2002-20261229    clang-23
x86_64       randconfig-2003-20261228    gcc-14
x86_64       randconfig-2003-20261229    clang-23
x86_64       randconfig-2004-20261228    gcc-14
x86_64       randconfig-2004-20261229    clang-23
x86_64       randconfig-2005-20261228    gcc-12
x86_64       randconfig-2005-20261229    clang-23
x86_64       randconfig-2006-20261228    clang-23
x86_64       randconfig-2006-20261229    gcc-14
x86_64       randconfig-2007-20261228    clang-23
x86_64       randconfig-2007-20261229    gcc-14
x86_64       randconfig-2008-20261228    gcc-14
x86_64       randconfig-2008-20261229    gcc-14
x86_64       randconfig-2009-20261228    clang-23
x86_64       randconfig-2009-20261229    gcc-14
x86_64       randconfig-2010-20261228    clang-23
x86_64       randconfig-2010-20261229    gcc-14
x86_64       randconfig-2011-20261228    gcc-14
x86_64       randconfig-2011-20261229    gcc-14
x86_64       randconfig-2100-20261228    gcc-13     cocci
x86_64       randconfig-2100-20261229    gcc-14     cocci
x86_64       randconfig-2101-20261228    clang-23   cocci
x86_64       randconfig-2101-20261229    gcc-14     cocci
x86_64       randconfig-2102-20261228    clang-23   cocci
x86_64       randconfig-2102-20261229    gcc-14     cocci
x86_64       randconfig-2103-20261228    clang-23   cocci
x86_64       randconfig-2103-20261229    gcc-14     cocci
x86_64       randconfig-2104-20261228    clang-23   cocci
x86_64       randconfig-2104-20261229    gcc-14     cocci
x86_64       randconfig-2105-20261228    gcc-14     cocci
x86_64       randconfig-2105-20261229    gcc-14     cocci
x86_64       randconfig-2200-20261228    clang-23   smatch
x86_64       randconfig-2200-20261229    gcc-14     smatch
x86_64       randconfig-2300-20261228    clang-23   sparse
x86_64       randconfig-2300-20261229    gcc-12     sparse
x86_64       randconfig-2301-20261228    gcc-14     sparse
x86_64       randconfig-2301-20261229    gcc-12     sparse
x86_64       randconfig-2302-20261228    gcc-14     sparse
x86_64       randconfig-2302-20261229    gcc-12     sparse
x86_64      randconfig-r2101-20261228    clang-23   cocci
x86_64      randconfig-r2106-20261229    gcc-11.5.0 cocci
x86_64      randconfig-r2108-20261229    gcc-11.5.0 cocci
x86_64      randconfig-r2110-20261229    gcc-8.5.0  cocci
x86_64      randconfig-r2300-20261229    gcc-12.5.0 sparse
x86_64      randconfig-r2302-20261229    gcc-14     sparse
x86_64      randconfig-r2310-20261229    gcc-15.3.0 sparse
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa               common_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261228    gcc-10.5.0
xtensa       randconfig-2000-20261229    gcc-9.5.0
xtensa       randconfig-2001-20261228    gcc-16.2.0
xtensa       randconfig-2001-20261229    gcc-9.5.0
xtensa       randconfig-2002-20261228    gcc-8.5.0
xtensa       randconfig-2002-20261229    gcc-8.5.0
xtensa       randconfig-2003-20261228    gcc-12.5.0
xtensa       randconfig-2003-20261229    gcc-8.5.0
xtensa       randconfig-2200-20261228    gcc-16.2.0 smatch
xtensa       randconfig-2200-20261229    gcc-13.5.0 smatch
xtensa      randconfig-r2104-20261229    gcc-14.4.0 cocci
xtensa      randconfig-r2105-20261228    gcc-8.5.0  cocci
xtensa      randconfig-r2106-20261228    gcc-11.5.0 cocci
xtensa      randconfig-r2111-20261229    gcc-8.5.0  cocci
xtensa      randconfig-r2300-20261229    gcc-12.5.0 sparse
xtensa      randconfig-r2304-20261229    gcc-12.5.0 sparse
xtensa      randconfig-r2305-20261228    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
