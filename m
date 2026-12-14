Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282247;
	b=nkWjrVo/9pLSJH7Im6TsuHAxfdcO7lTR0kzXDNKO7gcJsGHNpg2gDZ93sBVXvKSkOkAI
	 3VugXL8iLZOZFcOFGKYkdSrk0AJNeDxi0yPR8lmpn5VEIcVrC92JtNA6ALBJeGLyDTHmG
	 LMW6WZuZ7YYmg6AsavwpQQxHCtxkGIgMNe8AysFJ8RsKpSeplMdPpXCZ0WMN5pWsUxeav
	 +HZtKnusU1uwFo+7/sh7faC1AzfqFyHEk9W5johU+GtlRl3BF4qHyLOlr/CVGyYC3jPpA
	 qt+6PKYyKIwaCTLLgnHRcAyEJe77Nn8MLZ3fwDsDVz68onMpsNLtHoxoE4wQDhEVU1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282247;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Ejx59eODRVfRCMaJKSrnaltXUxLZhqmaNu1tbnLutG8=;
	b=FCmbaq567BIRpSMxTpWApyFs2Hf3flNmCsd48T2qJYDT1Iu/0WsRGhRs97oenJSwrLaT
	 AHU/AFPJI7mjPj7h9n2fyUWfg8EzWAcBjFLKxQGopdSls9dDfd62ftIz053dYaJOApCjb
	 S2f/F5dVBHAuAf1SJ96fKkA6yGluOM0I7yv/R4DGwVBdTIvok612em+OExQLvfLJTCrlp
	 TgjTCiIE1T87B9UqHXPtVoeXTH/ArjogcFdLUE0hg0IxufRgFsZZ/0f6NfYA3KmWThzIq
	 LyTCQvSVgoiTXzlyF97lIwQE+6ZW4ETh7Wt0u7VmLYvjgm+gBr169BG1cg4vNskt2JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WiuONqY5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966F1606A31D;
	Mon, 14 Dec 2026 21:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WiuONqY5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 016451F00936;
	Mon, 14 Dec 2026 21:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797282247;
	bh=Ejx59eODRVfRCMaJKSrnaltXUxLZhqmaNu1tbnLutG8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=WiuONqY5fb9RYREuWmunyFlt3Ebl+IRQ3B22Di7OdRgglo/iAp2OkdEssnowPbHSN
	 Tw/IzfyaCc2JMpS3dzLy/C9uIb2GBVOV7mi4HIh/s1DYSoPIqqXUbBKyO5i4y3lpEO
	 oFBbZpOqe9Uv/eWHEyM9NvZkD7GRhLGpAfXOGgW0=
Date: Mon, 14 Dec 2026 13:04:06 -0800
To: mm-commits@vger.kernel.org,youngjun.park@lge.com,vbabka@kernel.org,
	usama.arif@linux.dev,stable@vger.kernel.org,rppt@kernel.org,
	nphamcs@gmail.com,mhocko@suse.com,liam@infradead.org,kernel-dev@igalia.com,
	kasong@tencent.com,david@kernel.org,chrisl@kernel.org,baoquan.he@linux.dev,
	baohua@kernel.org,alex@ghiti.fr,cascardo@igalia.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
References: <20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com>
Subject: + mm-swap-do-not-try-to-swapin-large-folios-on-non-thp_swap-configs.patch added to mm-unstable branch
Message-Id: <20261214210407.016451F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm: swap: do not try to swapin large folios on non-THP_SWAP configs
has been added to the -mm mm-unstable branch.  Its filename is
     mm-swap-do-not-try-to-swapin-large-folios-on-non-thp_swap-configs.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-swap-do-not-try-to-swapin-large-folios-on-non-thp_swap-configs.patch

This patch will later appear in the mm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Subject: mm: swap: do not try to swapin large folios on non-THP_SWAP configs
Date: Mon, 14 Dec 2026 17:15:30 -0300

On a 32-bit non-PAE x86 system, CONFIG_THP_SWAP is disabled and
SWAPFILE_CLUSTER is less than HPAGE_PMD_NR.  That means that attempting to
swapin a huge page would try to allocate a swap cache folio larger than a
cluster, which is not allowed.

That would trigger a WARNING like the one below and an unresolved fault
that will loop until the process is killed.

[   51.828467] ------------[ cut here ]------------
[   51.828467] !orders || (1UL << order) > SWAPFILE_CLUSTER
[   51.828467] WARNING: mm/swap_state.c:551 at __swap_cache_alloc_folio+0x88/0x5c0, CPU#0: swap/49
[   51.828467] CPU: 0 UID: 0 PID: 49 Comm: swap Not tainted 7.4.0-rc6 #239 PREEMPTLAZY
[   51.828467] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[   51.828467] EIP: __swap_cache_alloc_folio+0x88/0x5c0
[   51.828467] Code: e8 b8 ff ff ff ff 0f bd cf 0f 44 c8 85 ff 74 1a 83 f9 1f 8b 76 2c 0f 87 60 53 de ff b8 01 00 00 00 d3 e0 3d 00 01 00 00 76 50 <0f> 0b be 01 00 00 00 bf ff ff ff ff eb 18 2e 8d b4 26 00  0
[   51.832762] EAX: 00000200 EBX: 00001200 ECX: 00000009 EDX: dfad4850
[   51.832762] ESI: c2744000 EDI: 00000301 EBP: c254de30 ESP: c254ddf8
[   51.832762] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 0068 EFLAGS: 00010206
[   51.832762] CR0: 80050033 CR2: b7200000 CR3: 02572000 CR4: 00000690
[   51.832762] Call Trace:
[   51.832762]  ? swap_cache_get_folio+0x35/0x1f0
[   51.832762]  swapin_sync+0x5b/0xc0
[   51.832762]  do_swap_page+0x223/0x12f0
[   51.832762]  ? madvise_do_behavior+0x190/0x4f0
[   51.832762]  ? folio_add_lru_vma+0x2d/0x70
[   51.832762]  handle_mm_fault+0x790/0x16c0
[   51.832762]  exc_page_fault+0x35d/0x7b0
[   51.832762]  ? __do_fast_syscall_32+0xa8/0x3c0
[   51.832762]  ? __common_interrupt+0x44/0xd0
[   51.832762]  ? doublefault_shim+0x160/0x160
[   51.832762]  handle_exception+0x12f/0x12f
[   51.832762] EIP: 0x4f2278
[   51.832762] Code: 72 a2 90 90 c9 c3 55 89 e5 56 53 83 ec 10 e8 7f fe ff ff 81 c3 93 2d 00 00 c7 45 f4 00 00 00 00 eb 5d 8b 55 f4 8b 45 08 01 d0 <0f> b6 00 0f be f0 83 7d 10 00 75 33 b9 00 10 00 00 8b 45  7
[   51.836781] EAX: b7200000 EBX: 004f4ff4 ECX: 000004c2 EDX: 004c3000
[   51.836781] ESI: 0000004c EDI: b7fa5b80 EBP: bff8d558 ESP: bff8d540
[   51.836781] DS: 007b ES: 007b FS: 0000 GS: 0033 SS: 007b EFLAGS: 00010286
[   51.836781]  ? doublefault_shim+0x160/0x160
[   51.836781] ---[ end trace 0000000000000000 ]---
[   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF
[   51.836781] Huh VM_FAULT_OOM leaked out to the #PF handler. Retrying PF

As large folio swapout on such systems will be split into 0-order folios,
and those will rarely lead to aligned contiguous slots being used, such
mTHP swapins will rarely happen.  That means that checks for such
alignments will also waste CPU time, so just not try to attempt such large
swapins in those systems.

Running thp_swap_allocater_test shows no such large swapins happen.  That
is due to the splitting of folios leading to a reverse order swapout of
the 0-order folios.  But even with that fixed, large order swapins rarely
happen.

Link: https://patch.msgid.link/20261214-mthp_orders_below_swapfile_cluster-v2-1-185b55654ae7@igalia.com
Fixes: 242d12c98174 ("mm: support large folios swap-in for sync io devices")
Signed-off-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Barry Song <baohua@kernel.org>
Acked-by: Barry Song <baohua@kernel.org>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Alexandre Ghiti <alex@ghiti.fr>
Cc: <kernel-dev@igalia.com>
Cc: <stable@vger.kernel.org>

 mm/memory.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/memory.c~mm-swap-do-not-try-to-swapin-large-folios-on-non-thp_swap-configs
+++ a/mm/memory.c
@@ -4903,6 +4903,9 @@ static unsigned long thp_swapin_suitable
 	pte_t *pte;
 	int order;
 
+	if (!IS_ENABLED(CONFIG_THP_SWAP))
+		return 0;
+
 	/*
 	 * If uffd is active for the vma we need per-page fault fidelity to
 	 * maintain the uffd semantics.
_

Patches currently in -mm which might be from cascardo@igalia.com are

mm-swap-do-not-try-to-swapin-large-folios-on-non-thp_swap-configs.patch

