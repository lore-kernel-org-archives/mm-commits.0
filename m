Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396513;
	b=YvB9KZuPqb6IVRkc3THQjImvdBXCHamp8+eymzaEmi7NETJbcpMwxb+9jWaNQ+ltL8nv
	 yGVvCPiaSsPmm5JUCvqeEzBiR/H57zeWlTmPJS2q4BKRrbdJaF61WD5xGhpCGtNMlw4o9
	 ma1uHN6p9yVfnivzvJNtmBHXiDuWwRl67dVf1A94b+bWdX0SNOzHnZAcVZXU/gVybYxYj
	 +IWzK9YcSKlK/loKYX4KdprjTkOXrRlBNR+xkr34CGFwJ9kO0E2iNPHU4rBybrLvtDoyk
	 tsRigjqiYMit+kGCN5JguYCLPyN5IIHMfC/iwDjrMg6Q2TWk0Za2f4LcluZ0s+W511g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396513;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=SpeR5TEjWJJ8CwHmd4TDLYhZUPjhSvRn0Q6p517GPtg=;
	b=4rWLGpVIqqA8q54CkaIMeJJ0RniXlAiVefujIaiUVH8MfeZ2x3ccGvqCyq0gj1F2RlQa
	 TLwjPZRq1SqAWW9FjZvjcWEzv684sKx58lpz9jwxOQbVkRrIKnlznZSiGvDHg2O5FHLuk
	 fRLBFplvriE0wwiNA5RT8qrrOKVYj/waR9rIyW5m4iO3bFwlhjAp/v/+OlxQliPH1O+8X
	 PIg8nrm9tPqCfj6dHLrNMiZ1iUqr4uvCbdQsAnHB87mUHfj8QJ+wvBYEhjnrjTdSiNYCr
	 bYMR9YyeSm3cB7RuahU/j0mlto3RUImHh9IKbUI3UK0gy7YkkHX/HKWIrxX5bnxaJAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nWP82GsN;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFA8606A321
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 04:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EFA8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nWP82GsN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797396513; x=1828932513;
  h=date:from:to:cc:subject:message-id;
  bh=SpeR5TEjWJJ8CwHmd4TDLYhZUPjhSvRn0Q6p517GPtg=;
  b=nWP82GsNSsKpVhdenstbtWe203JJHDc2ma0vLIdltQU+kKyiIz0JQyNQ
   PFjOvkXOokTZUbQd0+NCRlwndQpewy0RzNaGc5PYBAzazDrePoBCa7Nr+
   zhwnWele4L35GAtIDIE1Bfoetb3nbSHWGZMMNOtsy9TqHj/uCDreuh/jX
   5vRVPWrF3u3jWWms/rZSS1jaPqIIJfp1u4m48HMXw8/krIt/RTKvtMeyi
   bu2WzgSUZG89Ok1dN8CefxE1sFT0BAyW68HkvqUhu8ob7Y6IDSg5+/NFl
   22qoN+qcLSJgpWL8iUme3uBNe7jlAQ116Fo4OTu6v5WZVM/caCdQT6eZ9
   A==;
X-CSE-ConnectionGUID: 6rq+Nff4Qgu3rc1DoLUsfg==
X-CSE-MsgGUID: BlvCSK2rTJCy/WPbmjfa0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6600330"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6600330"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 20:48:32 -0800
X-CSE-ConnectionGUID: UWxF4QosSfO2fuTo9YHqPA==
X-CSE-MsgGUID: wpXVVVGAToGGPqogjXJhyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="19222136"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 15 Dec 2026 20:48:29 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdgwF-000000003Wf-31o4;
	Wed, 16 Dec 2026 04:48:27 +0000
Date: Wed, 16 Dec 2026 05:47:54 +0100
From: kernel test robot <lkp@intel.com>
To: Stefan Wiehler <stefan.wiehler@nokia.com>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>
Subject: [akpm-mm:mm-unstable 38/39] mm/kmemleak.c:2430
 dump_str_object_info() warn: always true condition '(addr <= (~0)) =>
 (0-u64max <= u64max)'
Message-ID: <20261216054002.mzY1dJ1Z-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
head:   dc65416022d6df8ee393b8a190ac35a56a2bfd03
commit: d6bcdc38a1252cdee6dc81d46a908b31d36f42c7 [38/39] mm: kmemleak: keep full physical address for OBJECT_PHYS objects
config: arm64-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216054002.mzY1dJ1Z-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216054002.mzY1dJ1Z-lkp@intel.com/

smatch warnings:
mm/kmemleak.c:2430 dump_str_object_info() warn: always true condition '(addr <= (~0)) => (0-u64max <= u64max)'

vim +2430 mm/kmemleak.c

  2421	
  2422	static int dump_str_object_info(const char *str)
  2423	{
  2424		bool found = false;
  2425		u64 addr;
  2426	
  2427		if (kstrtou64(str, 0, &addr))
  2428			return -EINVAL;
  2429	
> 2430		if (addr <= ULONG_MAX) {
  2431			found |= __dump_str_object_info(addr, 0);
  2432			found |= __dump_str_object_info(addr, OBJECT_PERCPU);
  2433		}
  2434		if (addr <= PHYS_ADDR_MAX)
  2435			found |= __dump_str_object_info(addr, OBJECT_PHYS);
  2436	
  2437		if (!found) {
  2438			pr_info("Unknown object at 0x%08llx\n",
  2439				(unsigned long long)addr);
  2440			return -EINVAL;
  2441		}
  2442	
  2443		return 0;
  2444	}
  2445	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
