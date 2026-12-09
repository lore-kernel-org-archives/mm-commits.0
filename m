Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836955;
	b=dXsT8m68SKXliqcC6xQQXUaXdrpQkh8CAtZCLhA6ZPO/oLg8p3cXUg+ZFMpfeOlp9p0b
	 4C7yDZqrCSqfG/l0Z7zq9Ena/spnfwF7P5YefLKgZ3KlXMXTxA0rZ07j2MmWWB32lVHGk
	 1DgK4SwGKj3+sBQLT/mAsYwo1JGvvgd3i73phYUhRcXz0moVyQnqHcv03zTMTSLSfeey7
	 Heku9tFsdAKbtX2hQSUYa3y4KAjV3Kafv9JNO5RxmuE+wwn4Qeh7KCt4NTxLi9q/Lw0uT
	 VE/bWfZ3BAhaLfRawCnkP9ugqyIgJKZNUQvgT6sMWfG+EJ1UstNXpWYZZU4+/ieDO8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836955;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=CIsChwZ1Sv0Y4qrP4Dtut1I7jPbDGruIGx9X2De3jaQ=;
	b=WwbzTAppI1Og8FQfXGY/5L2mlmTFaLSDnrnNP2JYYLyF5JfRsgihGgiLAo+Ferhrn2/e
	 RLXtFDU2Yok9qfSa2lYKstI/0U/1TGCmLiRBcyrxaQj97PCB88bAPD3aa8/YUTfIpkgTh
	 YeIX6/QrdKwNQoAUHMjSLK3IqnQxEoL7/nXKeFj0POHyJPktQckn+PH/bql53jh9mwhvI
	 +4YOSzLAkmvdTo1m+f7fVkkq2V6VcsipH79myOavRcKeEM9mGbfGqnWWu280w6k9Q37Zr
	 gQ6pMnwrdSlkqlnY/Z+/Ehgsqh7moXJuXxDrahwnO1YYElKh8xss2FjYd/k04QfXVcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="YoL/5RRv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A9E606A339
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YoL/5RRv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D5471F00936;
	Wed,  9 Dec 2026 17:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836955;
	bh=CIsChwZ1Sv0Y4qrP4Dtut1I7jPbDGruIGx9X2De3jaQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=YoL/5RRvUBXA3kkVMO5G3CJgOyLY0YCP7zdb/GGXKU/VS9JirlhGG5K9sttauveRq
	 RAMIIOK+AeniAV5a9nz93dF2+La0GIecHdZlWvsKZEGj99Vb7QuZdiHIzv+4O4VS04
	 CRt8Td64SI8wy0S3aXJWKK9eLUGIQPd/YHSSIsZc=
Date: Wed, 09 Dec 2026 09:22:34 -0800
To: mm-commits@vger.kernel.org,rafael@kernel.org,pavel@kernel.org,
	lenb@kernel.org,glider@google.com,elver@google.com,dvyukov@google.com,
	david@kernel.org,rppt@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20260926-hibernation-v2-2-235f69f3ab2a@kernel.org>
References: <20260926-hibernation-v2-2-235f69f3ab2a@kernel.org>
Subject: [merged mm-nonmm-stable] hibernation-ensure-secretmem-pages-dont-reach-a-snapshot.patch removed from -mm tree
Message-Id: <20261209172235.1D5471F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: hibernation: ensure secretmem pages don't reach a snapshot
has been removed from the -mm tree.  Its filename was
     hibernation-ensure-secretmem-pages-dont-reach-a-snapshot.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Subject: hibernation: ensure secretmem pages don't reach a snapshot
Date: Sat, 26 Sep 2026 12:26:31 +0300

hibernation_available() checks for active secretmem users, but a secretmem
file can be created after this check and its pages may get into the
hibernation snapshot although they should not.

Recheck that hibernation_available() after userspace is frozen and abort
hibernation if it is not.

Link: https://patch.msgid.link/20260926-hibernation-v2-2-235f69f3ab2a@kernel.org
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Rafael J. Wysocki <rafael@kernel.org>
Cc: Alexander Potapenko <glider@google.com>
Cc: Marco Elver <elver@google.com>
Cc: Dmitry Vyukov <dvyukov@google.com>
Cc: Len Brown <lenb@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>

 kernel/power/hibernate.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/kernel/power/hibernate.c~hibernation-ensure-secretmem-pages-dont-reach-a-snapshot
+++ a/kernel/power/hibernate.c
@@ -427,6 +427,11 @@ int hibernation_snapshot(int platform_mo
 	if (error)
 		goto Cleanup;
 
+	if (!hibernation_available()) {
+		error = -EBUSY;
+		goto Thaw;
+	}
+
 	if (hibernation_test(TEST_FREEZER)) {
 
 		/*
_

Patches currently in -mm which might be from rppt@kernel.org are

mm-cma-simplify-cma_declare_contiguous_multi.patch
mm-secretmem-disable-memfd_secret-if-secretmem_init-fails.patch
mm-cma-fix-handling-of-free-ranges-that-cross-4g-for-multi-range-areas.patch
userfaultfd-write-lock-the-vma-before-clearing-its-uffd-state.patch
userfaultfd-mark-zero-pages-moved-by-uffdio_move-soft-dirty.patch
userfaultfd-mark-thps-moved-by-uffdio_move-soft-dirty.patch
selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails.patch
selftests-mm-free-the-test-context-when-uffd_test_ctx_init-fails-fix-2.patch

