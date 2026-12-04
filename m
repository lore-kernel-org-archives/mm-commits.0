Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342523;
	b=KD+fH0IYc2opEBGVwUyVD/OJVlOF+6sWx8UTZuKXZ+gTTmNIgBVkJa5tVsfrN2EZ/+/c
	 flg1tE+hvDvivW7Lkf8VM0pyaoSO42ZisZjhajbo+YeB9rFiV9Tv7aDUeH5W2jPYX8siV
	 f+M4kINbHB5R9l1GgkkfN04rY+pFca772bbyK/cQlmc0mycUpH1QHHoaGjyuEW6n0jbEs
	 7gkg7N8QyAZq43ae3+D2vYXZBjh21sWKVgFwgqkVcufEal6gDZ4HiYclg4vFbMlgZuIYE
	 B2rjXWH8p1qzH3URyhBpodJBOE5ELbwt4ZVeVmTVUw98ItxfIJG0xoiImldiwn5VE7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342523;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=L22opm+YOlBs0/T0TxVeH5MTJhYyLjsNe+cnDzRddZc=;
	b=uiGu5uzFX9NUM3w0hpyPVU418GE2YyA3Tj1rxo1WPbZ214CznhPXHt9/dfe0nu2X2cJl
	 3kJfKu7uwndaBN67ei0/eTCLnFPoZwvxPe6TTwIHusWVolA9LrbGirjlUgkQuWyXE0ebQ
	 jFNxgDwQ9L5uF5W0GGT/rojnHL3eGOZHHXeB0OeUv35fL5GTXKBnPJ5/84enxwY9QUyD0
	 HY7piczm7wulFa6dqCDq+ABuJN1eRaNT0guu6cD2TPkHKZ8ey7otI4/d4/mUve/IguoYK
	 vRQkq715Vhy78i2WgcYaVhGihiwLj8nklPnc44SQD/03zKzOfSMPH6Sad1vkh71z/1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=u5Y2y0nZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2276606A69A
	for <mm-commits@vger.kernel.org>; Fri,  4 Dec 2026 00:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=u5Y2y0nZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 947501F000CE;
	Fri,  4 Dec 2026 00:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796342522;
	bh=L22opm+YOlBs0/T0TxVeH5MTJhYyLjsNe+cnDzRddZc=;
	h=Date:To:From:Subject;
	b=u5Y2y0nZPMiLHZ7iDd0nGDJKFTBW+/oa7dcBK2TZLYHcR1Ei8CkS6GGPKbgya5hg+
	 A9P1bFe0CzLSJMjJWQMZLsmZ5bx29kVc6zJbTlY4Cst7rt6YHUfsK0A88dWSb6VAtJ
	 VpriB2Fsa4ofNhHlUbfIXJT2yAZkU4xAHGvRQdz8=
Date: Thu, 03 Dec 2026 16:02:02 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,vbabka@kernel.org,
	surenb@google.com,shuah@kernel.org,rppt@kernel.org,peterx@redhat.com,
	mhocko@suse.com,ljs@kernel.org,liam@infradead.org,david@kernel.org,
	chris@chrisdown.name,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] selftests-mm-add-uffdio_move-huge-zeropage-pmd-regression-test-fix.patch removed from -mm tree
Message-Id: <20261204000202.947501F000CE@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests-mm-add-uffdio_move-huge-zeropage-pmd-regression-test-fix
has been removed from the -mm tree.  Its filename was
     selftests-mm-add-uffdio_move-huge-zeropage-pmd-regression-test-fix.patch

This patch was dropped because it was folded into selftests-mm-add-uffdio_move-huge-zeropage-pmd-regression-test.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests-mm-add-uffdio_move-huge-zeropage-pmd-regression-test-fix
Date: Wed Nov 11 09:28:37 PM PST 2026

read_pmd_pagesize() was renamed to pmd_psize()

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Chris Down <chris@chrisdown.name>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>

 tools/testing/selftests/mm/uffd-unit-tests.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/tools/testing/selftests/mm/uffd-unit-tests.c~selftests-mm-add-uffdio_move-huge-zeropage-pmd-regression-test-fix
+++ a/tools/testing/selftests/mm/uffd-unit-tests.c
@@ -2135,7 +2135,7 @@ static void uffd_move_pmd_test(uffd_glob
 static void uffd_move_pmd_huge_zeropage_test(uffd_global_test_opts_t *gopts,
 					     uffd_test_args_t *targs)
 {
-	unsigned long pmd_size = read_pmd_pagesize();
+	unsigned long pmd_size = pmd_psize();
 	unsigned long nr_pages_per_pmd;
 	unsigned long bytes = gopts->nr_pages * gopts->page_size;
 	char *orig_area_src = gopts->area_src, *orig_area_dst = gopts->area_dst;
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

kselftest-mm-rename-read_pmd_pagesize-to-pmd_psize-fix.patch
selftests-mm-check-madv_cold-and-madv_pageout-on-partly-advised-thps-fix.patch
selftests-mm-add-uffdio_move-huge-zeropage-pmd-regression-test.patch
selftests-mm-allocate-nr_pages-based-on-pmd-size-for-uffd-pmd_move-tests-fix.patch
selftests-mm-retain-move-pmd-coverage-and-verify-huge-pmds.patch
lib-test_xarray-check-unused-spare-node-after-range-creation.patch
mm-memory-failure-dont-unpoison-a-leaked-raw_hwp_unreliable-folio-fix.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush-fix.patch
mm-hugetlb-delay-anon-folio-rmap-removal-until-after-the-tlb-flush-fix-2.patch
mm-vmstat_kunit-add-synthetic-benchmark-for-mm-stats-fix.patch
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

