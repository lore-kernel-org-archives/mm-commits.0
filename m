Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712869;
	b=drbs60Tgp6BKwR9d3kngfCF1D4scawoUhjrZQ1fxK+dcMyYFlnOlEJ8nkeu8mWJVorv9
	 M8J18i6ngqBZ40fN+jZh5Tt06KGPEy0l95n75S9NAu4tQxre5KJx8BODJuiCh/b4L4dRi
	 egnof85jyHVFjx9bVqCoxG1KwqKMk9tLns6PeH0rAYWuc2hm6rt+8AlK98J3XIU5V27na
	 b/t0StoHbJpiaWmaXsDyN1QtHdeb38A4eYtMxRsMIoLckXTukQkOiXyDyuzSW2Xro3tvI
	 q+fxwkMAE+Q6T5uxLpMQfd4udEhtd04EPcFZLLHKvbtemYb/2x3qdZrFyWKis95BHvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712869;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=FwLkpvC+1XhPLq/VFrYtba5Cs21LUAkKSm7ZgNYkJaE=;
	b=fhzN48FEUHf+f2Cz7L+/qaPZw5BtfrfCaxB40T8l0cHNB5MdqttYEuY7AXYjUkJWdgbl
	 vxGsEs/85uydwDQ4/i/X41my87cn14zRs6rkTdJuOPfE/sCzeV8bL9BQ3JoczoY1Betie
	 R4y3hksvRxPVzjV11IymlQ5OQC+8kPft2MV587+gYE8KNoudzi1vb7tit+bDtJF70K33I
	 O9jocthfWAvywmWpnxfU7S69+B6tnUWHOLDJfcf/LPBHCY01YUt22RaztwkKA8fcJDosU
	 iwDNbN9Yvmkvql+ugi9/Wevuvag/RSEopKTJtpLzfhlmnZAxxOZNyd8j0qAIKZAVPdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kC0ngC9Y;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E147B606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 06:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E147B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kC0ngC9Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796712869; x=1828248869;
  h=date:from:to:cc:subject:message-id;
  bh=FwLkpvC+1XhPLq/VFrYtba5Cs21LUAkKSm7ZgNYkJaE=;
  b=kC0ngC9Y/7GAK/syE0SFHgH4YCjsJ4zJtjAkZMwN9rwK5IFVemUzgXHl
   ZY5p48NNDHK8s4abc/9WhdCOv20f4qH663qlRybChKCW9/qxiE0CzSFPQ
   8csCIYOO1j0ifUmprwvRY3jISreRCWO/mgj/OnmBv9PczsF0FO8anj0fG
   hU9LrDQYGvpbuVQEjfKDhdhOudTrsxtORaGn1YCrE28m0AmPZ/N/W1agz
   DsmT8dAhyxmE16BrqcizHmtw2EGzEfXMZLKNbX5uEKTFhAfMo69HnOEcb
   j0yMNc0tgoBpjU+/+LjYc82TOGUs+ugrbYlYEKon3JaL69Jms/6OF9jHJ
   w==;
X-CSE-ConnectionGUID: KhRhvQ28RcaFbP1U6fsKRg==
X-CSE-MsgGUID: xA4ZJCPuTvyrB6X6azLm/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5648752"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5648752"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 22:54:28 -0800
X-CSE-ConnectionGUID: In0vxXd+SiW4EaFaZay1nQ==
X-CSE-MsgGUID: jMPiK1PqS1mR9QzpKCqeOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14781947"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 07 Dec 2026 22:54:27 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xap5j-00000001rKL-2UqI;
	Tue, 08 Dec 2026 06:54:23 +0000
Date: Tue, 08 Dec 2026 14:53:50 +0800
From: kernel test robot <lkp@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org
Subject: [akpm-mm:mm-new] BUILD SUCCESS
 7591a647c7f31081a71c7092c2529b0dd36cd016
Message-ID: <20261208145350.WdSBQFkv-lkp@intel.com>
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
branch HEAD: 7591a647c7f31081a71c7092c2529b0dd36cd016  mm/madvise: make MADV_WILLNEED read all of a large shmem swap entry

elapsed time: 1272m

configs tested: 494
configs skipped: 28

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                      allnoconfig    gcc-16.2.0
alpha                     allyesconfig    gcc-16.2.0
alpha                        defconfig    gcc-16.2.0
alpha         randconfig-2000-20261207    gcc-10.5.0
alpha         randconfig-2000-20261207    gcc-16.2.0
alpha         randconfig-2001-20261207    gcc-10.5.0
alpha         randconfig-2200-20261207    gcc-10.5.0 smatch
alpha        randconfig-r2102-20261207    gcc-15.3.0 cocci
alpha        randconfig-r2106-20261207    clang-24   cocci
alpha        randconfig-r2109-20261207    gcc-14     cocci
alpha        randconfig-r2109-20261207    gcc-14.4.0 cocci
arc                       allmodconfig    clang-24
arc                       allmodconfig    gcc-16.2.0
arc                        allnoconfig    gcc-16.2.0
arc                       allyesconfig    clang-24
arc                       allyesconfig    gcc-16.2.0
arc                          defconfig    gcc-16.2.0
arc           randconfig-2000-20261207    gcc-12.5.0
arc           randconfig-2001-20261207    gcc-10.5.0
arc           randconfig-2001-20261207    gcc-12.5.0
arc           randconfig-2002-20261207    gcc-12.5.0
arc           randconfig-2002-20261207    gcc-16.2.0
arc           randconfig-2003-20261207    gcc-10.5.0
arc           randconfig-2003-20261207    gcc-12.5.0
arc           randconfig-2004-20261207    gcc-12.5.0
arc           randconfig-2004-20261207    gcc-8.5.0
arc           randconfig-2005-20261207    gcc-10.5.0
arc           randconfig-2005-20261207    gcc-12.5.0
arc           randconfig-2006-20261207    gcc-16.2.0
arc           randconfig-2007-20261207    gcc-16.2.0
arc           randconfig-2200-20261207    gcc-8.5.0  smatch
arc          randconfig-r2102-20261207    gcc-16.2.0 cocci
arc          randconfig-r2105-20261207    clang-17   cocci
arc          randconfig-r2105-20261207    clang-20   cocci
arc          randconfig-r2106-20261207    gcc-8.5.0  cocci
arc          randconfig-r2108-20261207    gcc-8.5.0  cocci
arc                    tb10x_defconfig    gcc-16.2.0
arm                        allnoconfig    gcc-16.2.0
arm                       allyesconfig    clang-24
arm                       allyesconfig    gcc-16.2.0
arm                          defconfig    gcc-16.2.0
arm           randconfig-2000-20261207    clang-24
arm           randconfig-2001-20261207    clang-24
arm           randconfig-2002-20261207    clang-24
arm           randconfig-2003-20261207    gcc-16.2.0
arm           randconfig-2004-20261207    gcc-16.2.0
arm           randconfig-2005-20261207    gcc-16.2.0
arm           randconfig-2006-20261207    gcc-16.2.0
arm           randconfig-2200-20261207    clang-24   smatch
arm          randconfig-r2101-20261207    clang-17   cocci
arm          randconfig-r2102-20261207    gcc-16.2.0 cocci
arm          randconfig-r2104-20261207    clang-17   cocci
arm          randconfig-r2106-20261207    gcc-11.5.0 cocci
arm          randconfig-r2107-20261207    gcc-8.5.0  cocci
arm          randconfig-r2109-20261207    gcc-8.5.0  cocci
arm          randconfig-r2306-20261207    clang-17   sparse
arm                 realview_defconfig    gcc-16.2.0
arm                    tegra_defconfig    gcc-16.2.0
arm64                     allmodconfig    clang-24
arm64                      allnoconfig    gcc-16.2.0
arm64                        defconfig    gcc-16.2.0
arm64         randconfig-1000-20261207    gcc-10.5.0
arm64         randconfig-1001-20261207    gcc-10.5.0
arm64         randconfig-1002-20261207    gcc-10.5.0
arm64         randconfig-1003-20261207    gcc-10.5.0
arm64         randconfig-2000-20261207    clang-24
arm64         randconfig-2001-20261207    clang-24
arm64         randconfig-2002-20261207    clang-24
arm64         randconfig-2200-20261207    gcc-8.5.0  smatch
arm64        randconfig-r2103-20261207    gcc-15.3.0 cocci
arm64        randconfig-r2104-20261207    clang-20   cocci
arm64        randconfig-r2104-20261207    gcc-8.5.0  cocci
arm64        randconfig-r2106-20261207    gcc-15.3.0 cocci
arm64        randconfig-r2107-20261207    clang-19   cocci
arm64        randconfig-r2109-20261207    clang-24   cocci
arm64        randconfig-r2110-20261207    gcc-8.5.0  cocci
csky                      allmodconfig    gcc-16.2.0
csky                       allnoconfig    gcc-16.2.0
csky                         defconfig    gcc-16.2.0
csky          randconfig-1000-20261207    gcc-10.5.0
csky          randconfig-1001-20261207    gcc-10.5.0
csky          randconfig-2000-20261207    clang-17
csky          randconfig-2001-20261207    clang-17
csky          randconfig-2200-20261207    gcc-14.4.0 smatch
csky         randconfig-r2107-20261207    gcc-11.5.0 cocci
csky         randconfig-r2107-20261207    gcc-8.5.0  cocci
csky         randconfig-r2109-20261207    clang-24   cocci
csky         randconfig-r2109-20261207    gcc-15.3.0 cocci
csky         randconfig-r2111-20261207    clang-24   cocci
csky         randconfig-r2301-20261207    gcc-14     sparse
csky         randconfig-r2306-20261207    gcc-14     sparse
hexagon                   allmodconfig    clang-24
hexagon                   allmodconfig    gcc-16.2.0
hexagon                    allnoconfig    gcc-16.2.0
hexagon                      defconfig    gcc-16.2.0
hexagon       randconfig-2000-20261207    clang-17
hexagon       randconfig-2001-20261207    clang-17
hexagon       randconfig-2002-20261207    gcc-8.5.0
hexagon       randconfig-2003-20261207    gcc-8.5.0
hexagon       randconfig-2200-20261207    clang-17   smatch
hexagon      randconfig-r2100-20261207    gcc-15.3.0 cocci
hexagon      randconfig-r2100-20261207    gcc-16.2.0 cocci
hexagon      randconfig-r2108-20261207    gcc-16.2.0 cocci
hexagon      randconfig-r2310-20261207    clang-17   sparse
hexagon      randconfig-r2311-20261207    gcc-16.2.0 sparse
i386                      allmodconfig    clang-22
i386                       allnoconfig    gcc-16.2.0
i386                      allyesconfig    clang-22
i386                         defconfig    gcc-16.2.0
i386          randconfig-1000-20261207    gcc-14
i386          randconfig-1001-20261207    gcc-14
i386          randconfig-1002-20261207    gcc-14
i386          randconfig-1003-20261207    gcc-14
i386          randconfig-1004-20261207    gcc-14
i386          randconfig-1005-20261207    gcc-14
i386          randconfig-1006-20261207    gcc-14
i386          randconfig-2000-20261207    clang-22
i386          randconfig-2000-20261207    gcc-14
i386          randconfig-2001-20261207    clang-22
i386          randconfig-2001-20261207    gcc-14
i386          randconfig-2002-20261207    clang-22
i386          randconfig-2002-20261207    gcc-14
i386          randconfig-2003-20261207    gcc-14
i386          randconfig-2004-20261207    gcc-14
i386          randconfig-2005-20261207    clang-22
i386          randconfig-2005-20261207    gcc-14
i386          randconfig-2006-20261207    gcc-14
i386          randconfig-2007-20261207    gcc-14
i386          randconfig-2008-20261207    gcc-14
i386          randconfig-2009-20261207    gcc-14
i386          randconfig-2010-20261207    gcc-14
i386          randconfig-2011-20261207    gcc-14
i386          randconfig-2012-20261207    gcc-14
i386          randconfig-2100-20261207    clang-22   cocci
i386          randconfig-2100-20261207    gcc-14     cocci
i386          randconfig-2101-20261207    clang-22   cocci
i386          randconfig-2102-20261207    clang-22   cocci
i386          randconfig-2103-20261207    clang-22   cocci
i386          randconfig-2103-20261207    gcc-14     cocci
i386          randconfig-2104-20261207    clang-22   cocci
i386          randconfig-2104-20261207    gcc-14     cocci
i386          randconfig-2105-20261207    clang-22   cocci
i386          randconfig-2105-20261207    gcc-13     cocci
i386          randconfig-2200-20261207    clang-22   smatch
i386          randconfig-2300-20261207    clang-22   sparse
i386          randconfig-2301-20261207    clang-22   sparse
i386          randconfig-2301-20261207    gcc-14     sparse
i386          randconfig-2302-20261207    clang-22   sparse
i386         randconfig-r2100-20261207    gcc-16.2.0 cocci
i386         randconfig-r2103-20261207    gcc-16.2.0 cocci
i386         randconfig-r2104-20261207    gcc-16.2.0 cocci
i386         randconfig-r2106-20261207    gcc-16.2.0 cocci
i386         randconfig-r2107-20261207    clang-24   cocci
i386         randconfig-r2107-20261207    gcc-15.3.0 cocci
i386         randconfig-r2109-20261207    clang-22   cocci
i386         randconfig-r2310-20261207    gcc-16.2.0 sparse
loongarch                 allmodconfig    clang-19
loongarch                 allmodconfig    clang-24
loongarch                  allnoconfig    gcc-16.2.0
loongarch                    defconfig    clang-24
loongarch                    defconfig    clang-24
loongarch     randconfig-2000-20261207    clang-24
loongarch     randconfig-2000-20261207    gcc-16.2.0
loongarch     randconfig-2001-20261207    gcc-16.2.0
loongarch     randconfig-2002-20261207    gcc-8.5.0
loongarch     randconfig-2003-20261207    gcc-8.5.0
loongarch     randconfig-2200-20261207    clang-24   smatch
loongarch    randconfig-r2100-20261207    clang-20   cocci
loongarch    randconfig-r2101-20261207    gcc-16.2.0 cocci
loongarch    randconfig-r2105-20261207    gcc-16.2.0 cocci
loongarch    randconfig-r2105-20261207    gcc-8.5.0  cocci
loongarch    randconfig-r2107-20261207    gcc-16.2.0 cocci
loongarch    randconfig-r2108-20261207    clang-24   cocci
loongarch    randconfig-r2108-20261207    gcc-13.5.0 cocci
loongarch    randconfig-r2108-20261207    gcc-8.5.0  cocci
loongarch    randconfig-r2109-20261207    gcc-14     cocci
loongarch    randconfig-r2300-20261207    gcc-14     sparse
loongarch    randconfig-r2302-20261207    gcc-14     sparse
loongarch    randconfig-r2310-20261207    gcc-8.5.0  sparse
m68k                      allmodconfig    gcc-16.2.0
m68k                       allnoconfig    gcc-16.2.0
m68k                      allyesconfig    clang-24
m68k                      allyesconfig    gcc-16.2.0
m68k                         defconfig    clang-24
m68k                         defconfig    clang-24
m68k          randconfig-2000-20261207    gcc-10.5.0
m68k          randconfig-2000-20261207    gcc-13.5.0
m68k          randconfig-2001-20261207    gcc-10.5.0
m68k          randconfig-2001-20261207    gcc-8.5.0
m68k          randconfig-2200-20261207    gcc-11.5.0 smatch
m68k         randconfig-r2102-20261207    clang-20   cocci
m68k         randconfig-r2103-20261207    gcc-16.2.0 cocci
m68k         randconfig-r2111-20261207    gcc-14     cocci
m68k         randconfig-r2111-20261207    gcc-8.5.0  cocci
m68k         randconfig-r2309-20261207    gcc-16.2.0 sparse
microblaze                 allnoconfig    gcc-16.2.0
microblaze                allyesconfig    gcc-16.2.0
microblaze                   defconfig    clang-24
microblaze                   defconfig    clang-24
microblaze    randconfig-2000-20261207    gcc-10.5.0
microblaze    randconfig-2000-20261207    gcc-12.5.0
microblaze    randconfig-2001-20261207    gcc-10.5.0
microblaze    randconfig-2200-20261207    gcc-14.4.0 smatch
microblaze   randconfig-r2106-20261207    gcc-14     cocci
microblaze   randconfig-r2106-20261207    gcc-8.5.0  cocci
microblaze   randconfig-r2109-20261207    gcc-8.5.0  cocci
microblaze   randconfig-r2110-20261207    gcc-8.5.0  cocci
mips                      allmodconfig    gcc-16.2.0
mips                       allnoconfig    gcc-16.2.0
mips                      allyesconfig    gcc-16.2.0
mips          randconfig-2000-20261207    gcc-16.2.0
mips          randconfig-2001-20261207    gcc-16.2.0
mips          randconfig-2002-20261207    gcc-16.2.0
mips          randconfig-2200-20261207    gcc-8.5.0  smatch
mips         randconfig-r2102-20261207    gcc-16.2.0 cocci
mips         randconfig-r2103-20261207    gcc-16.2.0 cocci
mips         randconfig-r2104-20261207    gcc-15.3.0 cocci
mips         randconfig-r2105-20261207    gcc-16.2.0 cocci
mips         randconfig-r2106-20261207    gcc-14     cocci
mips         randconfig-r2108-20261207    gcc-15.3.0 cocci
mips         randconfig-r2111-20261207    gcc-8.5.0  cocci
mips         randconfig-r2309-20261207    gcc-8.5.0  sparse
nios2                     allmodconfig    clang-20
nios2                     allmodconfig    gcc-11.5.0
nios2                      allnoconfig    clang-24
nios2                        defconfig    clang-24
nios2                        defconfig    clang-24
nios2         randconfig-2000-20261207    gcc-16.2.0
nios2         randconfig-2000-20261207    gcc-8.5.0
nios2         randconfig-2001-20261207    gcc-10.5.0
nios2         randconfig-2001-20261207    gcc-16.2.0
nios2         randconfig-2002-20261207    gcc-8.5.0
nios2         randconfig-2003-20261207    gcc-8.5.0
nios2         randconfig-2200-20261207    gcc-8.5.0  smatch
nios2        randconfig-r2101-20261207    gcc-15.3.0 cocci
nios2        randconfig-r2106-20261207    gcc-8.5.0  cocci
nios2        randconfig-r2107-20261207    gcc-14.4.0 cocci
nios2        randconfig-r2110-20261207    gcc-11.5.0 cocci
nios2        randconfig-r2110-20261207    gcc-16.2.0 cocci
nios2        randconfig-r2111-20261207    gcc-11.5.0 cocci
nios2        randconfig-r2303-20261207    gcc-14     sparse
openrisc                  allmodconfig    clang-20
openrisc                  allmodconfig    gcc-16.2.0
openrisc                   allnoconfig    clang-24
openrisc                     defconfig    gcc-16.2.0
openrisc      randconfig-2000-20261207    gcc-16.2.0
openrisc      randconfig-2001-20261207    gcc-16.2.0
openrisc      randconfig-2002-20261207    gcc-16.2.0
openrisc      randconfig-2200-20261207    gcc-16.2.0 smatch
openrisc     randconfig-r2100-20261207    gcc-16.2.0 cocci
openrisc     randconfig-r2103-20261207    gcc-8.5.0  cocci
openrisc     randconfig-r2104-20261207    gcc-16.2.0 cocci
openrisc     randconfig-r2110-20261207    gcc-8.5.0  cocci
parisc                    allmodconfig    gcc-16.2.0
parisc                     allnoconfig    clang-24
parisc                    allyesconfig    clang-17
parisc                    allyesconfig    gcc-16.2.0
parisc                       defconfig    gcc-16.2.0
parisc        randconfig-2000-20261207    gcc-10.5.0
parisc        randconfig-2000-20261207    gcc-16.2.0
parisc        randconfig-2001-20261207    gcc-16.2.0
parisc        randconfig-2002-20261207    gcc-14.4.0
parisc        randconfig-2003-20261207    gcc-14.4.0
parisc        randconfig-2200-20261207    gcc-16.2.0 smatch
parisc       randconfig-r2100-20261207    gcc-15.3.0 cocci
parisc       randconfig-r2109-20261207    gcc-11.5.0 cocci
parisc       randconfig-r2306-20261207    gcc-8.5.0  sparse
parisc       randconfig-r2309-20261207    gcc-14     sparse
parisc       randconfig-r2311-20261207    gcc-14     sparse
parisc64                     defconfig    clang-24
parisc64                     defconfig    clang-24
powerpc                   allmodconfig    gcc-16.2.0
powerpc                    allnoconfig    clang-24
powerpc               chrp32_defconfig    gcc-16.2.0
powerpc               ep88xc_defconfig    gcc-16.2.0
powerpc       randconfig-2000-20261207    gcc-8.5.0
powerpc       randconfig-2001-20261207    gcc-8.5.0
powerpc       randconfig-2002-20261207    gcc-8.5.0
powerpc       randconfig-2003-20261207    gcc-14.4.0
powerpc       randconfig-2004-20261207    gcc-14.4.0
powerpc       randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc      randconfig-r2101-20261207    clang-20   cocci
powerpc      randconfig-r2110-20261207    gcc-14     cocci
powerpc      randconfig-r2111-20261207    gcc-11.5.0 cocci
powerpc      randconfig-r2111-20261207    gcc-14     cocci
powerpc      randconfig-r2307-20261207    gcc-14     sparse
powerpc      randconfig-r2307-20261207    gcc-8.5.0  sparse
powerpc      randconfig-r2308-20261207    gcc-8.5.0  sparse
powerpc                  wii_defconfig    gcc-16.2.0
powerpc64     randconfig-2000-20261207    gcc-8.5.0
powerpc64     randconfig-2001-20261207    gcc-8.5.0
powerpc64     randconfig-2002-20261207    gcc-8.5.0
powerpc64     randconfig-2003-20261207    gcc-14.4.0
powerpc64     randconfig-2004-20261207    gcc-14.4.0
powerpc64     randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc64    randconfig-r2101-20261207    gcc-15.3.0 cocci
powerpc64    randconfig-r2105-20261207    gcc-15.3.0 cocci
powerpc64    randconfig-r2110-20261207    clang-24   cocci
powerpc64    randconfig-r2111-20261207    clang-24   cocci
powerpc64    randconfig-r2306-20261207    gcc-16.2.0 sparse
riscv                     allmodconfig    clang-24
riscv                      allnoconfig    clang-24
riscv                     allyesconfig    clang-24
riscv                        defconfig    gcc-16.2.0
riscv         randconfig-1000-20261207    gcc-13.5.0
riscv         randconfig-1001-20261207    gcc-13.5.0
riscv         randconfig-2000-20261207    clang-17
riscv         randconfig-2000-20261207    gcc-13.5.0
riscv         randconfig-2001-20261207    gcc-13.5.0
riscv         randconfig-2001-20261207    gcc-8.5.0
riscv         randconfig-2002-20261207    gcc-13.5.0
riscv         randconfig-2002-20261207    gcc-8.5.0
riscv         randconfig-2003-20261207    gcc-13.5.0
riscv         randconfig-2004-20261207    gcc-13.5.0
riscv         randconfig-2005-20261207    clang-24
riscv         randconfig-2005-20261207    gcc-13.5.0
riscv         randconfig-2006-20261207    gcc-16.2.0
riscv         randconfig-2007-20261207    gcc-16.2.0
riscv         randconfig-2200-20261207    gcc-8.5.0  smatch
riscv        randconfig-r2102-20261207    gcc-16.2.0 cocci
riscv        randconfig-r2110-20261207    gcc-14.4.0 cocci
s390                      allmodconfig    clang-17
s390                      allmodconfig    clang-24
s390                       allnoconfig    clang-24
s390                      allyesconfig    gcc-16.2.0
s390                         defconfig    gcc-16.2.0
s390          randconfig-1000-20261207    gcc-13.5.0
s390          randconfig-1001-20261207    gcc-13.5.0
s390          randconfig-2000-20261207    clang-17
s390          randconfig-2000-20261207    gcc-8.5.0
s390          randconfig-2001-20261207    gcc-11.5.0
s390          randconfig-2001-20261207    gcc-8.5.0
s390          randconfig-2002-20261207    gcc-8.5.0
s390          randconfig-2003-20261207    gcc-8.5.0
s390          randconfig-2004-20261207    clang-24
s390          randconfig-2004-20261207    gcc-8.5.0
s390          randconfig-2005-20261207    gcc-15.3.0
s390          randconfig-2005-20261207    gcc-8.5.0
s390          randconfig-2006-20261207    gcc-16.2.0
s390          randconfig-2007-20261207    gcc-16.2.0
s390          randconfig-2200-20261207    gcc-11.5.0 smatch
s390         randconfig-r2100-20261207    gcc-8.5.0  cocci
s390         randconfig-r2106-20261207    gcc-14.4.0 cocci
s390         randconfig-r2108-20261207    clang-24   cocci
s390         randconfig-r2108-20261207    gcc-11.5.0 cocci
s390         randconfig-r2108-20261207    gcc-14     cocci
s390         randconfig-r2307-20261207    clang-17   sparse
sh                        allmodconfig    gcc-16.2.0
sh                         allnoconfig    clang-24
sh                        allyesconfig    clang-17
sh                        allyesconfig    gcc-16.2.0
sh                           defconfig    gcc-14
sh          kfr2r09-romimage_defconfig    gcc-16.2.0
sh            randconfig-1000-20261207    gcc-13.5.0
sh            randconfig-1001-20261207    gcc-13.5.0
sh            randconfig-2000-20261207    gcc-16.2.0
sh            randconfig-2001-20261207    gcc-16.2.0
sh            randconfig-2002-20261207    gcc-16.2.0
sh            randconfig-2003-20261207    gcc-16.2.0
sh            randconfig-2004-20261207    gcc-16.2.0
sh            randconfig-2005-20261207    gcc-16.2.0
sh            randconfig-2006-20261207    gcc-16.2.0
sh            randconfig-2007-20261207    gcc-16.2.0
sh            randconfig-2200-20261207    gcc-10.5.0 smatch
sh           randconfig-r2100-20261207    clang-17   cocci
sh           randconfig-r2103-20261207    gcc-16.2.0 cocci
sh           randconfig-r2104-20261207    gcc-16.2.0 cocci
sh           randconfig-r2108-20261207    gcc-14.4.0 cocci
sh           randconfig-r2110-20261207    gcc-11.5.0 cocci
sh           randconfig-r2110-20261207    gcc-14     cocci
sh           randconfig-r2111-20261207    gcc-14.4.0 cocci
sh           randconfig-r2111-20261207    gcc-15.3.0 cocci
sh           randconfig-r2305-20261207    gcc-14     sparse
sh           randconfig-r2308-20261207    clang-17   sparse
sparc                      allnoconfig    clang-24
sparc                        defconfig    gcc-16.2.0
sparc         randconfig-1000-20261207    clang-17
sparc         randconfig-1001-20261207    clang-17
sparc         randconfig-2000-20261207    gcc-14
sparc         randconfig-2000-20261207    gcc-8.5.0
sparc         randconfig-2001-20261207    gcc-14
sparc         randconfig-2001-20261207    gcc-14.4.0
sparc         randconfig-2002-20261207    gcc-16.2.0
sparc         randconfig-2003-20261207    gcc-16.2.0
sparc         randconfig-2200-20261207    gcc-14.4.0 smatch
sparc        randconfig-r2102-20261207    gcc-15.3.0 cocci
sparc        randconfig-r2102-20261207    gcc-8.5.0  cocci
sparc        randconfig-r2105-20261207    gcc-16.2.0 cocci
sparc        randconfig-r2108-20261207    gcc-8.5.0  cocci
sparc        randconfig-r2110-20261207    clang-24   cocci
sparc        randconfig-r2111-20261207    gcc-16.2.0 cocci
sparc        randconfig-r2308-20261207    gcc-16.2.0 sparse
sparc64                   allmodconfig    clang-20
sparc64                      defconfig    gcc-14
sparc64       randconfig-1000-20261207    clang-17
sparc64       randconfig-1001-20261207    clang-17
sparc64       randconfig-2000-20261207    gcc-14
sparc64       randconfig-2000-20261207    gcc-9.5.0
sparc64       randconfig-2001-20261207    gcc-14
sparc64       randconfig-2001-20261207    gcc-8.5.0
sparc64       randconfig-2002-20261207    gcc-16.2.0
sparc64       randconfig-2003-20261207    gcc-16.2.0
sparc64       randconfig-2200-20261207    gcc-15.3.0 smatch
sparc64      randconfig-r2101-20261207    gcc-8.5.0  cocci
sparc64      randconfig-r2102-20261207    clang-17   cocci
sparc64      randconfig-r2103-20261207    clang-20   cocci
sparc64      randconfig-r2105-20261207    gcc-15.3.0 cocci
sparc64      randconfig-r2106-20261207    clang-24   cocci
sparc64      randconfig-r2107-20261207    clang-24   cocci
sparc64      randconfig-r2107-20261207    gcc-8.5.0  cocci
sparc64      randconfig-r2110-20261207    gcc-15.3.0 cocci
sparc64      randconfig-r2311-20261207    clang-17   sparse
um                        allmodconfig    clang-17
um                         allnoconfig    clang-24
um                        allyesconfig    gcc-14
um                        allyesconfig    gcc-16.2.0
um                           defconfig    gcc-14
um                      i386_defconfig    gcc-14
um            randconfig-1000-20261207    clang-17
um            randconfig-1001-20261207    clang-17
um            randconfig-2000-20261207    clang-24
um            randconfig-2000-20261207    gcc-14
um            randconfig-2001-20261207    gcc-14
um            randconfig-2002-20261207    gcc-16.2.0
um            randconfig-2003-20261207    gcc-16.2.0
um            randconfig-2200-20261207    clang-24   smatch
um           randconfig-r2100-20261207    gcc-16.2.0 cocci
um           randconfig-r2101-20261207    gcc-16.2.0 cocci
um           randconfig-r2103-20261207    clang-17   cocci
um           randconfig-r2103-20261207    gcc-15.3.0 cocci
um           randconfig-r2108-20261207    gcc-14     cocci
um           randconfig-r2109-20261207    gcc-16.2.0 cocci
um           randconfig-r2109-20261207    gcc-8.5.0  cocci
um           randconfig-r2111-20261207    gcc-8.5.0  cocci
um           randconfig-r2304-20261207    gcc-14     sparse
um           randconfig-r2307-20261207    gcc-16.2.0 sparse
um           randconfig-r2309-20261207    clang-17   sparse
um           randconfig-r2311-20261207    gcc-8.5.0  sparse
um                    x86_64_defconfig    gcc-14
x86_64                     allnoconfig    clang-24
x86_64                       defconfig    gcc-14
x86_64                           kexec    clang-22
x86_64        randconfig-2000-20261207    gcc-14
x86_64        randconfig-2001-20261207    gcc-14
x86_64        randconfig-2002-20261207    gcc-14
x86_64        randconfig-2003-20261207    gcc-14
x86_64        randconfig-2004-20261207    gcc-14
x86_64        randconfig-2005-20261207    gcc-14
x86_64        randconfig-2006-20261207    gcc-12
x86_64        randconfig-2007-20261207    gcc-12
x86_64        randconfig-2008-20261207    gcc-12
x86_64        randconfig-2009-20261207    gcc-12
x86_64        randconfig-2010-20261207    gcc-12
x86_64        randconfig-2011-20261207    gcc-12
x86_64        randconfig-2100-20261207    gcc-13     cocci
x86_64        randconfig-2101-20261207    gcc-13     cocci
x86_64        randconfig-2102-20261207    gcc-13     cocci
x86_64        randconfig-2103-20261207    gcc-13     cocci
x86_64        randconfig-2104-20261207    gcc-13     cocci
x86_64        randconfig-2105-20261207    gcc-13     cocci
x86_64        randconfig-2200-20261207    gcc-14     smatch
x86_64        randconfig-2300-20261207    clang-22   sparse
x86_64        randconfig-2301-20261207    clang-22   sparse
x86_64        randconfig-2301-20261207    gcc-14     sparse
x86_64        randconfig-2302-20261207    clang-22   sparse
x86_64        randconfig-2302-20261207    gcc-13     sparse
x86_64       randconfig-r2106-20261207    clang-22   cocci
x86_64       randconfig-r2106-20261207    gcc-8.5.0  cocci
x86_64       randconfig-r2107-20261207    gcc-14     cocci
x86_64       randconfig-r2310-20261207    gcc-14     sparse
x86_64                        rhel-9.4    clang-22
x86_64                    rhel-9.4-bpf    clang-22
x86_64                    rhel-9.4-bpf    gcc-14
x86_64                   rhel-9.4-func    clang-22
x86_64             rhel-9.4-kselftests    clang-22
x86_64                  rhel-9.4-kunit    clang-22
x86_64                  rhel-9.4-kunit    gcc-14
x86_64                    rhel-9.4-ltp    clang-22
x86_64                    rhel-9.4-ltp    gcc-14
x86_64                   rhel-9.4-rust    clang-22
x86_64                   rhel-9.4-rust    clang-22
xtensa                     allnoconfig    clang-24
xtensa                    allyesconfig    clang-20
xtensa                    allyesconfig    gcc-16.2.0
xtensa                   iss_defconfig    gcc-16.2.0
xtensa        randconfig-1000-20261207    clang-17
xtensa        randconfig-1001-20261207    clang-17
xtensa        randconfig-2000-20261207    clang-17
xtensa        randconfig-2001-20261207    clang-17
xtensa        randconfig-2002-20261207    gcc-16.2.0
xtensa        randconfig-2003-20261207    gcc-16.2.0
xtensa        randconfig-2200-20261207    gcc-16.2.0 smatch
xtensa       randconfig-r2101-20261207    gcc-16.2.0 cocci
xtensa       randconfig-r2108-20261207    gcc-8.5.0  cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
