Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681834;
	b=sSD5nTi1sb8diIn+431OrbYnm6cgWHinXrEJ7HhepT7/A10VljFNKpV3he5+ue0/aKzr
	 CQ+Lcz5Re7eQ5p5RjOOf5KcsHSfo4f1s7F0pT+esespZw7m+f6BoS307rKRxECqKN1/Ko
	 jU68dsF5ncH+AXyYdiY88I0u0Ugbvg2hVJ4GG/PGj/ztWgvb9VCr+ovzFP50MuXDNERPC
	 acUHMCDEh6fa2NVfcA9BWQ0zT3wSLw045TxIltFMkt8qcqAS1wQHkS2np1MEVv+RtsISr
	 UoCyAS5jFHRAwwG7gP3Mp3x0nTaSFgTP9WOMcRkSvr/KntVt04/akQ/ewtx2Yw7aGEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681834;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=kPmg9EQ8JfzFjFcxhzePnMU+7n6QwKzajc5buikIIg0=;
	b=WG3E011dY1U66IOeARhYjrFV/dKo4Ft/5s1ANifd8yMtk7M2n79Sgs88L+OlLl4K97jp
	 wIOOXUptZwEYUw4LNFf0kEqZJ+TMWavH1MDKz4fL3E+xlGaHOcVAMXs77G5Wh6yP3aRWB
	 hi4q79tUGmm8ExXRSD37pSYpa/goVLIQakQOCFGfVWEA5ijo+9mmNLFm43skb1rTVnii/
	 HZ90zgRN8gXZbptZPXxuAXxDchwOCunlmCoyOwbOJ+4CGHawrRlgI02ToJVZuXRBWeeEl
	 A2XMNdkS+8q6qh6iQS9px6Q2S6hDyxqd8JQI/7LGQoF6Dlcso/R5HYXQ8BbOABO8bSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YFlmReF5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841DF606A31D
	for <mm-commits@vger.kernel.org>; Mon,  7 Dec 2026 22:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YFlmReF5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D7A81F0093B;
	Mon,  7 Dec 2026 22:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796681834;
	bh=kPmg9EQ8JfzFjFcxhzePnMU+7n6QwKzajc5buikIIg0=;
	h=Date:To:From:Subject;
	b=YFlmReF5yjhI8R5BFxEX+SjSVWhqOHYgewiNbdIYpmrqEnakyb4yis2N1Foh9DV7I
	 DfUgKHZVVE3Ggt7j5u8XcqFH5wvzwBLSR6YzuElwgwbBAWisxjZsb8EjtrfgEubvRl
	 se7EIGJwWNMMODLoV1YIsjbecendcfQZVOhE4ixQ=
Date: Mon, 07 Dec 2026 14:17:13 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	shuah@kernel.org,sarthak.sharma@arm.com,rppt@kernel.org,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,gourry@gourry.net,david@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps-fix.patch removed from -mm tree
Message-Id: <20261207221714.0D7A81F0093B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps-fix
has been removed from the -mm tree.  Its filename was
     selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps-fix.patch

This patch was dropped because it was folded into selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps-fix
Date: Fri Oct 30 04:18:27 PM PDT 2026

read_pmd_pagesize() was renamed to pmd_psize()

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Sarthak Sharma <sarthak.sharma@arm.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>

 tools/testing/selftests/mm/madv_cold_pageout.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/tools/testing/selftests/mm/madv_cold_pageout.c~selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps-fix
+++ a/tools/testing/selftests/mm/madv_cold_pageout.c
@@ -711,7 +711,7 @@ int main(int argc, char **argv)
 	int pagemap_fd;
 
 	page_size = getpagesize();
-	pmd_size = read_pmd_pagesize();
+	pmd_size = pmd_psize();
 	/* The harness forks each test, which inherits this. */
 	pin_to_current_cpu();
 	/* Only root can reserve the page that hugetlb_vma_is_rejected maps. */
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps.patch
selftests-mm-retain-move-pmd-coverage-and-verify-huge-pmds.patch
lib-test_xarray-check-unused-spare-node-after-range-creation.patch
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
selftests-mm-test-mlock-and-munlock-range-normalisation-fix.patch
selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch
selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix.patch
lib-test_hmm-serialize-chunk-removal-with-migration.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
hugetlbfs-dont-overflow-the-end-of-the-unmap-range-on-32-bit-fix.patch
mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch
ipc-msg-clamp-negative-msg_info-usage-counts.patch
squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

