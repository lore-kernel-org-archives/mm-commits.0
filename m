Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681698;
	b=LYFG20f/sfwolqFQZhOFXPg0IoKgZLvF6FiFwiQq+nK/KmkixB3KUZNhRiSgHgYbZW05
	 Z/nCxjTXeBwcRS9rel9edAODVDpijaOtYRBjqGvZwY3MvO7peNVoixDlA3eHzstq/6/IK
	 tFOCsY78UaYqaHaydc8A7JRTf+3zZaNEnwOyHS9pDOxFbV316ZkntcMD0OwrKdUY3sprU
	 pmI1UYsblZ38xs5jQlu3ePG5SnvMvAhznulgdHtA1AM0hV6LXk+aL1x6USH/y9fC5QAMg
	 LX9gE/oVj8sezREgImLMFgxoTvGtJ+xQFJ2q9Ba1jwdEtVraRum2qKg7VHrWG+UOyRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681698;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=+a/iQc/nY7M79B76iuN/q9D1iPg+BliteYUZw+YhXh8=;
	b=QtQH+1oB2akhZ4Zo+snk71L78cBEOsXLkjWd6vj8x+La3m/qpL9OIZRaPvxNwHmtOZUf
	 qWmcpWY6L4WchQm+xJkCv5XR3C7qrfhvxfIm11qc0TwzXx4yz8y/+dIAAEFb2tfLDm5DZ
	 WPKvxrPtpWrrkB3owEtVxqAzZNwdVvWGo9056t6QfyiE6sQzQr3vJyrQaOXD5rCFqi1W8
	 ZqYCc2lg6+G46qBQFf2yeNJTRqu3IquvAM8Mu4Bg1wJjuIOqXA5Il2wVaiMX5tGFZWviK
	 OUBmjt2Onhh+Wy0eM7t0aqSkr1SaW2oTruEf4Ook2Bn8Opkev/rQJWQgrPcsV7uInSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zHSce+Qj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2144606A31D
	for <mm-commits@vger.kernel.org>; Mon,  7 Dec 2026 22:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zHSce+Qj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F2D51F0093B;
	Mon,  7 Dec 2026 22:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796681698;
	bh=+a/iQc/nY7M79B76iuN/q9D1iPg+BliteYUZw+YhXh8=;
	h=Date:To:From:Subject;
	b=zHSce+QjH3MVhs5A0Sr/sCfajVCMkiwuRKbm2qQRnq6YuPHD5w7Y5JE0byRb/1/oF
	 p+KCTrJWioJ87px+GqyfyMJgYG3j2oGJdvJ+ICQ5LhD6oLTjc7lxttCDO3dhD2ALzJ
	 r6APO1+/IgeefC0HfzuQeSNp3F69ITx5eNEfqogU=
Date: Mon, 07 Dec 2026 14:14:57 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,yeoreum.yun@arm.com,
	vbabka@kernel.org,usama.arif@linux.dev,surenb@google.com,shuah@kernel.org,
	sarthak.sharma@arm.com,ryan.roberts@arm.com,rppt@kernel.org,
	peterx@redhat.com,nico.pache@linux.dev,mhocko@suse.com,ljs@kernel.org,
	liam@infradead.org,leon@kernel.org,lance.yang@linux.dev,kas@kernel.org,
	jgg@ziepe.ca,dev.jain@arm.com,david@kernel.org,baolin.wang@linux.alibaba.com,
	baohua@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize-fix.patch removed from -mm tree
Message-Id: <20261207221458.4F2D51F0093B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize-fix
has been removed from the -mm tree.  Its filename was
     kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize-fix.patch

This patch was dropped because it was folded into kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize-fix
Date: Thu Nov 19 10:09:01 AM PST 2026

add a temporary back-compat define for -next integration reasons

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Barry Song <baohua@kernel.org>
Cc: David Hildenbrand (Arm) <david@kernel.org>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Peter Xu <peterx@redhat.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Sarthak Sharma <sarthak.sharma@arm.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Zi Yan <ziy@nvidia.com>

 tools/testing/selftests/mm/vm_util.h |    2 ++
 1 file changed, 2 insertions(+)

--- a/tools/testing/selftests/mm/vm_util.h~kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize-fix
+++ a/tools/testing/selftests/mm/vm_util.h
@@ -93,6 +93,8 @@ unsigned long pagemap_get_pfn(int fd, ch
 void clear_softdirty(void);
 bool check_for_pattern(FILE *fp, const char *pattern, char *buf, size_t len);
 uint64_t pmd_psize(void);
+/* temporary cross-tree compatibility thing: */
+#define read_pmd_pagesize() pmd_psize()
 unsigned long rss_anon(void);
 bool check_huge_anon(void *addr, size_t len, int nr_hpages, uint64_t hpage_size);
 bool check_huge_file(void *addr, size_t len, int nr_hpages, uint64_t hpage_size);
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize.patch
selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps-fix.patch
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

