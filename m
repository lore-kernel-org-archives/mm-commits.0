Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380250;
	b=DSKwdijQo8TtYFLLwtzyWt7NIgLyzQEBj7rE73S34VP27iyqcVmZB2sK+4/PWCPawcjw
	 /YYI01b8GJC14Q6agTF3K/KNFrQzWtgJgSPviqYAMkrJPso1GT9WCWt4D66ReN60mwAOD
	 UNoM5zLMfAiVXrpjvu1ifpvEyC7yNDxgYr2XHgRRzlr/YW1Lhw28ec22a+gNciLzk8Nrr
	 QVYrTfMzvYXyU0SSexJlVLknEZOK47oHQ61SJMbx7OJD1bk1BTgftjOkL16dyi1AIzon/
	 gl/S8a7XYWQzvpggy/y1W4XZ9NQpxy6aoxSuiAab2rhlf/LgHRH7J6EqWogxnJR+z6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380250;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3OhSzxLdNLXc/8JLMe/73nuTgjYNcYu6zB3cKV4zlVg=;
	b=e9MX6yK5To+cxD6z9RveMR2/kCeldrcqF12U9+IbO2TGyMRO9/fpLPbNmxeE3nEk1qQq
	 6hLGDT+8tRQ9ge9TU9EVSBHipqnVOUsszy0QFqao5lq11Y6acJW8PTYvx4Ie7YzdDRUQI
	 RCj2xX96SQZxX4ieQVclpFdNjNbTNN4XadGDWwMoNiW4+ZdQrSwbqUJOXE77xq+d/Z9vb
	 sIukTiKSc85uG8k2+W92vQc3SGJLjj+zwHhqq63HIxYapCTJ0FaxBGiqmf3c4Y1cV004x
	 qNLKYlVeSLwfvS6E1wEQXafGdnJVehZYXuoDyPOUWiLYZ2g1kpKwmnQr6lAmDN4J3gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hEHzTjlN;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35389606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35389606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hEHzTjlN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797380250; x=1828916250;
  h=date:from:to:cc:subject:message-id;
  bh=3OhSzxLdNLXc/8JLMe/73nuTgjYNcYu6zB3cKV4zlVg=;
  b=hEHzTjlNBmoxY3kXEOi9ozqcBs55CXTdtgdugIxTs/3I6NJT4a/EOa66
   hRGty2Avck4o1BqpsLv0bdANL1J/ry0+JLONoof4WhMp1hwbqaKrrAzgK
   GfiHYdVbk0Bzr6O3BvEadDtUpYCNObyEaelvawmbcuwXhh7qOXgOg+s83
   UB8Sp7gUoQNKEw7g77erLvI2VnjVJNFRjaXpoxtslOehiGRIsya87Vv0c
   37nZnfRs+65MFesOo0OOwMnT/eAiwVptSfjO+ETgLZ/XvNrmJdKr7ba2E
   RXIIR1a3p6uOixM7q2HA/XHwzlddV37uCYtPo5aTEulxodaWyowtk5sxF
   w==;
X-CSE-ConnectionGUID: /nKrpx5pRbC5BRsicBubKg==
X-CSE-MsgGUID: WPSQgAVPSyWWexj6UI3m6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6474380"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6474380"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:16:27 -0800
X-CSE-ConnectionGUID: wEwpSrj2RvOb5B2s4jX7og==
X-CSE-MsgGUID: GpA5wYDOTfm+0JXrMHHJag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="8699102"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 15 Dec 2026 16:16:23 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdcgu-000000003TR-432s;
	Wed, 16 Dec 2026 00:16:20 +0000
Date: Wed, 16 Dec 2026 01:15:51 +0100
From: kernel test robot <lkp@intel.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org, Muchun Song <songmuchun@bytedance.com>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: [akpm-mm:mm-unstable 180/211] WARNING: modpost: vmlinux:
 section mismatch in reference: tc_cls_act_func_proto+0x20c (section: .text)
 -> watchdog_hardlockup_probe (section: .init.text)
Message-ID: <20261216011337.EDzg1tQT-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list

Hi Andrew,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
head:   975abc6aeb25995e4f55de6872f055e66734b2c6
commit: 2635f7837b5579df5ea57ff08212a92b80a17fc3 [180/211] userfaultfd: fix lost wakeup after UFFDIO_WRITEPROTECT unprotect
config: loongarch-randconfig-2002-20261215 (https://download.01.org/0day-ci/archive/20261216/20261216011337.EDzg1tQT-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216011337.EDzg1tQT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216011337.EDzg1tQT-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_get+0x144 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_get+0x158 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_get+0x178 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0xc0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0x104 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0x168 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0x19c (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0x1fc (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0x23c (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0x294 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0x2c8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_get+0x2f8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_del+0x88 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_del+0xe0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_del+0x118 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_del+0x164 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_del+0x178 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_del+0x19c (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_mdb_del+0x1d4 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_linkprop.isra.0+0x74 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_linkprop.isra.0+0xe8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_linkprop.isra.0+0x1e8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: validate_linkmsg+0x88 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: validate_linkmsg+0xec (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: validate_linkmsg+0x144 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: validate_linkmsg+0x180 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: validate_linkmsg+0x1c4 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: validate_linkmsg+0x214 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_create_link+0x150 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_create_link+0x194 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: do_setlink.isra.0+0xb14 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: do_setlink.isra.0+0xbf4 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: do_setlink.isra.0+0xc94 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __rtnl_newlink+0xb0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __rtnl_newlink+0x360 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_del+0x80 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_del+0xdc (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_del+0x13c (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_del+0x188 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_del+0x1e0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_del+0x21c (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_del+0x284 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_add+0x68 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_add+0xb8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_add+0xfc (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_add+0x140 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_add+0x174 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_add+0x1bc (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_fdb_add+0x1fc (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_newlink+0x1a0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_newlink+0x4f0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_setlink+0x88 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnetlink_rcv_msg+0x318 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_dellink+0x7c (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_dellink+0xe8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_stats_get+0xc0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_stats_dump+0xa0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_stats_set+0x88 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_stats_set+0xcc (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_stats_set+0x114 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_getlink+0x88 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_getlink+0xc4 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_getlink+0x148 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_getlink+0x208 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_getlink+0x2a8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_dump_ifinfo+0xa8 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_dump_ifinfo+0x10c (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_dump_ifinfo+0x154 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_dump_ifinfo+0x1f0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_dump_ifinfo+0x470 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rtnl_dump_ifinfo+0x590 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sk_msg_func_proto+0x124 (section: .text) -> audit_backlog_limit_set (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sk_msg_func_proto+0x1c4 (section: .text) -> .LVL17 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sk_msg_func_proto+0x1e4 (section: .text) -> .LVL18 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_btf_struct_access+0x20 (section: .text) -> .LVL19 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_btf_struct_access+0x24 (section: .text) -> .LVL20 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_btf_struct_access+0x38 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_btf_struct_access+0x70 (section: .text) -> .LVL19 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_btf_struct_access+0x74 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0x8 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0x3c (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0x70 (section: .text) -> .LVL1003 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0x78 (section: .text) -> .LVL1004 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0xa8 (section: .text) -> audit_watch_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_get_skb_set_tunnel_proto+0xb0 (section: .text) -> .LVL1006 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x14 (section: .text) -> .LVL1007 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x18 (section: .text) -> .LVL1009 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x2c (section: .text) -> audit_backlog_limit_set (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x3c (section: .text) -> .LVL1011 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x5c (section: .text) -> lockup_detector_retry_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x8c (section: .text) -> lockup_detector_check (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0xac (section: .text) -> .LBI5430 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0xbc (section: .text) -> .LBB5430 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x11c (section: .text) -> .LVL1048 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x16c (section: .text) -> cgroup_v1_proc (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x17c (section: .text) -> .LBB5439 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x1ac (section: .text) -> .LVL1053 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x1bc (section: .text) -> .LVL1055 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x1cc (section: .text) -> .LBB5443 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x1fc (section: .text) -> .LBI5444 (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x20c (section: .text) -> watchdog_hardlockup_probe (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x23c (section: .text) -> .LVL1059 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x24c (section: .text) -> .LBI5426 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x25c (section: .text) -> .LBB5426 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x28c (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x29c (section: .text) -> .LBI5433 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x44 (section: .text) -> .LVL1040 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x68 (section: .text) -> nosoftlockup_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0xc4 (section: .text) -> .LVL1042 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0xe4 (section: .text) -> lockup_detector_delay_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x104 (section: .text) -> .LVL1044 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x124 (section: .text) -> .LVL1051 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x144 (section: .text) -> .LVL1052 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x164 (section: .text) -> softlockup_panic_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lwt_xmit_func_proto+0x184 (section: .text) -> lockup_detector_delay_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tracing_iter_filter+0x14 (section: .text) -> .LVL19 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tracing_iter_filter+0x34 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tracing_iter_filter+0x78 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tracing_iter_filter+0x94 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xdp_btf_struct_access+0x20 (section: .text) -> .LVL19 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xdp_btf_struct_access+0x38 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: xdp_btf_struct_access+0x70 (section: .text) -> .LVL19 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_skb_set_tunnel_opt+0xc0 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_skb_set_tunnel_opt+0x1a8 (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_skb_set_tunnel_key+0x1c (section: .text) -> audit_enable (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __bpf_redirect_no_mac+0x218 (section: .text) -> .LBB3617 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: bpf_prog_create_from_user+0xb8 (section: .text) -> .Lpcadd_hi26 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __get_filter+0xd8 (section: .text) -> .Lpcadd_hi26 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: sk_get_filter+0x118 (section: .text) -> .Lpcadd_hi26 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_ifconf+0x4c (section: .text) -> .Lpcadd_hi26 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_set_hwtstamp+0x84 (section: .text) -> .Lpcadd_hi26 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_set_hwtstamp+0x238 (section: .text) -> .Lpcadd_hi26 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dev_ifsioc+0x7a4 (section: .text) -> .Lpcadd_hi26 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_read_rxq_bitmap+0x7c (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_napi_fill_one+0x124 (section: .text) -> .LBI3602 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_bind_rx_doit+0xd0 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_bind_rx_doit+0x350 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_bind_tx_doit+0x178 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_bind_tx_doit+0x240 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_queue_create_doit+0x134 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_queue_create_doit+0x2c4 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_nl_queue_create_doit+0x590 (section: .text) -> .LBI3713 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_phys_is_visible+0xc (section: .text) -> .LVL5730 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_phys_is_visible+0x44 (section: .text) -> .LVL5731 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_phys_is_visible+0x84 (section: .text) -> .LVL5734 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: net_initial_ns+0xc (section: .text) -> .LVL5735 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_uevent+0x20 (section: .text) -> .LVL5739 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_uevent+0x24 (section: .text) -> .LVL5740 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_uevent+0x4c (section: .text) -> .LVL5742 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_uevent+0x50 (section: .text) -> .LVL5755 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_down_count_show+0x24 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_down_count_show+0x28 (section: .text) -> .LVL5758 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_up_count_show+0x24 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_up_count_show+0x28 (section: .text) -> .LVL5760 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_proto_down+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_proto_down+0x18 (section: .text) -> .LVL5761 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_napi_defer_hard_irqs+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_napi_defer_hard_irqs+0x18 (section: .text) -> .LVL5763 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_gro_flush_timeout+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_gro_flush_timeout+0x18 (section: .text) -> .LVL5764 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_tx_queue_len+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_tx_queue_len+0x18 (section: .text) -> .LVL5766 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_flags+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_flags+0x18 (section: .text) -> .LVL5771 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_mtu+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_mtu+0x18 (section: .text) -> .LVL5772 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_changes_show+0x34 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: carrier_changes_show+0x38 (section: .text) -> .LVL5785 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x28 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x2c (section: .text) -> .LVL5786 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x40 (section: .text) -> .LVL5787 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x44 (section: .text) -> .LVL5788 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x48 (section: .text) -> .LVL5792 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: operstate_show+0x4c (section: .text) -> .LVL5798 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: testing_show+0x18 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: testing_show+0x1c (section: .text) -> .LVL5824 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dormant_show+0x18 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: dormant_show+0x1c (section: .text) -> .LVL5826 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_link_mode+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_link_mode+0x18 (section: .text) -> .LVL5827 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_addr_len+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_addr_len+0x18 (section: .text) -> .LVL5828 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_addr_assign_type+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_addr_assign_type+0x18 (section: .text) -> .LVL5830 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_name_assign_type+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_ifindex+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_dev_port+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_dev_id+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_type+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: format_group+0x14 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: tx_timeout_show+0x1c (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: ifalias_show+0x5c (section: .text) -> .LVL5792 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: iflink_show+0x30 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: of_find_net_device_by_node+0x10 (section: .text) -> .LVL6074 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: of_find_net_device_by_node+0x1c (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_class_create_file_ns+0x10 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_class_remove_file_ns+0x10 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netstat_show.isra.0+0xf8 (section: .text) -> .LVL5756 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: netdev_queue_namespace+0x1c (section: .text) -> .LBB20060 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rx_queue_namespace+0x1c (section: .text) -> .LBB20060 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: rx_queue_get_ownership+0x28 (section: .text) -> .LBB20060 (section: .init.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
