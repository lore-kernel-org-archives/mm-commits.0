Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379829;
	b=fFzS/6Om9QiR3nTcq++u+qizTzn1xDg2Pr1ns5BPtTRVnuxcvPWIB/5wbiS2dbmBKoK8
	 Hrv9mzb+wIjj4pi+z6U5F8S5zoNb1HGuxwErY9fV1XdKFEAdfHX1MttGiptfQY8eI/Eun
	 DhHBhxgtDXN+by4NZXgXeY7r11ge9wF63Y40tYfWmJjrGwLg5J/y/wilgdXsGkuZuLlFM
	 lDRhMacTcwhJ0h46OzbUvJFi0IokE5pYxFbgprWQOuStjU0XrSclUx4a965SQqyTXG1Gf
	 zNhquENZ0PNbWhbblhEAxu4SHjtlWDg+m1zE7c5eTIsRoMLf7DRmrMthyT0qhNDpUqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379829;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=VHuFPKrS7MCh5CYhdNuoMS2+FRDhWan9DJjBp9NovY0=;
	b=Zz+dq5t6rZ08jsZq4D27aGv1cenbx91VhoWrWEeuBLM4jlD3tfwjdScQ7Iz9phscHlm4
	 3iJ6Ez2CGyCIC28STGu40PCP2kKrlEYIWPIMwmRYgFJZHlaKYseVYGaSukwjdC50+LQLE
	 Fu3UbJJn3MofzLUuLRtPqVeUEfQXCwb3DvmQlaC+Oycury8mqAzt+7qR/vvGwLXTauT7x
	 KUyRViY4WPv9pBQTsMzkS9vF5llFAE1o+YeRLzE9G2TVuqgHF+icfpODnmCiL0Zv+xjJq
	 ZzP+FK+B8sZbFu34F9l2u5LE87kxk6J0Ca2n75y6uNCWZy1LrXVsAWafvzanBQi1uFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="QMWHIjZ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66332606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=QMWHIjZ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A5561F00936;
	Wed, 16 Dec 2026 00:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797379829;
	bh=VHuFPKrS7MCh5CYhdNuoMS2+FRDhWan9DJjBp9NovY0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=QMWHIjZ/matQxiKPWbyhD9DoZ+GgmRR+sKFTS5LzUSV0s6E9HJe6frj+uuBy2XG2B
	 d4h5qCmoVMOZiLyWvC3ZO6VGwG3wW6q+mmPnRyMl3m3bBKk0CqBjAWh4nfWC9QFOr6
	 spZxGasviezRTdlkekgeQT5tGjSnpbyNtTBILZYQ=
Date: Tue, 15 Dec 2026 16:10:28 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	vbabka@kernel.org,skhan@linuxfoundation.org,shakeel.butt@linux.dev,
	rppt@kernel.org,rdunlap@infradead.org,qi.zheng@linux.dev,mhocko@suse.com,
	liam@infradead.org,kasong@tencent.com,hanchuanhua@xiaomi.com,
	hanchuanhua802@gmail.com,david@kernel.org,corbet@lwn.net,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,axelrasmussen@google.com,
	baohua@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203084013.13396-1-baohua@kernel.org>
References: <20261203084013.13396-1-baohua@kernel.org>
Subject: [folded-merged] mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command-fix.patch removed from -mm tree
Message-Id: <20261216001029.1A5561F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fix-mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command.patch
has been removed from the -mm tree.  Its filename was
     mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command-fix.patch

This patch was dropped because it was folded into mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command.patch

------------------------------------------------------
From: Barry Song <baohua@kernel.org>
Subject: fix-mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command.patch
Date: Thu, 3 Dec 2026 16:33:50 +0800

Also mention that the swappiness override can override the memcg's
swappiness in cgroup v1.

Link: https://patch.msgid.link/20261203084013.13396-1-baohua@kernel.org
Signed-off-by: Barry Song <baohua@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: David Hildenbrand <david@kernel.org>
Cc: <hanchuanhua802@gmail.com>
Cc: <hanchuanhua@xiaomi.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Wei Xu <weixugc@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>

 Documentation/admin-guide/mm/multigen_lru.rst |   18 ++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

--- a/Documentation/admin-guide/mm/multigen_lru.rst~mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command-fix
+++ a/Documentation/admin-guide/mm/multigen_lru.rst
@@ -125,10 +125,11 @@ generation ``max_gen_nr+1``:
     ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
 
 ``swappiness`` overrides the default value in ``/proc/sys/vm/swappiness``
-and the valid range is [0-200, max]. If it is set to ``0``, the page
-table walk skips anon and shmem VMAs; if it is set to ``max``, it skips
-file VMAs other than shmem; otherwise, it scans both. For any nonzero
-value, anon and shmem VMAs are scanned even when swap is off.
+or ``memory.swappiness`` in cgroup v1. The valid range is [0-200, max].
+If it is set to ``0``, the page table walk skips anon and shmem VMAs;
+if it is set to ``max``, it skips file VMAs other than shmem; otherwise,
+it scans both. For any nonzero value, anon and shmem VMAs are scanned
+even when swap is off.
 ``force_scan`` defaults to ``1`` and, if it is set to ``0``, it
 employs heuristics to reduce the overhead, which is likely to reduce
 the coverage as well.
@@ -153,10 +154,11 @@ generations less than or equal to ``min_
 
 ``min_gen_nr`` should be less than ``max_gen_nr-1``, since
 ``max_gen_nr`` and ``max_gen_nr-1`` are not fully aged and therefore
-cannot be evicted. ``swappiness``
-overrides the default value in ``/proc/sys/vm/swappiness`` and the valid
-range is [0-200, max], with max being exclusively used for the reclamation
-of anonymous memory. ``nr_to_reclaim`` limits the number of pages to evict.
+cannot be evicted. ``swappiness`` overrides the default value in
+``/proc/sys/vm/swappiness`` or ``memory.swappiness`` in cgroup v1.
+The valid range is [0-200, max], with ``max`` being used exclusively
+for the reclamation of anonymous memory. ``nr_to_reclaim`` limits
+the number of pages to evict.
 
 A typical use case is that a job scheduler runs this command before it
 tries to land a new job on a server. If it fails to materialize enough
_

Patches currently in -mm which might be from baohua@kernel.org are

mm-mglru-avoid-placing-rejected-folios-below-populated-gen.patch
mm-mglru-run-aging-when-one-type-is-drained.patch
mm-mglru-restrict-eviction-accounting-to-eligible-zones.patch
mm-mglru-reduce-lru-lock-contention-by-shrinking-folio-batches-in-inc_min_seq.patch
mm-mglru-make-swappiness=1-file-reclaim-more-aggressive.patch
mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command.patch
mm-swap-remove-unused-swap_entry_order.patch
mm-mglru-reparent-without-aging-the-parent-memcg-fix.patch
mm-swap-update-stale-comments-in-get_swap_device.patch
tools-mm-thp_swap_allocator_test-also-print-swapin-counters.patch

