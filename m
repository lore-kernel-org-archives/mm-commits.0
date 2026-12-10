Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942455;
	b=q04EjDbCj7KobVLqHU4rko/SVI51F3X3y1JNjS7UFiWwD2ZX7ugU97jjopgQTd6N/zm1
	 chu5hZvRyF+v2uHXo7ZXZfJJoNW6StlbXFbk6HTKkCwsz8YCWzJkTKk0BT+VcE6Fae9j7
	 ZnYkOQdTQpQUNxvanXuaMLCQkLDLlD8BdTMxVCE5iLvUyV+dIIr7Cf2lc8JfN1+9QXLtk
	 UeYGpQSBNp0qRlBmXD3zFAxORAoZ1nvtjN0IZ61j5AlCP6o9tfKI14hxU2qme2fYxQ1OL
	 OLOe0eakyaEv3KvZYK1h0N4k4D4shgGUPXCBppm58+KCiB7BM5CcRj4gj66M8KN167Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942455;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=rnZMA02opxXWybC9iRAAcp3DSaMhRImgdIm3AKIvxl0=;
	b=L3RDwM5ufw4B71RSNqDvMMEJJ1pCw7X5XoUwsj8CRTV4kDXzAQuj4jPyIyP6S2AMBUIE
	 7IaQx05cwZtE0rcOoWgp9P6RPOOansjZYvp6C/iyBVLKfo+mHjq6gx+c+OqgVXtaE8RJy
	 W4zcYtQ9WkBtp0LwTotu/RLX/N4KzCVqqswPTjDtSYfHcF1s/b7LisbeCxSbEae2rEWHe
	 Jl/SEKWY5S+N8TI7dr2qnp5A778o13YC7BLrfeS+zAVZWkxQ/g97NxkctDnQWYNuh+rOz
	 CqDuv/O0zUgnBF0XaYmEo/u5WmIWx61NRobZcniY3enked7XLfNUyiwE7HXpdMi07Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nBzbm1NW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D20606A32D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nBzbm1NW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 325361F00936;
	Thu, 10 Dec 2026 22:40:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942455;
	bh=rnZMA02opxXWybC9iRAAcp3DSaMhRImgdIm3AKIvxl0=;
	h=Date:To:From:Subject;
	b=nBzbm1NWUW/Edp4rVNQLDkGuRoRkfrHmpcNd5mpeskIA2gLQoQSwsR6T2bMBNuyUh
	 SXn8DwOkRKpep5tl5r6qFLp5ebUDtLAlQWsQPnkAPjIo+l3n1LPD4IL9wGVPEp+IKB
	 ub/qkFHO6gaklpCsjgvPCnZkJ8735ATUTfWtQEyY=
Date: Thu, 10 Dec 2026 14:40:54 -0800
To: mm-commits@vger.kernel.org,vgoyal@redhat.com,vbabka@kernel.org,
	usama.anjum@arm.com,stefanha@redhat.com,shuah@kernel.org,rppt@kernel.org,
	nao.horiguchi@gmail.com,miklos@szeredi.hu,mhocko@suse.com,
	lylin1023@gmail.com,linmiaohe@huawei.com,liam@infradead.org,
	konishi.ryusuke@gmail.com,gmaglione@redhat.com,eperezma@redhat.com,
	david@kernel.org,amir73il@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] selftests-mm-memory-failure-close-dirty-page-cache-files-before-unlinking-them.patch removed from -mm tree
Message-Id: <20261210224055.325361F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm/memory-failure: close dirty page-cache files before unlinking them
has been removed from the -mm tree.  Its filename was
     selftests-mm-memory-failure-close-dirty-page-cache-files-before-unlinking-them.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/mm/memory-failure: close dirty page-cache files before unlinking them
Date: Mon, 23 Nov 2026 08:50:00 -0800

OrangeFS writes dirty page-cache data from close(). In the soft-offline
case, unlinking the file first removes its server-side handle. Writeback
then returns -ENOENT, which makes close() fail even though soft offlining
itself succeeded. The hard-poison case avoids this because it truncates
the file before closing it.

Close the file while it is still linked. Save the close() return value
and unlink before asserting so a failed close does not leave the file
behind for the next test.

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

 tools/testing/selftests/mm/memory-failure.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

--- a/tools/testing/selftests/mm/memory-failure.c~selftests-mm-memory-failure-close-dirty-page-cache-files-before-unlinking-them
+++ a/tools/testing/selftests/mm/memory-failure.c
@@ -445,8 +445,16 @@ TEST_F(memory_failure, dirty_pagecache)
 		ASSERT_EQ(ftruncate(fd, 0), 0);
 	}
 
+	/*
+	 * OrangeFS writes dirty pages from close(). Unlinking first removes
+	 * the server's file handle, so writeback returns -ENOENT and close()
+	 * fails. Close while the file is still linked. Remove the name
+	 * before checking the result so a failed close cannot leave a file
+	 * for the next test.
+	 */
+	ret = close(fd);
 	unlink(fname);
-	ASSERT_EQ(close(fd), 0);
+	ASSERT_EQ(ret, 0);
 }
 
 TEST_F(memory_failure, dirty_shmem)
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

