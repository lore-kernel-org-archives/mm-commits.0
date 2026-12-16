Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381588;
	b=v4N2qn2ltX9ZoOEn1teSW9ZwXKLgsc/acTb3HRr5vo5/hYMh1mAUDTKm6Yt1c8PICGHm
	 sERQX9Q1TlPLTLKvy0sx3fpFmrFrc2i9jg+PE0j9Ex1c9EwGo92tgRl8Aou4i5hgbbnYP
	 cshVhxDc8somUpqKxGa6q8cCkNTq0W6BwPNx9Qy09OVjSMpNoXAXryrpNSqA3Hb9BgVMW
	 raAL4mQPMlXIK1ncvyTlIlydlnxn2CorOankmNwZmBMRzsVh7MSH5Gud2DODAM65l9pw3
	 7eGbVooXh2gztGugz9Z4CHCJznsZXRPMLBdFl4IPGu6k7HoiJIhpcSrrYrarlSmD4oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381588;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=B/lHwAH+U6GrPem5HM5Ie0vs7b/VQSat+trCUqjsXSg=;
	b=yX/hfo84rbMzzLWfmfVedajxiOYc8n1hiyTuLwwKfHm8tEiLjTNf/Wnw56iEZ1XNSjK/
	 pDR7yowXyQQ7dYMepL9oxIitfG4/qFVX05CVZv3WeWCOKG5DNcPyKcKzM/shLjFYur9HC
	 YOaxFX6bHhrF7W475G+Gn+dMX7SgAMxa5LD37LNF7tzQAWz/MaV/u/Ev4YIAReu/431x4
	 c7AuNZLTn+hIhMVEWEBqkrfsS85lo/Ae5XDbUDB6qBn+ilxn27ylWaP6O98iucHNkPOZn
	 rwrmv7HSaToVR+prxa0j8RW8oFzeG5MM+xc+ZNCFdOhznybJ4DFhXdvLr7rleuFS/LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=svuOcJae;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BDB0606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=svuOcJae
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB7911F00936;
	Wed, 16 Dec 2026 00:39:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381587;
	bh=B/lHwAH+U6GrPem5HM5Ie0vs7b/VQSat+trCUqjsXSg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=svuOcJaeC8kUTokIzEI1cjCP0cMjaSQvP+Z2z0LL3iB68hlJNLFoGRYMHO7o5l/cl
	 c1l5I/eowIHE7WIxKryNtH6Kw7DFzsnjmsW+El6dDi/YY1VV9Mwinw2wu/7yRoY1sw
	 SZJTXNLUmlTfLbKVTHVTOENeTI3WjMTWrOCBu/UI=
Date: Tue, 15 Dec 2026 16:39:47 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	shakeel.butt@linux.dev,qi.zheng@linux.dev,mhocko@kernel.org,ljs@kernel.org,
	kasong@tencent.com,hannes@cmpxchg.org,david@kernel.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	chenridong@xiaomi.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207071321.3788560-1-ridong.chen@linux.dev>
References: <20261207071321.3788560-1-ridong.chen@linux.dev>
Subject: [merged mm-stable] mm-mglru-prefetch-the-previous-folio-in-scan_folios.patch removed from -mm tree
Message-Id: <20261216003947.AB7911F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: prefetch the previous folio in scan_folios()
has been removed from the -mm tree.  Its filename was
     mm-mglru-prefetch-the-previous-folio-in-scan_folios.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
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

mm-mglru-account-refaults-regardless-of-the-evicting-memcg.patch

