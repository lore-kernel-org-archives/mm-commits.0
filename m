Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942453;
	b=lYbCXXWxlnlQ7IBOfkJRSlEEywwj4bRFMVfUdr/6OoczhRzDdLQvhxruovs7W0Ub5fKj
	 bojZ/1NeXGEnVb1Ub+N62MXJ5eNqNh4UOE5uM6GAv0JMK0tXAjmQJc2oYLMAoDBHuJIEi
	 clWEg8MuEgzSpX5CS3/Xhss5hW9grGAIVzLYQOPDQMRqaCYkLFZK7nGGmzcWRr2A0BZUD
	 X3XQPJvk66ERORoRe5dd7wAjPJclGDcIRaoq0k4FXH7wAcvaXVcHlMKyg1HEW38Q3cHkw
	 fcqKmc4CfrLoidlMG3RRhZh8y9YTf8O1010t9yz2qcVi/aZHW9JPrzpucpWmDDZLjrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942453;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=qDfqlk8+H8Al12YtHkYkN1LVIDgY/aYOPuC3Xrx5ow8=;
	b=2YtP1ZcHs6/GkqHF1BOQpxnMabPQhgI73XIxXQhsx8cm8pnrMzfqZlNGAGjGWGkK7xFl
	 Twp99VByMtmjRmc4RGbUtGimN/QPsyPmC6eoWmn+B+omMB+rSB54sm+eUPNwOhfWXwgI6
	 6e+FGkX05O23XRSi2elnK1Q6Ai8azvDVGTa9OIQWk5nHldyVn/tPXFjb+PJY1LhIxCKpa
	 PknzWcEMDtZmT+TQVAV2tlvpBbcyFEGDnuAzgiJJqnOgs3LZldveJNChezCrormr5Cu2D
	 uirDiI1Ivu0lXJC1aJDBQgj/VkhaADx8HAxB9amdfWsFUqhmTgi5T2ea26shvB2NFQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aKrkP1YN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C888606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aKrkP1YN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEE3E1F0092B;
	Thu, 10 Dec 2026 22:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942452;
	bh=qDfqlk8+H8Al12YtHkYkN1LVIDgY/aYOPuC3Xrx5ow8=;
	h=Date:To:From:Subject;
	b=aKrkP1YNdr1ioB+I5NYHaaK7szXVPKC0/aKiFDsgC9Iu+j7YR9f88TyGdkdW7o5dm
	 /jsYu9z/ZiI0V7Jd0LuFo4bjzSZpG4EyXdNDfY9NmvdvQ+HZIXXC2r8Jy/UeO7bwf3
	 1+wdi0jmohuO8HGKbOQ1KVWX1yud7G2a7K7sgYE4=
Date: Thu, 10 Dec 2026 14:40:52 -0800
To: mm-commits@vger.kernel.org,vgoyal@redhat.com,vbabka@kernel.org,
	usama.anjum@arm.com,stefanha@redhat.com,shuah@kernel.org,rppt@kernel.org,
	nao.horiguchi@gmail.com,miklos@szeredi.hu,mhocko@suse.com,
	lylin1023@gmail.com,linmiaohe@huawei.com,liam@infradead.org,
	konishi.ryusuke@gmail.com,gmaglione@redhat.com,eperezma@redhat.com,
	david@kernel.org,amir73il@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup.patch removed from -mm tree
Message-Id: <20261210224052.CEE3E1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftest/mm/memory-failure: keep page-cache files linked until cleanup
has been removed from the -mm tree.  Its filename was
     selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftest/mm/memory-failure: keep page-cache files linked until cleanup
Date: Sun, 22 Nov 2026 20:36:33 -0800

The page-cache tests unlink their files immediately after open.  On CIFS
and 9p, fstatfs() on the resulting descriptor fails with ENOENT, so all
four page-cache cases skip without testing the filesystem.  Keeping the
file linked only through fstatfs() is insufficient: 9p also rejects the
ftruncate() after hard poisoning if the file has already been unlinked.

Keep each file linked until the test completes.  Unlink it before close()
so a failed close assertion cannot leave the name for a later case.  Also
remove it on the unsupported-filesystem, NILFS2 and mmap() skip paths.

[akpm@linux-foundation.org: fix sashiko thing]
	Closes: https://sashiko.dev/#/patchset/1c93b263b19d4465899bb81efd62bcb3.1@linux-foundation.org?part=4
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Miaohe Lin <linmiaohe@huawei.com>
Cc: Kurt Lin <lylin1023@gmail.com>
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

 tools/testing/selftests/mm/memory-failure.c |   28 +++++++++++++-----
 1 file changed, 21 insertions(+), 7 deletions(-)

--- a/tools/testing/selftests/mm/memory-failure.c~selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup
+++ a/tools/testing/selftests/mm/memory-failure.c
@@ -221,6 +221,9 @@ static void cleanup(struct __test_metada
 
 FIXTURE_TEARDOWN(memory_failure)
 {
+	truncate("./dirty-page-cache-test-file", 0);
+	unlink("./clean-page-cache-test-file");
+	unlink("./dirty-page-cache-test-file");
 	/*
 	 * Injection may poison the page before failing or delivering SIGBUS, so
 	 * clean up after every injection attempt.
@@ -266,10 +269,8 @@ static int prepare_file(const char *fnam
 	int fd;
 
 	fd = open(fname, O_RDWR | O_CREAT, 0664);
-	if (fd >= 0) {
-		unlink(fname);
+	if (fd >= 0)
 		ftruncate(fd, size);
-	}
 	return fd;
 }
 
@@ -329,20 +330,25 @@ TEST_F(memory_failure, clean_pagecache)
 	char *addr;
 	int ret;
 	int fs_type;
+	const char *fname = "./clean-page-cache-test-file";
 
-	fd = prepare_file("./clean-page-cache-test-file", self->page_size);
+	fd = prepare_file(fname, self->page_size);
 	if (fd < 0)
 		SKIP(return, "failed to open test file.\n");
 	fs_type = get_fs_type(fd);
 	if (!fs_has_backing_store(fs_type)) {
+		unlink(fname);
 		close(fd);
 		SKIP(return, "unsupported filesystem :%x\n", fs_type);
 	}
 
 	addr = mmap(0, self->page_size, PROT_READ | PROT_WRITE,
 		    MAP_SHARED, fd, 0);
-	if (addr == MAP_FAILED)
+	if (addr == MAP_FAILED) {
+		unlink(fname);
+		close(fd);
 		SKIP(return, "mmap failed, not enough memory.\n");
+	}
 	memset(addr, 0xce, self->page_size);
 	fsync(fd);
 
@@ -362,6 +368,7 @@ TEST_F(memory_failure, clean_pagecache)
 
 	ASSERT_EQ(munmap(addr, self->page_size), 0);
 
+	unlink(fname);
 	ASSERT_EQ(close(fd), 0);
 }
 
@@ -371,12 +378,14 @@ TEST_F(memory_failure, dirty_pagecache)
 	char *addr;
 	int ret;
 	int fs_type;
+	const char *fname = "./dirty-page-cache-test-file";
 
-	fd = prepare_file("./dirty-page-cache-test-file", self->page_size);
+	fd = prepare_file(fname, self->page_size);
 	if (fd < 0)
 		SKIP(return, "failed to open test file.\n");
 	fs_type = get_fs_type(fd);
 	if (!fs_has_backing_store(fs_type)) {
+		unlink(fname);
 		close(fd);
 		SKIP(return, "unsupported filesystem :%x\n", fs_type);
 	}
@@ -385,14 +394,18 @@ TEST_F(memory_failure, dirty_pagecache)
 	 * Remove this skip when its fsync() reports poisoned dirty data.
 	 */
 	if (fs_type == NILFS_SUPER_MAGIC && variant->type == MADV_HARD) {
+		unlink(fname);
 		close(fd);
 		SKIP(return, "nilfs2 fsync() does not report poisoned dirty data\n");
 	}
 
 	addr = mmap(0, self->page_size, PROT_READ | PROT_WRITE,
 		    MAP_SHARED, fd, 0);
-	if (addr == MAP_FAILED)
+	if (addr == MAP_FAILED) {
+		unlink(fname);
+		close(fd);
 		SKIP(return, "mmap failed, not enough memory.\n");
+	}
 	memset(addr, 0xce, self->page_size);
 
 	prepare(_metadata, self, addr);
@@ -423,6 +436,7 @@ TEST_F(memory_failure, dirty_pagecache)
 		ASSERT_EQ(ftruncate(fd, 0), 0);
 	}
 
+	unlink(fname);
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

