Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942459;
	b=tsTJW2fcRLD9PWAqYkgKCB4DCp6K3yKHRC49VIyicuwKxSVzZjuLhS6saAC4mQCtbGsL
	 SaHbAhD1DHaRH89dybq4/cWBaxm7q3xQM0A+A+lScYUGyjYrQJyrbU9nBE/EuQeAm/PXm
	 p2X9K7A9Ic7V5ycM2KbxXoHf+CY0ACRUZkrfh7gVq4xyp3bvtB8POAVWh6iyA5IboPVqu
	 rKkYulMzxjHEBYqpezihsCDITsweE0DvHhOOpzbnuP7r5D1hoJo4NvWfRkivPjiwqRYtd
	 UX9XVphK8EeTkd2piHddPd+GYFkclghoRRn4gjemnYLKyAAxG95mAwOOgfUuoclJB/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942459;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=jyGixyn9Qr5eEUwatSOdMV91RECfARiYnEtM0BglXMs=;
	b=051Fl/uT9MbuRL0gN5O0XnA9CC08tzso3EtYYesjSvKWYVaehhIt+e1Iox6Upo0d/Xn5
	 xc0B1MT+AX7TUGo0NFI35G1jkxkwVU60Zlj3vWQ+e4oOllajjGX7C65+Dp2tsxtFOJKtu
	 M33RBAMF/T+pdZ2kKhqrpssrqbVlO3mSDrNSAuTz9guaj8YC3bPGfRSBGTHVNNyJG1rid
	 I1Cg/wJuE/gid3OLuCEmwLqymmm4YskW5ZOly7PMg0aGyGYNiYbXK0mh2/dJnfMRx6joq
	 g+gVDN6SXOtjD8QL+6mg22/0Kf9QRreMOyUGH2QBbsNOUwaqTuMmV+aD0u2Ad8hc5Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iifSge5z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9561606A329
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iifSge5z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8AF01F0092B;
	Thu, 10 Dec 2026 22:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942458;
	bh=jyGixyn9Qr5eEUwatSOdMV91RECfARiYnEtM0BglXMs=;
	h=Date:To:From:Subject;
	b=iifSge5zMZd9t3o3EUHgEzY3IHo/KAT1TtFLjTmukVCk0cIU+cd6vFWgFDLn80bEE
	 rk6ar2XQmqrSlV4rtf5nnhBr1UjJp6aQY3BOnWYiOxJtIB5Y9xkDRgA1Idfnvekq2u
	 1WaQomhvEawkNh8ByYd0h3graYwiaeHZz7Itthk4=
Date: Thu, 10 Dec 2026 14:40:58 -0800
To: mm-commits@vger.kernel.org,vgoyal@redhat.com,vbabka@kernel.org,
	usama.anjum@arm.com,stefanha@redhat.com,shuah@kernel.org,rppt@kernel.org,
	nao.horiguchi@gmail.com,miklos@szeredi.hu,mhocko@suse.com,
	lylin1023@gmail.com,linmiaohe@huawei.com,liam@infradead.org,
	konishi.ryusuke@gmail.com,gmaglione@redhat.com,eperezma@redhat.com,
	david@kernel.org,amir73il@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] selftests-mm-memory-failure-accept-eio-from-close-after-poisoning-dirty-data.patch removed from -mm tree
Message-Id: <20261210224058.B8AF01F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm/memory-failure: accept EIO from close after poisoning dirty data
has been removed from the -mm tree.  Its filename was
     selftests-mm-memory-failure-accept-eio-from-close-after-poisoning-dirty-data.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/mm/memory-failure: accept EIO from close after poisoning dirty data
Date: Mon, 23 Nov 2026 19:38:37 -0800

On overlayfs with a virtiofs upper, poisoning a dirty page makes fsync()
return -EIO as expected. close() can return -EIO again after ftruncate()
removes the poisoned page. The selftest currently fails because it requires
close() to return zero after fsync() has reported the error.

Accept a second -EIO from close() only in the hard-poison dirty-page test,
where fsync() has already been checked for -EIO. Continue to reject other
close() errors. With the virtiofs export owned by the daemon's UID and GID,
all ten overlayfs tests pass with no skips; before this change the dirty
hard-poison case failed at close().

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Miaohe Lin <linmiaohe@huawei.com>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>
Cc: Amir Goldstein <amir73il@gmail.com>
Cc: German Maglione <gmaglione@redhat.com>
Cc: Vivek Goyal <vgoyal@redhat.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Eugenio Pérez <eperezma@redhat.com>
Cc: Kurt Lin <lylin1023@gmail.com>
Cc: Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: Ryusuke Konishi <konishi.ryusuke@gmail.com>

 tools/testing/selftests/mm/memory-failure.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/tools/testing/selftests/mm/memory-failure.c~selftests-mm-memory-failure-accept-eio-from-close-after-poisoning-dirty-data
+++ a/tools/testing/selftests/mm/memory-failure.c
@@ -471,8 +471,14 @@ TEST_F(memory_failure, dirty_pagecache)
 	 * fails. Close while the file is still linked. Remove the name
 	 * before checking the result so a failed close cannot leave a file
 	 * for the next test.
+	 *
+	 * With a virtiofs upper, overlayfs can also report -EIO from close()
+	 * after fsync() has reported the poisoned dirty page. Accept this
+	 * second error only for the hard-poison test and only if it is -EIO.
 	 */
 	ret = close(fd);
+	if (ret < 0 && variant->type == MADV_HARD)
+		ret = errno == EIO ? 0 : ret;
 	unlink(fname);
 	ASSERT_EQ(ret, 0);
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

