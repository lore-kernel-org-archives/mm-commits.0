Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761029;
	b=JQKdjIRZ4a+iD/IzNwNbVjvDJxiz01aWAKT6KSLnxtblHblDrbt31bK+c1+sdAPrTU+g
	 W+izY5AH7FsjqISGwbtnMATyCKyw3WV6DEQxiuNwfnm2ZcuP/VlQIf4JcoXWWEqBFc++I
	 RFJMYQMPGgQ3+bRrIRXcJjGb3v9CR4rEXo5SVBwbZdxyRmsb2KeEDGFXlgmNOcCrMhCmz
	 gJ5ct8nJaPO2+TsgqIGI/cs1zUrRciyN+gMSfzVS/aWUZzSXDrSlB+NeQu1WRA3lRUfBJ
	 agtcJnatmR33LboKjBPAbWFy2Kk2RYXvSGDe9yvHnYTg4fO3/tzV/rMPAP1q2QSy0Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761029;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=F8c2CMK2gH/wmjapcxH1JDCsP/zprrhTludMWLvICTs=;
	b=pwPDdUuCgy287mi6OS0XrIKcQr6iMdeJdD9barbtaY+RuGvMCPiMJ5rcZcfg5BO6MSeX
	 pPpueY/1I6Kd2RICmvxW22F5BtYDb1jNRAvR2cNzQL+LSZgJDTtrsUKcVyTPObikY+2lr
	 Q8YyITepGIh/ZcffnbyAiTfeBIkH+/lyecRJduwHgAuckyPrF2eDyRrIyJmuA023DjoZO
	 snoAAHqjOY7eKAPDYZJ0sgU5NzPnEEhF4JsjYWAWK9j9tQFRDLeSdsDKjUVaWFX1HaW/R
	 5EimPYPozOTP5cIM8ZuRCVFlhwwgNXesJLWWMuPivZ3XH2qWvVDEaJUr9csh1kx5vhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Clqj1qV4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48CE606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 20:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Clqj1qV4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8450A1F0092B;
	Tue,  8 Dec 2026 20:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796761028;
	bh=F8c2CMK2gH/wmjapcxH1JDCsP/zprrhTludMWLvICTs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Clqj1qV4qENd729JmrWK6BBDkQCeE098u7H8SO1Tt3C59ENCEja9m9WZqfexgTIMa
	 1kgjSFNldguFZ9VgO68dxNDqi/yeI0rTz4fFV1CFPkIN+BktQN98gwptjB6v4Yb9ku
	 jOZ7pLnRZAle5ogiU0xfdIy5ujwlYV4im2sQbUpA=
Date: Tue, 08 Dec 2026 12:17:08 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	shakeel.butt@linux.dev,qi.zheng@linux.dev,mhocko@kernel.org,ljs@kernel.org,
	kasong@tencent.com,hannes@cmpxchg.org,david@kernel.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	chenridong@xiaomi.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207071321.3788560-1-ridong.chen@linux.dev>
References: <20261207071321.3788560-1-ridong.chen@linux.dev>
Subject: + mm-mglru-prefetch-the-previous-folio-in-scan_folios.patch added to mm-new branch
Message-Id: <20261208201708.8450A1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mm/mglru: prefetch the previous folio in scan_folios()
has been added to the -mm mm-new branch.  Its filename is
     mm-mglru-prefetch-the-previous-folio-in-scan_folios.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mm-mglru-prefetch-the-previous-folio-in-scan_folios.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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
From: Ridong Chen <chenridong@xiaomi.com>
Subject: mm/mglru: prefetch the previous folio in scan_folios()
Date: Mon, 07 Dec 2026 15:13:21 +0800

isolate_lru_folios() and inc_min_seq() prefetch the next folio on the list
while walking it, but scan_folios() does not.  scan_folios() runs under
the lruvec lock, so the cache miss on each folio's flags and lru fields is
paid while the lock is held.

Prefetch the next folio, like isolate_lru_folios() does.  scan_folios()
takes folios from the tail, so the next one is the previous entry on the
list.

When many tasks reclaim from the same memcg, they serialize on the lruvec
lock, so shortening the critical section also shortens the wait of the
other reclaimers.  That is why the gain grows with the number of threads.

Test: random 4K pread() on files 3x the memcg limit, one thread per CPU,
all threads in one memcg, base and patched interleaved in one boot.

On an arm64 tablet with 8 CPUs, reads per second per thread (5 rounds):

  threads    base     prefetch
     1     180688      +1.5%
     2     189663      +2.0%
     4     181787      +3.2%
     6     168018      +3.8%
     8     146523      +6.1%

On x86 (i7-13700HX), 3 rounds:

1. Single thread, toplev:

                  base    prefetch
  Memory_Bound    37.0%   35.8%
    DRAM_Bound    14.1%   13.6%

The difference is within noise. perf stat shows the prefetch does cut
misses, per 1000 reads:

                      base      prefetch
  L2 miss loads        9621       9151    -4.9%
  L3 miss loads        3512       3201    -8.8%
  stalls_l2_miss    1005849     949796    -5.6%
  stalls_l3_miss     721517     671991    -6.9%
  cycles            5171345    5155932    -0.3%

The saved cycles are only about 1% of the total, so single-thread
throughput doesn't change.

2. Multiple threads, perf lock contention on the lruvec lock:

  threads   avg wait            max wait
     8      17.7 -> 15.7us      76 ->  68us
    16      52.0 -> 39.5us     200 -> 163us
    24     116.4 -> 87.9us     332 -> 252us

The number of contentions stays about the same, but each wait gets
shorter, so the gain comes from the lock being held for less time.

3. Throughput:

  threads     1      8      16      24
            +0.6%  +1.9%  +8.4%  +15.5%

Link: https://patch.msgid.link/20261207071321.3788560-1-ridong.chen@linux.dev
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>

 mm/vmscan.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/mm/vmscan.c~mm-mglru-prefetch-the-previous-folio-in-scan_folios
+++ a/mm/vmscan.c
@@ -5146,6 +5146,8 @@ static int scan_folios(unsigned long nr_
 			struct folio *folio = lru_to_folio(head);
 			int delta = folio_nr_pages(folio);
 
+			prefetchw_prev_lru_folio(folio, head);
+
 			VM_WARN_ON_ONCE_FOLIO(folio_test_unevictable(folio), folio);
 			VM_WARN_ON_ONCE_FOLIO(folio_test_active(folio), folio);
 			VM_WARN_ON_ONCE_FOLIO(folio_is_file_lru(folio) != type, folio);
_

Patches currently in -mm which might be from chenridong@xiaomi.com are

mm-memcontrol-drop-unused-vmscan-tracepoint-include.patch
mm-vmscan-move-vmscan-tracepoints-to-a-local-header.patch
mm-vmscan-move-struct-scan_control-to-a-dedicated-header.patch
mm-vmscan-pass-scan_control-to-the-vmscan-tracepoints.patch
mm-mglru-add-tracepoint-for-scan_folios.patch
mm-mglru-add-lruvec_gen_size-helper.patch
mm-mglru-add-tracepoint-for-aging.patch
mm-mglru-pass-a-seq-range-to-lru_gen_add_folio.patch
mm-mglru-deactivate-anon-folios-into-the-oldest-generation.patch
mm-mglru-rename-the-generation-offset-in-lru_gen_folio_seq.patch
mm-mglru-skip-the-flags-cmpxchg-when-nothing-changes.patch
mm-mglru-prefetch-the-previous-folio-in-scan_folios.patch

