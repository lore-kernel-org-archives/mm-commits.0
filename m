Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836926;
	b=QmeV3I+FQqSUm29EG5UpJwMGhURszBMcT7MCwcDH60g4Ayp0f7JWLaiq1J0Pf5NvIO7D
	 OJlayAkLvTtx9hau4x3Y3p/42/qLdipXoABX8NiWrieDTttP0qA1EET+MU2w9EPR+Mi+v
	 14rHvaO6UeaMOAnCIK+v7UU3tyoYcAQUko1BsyU36ehN10fdoSorbWLXVromPpmW4nXZJ
	 1Aq1mu5HEylNehSEwG62sKW+K5nw0rih0czkOIXgtTqJymZjz6e3/mP8vnt8xWgvJQCHh
	 Q02yjVDYkambMWDFfnENUZdzmI/2o91Kly/Z5VUcJoyVanjR0ssC2iaR92GrOizKyPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836926;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=TuPNNVpIskWwYe7eHinoyQ0wldAW8Mqs5XHS5K9ukqs=;
	b=JKp6Il+y/7T0yqpaJ/wBp0PBXXFMHzP3KOoIilXltxqX48aTUduTtZmbyaDQCt9I8D1H
	 cVeDB6YpjW4ThHtH0sUwM4sKp+p5zpH3tqI3USqTKJv0OYSdAbs/UaM4Yv6FR354j0KPX
	 fz8Wm58+V/yt/FjAH+ab+JSnOOYELep1IKzWpiZwwVY4fJtuDj4gbtN0OTckH/l28DFhN
	 s0gQXaiWYzg1GUyP62ftutnMAOZ6Lf4E74ihtpI5O80XWsXEEcOXiNBmegYfr7vMLdIl6
	 5Ea+iEz41m4ZqMf0rlEXYfVU3dnggv/+b8dM6vS0Ra62Xe9vzZIFNQ7PSUTMtJi4rGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mTTJTR1G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988BE606A682;
	Wed,  9 Dec 2026 17:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mTTJTR1G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 310A31F0092B;
	Wed,  9 Dec 2026 17:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836926;
	bh=TuPNNVpIskWwYe7eHinoyQ0wldAW8Mqs5XHS5K9ukqs=;
	h=Date:To:From:Subject;
	b=mTTJTR1Gg4kh2Iy9hUko01xb0+0b28zujf4xzFEpgzRQkTmpqkmX4dMH1GQhg5eA9
	 qq5vvI/Zgs1SqNWjpQdb+uw0E3E5PEkOW6WmKdXyhsKhV2zGaAYyopKYa0IwbHfIfB
	 2rxPo5QcCd9ge6X/HRXS/vYdR9dEiysUC3pZ0OOo=
Date: Wed, 09 Dec 2026 09:22:05 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,
	manfred@colorfullife.com,david.laight.linux@gmail.com,dave@stgolabs.net,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-nonmm-stable] ipc-msg-clamp-negative-msg_info-usage-counts.patch removed from -mm tree
Message-Id: <20261209172206.310A31F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ipc/msg: clamp negative MSG_INFO usage counts
has been removed from the -mm tree.  Its filename was
     ipc-msg-clamp-negative-msg_info-usage-counts.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: ipc/msg: clamp negative MSG_INFO usage counts
Date: Thu, 29 Oct 2026 01:43:24 +0000

MSG_INFO can report negative usage during ordinary queue traffic.  For
example, ipcs -q -u prints negative header counts and converts negative
byte counts into enormous unsigned used-space values.

percpu_counter_sum() can sample the sending CPU before an enqueue and the
receiving CPU after the matching dequeue, yielding a negative total. 
Clamp both counts to [0, INT_MAX] before converting to int.  The
statistics remain an approximate, non-atomic snapshot.

Fixes: 72d1e611082e ("ipc/msg: mitigate the lock contention with percpu counter")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: David Laight <david.laight.linux@gmail.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: Manfred Spraul <manfred@colorfullife.com>
Cc: <stable@vger.kernel.org>

 ipc/msg.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/ipc/msg.c~ipc-msg-clamp-negative-msg_info-usage-counts
+++ a/ipc/msg.c
@@ -504,10 +504,10 @@ static int msgctl_info(struct ipc_namesp
 	max_idx = ipc_get_maxidx(&msg_ids(ns));
 	up_read(&msg_ids(ns).rwsem);
 	if (cmd == MSG_INFO) {
-		msginfo->msgmap = min(percpu_counter_sum(&ns->percpu_msg_hdrs),
-				     INT_MAX);
-		msginfo->msgtql = min(percpu_counter_sum(&ns->percpu_msg_bytes),
-				     INT_MAX);
+		msginfo->msgmap = clamp(percpu_counter_sum(&ns->percpu_msg_hdrs),
+					0, INT_MAX);
+		msginfo->msgtql = clamp(percpu_counter_sum(&ns->percpu_msg_bytes),
+					0, INT_MAX);
 	} else {
 		msginfo->msgmap = MSGMAP;
 		msginfo->msgpool = MSGPOOL;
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
ocfs2-skip-network-flush-when-no-domain-handlers-are-registered.patch
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch
lib-tests-add-kunit-test-for-nested-objpool-pushes-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
kernfs-fix-a-race-on-the-count-of-mmapped-files.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

