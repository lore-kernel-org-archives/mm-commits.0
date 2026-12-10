Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943271;
	b=HJGSJPEP2OHZvTEbJC6ziq0nudFR7BWirpmYQ8y4hVSDJ2tN7MqCY1nR+XakmRu1/fGc
	 61cRnuWn+vLzUwrX5co++kJZM7RRBTgYYA3ASWGJa2I4FoQY7sEj0EMczX2vEGTbsGtEz
	 HEe/TjuNkacG35NQi7GSWGFNWctphMLGIAskMlCnmARznWn8NLCo8VK2EGBZlJAqsRfBb
	 l2Cj2/zako4XvVuBSu/3cqVqeEl3jq9gbnQDhpQpEf7kXpDwA+l0NdJaF1OmlmYoTz75q
	 tw6/mIM1yOW7DDuuvgR6NCETJYcqwim9tiUg753YivOT4imtfjei3FwURLQ5UK0ExTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943271;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=Z7GbcXUNogaes45KwfdcHWu6G30lj/jn+jOliiQpphs=;
	b=LPB+eUMYWPwPoD9FPdP7j8ubGzlvAx8YsdBVzTOra4dESVZ3SP6Fv8wKO8IKCKKXPVUO
	 YoH6cL3UWaaPxYOHkob/E1zsxl8RrKxlzsc+fyxdDO8lKOms7DRvj3RZgYhHPev0QFcgt
	 xuvF8ppKBw2AMWx9br3VFEmIOYrhL/3JcbcqflztdAPQ8otRHj136wEySy7lIoMi9GCt+
	 LRzFfMrTIEIc+gkqxwdXTw3FFWMKZ+ms1S1jB/QJTyx12H/BMWdb+U1S/PXRjDGms9JyK
	 MJxO2Fsof9OFpa0xK/2SGHSfycCz6qGGxY7eFZGIzoaMPGaMNlPsM4FriIV5NOgFAtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yS8BHPTy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF89606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yS8BHPTy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE3711F0092B;
	Thu, 10 Dec 2026 22:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796943270;
	bh=Z7GbcXUNogaes45KwfdcHWu6G30lj/jn+jOliiQpphs=;
	h=Date:To:From:Subject;
	b=yS8BHPTyVlGhWWsIt3m5wSf7YsvsWB7O+goKLDt9RsbYGEABkJgqF0LuoPbqkC4CB
	 sVzN5Gwazk4HaZX83kYsHotk5Zm3l92gFMf/OBiCWk6K910Ysp/A3qmQK7RtuXyjpT
	 FGfj8xYEow6GLAgZ78Gk+2K6NPIXk0U+jDtDwqz8=
Date: Thu, 10 Dec 2026 14:54:30 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,shalasheg@gmail.com,
	dennis@kernel.org,cl@gentwo.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [folded-merged] percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch removed from -mm tree
Message-Id: <20261210225430.BE3711F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix
has been removed from the -mm tree.  Its filename was
     percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix.patch

This patch was dropped because it was folded into percpu_ref-replace-the-global-switch-lock-with-hashed-locks.patch

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix
Date: Sun Nov 29 05:26:06 PM PST 2026

include log2.h for ilog2()

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Christoph Lameter <cl@gentwo.org>
Cc: Dennis Zhou <dennis@kernel.org>
Cc: Egor Shalashnov <shalasheg@gmail.com>
Cc: Tejun Heo <tj@kernel.org>

 lib/percpu-refcount.c |    1 +
 1 file changed, 1 insertion(+)

--- a/lib/percpu-refcount.c~percpu_ref-replace-the-global-switch-lock-with-hashed-locks-fix
+++ a/lib/percpu-refcount.c
@@ -6,6 +6,7 @@
 #include <linux/kernel.h>
 #include <linux/sched.h>
 #include <linux/wait.h>
+#include <linux/log2.h>
 #include <linux/slab.h>
 #include <linux/mm.h>
 #include <linux/percpu-refcount.h>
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
selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch
lib-atomic64-separate-hashed-locks-by-smp-cache-line.patch
nvdimm-btt-separate-map-locks-by-smp-cache-line.patch
percpu_ref-replace-the-global-switch-lock-with-hashed-locks.patch
lib-tests-add-kunit-test-for-nested-objpool-pushes-fix.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

