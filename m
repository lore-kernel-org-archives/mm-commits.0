Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755899;
	b=ADk/YKWWRvChyE14yWFgGUM18/lL8iparVeXe95GH7fmARVM4G8gaTEhZbiky/vr2Q5J
	 aKw5XVYhtg++ulxZ6H9JmXvieFFnG1u1RiW7M3dRpzNnhDmkOseC1ByyoheDypvp5Hy1f
	 GgZkDxPrIOvRU1D48shKofbd5WnbjUOrKnhIaxVrnPad/0E8X+oskxli1P8uBfaHiVyRl
	 mKLY0wTKyY3TKjcJtCnGzYxEVYnyl0RSCkURFBi7uS42SlK1+gh4kWKmU8w0HAPpM3f3J
	 v8FtsRDT7IR9LDYmpk7/2VAwOto4ezTrbwkTqampuSYzCGzAlhaKcPGhztlXN7uYdbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755899;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=L7/trk61B79+xJl9QoUkATD/JLwxcb3Bq+Oog+KsRzk=;
	b=V4Qg/Es3nz+h21+uyWEH/D1CYETdriweVSxE5X+NuFhQkI7UyAT8KfJyM2VE8FENaGJg
	 VErJCx2HeG0XcM2MVVd3CvyF5LJrqSLtrFgBpt4JcSUC3s+BUf+OKhvY+Pf6Kqcfha5D9
	 O812nncfz1Z2O4ZjYcfFlA0SeAu4YazGuiT3oNXHbrSYRq9CWWGGgm3j1S2m1EjLeHhw3
	 xD782HvTDlssPw1MB8PFcQ4qeZzJbdP2TV+pqXrQ4kXONK3fZrWoH/NLmzEtUUzr5THjz
	 Bm98L5UtzCcih9G2VAg4rVoQ5i6t/RSvzf5Li89DUxt8WXt3xVt8UhslwmQQy1BYBhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="aDD/9yF+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AAF606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 18:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aDD/9yF+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CB621F0092B;
	Tue,  8 Dec 2026 18:51:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796755899;
	bh=L7/trk61B79+xJl9QoUkATD/JLwxcb3Bq+Oog+KsRzk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=aDD/9yF+glkJ/qUP9yLWFiOMMWj4zgkYwY3oGDDrWfB5cpQexz7KSFFW8z8SsUTk7
	 SzrKmZCz1yPHMDXjoVW/M839kNWiT/bE3fXwJUa+/hlC53q+EYLTUJg6zuzk45aErU
	 B+TjqIEA10wQ4V1iufcDZNCqJAiN7miVsRDzZFIY=
Date: Tue, 08 Dec 2026 10:51:38 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,rppt@kernel.org,
	peterx@redhat.com,david@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-4-308ce557a7b6@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-4-308ce557a7b6@kernel.org>
Subject: [to-be-updated] selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix.patch removed from -mm tree
Message-Id: <20261208185139.3CB621F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: release partial hugetlb area on allocation failure
has been removed from the -mm tree.  Its filename was
     selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix.patch

This patch was dropped because an updated version will be issued

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/mm: release partial hugetlb area on allocation failure
Date: Sat, 05 Dec 2026 08:53:51 -0800

hugetlb_allocate_area() creates a memfd before mapping the test area.  If
the first mmap() fails, the memfd stays open.  If mapping a shared alias
fails, the first area also remains mapped.  An error allocating the source
area returns directly from uffd_test_ctx_init(), bypassing the cleanup
added by the preceding patch.  A skipped test can therefore leave huge
pages reserved for later tests.

Close the memfd on both failures, unmap the first area when its alias
fails, and enter err_unmap_src for source allocation errors.  Preserve the
original errno across cleanup.

Fault injection of the alias mmap() left one live mapping before this
change and none afterward.  The first mmap() failure and subsequent normal
cases were also checked.  The userfaultfd selftests passed 122/122 with
CONFIG_USERFAULTFD=y, CONFIG_HUGETLB_PAGE=y and CONFIG_HUGETLBFS=y. 
CONFIG_CPA_DEBUG was disabled in the test kernel.

Link: https://lore.kernel.org/r/20261203-fixes-uffd-sashiko-v2-4-308ce557a7b6@kernel.org
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Suren Baghdasaryan <surenb@google.com>

 tools/testing/selftests/mm/uffd-common.c |   16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

--- a/tools/testing/selftests/mm/uffd-common.c~selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix
+++ a/tools/testing/selftests/mm/uffd-common.c
@@ -90,21 +90,29 @@ static int hugetlb_allocate_area(uffd_gl
 	void *area_alias = NULL;
 	char **alloc_area_alias;
 	int mem_fd = uffd_mem_fd_create(size * 2, true);
+	int ret;
 
 	*alloc_area = mmap(NULL, size, PROT_READ | PROT_WRITE,
 			   (gopts->map_shared ? MAP_SHARED : MAP_PRIVATE) |
 			   (is_src ? 0 : MAP_NORESERVE),
 			   mem_fd, offset);
 	if (*alloc_area == MAP_FAILED) {
+		ret = -errno;
 		*alloc_area = NULL;
-		return -errno;
+		close(mem_fd);
+		return ret;
 	}
 
 	if (gopts->map_shared) {
 		area_alias = mmap(NULL, size, PROT_READ | PROT_WRITE,
 				  MAP_SHARED, mem_fd, offset);
-		if (area_alias == MAP_FAILED)
-			return -errno;
+		if (area_alias == MAP_FAILED) {
+			ret = -errno;
+			munmap(*alloc_area, size);
+			*alloc_area = NULL;
+			close(mem_fd);
+			return ret;
+		}
 	}
 
 	if (is_src) {
@@ -341,7 +349,7 @@ int uffd_test_ctx_init(uffd_global_test_
 	if (ret) {
 		if (errmsg)
 			*errmsg = "memory allocation failed";
-		return ret;
+		goto err_unmap_src;
 	}
 
 	ret = uffd_test_ops->allocate_area(gopts, (void **) &gopts->area_dst, false);
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

selftests-mm-check-that-fsync-reports-hard-poisoned-dirty-page-cache.patch
selftests-mm-memory-failure-truncate-poisoned-fuse-page-cache-before-teardown.patch
selftests-mm-memory-failure-skip-poisoned-dirty-page-cache-on-nilfs2.patch
selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup.patch
selftests-mm-memory-failure-skip-hard-dirty-page-cache-test-on-cephfs.patch
selftests-mm-memory-failure-close-dirty-page-cache-files-before-unlinking-them.patch
selftests-mm-memory-failure-extend-page-cache-test-files-with-pwrite.patch
selftests-mm-memory-failure-write-the-whole-page-cache-test-file-for-omfs.patch
selftests-mm-memory-failure-accept-eio-from-close-after-poisoning-dirty-data.patch
selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch
lib-test_hmm-serialize-chunk-removal-with-migration.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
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

