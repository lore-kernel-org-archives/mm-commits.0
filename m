Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836768;
	b=TYlYqN+JcsSBgcNHEX/+H17u1LuCjYtifYXe0qQUJHQ4fDhqCIPxNS6zT+7XM9S5FbsF
	 0n6TPIZSRPv0tCtdStGZ19LV7ujP4DrdA9Wa3ZPo1ixoScxCz9gV+t4I57MRMYLQGLLfy
	 9bGSPo+mQjGr2/ccqVenZ05i+ZE1zTVJmpRpqviKaV2WLUvlDiAzr/nP5il3wo0oazgSr
	 YrjlH+MQLE4zNmza1CofI8dt/SBdw6TJiwnzguuJMuCAWDPl3KQGIvfsMWkNOFZtsxrjS
	 OZzSiMo30pSVks4mnjkxRg/HiiWdUOVH/G3jqcOb7Tnp/3XSmfu8Bh56Rx7ZxBAnEow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836768;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=KmYadmX/ELU8q8iaBmsf9KogsRVvQ8/SzI4KIPBi0BE=;
	b=xefc/BJl7OSLmxtyWRmr+OFXBeLaD8xmekJZUnXZ3UFfofqV6vkHquHIZo6st03mip+u
	 tQBthqdmphr5N6fFueaaC3ptapLICsja/3G4G1B78F5rlq9aOIdA1Wc9nwL4YgLH/1u+e
	 pY7sn/5kSP0X4Rle5SQmlqkoeBfrvcUAg8sOrQAHxX11lStQ8l2utZksgI0nhBPqKC7aT
	 zdYdxe0oqWqR5BtHafkjD8nkIEj4zi/6Fy/QwMUa0JYEz4t172KHbAGJ5WZUsrtO3HcKC
	 rCEFYps30hN8ysyY5GoTYTXj/fuPnSgEL4tEEoVrOiiRHuE9dRB5eWwpyoNyvCFLSGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=axoKEW+6;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C893606A68C
	for <mm-commits@vger.kernel.org>; Mon, 21 Dec 2026 07:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C893606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=axoKEW+6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797836768; x=1829372768;
  h=date:from:to:cc:subject:message-id;
  bh=KmYadmX/ELU8q8iaBmsf9KogsRVvQ8/SzI4KIPBi0BE=;
  b=axoKEW+6M5EXAKvavej3wvW9cCL2WZUMkSOpbYTHSv6RDtwEGTX7rA1z
   v1uGE3n3ExLc9K9EUdTYz9s+mFTTx8NnvMFF1ooCshMTKXRWznxyrmVmx
   wmypWa9JZ6sUVGwllsRvnSGzrmmCIUv8rPeDyJfaoINxsnuneQo7R9Urp
   AzCiMEojsZKX2wyeWZwzGLQsB8fyJezAM/Er1c8md3/ON7SwGyXoZaz1o
   BqEouRMatcdZR+12DfUV/4jMtLizLh/i6fgOot8VWRO0IhcaoOKZPRroR
   OgYHEBQ37lmQUeSlBJQiOuX1iRQibX9MC7o0LPXsCfGkj4MLwVzyS7jMb
   Q==;
X-CSE-ConnectionGUID: 8cVFs1M5SzGx1qU3uc+ctQ==
X-CSE-MsgGUID: uTRGeyefQ0aoQuvFGdnccA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6831189"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6831189"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 23:06:07 -0800
X-CSE-ConnectionGUID: CR3CZteRQOCKwzFKB16jVg==
X-CSE-MsgGUID: G4M14bbNQceCwuQ9msGXoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18536067"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 20 Dec 2026 23:06:04 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfXT7-000000000LJ-15Qa;
	Mon, 21 Dec 2026 07:06:01 +0000
Date: Mon, 21 Dec 2026 08:05:42 +0100
From: kernel test robot <lkp@intel.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>,
 mm-commits@vger.kernel.org,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 Chris Down <chris@chrisdown.name>
Subject: [akpm-mm:mm-unstable 173/211] WARNING: modpost: vmlinux:
 section mismatch in reference: constrain_rate_if_locked+0x30 (section: .text)
 -> start_kernel (section: .init.text)
Message-ID: <20261221075710.RamxOrYX-lkp@intel.com>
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
head:   0e0e2f5d12322892964a2717c1b63ab239d6ec71
commit: d32af89956f9ccb662527aed364bdbc0406adb3c [173/211] userfaultfd: move write-protected holes like holes in UFFDIO_MOVE
config: loongarch-randconfig-2002-20261215 (https://download.01.org/0day-ci/archive/20261221/20261221075710.RamxOrYX-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221075710.RamxOrYX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221075710.RamxOrYX-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_set_rate+0x2c0 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_set_rate+0x314 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0xec (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x110 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x14c (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x170 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x3d8 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x428 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x530 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x64c (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x7f8 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x81c (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x844 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x868 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x88c (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x908 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x928 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x968 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0xacc (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0xae0 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0xaf8 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0xb94 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0xc28 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0xc78 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0xca8 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0xd78 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0xe20 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0xff4 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x101c (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_read_main+0x1044 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_regs_read+0xa8 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_ac97_proc_regs_read+0x138 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lx_hardware_stop+0x6c (section: .text) -> .LBI3773 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: lx_pcm_prepare+0x26c (section: .text) -> .LVL82 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_echo_new_pcm+0x16c (section: .text) -> ramdisk_execute_command_set (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: init_dsp_comm_page.isra.0+0x20 (section: .text) -> kthreadd_done (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: init_dsp_comm_page.isra.0+0x24 (section: .text) -> done (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0x44 (section: .text) -> initcall_levels (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0x48 (section: .text) -> initcall_level_names (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0x64 (section: .text) -> __setup_str_initcall_blacklist (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0x70 (section: .text) -> __setup_str_early_randomize_kstack_offset (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0x88 (section: .text) -> __setup_str_rdinit_setup (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0xc0 (section: .text) -> initcall_levels (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0xc4 (section: .text) -> __setup_str_init_setup (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0xec (section: .text) -> __setup_str_warn_bootconfig (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0xf8 (section: .text) -> __setup_str_loglevel (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0x110 (section: .text) -> __setup_str_quiet_kernel (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0x150 (section: .text) -> __setup_str_debug_kernel (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0x154 (section: .text) -> __setup_str_set_reset_devices (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0x17c (section: .text) -> __setup_initcall_blacklist (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0x184 (section: .text) -> __setup_early_randomize_kstack_offset (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0x1c8 (section: .text) -> __setup_rdinit_setup (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0x250 (section: .text) -> __setup_init_setup (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0x2e0 (section: .text) -> __setup_warn_bootconfig (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0x320 (section: .text) -> __setup_loglevel (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_open+0x324 (section: .text) -> __setup_quiet_kernel (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_analog_in_open+0x40 (section: .text) -> __setup_debug_kernel (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: pcm_analog_in_open+0x68 (section: .text) -> __setup_set_reset_devices (section: .init.setup)
WARNING: modpost: vmlinux: section mismatch in reference: snd_echo_create+0x9c (section: .text) -> kthreadd_done (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: snd_echo_create+0x15c (section: .text) -> test_ww_mutex_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_echo_resume+0x40 (section: .text) -> initcall_levels (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: snd_echo_resume+0x54 (section: .text) -> initcall_levels (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: snd_echo_resume+0x64 (section: .text) -> initcall_levels (section: .init.data)
WARNING: modpost: vmlinux: section mismatch in reference: snd_echo_resume+0x90 (section: .text) -> __setup_str_debug_kernel (section: .init.rodata)
WARNING: modpost: vmlinux: section mismatch in reference: snd_echo_resume+0x230 (section: .text) -> test_ww_mutex_exit (section: .exit.text)
WARNING: modpost: vmlinux: section mismatch in reference: stdclock_is_spdif_master+0x8 (section: .text) -> .LBI1610 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_set_gpio_dir+0x14 (section: .text) -> .LBB1610 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_set_gpio_data+0x14 (section: .text) -> .LVL475 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_get_gpio_data+0x14 (section: .text) -> .LBI1612 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_get_gpio_data+0x28 (section: .text) -> .LBB1612 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: stdclock_set_rate+0x38 (section: .text) -> .LVL478 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: stdclock_set_mclk+0x28 (section: .text) -> .LBI1614 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_playback_spdif_prepare+0x54 (section: .text) -> .LBI1616 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_pro_rate_locking_put+0x34 (section: .text) -> .LBI1618 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1724_midi_read+0x54 (section: .text) -> .LVL481 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1724_midi_read+0xd4 (section: .text) -> .LBB1621 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1724_midi_write+0x18 (section: .text) -> .LVL468 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1724_midi_write+0x5c (section: .text) -> .LVL471 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1724_midi_write+0xbc (section: .text) -> .LVL472 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1724_midi_write+0x10c (section: .text) -> .LVL476 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_proc_read+0x3c (section: .text) -> print_kernel_cmdline (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_proc_read+0x114 (section: .text) -> .LVL264 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_proc_read+0x118 (section: .text) -> .LVL273 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_proc_read+0x140 (section: .text) -> .LBI1352 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_proc_read+0x198 (section: .text) -> .LVL257 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_proc_read+0x1d0 (section: .text) -> .LVL279 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_proc_read+0x224 (section: .text) -> print_unknown_bootoptions (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_ac97_mixer+0x208 (section: .text) -> .LBI1366 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_build_controls+0xb4 (section: .text) -> .LVL283 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_build_controls+0x108 (section: .text) -> .LBI1370 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_build_controls+0x190 (section: .text) -> .LVL289 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_build_controls+0x1e4 (section: .text) -> .LBI1374 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_pro_route_info+0x10 (section: .text) -> .LBB1374 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_ac97_read+0x18 (section: .text) -> early_randomize_kstack_offset (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_chip_init.isra.0+0x2c (section: .text) -> .LVL459 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_suspend+0x5c (section: .text) -> .LVL462 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_suspend+0x6c (section: .text) -> .LVL463 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_suspend+0xb0 (section: .text) -> initcall_blacklist (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1724_midi_input_open+0x40 (section: .text) -> random_kstack_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: vt1724_midi_output_drain+0x3c (section: .text) -> early_randomize_kstack_offset (section: .init.text)
>> WARNING: modpost: vmlinux: section mismatch in reference: constrain_rate_if_locked+0x30 (section: .text) -> start_kernel (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: constrain_rate_if_locked+0xa8 (section: .text) -> poking_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: constrain_rate_if_locked+0xdc (section: .text) -> poking_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_playback_pro_open+0x30 (section: .text) -> .LFB7390 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_playback_spdif_open+0x28 (section: .text) -> .LFB7389 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_pro_route_spdif_put+0x30 (section: .text) -> do_early_param (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_interrupt+0x11c (section: .text) -> .LVL49 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_interrupt+0x120 (section: .text) -> .LVL51 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_set_pro_rate+0x5c (section: .text) -> .LVL52 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_read_eeprom+0x238 (section: .text) -> setup_command_line (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_read_eeprom+0x434 (section: .text) -> .LBI1284 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_create+0x58 (section: .text) -> .LBB1284 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_create+0x78 (section: .text) -> .LVL207 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_create+0x88 (section: .text) -> .LBI1286 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_create+0x8c (section: .text) -> .LBB1286 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_create+0xbc (section: .text) -> .LVL211 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_create+0xc4 (section: .text) -> .LBI1288 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_create+0xcc (section: .text) -> .LBB1288 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_create+0x134 (section: .text) -> .LBI1290 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_create+0x138 (section: .text) -> .LBB1290 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0x44 (section: .text) -> .LVL213 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0xbc (section: .text) -> .LBI1290 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0xc0 (section: .text) -> .LVL215 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0xf4 (section: .text) -> .LVL216 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0xf8 (section: .text) -> .LBI1293 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0xfc (section: .text) -> .LVL216 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0x30c (section: .text) -> .LVL219 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0x324 (section: .text) -> .LBI1297 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0x33c (section: .text) -> .LBB1297 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0x3f4 (section: .text) -> .LBI1290 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0x4fc (section: .text) -> .LVL223 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0x50c (section: .text) -> .LBI1299 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0x510 (section: .text) -> .LBB1299 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0x514 (section: .text) -> .LBI1299 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0x724 (section: .text) -> .LVL224 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0x728 (section: .text) -> .LBI1301 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_probe+0x72c (section: .text) -> .LVL224 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_vt1724_amp_add_controls+0x24 (section: .text) -> .LBI3566 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x50 (section: .text) -> .LBB24 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x5c (section: .text) -> .LBI18 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x60 (section: .text) -> .LBB18 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x88 (section: .text) -> .LVL5 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x8c (section: .text) -> .LBI25 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0xa4 (section: .text) -> .LVL11 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0xa8 (section: .text) -> .LBI29 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0xac (section: .text) -> .LBB29 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x11c (section: .text) -> .LVL20 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x120 (section: .text) -> .LVL1 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x124 (section: .text) -> .LVL4 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x128 (section: .text) -> .LVL12 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x12c (section: .text) -> .LVL14 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x130 (section: .text) -> .LVL17 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x134 (section: .text) -> .LVL19 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x13c (section: .text) -> .LVL15 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x140 (section: .text) -> .LVL0 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x144 (section: .text) -> .LVL2 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x148 (section: .text) -> .LVL6 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x14c (section: .text) -> .LVL7 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x154 (section: .text) -> .LBB13 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x158 (section: .text) -> .LBB20 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x15c (section: .text) -> .LBB21 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x160 (section: .text) -> .LBB25 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: psc724_add_controls+0x1a0 (section: .text) -> .LBI484 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: spdif_switch_put+0x6c (section: .text) -> .LBI3664 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: oxygen_close+0x50 (section: .text) -> .LBI3664 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: oxygen_spdif_hw_params+0x134 (section: .text) -> .LBI3664 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: oxygen_multich_hw_params+0x27c (section: .text) -> .LBI3664 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_soc_suspend+0xf0 (section: .text) -> .Lpcadd_hi135 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: soc_resume_deferred+0xb4 (section: .text) -> .Lpcadd_hi135 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_soc_bind_card+0x804 (section: .text) -> .Lpcadd_hi135 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_soc_dapm_clock_event+0xa8 (section: .text) -> .LVL33 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_soc_jack_report+0x2b4 (section: .text) -> .Lpcadd_hi135 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: soc_pcm_hw_clean.isra.0+0xa4 (section: .text) -> .LVL804 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: soc_pcm_hw_clean.isra.0+0xd0 (section: .text) -> .LBB2714 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: soc_pcm_clean.isra.0+0xd0 (section: .text) -> .LBB2714 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __soc_pcm_hw_params+0x1bc (section: .text) -> .LBB2714 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: __soc_pcm_hw_params+0x354 (section: .text) -> .LBB2714 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_soc_card_jack_new_pins+0x88 (section: .text) -> .LBI3668 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: snd_soc_card_jack_new+0x78 (section: .text) -> .LBI3668 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: soc_compr_set_params+0x6c (section: .text) -> .LBB3576 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: soc_compr_clean.isra.0+0x9c (section: .text) -> .LBB2714 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: soc_compr_clean.isra.0+0xb4 (section: .text) -> .LBB2714 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: soc_compr_set_params_fe+0x380 (section: .text) -> .LBB3576 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adau1372_set_bias_level+0x1b8 (section: .text) -> .LVL33 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: adau1372_set_bias_level+0x288 (section: .text) -> .LVL33 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aw88081_profile_info+0xa8 (section: .text) -> .LBI18665 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aw88081_i2c_probe+0xc0 (section: .text) -> .LVL4047 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aw88081_i2c_probe+0xc4 (section: .text) -> .LVL4052 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aw88081_i2c_probe+0xd0 (section: .text) -> .LVL4053 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aw88081_i2c_probe+0xd4 (section: .text) -> workqueue_init_early (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aw88081_i2c_probe+0x104 (section: .text) -> .LVL4047 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aw88081_i2c_probe+0x124 (section: .text) -> .LVL4047 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aw88081_i2c_probe+0x138 (section: .text) -> .LVL4053 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aw88081_i2c_probe+0x1dc (section: .text) -> .LVL4047 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aw88081_i2c_probe+0x344 (section: .text) -> .LVL4047 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aw88081_dev_start+0x32c (section: .text) -> workqueue_unbound_cpus_setup (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aw88081_dev_start+0x330 (section: .text) -> .LVL889 (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aw88081_dev_start+0x464 (section: .text) -> wq_sysfs_init (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aw88081_start_pa+0xa0 (section: .text) -> cpus_share_numa (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aw88081_start_pa+0xa4 (section: .text) -> cpus_share_smt (section: .init.text)
WARNING: modpost: vmlinux: section mismatch in reference: aw88081_start_pa+0x200 (section: .text) -> cpus_dont_share (section: .init.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
