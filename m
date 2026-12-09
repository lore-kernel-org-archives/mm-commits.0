Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801179;
	b=hIoiDAeVib8HImRGZsnauJWUiBDphzdFGmodN6EILvoBFvaChbY/JGRbohz9ce3iO7hr
	 Exp4RGF9PnQPKzneF6nVhH6Sr75XWNBWaZmRKGq2kHkq9kzqglrtsMFZCTBUSPoA05eLE
	 GERhH9LQ3YCOemyGlbZQsvOXeIERBWhxaJ6qWUdcs1ufrWJPzrfivh3IecsC40OJWrg4m
	 A7y1Sk8Zj9qxOnkBWPsRiuYvzFH+ye9sBu4/LGTfcKejEJBm6iOfB1l6io/Rb5w6F1SaX
	 RxCTzJiZAOvszC0lcJnLkaUV1IogZTJABSzdkqnhyk0xwe1LuYmq1lKDUIPj/YvVf/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801179;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=5HjOIUu7FMZO3kLq69qEF/6m+jYlfzt+LnXCj23gKfE=;
	b=25KBKGQs3EfdKgdQ10Cz4f0QISWHCj8PfmnwDfawKvlTxYIULwoo7DvNIcclfigr2TE2
	 7HYZiS+SdEuhLuBU5dSjpFEzNZJZ7FfCgoa1dxPfqLMl8xxjz2gYe1JuMTy/87sHsUdel
	 XY6MqUZeKqfgkFn7hjEKw0tATx/grceWMf2d9RdXKpBnJp99iHKHWlxe3f9/VIJoH7sg6
	 7C26Sif/jLX61C34sead8A3CqsjxU54SA5qVT60dnIQIA3M4ZCtl0tND8S3x9egk1pW1k
	 ZzEF+Ow4j1zjAapJ/9OuqqbSkXt479OxMpwi9/r7VpVsyc8SBiRt6Jh0ZBsA/GEWpeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=z7rAM39J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFE5606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 07:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=z7rAM39J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33FCA1F0092B;
	Wed,  9 Dec 2026 07:26:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796801179;
	bh=5HjOIUu7FMZO3kLq69qEF/6m+jYlfzt+LnXCj23gKfE=;
	h=Date:To:From:Subject;
	b=z7rAM39JLnUVu1LyLgNEbFL6kNGJg+3OzXpLcI/j5JrsMsJBqdSaoKXf9ckByLW8E
	 diXbhqzZokY57zg5n7Tn7lnmchcpYV+nWhPZcNY9sUly3AsoEBrHtJMFoGCcGak4FB
	 wp6nlkY1+IGxHpWBFYH/Np0rek6a7SWPrjeSJnFs=
Date: Tue, 08 Dec 2026 23:26:18 -0800
To: mm-commits@vger.kernel.org,phillip@squashfs.org.uk,
	ngocthang2710.1999@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix.patch removed from -mm tree
Message-Id: <20261209072619.33FCA1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix
has been removed from the -mm tree.  Its filename was
     squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix.patch

This patch was dropped because it was folded into squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix
Date: Sat Nov  7 05:37:42 PM PST 2026

build fix

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Cc: Phillip Lougher <phillip@squashfs.org.uk>

 fs/squashfs/file_direct.c |    1 -
 1 file changed, 1 deletion(-)

--- a/fs/squashfs/file_direct.c~squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails-fix
+++ a/fs/squashfs/file_direct.c
@@ -118,7 +118,6 @@ mark_errored:
 		put_page(page[i]);
 	}
 
-out:
 	kfree(page);
 	return res;
 }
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
mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
mm-hugetlb-preserve-hpage_resv_unmapped-across-vma-splits-and-mremap-fix.patch
ipc-msg-clamp-negative-msg_info-usage-counts.patch
squashfs-fix-leaked-page-locks-when-page-actor-allocation-fails.patch
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
lib-tests-add-kunit-test-for-nested-objpool-pushes-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

