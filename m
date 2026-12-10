Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942457;
	b=cNlgpvdV9CJBkJIX7Y0cFCB7TyUOwcDT8DNvt3dvMd5BpVIAEV1/To004N7KSJbA92cz
	 UX9e+ZiEnp05YT+TGJLs14weCI4uT0UFgnCo0nOn7FJ5UEkfPgJNsk5Nmtb67P48uX299
	 vcQiK8yy86WY+u5ENdqndgOE964VqDMl8vavC+ySppv2XTTxa4KJPPb7RkZCUHToq9/fF
	 hT/AMfUTVHOTmqW4M2tkKBzSpMnxYR0ejX0FRHLr+N59KBUMcL5oBzhS9ja82XARgQVgu
	 5RZJLxjf9L2duw6hf0uR7hA1bLw4qaD+wLalxpAaXiulvfhhPwYaNVeQS/ixW/65A8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942457;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=cmbaP+qUEVNiwnkVWixpKnMl2X1l/j5l5k7JdgizjD0=;
	b=pvLbEPEYXHsm8ixOPKBjUV8tTK7b/r5H3OLyCVHq4qqzLrknYAImf40A0ZqtPhoaBmfE
	 4XJGPpTyZNEmKtTN+bG1Fl0uXRbEspcum+kPaPBlx7iNL/Ogv4Z6EAf3pnB+8XvJByyPB
	 VeL/X87TTSgUwQgwHHFxP7x2PeCj3uBeZVMd4e+QrFJsxvGK6Rp356fgbyUXxPS3islDt
	 7/j/yWssBYxTC0jn3tFfHT9VTmQvqCs3mw1O6DyMbO4ZeIvUQ2YtQDPcch2g8xT4FVIEU
	 fJX6wnOrypO1VNysn4KJfBThADwm4f62jPPoW5dITPUjoSNJXjUxiPPoaJlIXnxDVRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="dssrYtz/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDA6606A32D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dssrYtz/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87F721F0092B;
	Thu, 10 Dec 2026 22:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942457;
	bh=cmbaP+qUEVNiwnkVWixpKnMl2X1l/j5l5k7JdgizjD0=;
	h=Date:To:From:Subject;
	b=dssrYtz/youfxSNpFXt+50zNeptNcAg7mnAckpqCFgY9Vzrn8W+c5uxKx+t59Pkfb
	 M9/lFj8/8an3eMNXJ+EFF3HXaDFL0qzhuv+9LAijWyeauU5l2F1RJT54ApmzZUBqeH
	 97D5gJ2mIhI7JMgMEce3gGq3oK8OIx6lG6nO0klw=
Date: Thu, 10 Dec 2026 14:40:57 -0800
To: mm-commits@vger.kernel.org,vgoyal@redhat.com,vbabka@kernel.org,
	usama.anjum@arm.com,stefanha@redhat.com,shuah@kernel.org,rppt@kernel.org,
	nao.horiguchi@gmail.com,miklos@szeredi.hu,mhocko@suse.com,
	lylin1023@gmail.com,linmiaohe@huawei.com,liam@infradead.org,
	konishi.ryusuke@gmail.com,gmaglione@redhat.com,eperezma@redhat.com,
	david@kernel.org,amir73il@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] selftests-mm-memory-failure-write-the-whole-page-cache-test-file-for-omfs.patch removed from -mm tree
Message-Id: <20261210224057.87F721F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm/memory-failure: write the whole page-cache test file for OMFS
has been removed from the -mm tree.  Its filename was
     selftests-mm-memory-failure-write-the-whole-page-cache-test-file-for-omfs.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/mm/memory-failure: write the whole page-cache test file for OMFS
Date: Mon, 23 Nov 2026 10:46:15 -0800

"selftests/mm/memory-failure: extend page-cache test files with pwrite()"
grows the page-cache test file by writing one byte at the end.  That works
on HPFS, but leaves a hole on OMFS, whose extent allocation does not
support holes.  After a mapped write and fsync(), the file still has the
expected contents in cache.  On remount, 2048 of its 4096 bytes have
changed, so the hard-clean-page test fails when poisoning drops the cached
page and rereads the file.

Write a full page of zeroes from offset zero. This still grows the file
on HPFS and allocates all its blocks on OMFS before the test maps it.
Check the write and clean up on failure as before. In a diagnostic OMFS
guest, the test passed 9 of 10 cases with fix-5 and 10 of 10 with the
full-page write.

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

 tools/testing/selftests/mm/memory-failure.c |   25 +++++++++++++-----
 1 file changed, 19 insertions(+), 6 deletions(-)

--- a/tools/testing/selftests/mm/memory-failure.c~selftests-mm-memory-failure-write-the-whole-page-cache-test-file-for-omfs
+++ a/tools/testing/selftests/mm/memory-failure.c
@@ -17,6 +17,7 @@
 #include <sys/vfs.h>
 #include <linux/magic.h>
 #include <errno.h>
+#include <stdlib.h>
 
 #include "vm_util.h"
 
@@ -267,18 +268,30 @@ TEST_F(memory_failure, anon)
 static int prepare_file(const char *fname, unsigned long size)
 {
 	int fd;
+	char *zeros;
+	ssize_t written;
 
 	fd = open(fname, O_RDWR | O_CREAT | O_TRUNC, 0664);
 	if (fd < 0)
 		return fd;
 
-	/* HPFS cannot grow files with ftruncate(). */
-	if (pwrite(fd, "\0", 1, size - 1) != 1) {
-		close(fd);
-		unlink(fname);
-		return -1;
-	}
+	/*
+	 * HPFS cannot grow files with ftruncate(), and OMFS does not support
+	 * holes. Write the whole page so OMFS allocates its blocks before
+	 * mmap(). A write of only the last byte loses data after eviction.
+	 */
+	zeros = calloc(size, 1);
+	if (!zeros)
+		goto failed;
+	written = pwrite(fd, zeros, size, 0);
+	free(zeros);
+	if (written != (ssize_t)size)
+		goto failed;
 	return fd;
+failed:
+	close(fd);
+	unlink(fname);
+	return -1;
 }
 
 static int prepare_shmem(const char *fname, unsigned long size)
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

