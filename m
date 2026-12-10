Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942451;
	b=VjWB2tAQZRsQJdGWNzVelkDoBwI1BBfvxdXc/zROt/WrJA/yb5N6k0yLMgANnbeahF8V
	 CYRKIxGBsNMEwIEDIRL5zjEoupeNTEa6VGNVbuFAfmbwNC0+srRs2EyZHWoP9agtAcA9g
	 7BcnvSZA589KfMVTVRPVVBlOiO76XaqRmOc6O9IQyYPFcdIkqz/3D8fGgwNBVUAWqQZpC
	 zn98ZBe2t6HVbZXhdr0/Tg4LYhAO5oRoMTBcABZqCI8+63hXmdPR7xzyfr4wC7+jvD+td
	 8JIGHxw3NorvpdLO1OQXpOfKGVOHvMcI8Yl11kJ2X3onUd8eJJY49PPBSzCxOKYcx1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942451;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=KmiC/Eafr6GzPXU+xxXwMjrf/WDu6kjo3rvwSL83DH4=;
	b=iVC8cfbF/e9o0klEhVNsWtezZc0qJ02LALyMYVRsih0WkVpZhGe0fKZEmfgB+os4fasQ
	 UwoMGuADHjHcYrlFqZUuXAtVPy8Kvt+3oFVy6QOxvCiX0t7LuUWreQoF8OYLb0FKcySH4
	 CHnPs73k4UVYvgUgZnvlYIYIRBjqCTNyr6r3tKdk8SGUCac3wbVNQXwpbZLuW2UP84ikH
	 YuN8LgKB3hyKFAIfGWDOCFKKDHMQRSrCT2aN6Zvskv65fDPjQ7w/pdG0ISiqsjfsQJqWb
	 M4p5B3HsnXOi+QSt2Bb+qM/0q0f+zgBSFMSthBZXHnevz6DDY0xlKOZRJo0oxj+rc7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cV3wAN6M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AED606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cV3wAN6M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2BEE1F0092B;
	Thu, 10 Dec 2026 22:40:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942451;
	bh=KmiC/Eafr6GzPXU+xxXwMjrf/WDu6kjo3rvwSL83DH4=;
	h=Date:To:From:Subject;
	b=cV3wAN6M0IzwpgOZvhkYDMW2mm6S12jHgAQmy+WJANR+sEuS2JKxnTh4smjvDHYzC
	 ruKvtoMN9qHtWxR9PvMzFAefrdutXe8lmyIq9gfNyFSu9cuSJ/0ZdM7stGS+C1hpX3
	 CNuXqEG7zFC8S4d32wna3/1KBFgFUz4T3srKM7ws=
Date: Thu, 10 Dec 2026 14:40:51 -0800
To: mm-commits@vger.kernel.org,vgoyal@redhat.com,vbabka@kernel.org,
	usama.anjum@arm.com,stefanha@redhat.com,shuah@kernel.org,rppt@kernel.org,
	nao.horiguchi@gmail.com,miklos@szeredi.hu,mhocko@suse.com,
	lylin1023@gmail.com,linmiaohe@huawei.com,liam@infradead.org,
	konishi.ryusuke@gmail.com,gmaglione@redhat.com,eperezma@redhat.com,
	david@kernel.org,amir73il@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] selftests-mm-memory-failure-skip-poisoned-dirty-page-cache-on-nilfs2.patch removed from -mm tree
Message-Id: <20261210224051.A2BEE1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm/memory-failure: skip poisoned dirty page-cache on NILFS2
has been removed from the -mm tree.  Its filename was
     selftests-mm-memory-failure-skip-poisoned-dirty-page-cache-on-nilfs2.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/mm/memory-failure: skip poisoned dirty page-cache on NILFS2
Date: Mon, 23 Nov 2026 23:18:44 -0800

nilfs_sync_file() does not check the mapping error recorded when a dirty
page-cache page is hard-poisoned, so fsync() returns 0.  Skip only this
NILFS2 case until fsync() reports EIO.  The other NILFS2 page-cache tests
still run.  On NILFS2 under x86_64 QEMU, the combined selftest reported 9
passes and 1 skip.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Miaohe Lin <linmiaohe@huawei.com>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Cc: Amir Goldstein <amir73il@gmail.com>
Cc: Eugenio Pérez <eperezma@redhat.com>
Cc: German Maglione <gmaglione@redhat.com>
Cc: Kurt Lin <lylin1023@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>
Cc: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Vivek Goyal <vgoyal@redhat.com>

 tools/testing/selftests/mm/memory-failure.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/tools/testing/selftests/mm/memory-failure.c~selftests-mm-memory-failure-skip-poisoned-dirty-page-cache-on-nilfs2
+++ a/tools/testing/selftests/mm/memory-failure.c
@@ -380,6 +380,14 @@ TEST_F(memory_failure, dirty_pagecache)
 		close(fd);
 		SKIP(return, "unsupported filesystem :%x\n", fs_type);
 	}
+	/*
+	 * nilfs2 does not check the mapping error in nilfs_sync_file().
+	 * Remove this skip when its fsync() reports poisoned dirty data.
+	 */
+	if (fs_type == NILFS_SUPER_MAGIC && variant->type == MADV_HARD) {
+		close(fd);
+		SKIP(return, "nilfs2 fsync() does not report poisoned dirty data\n");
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

