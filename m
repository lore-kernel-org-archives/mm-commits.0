Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689421;
	b=Yr20iKTdsYFKxkHYjWThwVTDIuH3A1SIcMj0uG8Z6yo3dLaD+W5hTlOAr3v2qYXrjiPl
	 y2967pQVJf5DnyIVFOAX2X0KWm/zrytbzMtUTSAqUwopv8V/vezMXTiFh5T59MeQrrJSA
	 KQg8wZAIWJLwuYvxdTULQL2p3NItagpV+NZ9wbJ76DrZNnxTeqs/k+Oxv3ukdfegDDxg5
	 nI5dnl8w2aoBffepz5ELcBIXk0MzHIl6Abr0LDrr40LEC7JaO0CHnALurND4ypsB9nEMQ
	 iQWTYPB9fYIc08WAlKEBtOfM5+0nlmi0NESVJZL2TS63ptwyLCZ+2BfMBa5QiCZID6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689421;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=IbHAWPmXHZZkiBdxpmZFbMQNj6wC7qaWvSZhwBIPSaw=;
	b=u7WDCM2ABOTIz4SbcWrkbpBf3YRHiv+x01Ie60Oa5eZIkjdFu/REormzi8sQjVm5M4ZK
	 fwi78rkz4UTSGBkZ2T/csKlg3l9+eJaCkE01nhsYhk0VmgmaVS1xsMjU/VJIlnS3iNVn2
	 0c2ry5L6aZuWE0D4oXbiiLyrMBw+qNFDaMlWRgCJD9G2oVEygAe8FnSe5rzfGiTj8zv/k
	 Re33D6DfRx5eHV7pPk57dne1Ip6RQYCpMT+wChqhJ2iJoMYY1IAa/YlkDDCx9okmL/zg7
	 oA/83xpu8gZiBFAF5eirRjzqwkjaFoykixLztCh8pknsgLsSWvy85zKArIvXKtEmx1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PC7YrcPM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D8D606A32F
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 00:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PC7YrcPM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D932E1F00A12;
	Tue,  8 Dec 2026 00:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796689420;
	bh=IbHAWPmXHZZkiBdxpmZFbMQNj6wC7qaWvSZhwBIPSaw=;
	h=Date:To:From:Subject;
	b=PC7YrcPMSG3iIohQHff5mEs/ASOiGzkhqaND549VupLFqrMr+0XYHOqbrKnPkFW0D
	 HeIMdBadk+2ldzjODCnWHLHKgTgiBmPtb2dp2PGUZksCwTrsaBqUPCLAAHT1iz2tNg
	 mbaYMO/UxPHpIqQTt423gQFHp+1TB04Omi+GPJWo=
Date: Mon, 07 Dec 2026 16:23:40 -0800
To: mm-commits@vger.kernel.org,vgoyal@redhat.com,vbabka@kernel.org,
	usama.anjum@arm.com,stefanha@redhat.com,shuah@kernel.org,rppt@kernel.org,
	nao.horiguchi@gmail.com,miklos@szeredi.hu,mhocko@suse.com,
	lylin1023@gmail.com,linmiaohe@huawei.com,liam@infradead.org,
	konishi.ryusuke@gmail.com,gmaglione@redhat.com,eperezma@redhat.com,
	david@kernel.org,amir73il@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup-fix.patch removed from -mm tree
Message-Id: <20261208002340.D932E1F00A12@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm/memory-failure: clean up page-cache files after failed assertions
has been removed from the -mm tree.  Its filename was
     selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup-fix.patch

This patch was dropped because it was folded into selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/mm/memory-failure: clean up page-cache files after failed assertions
Date: Sun, 29 Nov 2026 00:06:39 -0800

An assertion failure in either page-cache test skips its normal unlink.
The dirty test can also leave a poisoned folio in the file, so teardown's
unpoison_memory() fails and the next test reuses that file.

Truncate the dirty file while it is still linked, then remove both test
files in fixture teardown.  After a successful test these calls have no
effect because the files have already been removed.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/1c93b263b19d4465899bb81efd62bcb3.1@linux-foundation.org?part=4
Cc: Kurt Lin <lylin1023@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Muhammad Usama Anjum <usama.anjum@arm.com>

 tools/testing/selftests/mm/memory-failure.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/tools/testing/selftests/mm/memory-failure.c~selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup-fix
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
selftests-mincore-test-swapped-out-large-tmpfs-folios.patch
fix-v3.patch
ipc-msg-clamp-negative-msg_info-usage-counts.patch
squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

