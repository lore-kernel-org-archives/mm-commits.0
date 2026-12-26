Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248018;
	b=enc/5mboIZAT9WZ/ya3KCdmkpddR6QhEGHOU/12K7IvLoqxMHOFxyc91eHI0NCuFujET
	 tUTJUROK+qi4sVQGWI4GoBidePz1IwcPXV2OWHBpBvWEA6pi9RBjCF7oMqf1VFn0+Fq9R
	 aqwBjNSQEiXwjFojkR+yva1KqagsI6unscmLVNSb4alvcApmOzdBO9w7KYz6caSZyqmQK
	 0X/RuMx2MEEM3QWQIKciGJvAsnH/4boNs6Qfm8yIrzZ/8KaN42crNM/t0gzD4oVUPmsb2
	 zJuzIHM9Qs6wstycoad1lnsszsjAP8XdGjijWipJVPrXp9ciWybqEqd6+9Ju/Zy0rOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248018;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=kDtrT7ux4snsr5lzGQ3Z43m6qiRa4dYYcINaPydu+gA=;
	b=m8/hHMPlu+AV/FuWbw7Krmriu5pY1B1Rpt6cZO3zfggutohKTXdZ+8w7ywdahQf0RUIl
	 G9lqNpNdGIes76owtyFgFs2yIxsU0UrlDjwxmeAeRyR0wqRGk3lfMvAyoqzy9Sts6LoZW
	 s/HHnQ0Kek6h7/cqKBbYhAvt+c0BOZKz7fHwFhgeE/z9/7Yy4SPTgFHOUOrjhA8Yq+23E
	 +sYziipaNmNSZCp/fj9UmCKmThSaXWc6/vP6DcdK5kYtX3V0fsZdSxk/VrsT83YHu1pIe
	 mrOXqmxvko2LKjA1BqHjaKhNVZKsRGCyPIbIwh2WlD8bmGZ+nZyS0KTSmlhcN3wN/1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZpnDoez4;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D00C606A31A
	for <mm-commits@vger.kernel.org>; Sat, 26 Dec 2026 01:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D00C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZpnDoez4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798248016; x=1829784016;
  h=date:from:to:cc:subject:message-id;
  bh=kDtrT7ux4snsr5lzGQ3Z43m6qiRa4dYYcINaPydu+gA=;
  b=ZpnDoez4dpejAC+9DOjdnU5CXGYsBhFbV4ww+HCMMB5UJ0BKptueDViF
   q7X+q/UNw7cYz4F7u81WYyWw3pKEhOqKTZAnuVRum2UiAAOBZJLXUPqR3
   8ouVi4wgy/kQmHR58pFNgTQBWXpgSxhthgBDXHTLdvqeulbtvDAhiULEH
   L+i9yzKHYdWs9ekkKDObW2SMosSN+s2mkZATD7afEcokGtntA6O9EF/v2
   O5NtL7Dh0DcG6eEte4CS/CIzxrUHOROm5AhLU2mBk4rrHGNokaWWCg5Gu
   IdlmV0KrkODgZA8sceMQ+XT+KALM7gfoKhMYbYEhdQBIxpOp+YlgPGUQn
   w==;
X-CSE-ConnectionGUID: khKhDvbMRl6L6e96vUKf2A==
X-CSE-MsgGUID: wYTWQNuwSp6wNqbzWlKCtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7162236"
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="7162236"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 17:20:15 -0800
X-CSE-ConnectionGUID: 4ElrkjmsTgK1542Ls6GQiA==
X-CSE-MsgGUID: ZneEGK7hSk2APF/Eb19l8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="19665821"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 25 Dec 2026 17:20:13 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhGSB-00000000B2f-0Ror;
	Sat, 26 Dec 2026 01:20:11 +0000
Date: Sat, 26 Dec 2026 09:19:37 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 553967ab54b9c47ba797983f020188f5bb03e753
Message-ID: <20261226091937.lv0bQIgw-lkp@intel.com>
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
branch HEAD: 553967ab54b9c47ba797983f020188f5bb03e753  selftests/mm: remove the test cgroups when a hugetlb cgroup test exits early

elapsed time: 1490m

configs tested: 391
configs skipped: 6

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261225    gcc-8.5.0
alpha        randconfig-2001-20261225    gcc-11.5.0
alpha        randconfig-2200-20261225    gcc-11.5.0 smatch
alpha        randconfig-2200-20261226    gcc-8.5.0  smatch
alpha       randconfig-r2101-20261225    clang-24   cocci
alpha       randconfig-r2302-20261225    gcc-16.2.0 sparse
alpha       randconfig-r2309-20261225    gcc-9.5.0  sparse
arc                      allmodconfig    gcc-16.2.0
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261225    gcc-8.5.0
arc          randconfig-2001-20261225    gcc-11.5.0
arc          randconfig-2002-20261225    gcc-9.5.0
arc          randconfig-2003-20261225    gcc-15.3.0
arc          randconfig-2004-20261225    gcc-9.5.0
arc          randconfig-2005-20261225    gcc-8.5.0
arc          randconfig-2006-20261225    gcc-9.5.0
arc          randconfig-2007-20261225    gcc-11.5.0
arc          randconfig-2200-20261225    gcc-15.3.0 smatch
arc          randconfig-2200-20261226    gcc-12.5.0 smatch
arc         randconfig-r2102-20261225    gcc-10.5.0 cocci
arc         randconfig-r2109-20261225    gcc-8.5.0  cocci
arc         randconfig-r2111-20261225    gcc-9.5.0  cocci
arc         randconfig-r2300-20261225    clang-24   sparse
arc         randconfig-r2301-20261225    clang-24   sparse
arm                       allnoconfig    clang-21
arm                      allyesconfig    gcc-16.2.0
arm                 bcm2835_defconfig    gcc-16.2.0
arm                         defconfig    clang-20
arm           milbeaut_m10v_defconfig    gcc-16.2.0
arm          randconfig-2000-20261225    gcc-11.5.0
arm          randconfig-2001-20261225    gcc-8.5.0
arm          randconfig-2002-20261225    gcc-11.5.0
arm          randconfig-2003-20261225    clang-24
arm          randconfig-2004-20261225    gcc-11.5.0
arm          randconfig-2005-20261225    gcc-13.5.0
arm          randconfig-2006-20261225    clang-17
arm          randconfig-2200-20261225    gcc-10.5.0 smatch
arm         randconfig-r2100-20261225    gcc-11.5.0 cocci
arm         randconfig-r2310-20261225    gcc-16.2.0 sparse
arm            vt8500_v6_v7_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261225    gcc-14.4.0
arm64        randconfig-2001-20261225    clang-24
arm64        randconfig-2002-20261225    gcc-14.4.0
arm64        randconfig-2003-20261225    clang-24
arm64        randconfig-2004-20261225    clang-24
arm64        randconfig-2005-20261225    gcc-8.5.0
arm64        randconfig-2006-20261225    gcc-14.4.0
arm64        randconfig-2200-20261225    clang-24   smatch
arm64        randconfig-2200-20261226    clang-24   smatch
arm64       randconfig-r2308-20261225    clang-24   sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261225    gcc-16.2.0
csky         randconfig-2001-20261225    gcc-11.5.0
csky         randconfig-2002-20261225    gcc-9.5.0
csky         randconfig-2003-20261225    gcc-15.3.0
csky         randconfig-2200-20261225    gcc-11.5.0 smatch
csky        randconfig-r2105-20261225    gcc-11.5.0 cocci
csky        randconfig-r2106-20261225    gcc-8.5.0  cocci
csky        randconfig-r2110-20261225    gcc-16.2.0 cocci
csky        randconfig-r2111-20261225    gcc-16.2.0 cocci
csky        randconfig-r2305-20261225    gcc-12.5.0 sparse
csky        randconfig-r2306-20261225    clang-17   sparse
hexagon                  allmodconfig    clang-17
hexagon                   allnoconfig    clang-19
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261225    clang-17
hexagon      randconfig-2001-20261225    clang-24
hexagon      randconfig-2002-20261225    clang-24
hexagon      randconfig-2003-20261225    clang-21
hexagon      randconfig-2200-20261225    clang-21   smatch
hexagon     randconfig-r2106-20261225    clang-19   cocci
hexagon     randconfig-r2106-20261225    gcc-16.2.0 cocci
hexagon     randconfig-r2111-20261225    clang-24   cocci
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-14
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-23
i386         randconfig-1000-20261225    gcc-14
i386         randconfig-1001-20261225    gcc-14
i386         randconfig-1002-20261225    clang-23
i386         randconfig-1003-20261225    gcc-14
i386         randconfig-2000-20261225    gcc-14
i386         randconfig-2001-20261225    clang-23
i386         randconfig-2002-20261225    clang-23
i386         randconfig-2003-20261225    gcc-14
i386         randconfig-2004-20261225    gcc-14
i386         randconfig-2005-20261225    gcc-14
i386         randconfig-2006-20261225    clang-23
i386         randconfig-2007-20261225    clang-23
i386         randconfig-2008-20261225    clang-23
i386         randconfig-2009-20261225    gcc-13
i386         randconfig-2010-20261225    gcc-14
i386         randconfig-2011-20261225    gcc-14
i386         randconfig-2012-20261225    gcc-14
i386         randconfig-2100-20261225    gcc-14     cocci
i386         randconfig-2101-20261225    clang-23   cocci
i386         randconfig-2102-20261225    gcc-14     cocci
i386         randconfig-2103-20261225    gcc-14     cocci
i386         randconfig-2104-20261225    gcc-14     cocci
i386         randconfig-2105-20261225    gcc-14     cocci
i386         randconfig-2200-20261225    gcc-13     smatch
i386         randconfig-2200-20261226    gcc-14     smatch
i386         randconfig-2300-20261225    clang-23   sparse
i386         randconfig-2301-20261225    clang-23   sparse
i386         randconfig-2302-20261225    gcc-14     sparse
i386        randconfig-r2102-20261225    clang-24   cocci
i386        randconfig-r2105-20261225    clang-23   cocci
i386        randconfig-r2107-20261225    gcc-9.5.0  cocci
i386        randconfig-r2300-20261225    gcc-16.2.0 sparse
i386        randconfig-r2310-20261225    clang-23   sparse
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    clang-24
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261225    clang-24
loongarch    randconfig-2001-20261225    gcc-16.2.0
loongarch    randconfig-2002-20261225    gcc-16.2.0
loongarch    randconfig-2003-20261225    clang-24
loongarch    randconfig-2200-20261225    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261226    gcc-15.3.0 smatch
loongarch   randconfig-r2103-20261225    gcc-8.5.0  cocci
loongarch   randconfig-r2108-20261225    gcc-12.5.0 cocci
loongarch   randconfig-r2302-20261225    clang-24   sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    gcc-16.2.0
m68k                  amiga_defconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k               m5208evb_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261225    gcc-12.5.0
m68k         randconfig-2001-20261225    gcc-10.5.0
m68k         randconfig-2200-20261225    gcc-8.5.0  smatch
m68k         randconfig-2200-20261226    gcc-8.5.0  smatch
m68k        randconfig-r2106-20261225    gcc-9.5.0  cocci
m68k        randconfig-r2109-20261225    gcc-16.2.0 cocci
m68k        randconfig-r2109-20261225    gcc-8.5.0  cocci
m68k        randconfig-r2301-20261225    gcc-8.5.0  sparse
m68k        randconfig-r2303-20261225    clang-17   sparse
m68k        randconfig-r2304-20261225    clang-24   sparse
m68k        randconfig-r2311-20261225    clang-17   sparse
m68k                   virt_defconfig    clang-24
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261225    gcc-8.5.0
microblaze   randconfig-2001-20261225    gcc-15.3.0
microblaze   randconfig-2200-20261225    gcc-8.5.0  smatch
microblaze  randconfig-r2100-20261225    gcc-8.5.0  cocci
microblaze  randconfig-r2103-20261225    gcc-11.5.0 cocci
microblaze  randconfig-r2303-20261225    clang-24   sparse
microblaze  randconfig-r2310-20261225    clang-17   sparse
microblaze  randconfig-r2311-20261225    gcc-16.2.0 sparse
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips                  ath79_defconfig    gcc-16.2.0
mips             decstation_defconfig    gcc-16.2.0
mips              loongson1_defconfig    clang-24
mips                omega2p_defconfig    clang-24
mips         randconfig-2000-20261225    gcc-8.5.0
mips         randconfig-2001-20261225    clang-20
mips         randconfig-2002-20261225    gcc-8.5.0
mips         randconfig-2200-20261225    gcc-13.5.0 smatch
mips        randconfig-r2104-20261225    gcc-11.5.0 cocci
mips        randconfig-r2110-20261225    clang-24   cocci
mips        randconfig-r2111-20261225    gcc-8.5.0  cocci
mips        randconfig-r2300-20261225    gcc-16.2.0 sparse
mips        randconfig-r2305-20261225    gcc-16.2.0 sparse
nios2                    allmodconfig    gcc-11.5.0
nios2                     allnoconfig    gcc-11.5.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261225    gcc-11.5.0
nios2        randconfig-2001-20261225    gcc-11.5.0
nios2        randconfig-2002-20261225    gcc-9.5.0
nios2        randconfig-2003-20261225    gcc-8.5.0
nios2        randconfig-2200-20261225    gcc-11.5.0 smatch
nios2       randconfig-r2101-20261225    gcc-11.5.0 cocci
nios2       randconfig-r2107-20261225    gcc-8.5.0  cocci
nios2       randconfig-r2302-20261225    clang-17   sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc          or1klitex_defconfig    clang-24
openrisc     randconfig-2000-20261225    gcc-9.5.0
openrisc     randconfig-2001-20261225    gcc-11.5.0
openrisc     randconfig-2002-20261225    gcc-16.2.0
openrisc     randconfig-2200-20261225    gcc-15.3.0 smatch
openrisc    randconfig-r2309-20261225    clang-17   sparse
openrisc         simple_smp_defconfig    gcc-16.2.0
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    gcc-16.2.0
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261225    gcc-8.5.0
parisc       randconfig-2001-20261225    gcc-13.5.0
parisc       randconfig-2002-20261225    gcc-8.5.0
parisc       randconfig-2003-20261225    gcc-8.5.0
parisc       randconfig-2200-20261225    gcc-8.5.0  smatch
parisc      randconfig-r2100-20261225    gcc-16.2.0 cocci
parisc      randconfig-r2307-20261225    gcc-16.2.0 sparse
parisc64                    defconfig    gcc-16.2.0
powerpc            adder875_defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc               ebony_defconfig    clang-24
powerpc            gamecube_defconfig    clang-24
powerpc       mpc834x_itxgp_defconfig    gcc-16.2.0
powerpc            mvme5100_defconfig    gcc-16.2.0
powerpc              ppc6xx_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261225    clang-17
powerpc      randconfig-2001-20261225    clang-24
powerpc      randconfig-2002-20261225    clang-19
powerpc      randconfig-2003-20261225    gcc-8.5.0
powerpc      randconfig-2004-20261225    clang-24
powerpc      randconfig-2200-20261225    gcc-8.5.0  smatch
powerpc     randconfig-r2102-20261225    gcc-8.5.0  cocci
powerpc     randconfig-r2104-20261225    clang-24   cocci
powerpc     randconfig-r2300-20261225    clang-17   sparse
powerpc     randconfig-r2303-20261225    gcc-16.2.0 sparse
powerpc     randconfig-r2304-20261225    clang-23   sparse
powerpc             redwood_defconfig    clang-24
powerpc64    randconfig-2000-20261225    clang-24
powerpc64    randconfig-2001-20261225    gcc-8.5.0
powerpc64    randconfig-2002-20261225    clang-24
powerpc64    randconfig-2003-20261225    clang-17
powerpc64    randconfig-2004-20261225    gcc-10.5.0
powerpc64    randconfig-2200-20261225    gcc-16.2.0 smatch
powerpc64   randconfig-r2109-20261225    gcc-9.5.0  cocci
powerpc64   randconfig-r2301-20261225    clang-17   sparse
powerpc64   randconfig-r2306-20261225    gcc-10.5.0 sparse
powerpc64   randconfig-r2306-20261225    gcc-16.2.0 sparse
powerpc64   randconfig-r2307-20261225    clang-24   sparse
riscv                     allnoconfig    gcc-16.2.0
riscv                    allyesconfig    clang-24
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261225    clang-24
riscv        randconfig-2001-20261225    gcc-14.4.0
riscv        randconfig-2002-20261225    gcc-12.5.0
riscv        randconfig-2003-20261225    clang-17
riscv        randconfig-2004-20261225    gcc-12.5.0
riscv        randconfig-2005-20261225    clang-17
riscv        randconfig-2006-20261225    gcc-8.5.0
riscv        randconfig-2007-20261225    clang-24
riscv        randconfig-2200-20261225    clang-17   smatch
riscv        randconfig-2200-20261226    gcc-8.5.0  smatch
riscv       randconfig-r2103-20261225    clang-24   cocci
riscv       randconfig-r2104-20261225    gcc-8.5.0  cocci
riscv       randconfig-r2305-20261225    clang-24   sparse
s390                     alldefconfig    gcc-16.2.0
s390                     allmodconfig    clang-24
s390                      allnoconfig    clang-19
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    clang-23
s390         randconfig-2000-20261225    clang-23
s390         randconfig-2001-20261225    clang-24
s390         randconfig-2002-20261225    gcc-12.5.0
s390         randconfig-2003-20261225    clang-24
s390         randconfig-2004-20261225    clang-23
s390         randconfig-2005-20261225    gcc-10.5.0
s390         randconfig-2006-20261225    clang-24
s390         randconfig-2007-20261225    gcc-8.5.0
s390         randconfig-2200-20261225    clang-21   smatch
s390        randconfig-r2108-20261225    gcc-8.5.0  cocci
s390        randconfig-r2110-20261225    gcc-8.5.0  cocci
s390        randconfig-r2302-20261225    gcc-8.5.0  sparse
s390        randconfig-r2303-20261225    clang-19   sparse
s390        randconfig-r2305-20261225    clang-17   sparse
s390        randconfig-r2307-20261225    clang-17   sparse
s390        randconfig-r2308-20261225    clang-17   sparse
s390        randconfig-r2308-20261225    gcc-16.2.0 sparse
s390        randconfig-r2309-20261225    gcc-16.2.0 sparse
sh                       allmodconfig    gcc-16.2.0
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    gcc-16.2.0
sh                          defconfig    gcc-16.2.0
sh                edosk7705_defconfig    gcc-16.2.0
sh                  landisk_defconfig    gcc-16.2.0
sh           randconfig-2000-20261225    gcc-13.5.0
sh           randconfig-2001-20261225    gcc-15.3.0
sh           randconfig-2002-20261225    gcc-13.5.0
sh           randconfig-2003-20261225    gcc-11.5.0
sh           randconfig-2004-20261225    gcc-9.5.0
sh           randconfig-2005-20261225    gcc-11.5.0
sh           randconfig-2006-20261225    gcc-16.2.0
sh           randconfig-2007-20261225    gcc-16.2.0
sh           randconfig-2200-20261225    gcc-16.2.0 smatch
sh          randconfig-r2102-20261225    gcc-11.5.0 cocci
sh          randconfig-r2304-20261225    gcc-16.2.0 sparse
sh                   se7721_defconfig    gcc-16.2.0
sh                   se7751_defconfig    gcc-16.2.0
sh                sh7785lcr_defconfig    gcc-16.2.0
sh                    titan_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261225    gcc-16.2.0
sparc        randconfig-2001-20261225    gcc-15.3.0
sparc        randconfig-2002-20261225    gcc-13.5.0
sparc        randconfig-2003-20261225    gcc-8.5.0
sparc        randconfig-2200-20261225    gcc-15.3.0 smatch
sparc        randconfig-2200-20261226    gcc-12.5.0 smatch
sparc       randconfig-r2103-20261225    gcc-11.5.0 cocci
sparc       randconfig-r2107-20261225    gcc-16.2.0 cocci
sparc       randconfig-r2107-20261225    gcc-8.5.0  cocci
sparc       randconfig-r2108-20261225    gcc-16.2.0 cocci
sparc       randconfig-r2301-20261225    gcc-16.2.0 sparse
sparc64                  allmodconfig    clang-24
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261225    gcc-16.2.0
sparc64      randconfig-2001-20261225    clang-21
sparc64      randconfig-2002-20261225    clang-20
sparc64      randconfig-2003-20261225    clang-20
sparc64      randconfig-2200-20261225    clang-24   smatch
sparc64     randconfig-r2100-20261225    clang-24   cocci
um                       allmodconfig    clang-24
um                        allnoconfig    clang-17
um                       allyesconfig    gcc-14
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261225    clang-24
um           randconfig-2001-20261225    gcc-14
um           randconfig-2002-20261225    gcc-14
um           randconfig-2003-20261225    gcc-14
um           randconfig-2200-20261225    clang-24   smatch
um          randconfig-r2101-20261225    gcc-13     cocci
um          randconfig-r2105-20261225    clang-24   cocci
um          randconfig-r2108-20261225    gcc-9.5.0  cocci
um          randconfig-r2304-20261225    clang-17   sparse
um                   x86_64_defconfig    clang-24
x86_64                   alldefconfig    gcc-14
x86_64                   allmodconfig    gcc-14
x86_64                    allnoconfig    clang-23
x86_64                   allyesconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261225    gcc-14
x86_64       randconfig-2001-20261225    clang-23
x86_64       randconfig-2002-20261225    clang-23
x86_64       randconfig-2003-20261225    gcc-13
x86_64       randconfig-2004-20261225    clang-23
x86_64       randconfig-2005-20261225    clang-23
x86_64       randconfig-2006-20261225    gcc-14
x86_64       randconfig-2007-20261225    gcc-14
x86_64       randconfig-2008-20261225    gcc-13
x86_64       randconfig-2009-20261225    clang-23
x86_64       randconfig-2010-20261225    clang-23
x86_64       randconfig-2011-20261225    clang-23
x86_64       randconfig-2100-20261225    clang-23   cocci
x86_64       randconfig-2101-20261225    clang-23   cocci
x86_64       randconfig-2102-20261225    gcc-14     cocci
x86_64       randconfig-2103-20261225    clang-23   cocci
x86_64       randconfig-2104-20261225    clang-23   cocci
x86_64       randconfig-2105-20261225    clang-23   cocci
x86_64       randconfig-2200-20261225    clang-23   smatch
x86_64       randconfig-2200-20261226    gcc-14     smatch
x86_64       randconfig-2300-20261225    clang-23   sparse
x86_64       randconfig-2301-20261225    gcc-14     sparse
x86_64       randconfig-2302-20261225    gcc-14     sparse
x86_64                   rhel-9.4-bpf    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa               common_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261225    gcc-15.3.0
xtensa       randconfig-2001-20261225    gcc-8.5.0
xtensa       randconfig-2002-20261225    gcc-8.5.0
xtensa       randconfig-2003-20261225    gcc-9.5.0
xtensa       randconfig-2200-20261225    gcc-8.5.0  smatch
xtensa      randconfig-r2101-20261225    gcc-8.5.0  cocci
xtensa      randconfig-r2104-20261225    gcc-8.5.0  cocci
xtensa      randconfig-r2105-20261225    gcc-8.5.0  cocci
xtensa      randconfig-r2110-20261225    gcc-9.5.0  cocci
xtensa      randconfig-r2311-20261225    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
