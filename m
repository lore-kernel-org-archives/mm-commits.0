Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342916;
	b=pNA01rOFkIz/8xt2PiZ4pAuu1cVzxsAWlhhE6Pt6IfuWRZHG2tuLHMOkxeBcjSmh9j58
	 T7I424j5dKtzZ70nUX8J9XvVz3iStifZYAa9sJ+bdwrRcU7byWuMjSM5R5Fhgu6uBGiZ4
	 0WyuLqaSiKCE5QiNked6lAAfT+/E4A9XpeaOWHW0zU7ofNipTeJQn2xyOlbaFrW+QBvXW
	 s7Cv8/CqrKM4BcMtAg6/+Y+ieugxMmzEgR/6Zx6GoHb04uyW+/nNgItngx6oMtiqPD8hV
	 I0BV+XmSNmoSbUeobWTyEKbxvpC/DO2c3ZqYDgxbMhfQXjtkOK8l3iyMQrijXVxmr3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342916;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=0uPTaKkfIamsMC323eFCAR1PXXSekvPB2umTli2vD4o=;
	b=1baeoWdlgYbgOrLuIthgpVLzBmyFeKxlzfcAxmHZ/wo9+2OH6enoLcWIL92gyNrNPcCA
	 ZOSBxoxnqbiM7qu+kTyW6p6I0LIMMyPVw4s9mtd0iCfwPBl9z/1He6KxUjrgfA54Vj3IO
	 /RHAmSKGmgIcCtumfGZkTDbXHlb0lp27zVI13UtQ7NFopysbrBwVi+pN3BX49ImzOSC0f
	 VZhBRzKqfpE3NIxMX6Nz+CJdgJjVJq/w3gR/ZmJJxEXwPuM1gNBPc46WV6Jur4aRE168H
	 H70HeGPVx6FzpZaZAGmG/d7ReQYGpToHJHzee8SF3pUKAk2i1+EE93nVSKS6OHTcIsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2YAZxDru;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41180606A322
	for <mm-commits@vger.kernel.org>; Fri,  4 Dec 2026 00:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2YAZxDru
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE51C1F000C2;
	Fri,  4 Dec 2026 00:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796342916;
	bh=0uPTaKkfIamsMC323eFCAR1PXXSekvPB2umTli2vD4o=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=2YAZxDruIjK7mEJBsKq1JmEbiH1ck2d0kRLRGqHQAQNuspa90ejq78htoi02gVKQ6
	 DV9baE0qx5GGOtNr9n20xJ49DDea2jAedc/etefMv/LPHnH5utAfAkeu6L/pW41APW
	 /jvxBAwuUHPVErpaKFPlcIlf7jY0sKgvN3tjrua0=
Date: Thu, 03 Dec 2026 16:08:35 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,sarthak.sharma@arm.com,
	rppt@kernel.org,rientjes@google.com,mhocko@suse.com,
	mathieu.desnoyers@efficios.com,lkp@intel.com,liam@infradead.org,
	david@kernel.org,cl@gentwo.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <21183f5b-2697-cbe6-6370-dbd27c5e2b60@google.com>
References: <21183f5b-2697-cbe6-6370-dbd27c5e2b60@google.com>
Subject: [folded-merged] mm-vmstat_kunit-add-synthetic-benchmark-for-mm-stats-fix.patch removed from -mm tree
Message-Id: <20261204000835.EE51C1F000C2@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/vmstat_kunit: avoid sparse warning in vm event cleanup
has been removed from the -mm tree.  Its filename was
     mm-vmstat_kunit-add-synthetic-benchmark-for-mm-stats-fix.patch

This patch was dropped because it was folded into mm-vmstat_kunit-add-synthetic-benchmark-for-mm-stats.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm/vmstat_kunit: avoid sparse warning in vm event cleanup
Date: Sun, 22 Nov 2026 18:51:40 -0800

Sparse warns about -TEST_COUNT in an unreachable 1-byte arm64 per-CPU
case; the actual counter is 8 bytes.  Pass the completed loop count
instead to silence the warning, with no behavior change.

Link: https://lore.kernel.org/r/21183f5b-2697-cbe6-6370-dbd27c5e2b60@google.com
Fixes: 7d1a16abe4cc ("mm: vmstat_kunit: add synthetic benchmark for mm stats")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261121133112.48w1QOqw-lkp@intel.com/
Cc: Christoph Lameter <cl@gentwo.org>
Cc: David Rientjes <rientjes@google.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Sarthak Sharma <sarthak.sharma@arm.com>

 mm/tests/vmstat_kunit.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/mm/tests/vmstat_kunit.c~mm-vmstat_kunit-add-synthetic-benchmark-for-mm-stats-fix
+++ a/mm/tests/vmstat_kunit.c
@@ -107,7 +107,7 @@ static void vmstat_test_interleaved_zone
 
 /*
  * Test 3: count_vm_event() benchmark.
- * Restores counter balance with count_vm_events(item, -TEST_COUNT).
+ * Restores counter balance after measurement.
  */
 static void vmstat_test_count_vm_event(struct kunit *test)
 {
@@ -124,7 +124,7 @@ static void vmstat_test_count_vm_event(s
 	time2 = get_cycles();
 
 	/* Restore balance */
-	count_vm_events(SLABS_SCANNED, -TEST_COUNT);
+	count_vm_events(SLABS_SCANNED, -(long)i);
 
 	time = time2 - time1;
 	avg_cycles = div_u64(time, TEST_COUNT);
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize-fix.patch
selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps-fix.patch
selftests-mm-retain-move-pmd-coverage-and-verify-huge-pmds.patch
lib-test_xarray-check-unused-spare-node-after-range-creation.patch
mm-vmstat_kunit-add-synthetic-benchmark-for-mm-stats.patch
selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache.patch
selftests-mm-memory-failure-truncate-poisoned-fuse-page-cache-before-teardown.patch
selftests-mm-memory-failure-skip-poisoned-dirty-page-cache-on-nilfs2.patch
selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup.patch
selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup-fix.patch
selftests-mm-memory-failure-skip-hard-dirty-page-cache-test-on-cephfs.patch
selftests-mm-memory-failure-close-dirty-page-cache-files-before-unlinking-them.patch
selftests-mm-memory-failure-extend-page-cache-test-files-with-pwrite.patch
selftests-mm-memory-failure-write-the-whole-page-cache-test-file-for-omfs.patch
selftests-mm-memory-failure-accept-eio-from-close-after-poisoning-dirty-data.patch
mm-huge_memory-set-memcg_data-before-a-split-page-leaves-the-folio-fix.patch
xarray-fix-index-jumping-backwards-in-xas_find_marked-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
ipc-msg-clamp-negative-msg_info-usage-counts.patch
squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

