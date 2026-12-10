Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942454;
	b=rK1fO8lknj2uWfeRhk4tsdq2TxxdzgXDdjvkyb7qb/4ra+Ho3oboRV0y5LnQFUPcqx4T
	 +8sOfIGuPujNC/tr1Ul5D7KSRQ0ALimyKWjKBWystU1hRJErx4+au6lWAnlbHRebwZbeG
	 IPmfKE7jrc5/pubAGk9rtvLqniK500wDvCcYqINfZ/2jT/3/244VUrtQA/l1Y/Go/gEyF
	 ZBOgj6Wd6z1EvxyeIEib481lADlwzuToREvdyQctEWTX/ZyTnkxYrADH8GwLmzwGut/nR
	 jOrQDSvk49i4rJ9ZJb5Po4xP89ELzvD1yjdfLIg9K2SHJYrAeT6EdaQ9wkuvShcCGNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942454;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=UoHAneS+CKWW3PkoPuAAcv1gzEQpT3dUTQRXe9lNXGw=;
	b=kgno/A/67SWosmmAHdPX88lEtD1X3fmFAyZbY0BKjMZvyYzP1VglWH/um+OQtUtNryFb
	 o3KYozSzcQnA1kYjwTM5j01y7yc3OJk4ttkNPOkN2A56Db0buUhJ//dSGQ7WbGUYnyk2S
	 8xO+4tNjxtN0WisxX5FICf8OEggBqlKOJeUAGxA8yGgGVRS2Tj4+vpzRPjQ3kIam3i6RJ
	 U3k547f7E4S+ptIWlvXD2OPxi7RODHKk5qF8/axe5Goyv8iXhG8O1YfJruL8GOLJQ+BdN
	 StsqcwFS5l0FbTqlPYjxIsyQlfGttlGgXRy+/ozNrknaN+PA6oNBDoW1h/rxrPqytMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HBIYSDPo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39085606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HBIYSDPo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05FC91F0092B;
	Thu, 10 Dec 2026 22:40:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942454;
	bh=UoHAneS+CKWW3PkoPuAAcv1gzEQpT3dUTQRXe9lNXGw=;
	h=Date:To:From:Subject;
	b=HBIYSDPoigVThqFauFqH6IFRkxD/xXHMvyAMbjgTJJVV+DWq6cDeRY5uiLf7zVsi1
	 Xp2N/QPpfhmUY50st/fJ13FvY5gcVCKhhHXicK8GXRuY1G6qIu7NxdqpK+3K7SBZ2b
	 MOzPfuIXU7wV69VXS6J+2Arrp5iVq4syFQKRaTw8=
Date: Thu, 10 Dec 2026 14:40:53 -0800
To: mm-commits@vger.kernel.org,vgoyal@redhat.com,vbabka@kernel.org,
	usama.anjum@arm.com,stefanha@redhat.com,shuah@kernel.org,rppt@kernel.org,
	nao.horiguchi@gmail.com,miklos@szeredi.hu,mhocko@suse.com,
	lylin1023@gmail.com,linmiaohe@huawei.com,liam@infradead.org,
	konishi.ryusuke@gmail.com,gmaglione@redhat.com,eperezma@redhat.com,
	david@kernel.org,amir73il@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] selftests-mm-memory-failure-skip-hard-dirty-page-cache-test-on-cephfs.patch removed from -mm tree
Message-Id: <20261210224054.05FC91F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm/memory-failure: skip hard dirty page-cache test on CephFS
has been removed from the -mm tree.  Its filename was
     selftests-mm-memory-failure-skip-hard-dirty-page-cache-test-on-cephfs.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/mm/memory-failure: skip hard dirty page-cache test on CephFS
Date: Mon, 23 Nov 2026 08:29:47 -0800

CephFS loses the mapping error from a hard-poisoned dirty page:
file_write_and_wait_range() returns -EIO and advances the file's
writeback-error cursor, but ceph_fsync() overwrites that return value
with a successful ceph_wait_on_async_create(). Its later error check
finds nothing, so fsync() returns zero.

In a CephFS QEMU guest, the hard-dirty selftest then failed its fsync()
assertion. The page remained poisoned, teardown returned -EBUSY, and
the following soft-dirty test died on the file left behind by the
failed hard-dirty test. The soft-dirty test passed on a fresh file.

Skip only the CephFS hard-dirty case before poisoning the page. The
other CephFS tests still run. Remove the skip when ceph_fsync() reports
the writeback error.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Miaohe Lin <linmiaohe@huawei.com>
Cc: Amir Goldstein <amir73il@gmail.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Eugenio Pérez <eperezma@redhat.com>
Cc: German Maglione <gmaglione@redhat.com>
Cc: Kurt Lin <lylin1023@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>
Cc: Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Vivek Goyal <vgoyal@redhat.com>
Cc: Vlastimil Babka <vbabka@kernel.org>

 tools/testing/selftests/mm/memory-failure.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/tools/testing/selftests/mm/memory-failure.c~selftests-mm-memory-failure-skip-hard-dirty-page-cache-test-on-cephfs
+++ a/tools/testing/selftests/mm/memory-failure.c
@@ -398,6 +398,15 @@ TEST_F(memory_failure, dirty_pagecache)
 		close(fd);
 		SKIP(return, "nilfs2 fsync() does not report poisoned dirty data\n");
 	}
+	/*
+	 * ceph_fsync() loses the writeback error recorded for a poisoned
+	 * dirty page. Remove this skip when it preserves that error.
+	 */
+	if (fs_type == CEPH_SUPER_MAGIC && variant->type == MADV_HARD) {
+		unlink(fname);
+		close(fd);
+		SKIP(return, "cephfs fsync() does not report poisoned dirty data\n");
+	}
 
 	addr = mmap(0, self->page_size, PROT_READ | PROT_WRITE,
 		    MAP_SHARED, fd, 0);
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch
lib-test_hmm-serialize-chunk-removal-with-migration.patch
mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
lib-tests-add-kunit-test-for-nested-objpool-pushes-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

