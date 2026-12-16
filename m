Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381564;
	b=vWbkK0nXQOEFilII+Ls4VGML32nvWlt3jfX6Slv5ZZuU6xt+ICWayG5bxHfJ4/S6KKuE
	 lD+J6+Y+eJiv6587eC1CTQRraKd30ui0ht+i/yR2TAR8kUrQtndZQ1XnFPViRXsQEevIj
	 Qog+oVautP+X0LeM99iyZJhcj/9x1AzQkrMIYvVCBRoWQLYzzJPtlYzjBVXbP1CrzjJKl
	 fA46w2KsV0qkQa1Q7pWtNKF2LGZtem+4aNEZV4/E7w6ZatcgEjzOKrb1oFplJSIsPjAYv
	 szfY+qFon9u3TkD1K6a/2rQy9kJa5yFFCxqjHWNQtoSdMXfUfQ3L2Ldn8wv/RyjKXOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381564;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=/8DMaqw6mUqfcyGPmU3WKM17jIEKR4j0wZcAbO7c/kM=;
	b=XQRiaXmmR7JwRWe9VY1USC3Uhao6ewl/G+YBzFNUr7h2IHKeryu3FrlI6/wvkd70MtWy
	 a2FX8kV1ftOnJWrwtvAuZWOhJ2CNJwiSsUXHyumTswoZ1EfI1Qgp+xcsUhvhHQ5dXeRts
	 k4j5vA2ENnMQMoQRQT1npr1Zo9i87TYT8JGw1a8hF9SwAfvOwtJujPrKyO29R6O4w/Hfy
	 +Nazmb22r5yR5h2YI5TuxP2AA8vtjNJTQihqFZ1Pyg6YeiYXzqqh/Y9IPQMGrEMDjETJ1
	 Fp7YNRYNI8Zyo8tFyVkJshbL/o7IgvJkqp7sCx2bUDwnuCpZeBoDTvEDRonBr9/WroA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vbfJ+Bpj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52EF606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vbfJ+Bpj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 921491F01562;
	Wed, 16 Dec 2026 00:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381564;
	bh=/8DMaqw6mUqfcyGPmU3WKM17jIEKR4j0wZcAbO7c/kM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=vbfJ+BpjTfwHN/QCX3k4aFUeW/sfTmwOuTIL0SO/KEdCMhSIBkINXmp34xmU72jN+
	 J4xXu0+TwcoPOVmQdWROT0nXPfSszVsOLifsBSPzpXH/zUvDTTf920Mvhvs4SB4Vxo
	 hSBKeJ6FoPioBusTqpByE9iCJPX8GUjx/+FMGyZw=
Date: Tue, 15 Dec 2026 16:39:24 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	vbabka@kernel.org,skhan@linuxfoundation.org,shakeel.butt@linux.dev,
	rppt@kernel.org,rdunlap@infradead.org,qi.zheng@linux.dev,mhocko@suse.com,
	liam@infradead.org,kasong@tencent.com,david@kernel.org,corbet@lwn.net,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	axelrasmussen@google.com,hanchuanhua@xiaomi.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203040003.16978-1-hanchuanhua802@gmail.com>
References: <20261203040003.16978-1-hanchuanhua802@gmail.com>
Subject: [merged mm-stable] mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command.patch removed from -mm tree
Message-Id: <20261216003924.921491F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: fix the outdated can_swap field of the aging command
has been removed from the -mm tree.  Its filename was
     mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: mm/mglru: fix the outdated can_swap field of the aging command
Date: Thu, 03 Dec 2026 12:00:03 +0800

The fourth field of the aging command in /sys/kernel/debug/lru_gen is
documented as can_swap, but lru_gen_seq_write() parses it as a swappiness
value, the same as for the eviction command.  Commit b40599930f00 ("mm:
add max swappiness arg to lru_gen for anonymous memory only") added "max"
to this field, but documented it only for eviction.

For aging, the value decides which VMAs the page table walk scans: 0 skips
anon and shmem VMAs, "max" skips file VMAs other than shmem, and any value
in [1, 200] scans both.  Document the field as swappiness.

[baohua@kernel.org: update swappiness override for cgroup v1]
  Link: https://patch.msgid.link/20261203084013.13396-1-baohua@kernel.org
Link: https://patch.msgid.link/20261203040003.16978-1-hanchuanhua802@gmail.com
Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Kairui Song <kasong@tencent.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Wei Xu <weixugc@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>

 Documentation/admin-guide/mm/multigen_lru.rst |   19 ++++++++++------
 1 file changed, 12 insertions(+), 7 deletions(-)

--- a/Documentation/admin-guide/mm/multigen_lru.rst~mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command
+++ a/Documentation/admin-guide/mm/multigen_lru.rst
@@ -122,10 +122,14 @@ the former is the largest and that of th
 Users can write the following command to ``lru_gen`` to create a new
 generation ``max_gen_nr+1``:
 
-    ``+ memcg_id node_id max_gen_nr [can_swap [force_scan]]``
+    ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
 
-``can_swap`` defaults to the swap setting and, if it is set to ``1``,
-it forces the scan of anon pages when swap is off, and vice versa.
+``swappiness`` overrides the default value in ``/proc/sys/vm/swappiness``
+or ``memory.swappiness`` in cgroup v1. The valid range is [0-200, max].
+If it is set to ``0``, the page table walk skips anon and shmem VMAs;
+if it is set to ``max``, it skips file VMAs other than shmem; otherwise,
+it scans both. For any nonzero value, anon and shmem VMAs are scanned
+even when swap is off.
 ``force_scan`` defaults to ``1`` and, if it is set to ``0``, it
 employs heuristics to reduce the overhead, which is likely to reduce
 the coverage as well.
@@ -150,10 +154,11 @@ generations less than or equal to ``min_
 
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

Patches currently in -mm which might be from hanchuanhua@xiaomi.com are


