Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946254;
	b=PY8VU0NlNjefrEgcyPxMPB59nzZWDYT39ft8duyXrYhG1J5d9xa88qEhMFQdS0YpaHSB
	 U1zy+TLbZN+YEsxTlk9StXs6JQASPKlPmRSM6FCcUduZ0rFyhA/ysfYM9uhFwP27thzue
	 rYSpyyqkVd+sauPE/RrDlz96bvuyWcUL52Pr2o3YvuhpirQvxChRQDbQVDUCNIO/Fbh6c
	 cnK4YRacqF/sLD1Vl6ucDK7cM4DolXkq1pMfcwiiyGff7UxM1p2pVqXiIvT2ABua7LQKA
	 MvIkhvvtp4xUaNv0TULH/HgTjU3mMz0Rn7HO8oZL1rmjJqsBPZxi9SaZFwXX7S0MWsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946254;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=qr6AuN1of0zZZgZm9fRZ4SbGMNqz3tEXr5tPoR0Zi7U=;
	b=bX+og8hD9gnGP+u+riiIphDTc8wnY24F8PhFnbi+ewTAKV9fDyR9R2lk4KeYsdkZsj4H
	 BPUvTPjsor62OzJxYY5+YBvBT9uxF5MhBoay6uQHdOsmSgEeNIOT698JpYMYdPoMnqh/4
	 lfqTGfqFBfS5FVlIyTldA53wjbFLTHURl0zKkyxZ8yjvadL4nzPRupqg8h00rAgiFiXRt
	 yiUoDmmLhnBC2A//1ilzB8gX2+05+vsktF4n2uLtns3oJQhvKNWgbCP1Qn/INa8EMT0vV
	 cb91jfxgq2YNceGbZzzNPDaHEA1k13bOJHKkY0B9+SgAUC+4s8g3kSEX5qhWK3PDS0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TOou7+gY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088C4606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TOou7+gY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C53D91F0092B;
	Thu, 10 Dec 2026 23:44:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946253;
	bh=qr6AuN1of0zZZgZm9fRZ4SbGMNqz3tEXr5tPoR0Zi7U=;
	h=Date:To:From:Subject;
	b=TOou7+gYryDU9fk/Ckg2IZKkbjwx0WzEc0WI0csQMRjpQ4esxpH9c+9vgtVUp1kDu
	 BIywUzpLpihFuySuMoX1osfblWzQjoAaMmwZSL0KkPyG5uVQYyu/SrjgnyyTws1bps
	 mnECkGLu6Cd+phQZV+34OCzPQ95LwgVOAl8a+Cn4=
Date: Thu, 10 Dec 2026 15:44:13 -0800
To: mm-commits@vger.kernel.org,vishal.l.verma@intel.com,iweiny@kernel.org,
	dave.jiang@intel.com,alison.schofield@intel.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-nonmm-stable] nvdimm-btt-separate-map-locks-by-smp-cache-line.patch removed from -mm tree
Message-Id: <20261210234413.C53D91F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: nvdimm/btt: separate map locks by SMP cache line
has been removed from the -mm tree.  Its filename was
     nvdimm-btt-separate-map-locks-by-smp-cache-line.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: nvdimm/btt: separate map locks by SMP cache line
Date: Sun, 29 Nov 2026 14:15:31 -0800

Where SMP_CACHE_BYTES exceeds L1_CACHE_BYTES, BTT's map locks can share
a cache line. Concurrent operations protected by different map locks
then cause avoidable cache-line transfers between CPUs. This affects
performance, not the correctness of the locks.

struct aligned_lock pads each element to L1_CACHE_BYTES, but the shared
cache line can be larger. Align the type to SMP_CACHE_BYTES on SMP and
remove the redundant padding member. The array allocation size is a
multiple of the element size; kmalloc() guarantees the corresponding
alignment for that size. On !SMP, each element shrinks to the size of
spinlock_t, reducing the memory consumed by the map-lock array.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Vishal Verma <vishal.l.verma@intel.com>
Cc: Dave Jiang <dave.jiang@intel.com>
Cc: Alison Schofield <alison.schofield@intel.com>
Cc: Ira Weiny <iweiny@kernel.org>

 drivers/nvdimm/btt.h |    8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

--- a/drivers/nvdimm/btt.h~nvdimm-btt-separate-map-locks-by-smp-cache-line
+++ a/drivers/nvdimm/btt.h
@@ -7,6 +7,7 @@
 #ifndef _LINUX_BTT_H
 #define _LINUX_BTT_H
 
+#include <linux/cache.h>
 #include <linux/types.h>
 
 #define BTT_SIG_LEN 16
@@ -122,11 +123,8 @@ struct free_entry {
 };
 
 struct aligned_lock {
-	union {
-		spinlock_t lock;
-		u8 cacheline_padding[L1_CACHE_BYTES];
-	};
-};
+	spinlock_t lock;
+} ____cacheline_aligned_in_smp;
 
 /**
  * struct arena_info - handle for an arena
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
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

