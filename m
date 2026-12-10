Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942449;
	b=RXWYZPTGJQxH35MpRrIH3d99SVNnJuL0nV2tpnHUK4AWMUGtHm7wzTCAAUkkWCpDnzRG
	 mKMUXK+I19VdusujY1QL8+ijgL5XoJ93nAyRdT6MbkUoINAzG6ssfBlP6cK1GdoREm5hS
	 eYVYRrjpvFl182o+qZLH23a/MG/TazOr7Hpiq6i43h/aCR/ZH2gLI1Da5wDuLK+x861og
	 tQapi7bspUZUKPy5hXZq+8C8OSX4P33poagYMlvNihDtCBCX7eKGhXbl+4K6QEfXQLbSv
	 I5dAbfMBoUpVgDUxeAVGmXIyVrdpXVvnGHz5OxbS+2FvCdOxDdptXUFpwjdsLo1Ojdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942449;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=Fk4eqGOTJmxkZhTRlWOBMkLKstKIDC2jejKlxoEEGq0=;
	b=g5HpBeYjnhlJnzl002uIcXdWZBeLxeyHzZ89t+oP6nqYCqWrSC3Sikq5vd1XH8g1ZSN5
	 UmS9RG6p9WRkp+vMWfxsTt7HwB+tT3yA+pa32279KjKmew4LMGSIGQtQOyO+uqP8+MmW6
	 MppZ246wG8oL7bIn/v/4+kY6tjXNkOX8ty6HDS+tkb+dNO3gGkfp1rIsFXmY0/vAKdYJI
	 x3Io1y1sneE0gC/l2ij+lmxM89Xl2EwKbXyZf5XJtoZyct6BExSsnnH5H1QkCbLCuCQNE
	 Q+z7Oj0o0WwdPkdZcnoidFdvKl7Dr/I8UxLCVVx4IuOsoUfRbmYBGphaInGeGH+LR3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kJFUUzFH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84885606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kJFUUzFH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F3B61F00936;
	Thu, 10 Dec 2026 22:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942449;
	bh=Fk4eqGOTJmxkZhTRlWOBMkLKstKIDC2jejKlxoEEGq0=;
	h=Date:To:From:Subject;
	b=kJFUUzFHkBzpE2Whqq9go97TIQxlicUWW7VDbNXqPbe1yOJTLgPLjj73lvgLKFoU3
	 DtYScGIdyaEhuwPDc6bSV+/FWlLyXSX/dIzserEESnwDN3Jy9ZqjAD5BOOIYi6YS8J
	 +/s09WWoLyxMik1qRw+tLOq4D8rkHIKbx5Xx0sWo=
Date: Thu, 10 Dec 2026 14:40:48 -0800
To: mm-commits@vger.kernel.org,vgoyal@redhat.com,vbabka@kernel.org,
	usama.anjum@arm.com,stefanha@redhat.com,shuah@kernel.org,rppt@kernel.org,
	nao.horiguchi@gmail.com,miklos@szeredi.hu,mhocko@suse.com,
	lylin1023@gmail.com,linmiaohe@huawei.com,liam@infradead.org,
	konishi.ryusuke@gmail.com,gmaglione@redhat.com,eperezma@redhat.com,
	david@kernel.org,amir73il@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache.patch removed from -mm tree
Message-Id: <20261210224049.4F3B61F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm/memory-failure: check that fsync() reports hard-poisoned dirty page-cache
has been removed from the -mm tree.  Its filename was
     selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/mm/memory-failure: check that fsync() reports hard-poisoned dirty page-cache
Date: Mon, 23 Nov 2026 23:18:44 -0800

MADV_HWPOISON on a dirty page-cache page records -EIO in the mapping.  The
test currently requires close() to succeed but never checks whether the
error was reported.  Filesystems with ->flush() may return EIO from
close(), while those without it can leave the error unnoticed.

Require fsync() to return EIO after hard poisoning.  It consumes the
mapping error before close(), allowing the NFS skip to go.  The clean and
dirty page-cache cases also skip tmpfs, ramfs and hugetlbfs because they
have no backing store from which to reread a poisoned clean page.

With the complete selftest patch stack under x86_64 QEMU, ext4, FUSE and
NFSv4.2 reported 10 passes; NILFS2 reported 9 passes and 1 skip.  The FUSE
server used for this test was a minimal server, not virtiofs.

Fixes: d51b5076c746 ("selftests/mm: add memory failure dirty pagecache test")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Kurt Lin <lylin1023@gmail.com>
Closes: https://lore.kernel.org/20261123-memory-failure-fuse-skip-v1-1-19dcbda6e2e8@gmail.com
Tested-by: Kurt Lin <lylin1023@gmail.com>
  https://lore.kernel.org/20261128183611.2993152-1-lylin1023@gmail.com
Acked-by: Miaohe Lin <linmiaohe@huawei.com>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Amir Goldstein <amir73il@gmail.com>
Cc: Eugenio Pérez <eperezma@redhat.com>
Cc: German Maglione <gmaglione@redhat.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>
Cc: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Vivek Goyal <vgoyal@redhat.com>

 tools/testing/selftests/mm/memory-failure.c |   38 ++++++++++++++----
 1 file changed, 30 insertions(+), 8 deletions(-)

--- a/tools/testing/selftests/mm/memory-failure.c~selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache
+++ a/tools/testing/selftests/mm/memory-failure.c
@@ -300,6 +300,29 @@ static int get_fs_type(int fd)
 	return ret ? 0 : (int)fs.f_type;
 }
 
+/*
+ * The page-cache tests need a filesystem which keeps its data on backing
+ * store.  When a clean page is poisoned the kernel drops it and the data is
+ * read back in.  When a dirty page is poisoned the data is lost, and the
+ * kernel records -EIO in the mapping for fsync() to report.
+ *
+ * tmpfs and ramfs keep their data only in the page cache.  The poisoned
+ * page cannot be dropped and read back, and their fsync() does nothing, so
+ * neither expectation holds.  hugetlbfs is the same, and it also poisons a
+ * whole huge page.  shmem has its own tests below.
+ */
+static bool fs_has_backing_store(int fs_type)
+{
+	switch ((unsigned int)fs_type) {
+	case 0:
+	case TMPFS_MAGIC:
+	case RAMFS_MAGIC:
+	case HUGETLBFS_MAGIC:
+		return false;
+	}
+	return true;
+}
+
 TEST_F(memory_failure, clean_pagecache)
 {
 	int fd;
@@ -311,7 +334,7 @@ TEST_F(memory_failure, clean_pagecache)
 	if (fd < 0)
 		SKIP(return, "failed to open test file.\n");
 	fs_type = get_fs_type(fd);
-	if (!fs_type || fs_type == TMPFS_MAGIC) {
+	if (!fs_has_backing_store(fs_type)) {
 		close(fd);
 		SKIP(return, "unsupported filesystem :%x\n", fs_type);
 	}
@@ -353,13 +376,7 @@ TEST_F(memory_failure, dirty_pagecache)
 	if (fd < 0)
 		SKIP(return, "failed to open test file.\n");
 	fs_type = get_fs_type(fd);
-	/*
-	 * MADV_HARD poisoning of dirty page-cache data records an expected
-	 * -EIO in the file mapping. NFS reports this error on close(), so
-	 * skip this variant.
-	 */
-	if (!fs_type || fs_type == TMPFS_MAGIC ||
-	    (fs_type == NFS_SUPER_MAGIC && variant->type == MADV_HARD)) {
+	if (!fs_has_backing_store(fs_type)) {
 		close(fd);
 		SKIP(return, "unsupported filesystem :%x\n", fs_type);
 	}
@@ -386,6 +403,11 @@ TEST_F(memory_failure, dirty_pagecache)
 
 	ASSERT_EQ(munmap(addr, self->page_size), 0);
 
+	if (variant->type == MADV_HARD) {
+		ASSERT_EQ(fsync(fd), -1);
+		ASSERT_EQ(errno, EIO);
+	}
+
 	ASSERT_EQ(close(fd), 0);
 }
 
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

