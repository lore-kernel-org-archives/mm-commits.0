Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795153;
	b=t/+CH6Fz1XO3GeqX4vBu0DHNBWnOo5zyQm/RzU7h8+CALfFom2J3xJE0OJT7ktRgP4p3
	 46sCRDo4Q1T/VjrddfbdbEcCXbylb4ynclxL4YL4b9QmBIxdDpnqxCFgs+4HSJMkR2QU1
	 W6MDU7l2lhySxXrCfE0sO0GCWHcWtN9kH53+vE1A4FrraylGd/+vdbCc1HTs670lyaNJs
	 a5ssmX6ZTTUodSO97lyu5h9BQtATWQfNoHC0KN8kNVo1MP8io5EpHbJAtmibYzSlNEBbO
	 tlq9AWrFcG1aNAFbErocTIZlitmQ/tuaNzQCv66zJoz6Akl4AcQmQSFRonIYw5tcpMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795153;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=y8lauUc1OkdM0fCCQgrWIziKBVeDbAxcPwIXbHm5E6c=;
	b=CpvCx9qH5xCl1z5m1UqtGvA89p6jM0j1NX31RrqPPgtjM0vhRv/FvJbzN479W9SitiRX
	 QfeqaCPlp24lNyVbj9Wy81VjkfnqxrmXlAIZyLUJaJuAOAKvn4Kg2Vl+2N/qrygjHFS0T
	 2RGUnXvrrEXTdKzeULtmmAKu44mjarZ4sRRLaV2rvc6+Uybh0t/iwsE8FBOcNpfMvvMLW
	 U3pYvWKURbbqRFMkBSsMjupPX95QconIzXYVZMasMeKjjAR3AZOyFB4pMYKWfAbDFAvd7
	 Xeh8aERyauMiTnJ0VZJLJrO62auQmZj8b6s79MtN/FapymHsS7kDvB7dafOkBYHSuvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=heCCoV01;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C064606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=heCCoV01
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA4C21F0092B;
	Wed,  9 Dec 2026 05:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795153;
	bh=y8lauUc1OkdM0fCCQgrWIziKBVeDbAxcPwIXbHm5E6c=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=heCCoV018knnbTEZmwV9MLDbQwFSKnA1l6/SWTBUmiZ71+OBoIVrVQDe3WmCZAenp
	 T6ZdIKTa3n0xaffOq3/n0Q3+RJ/zz/hyl131jYLTSXwEsVKkj6em6VBm12uW6Bz9+X
	 X/uhcQY9gEJ4ET0KY202lc6wxCqTvVBwOBd7GYmg=
Date: Tue, 08 Dec 2026 21:45:52 -0800
To: mm-commits@vger.kernel.org,yosry@kernel.org,richardycc@google.com,
	nphamcs@gmail.com,minchan@kernel.org,hannes@cmpxchg.org,bgeffon@google.com,
	senozhatsky@chromium.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261111064707.2568433-8-senozhatsky@chromium.org>
References: <20261111064707.2568433-8-senozhatsky@chromium.org>
Subject: [merged mm-stable] zswap-do-not-free-the-entry-if-its-pool-is-null.patch removed from -mm tree
Message-Id: <20261209054552.DA4C21F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: zswap: do not free the entry if its pool is NULL
has been removed from the -mm tree.  Its filename was
     zswap-do-not-free-the-entry-if-its-pool-is-null.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: zswap: do not free the entry if its pool is NULL
Date: Wed, 11 Nov 2026 15:46:30 +0900

zswap_entry_free() warns if the entry has no pool (which should never
happen), skips zs_free() and then frees the entry.  A subsequent patch
embeds zsmalloc handle into zswap_entry, so zsmalloc object will point to
the entry, and we cannot free the entry while the object is still there.

Bail out early and leak the entry, its cgroup charge and stats instead.

Link: https://patch.msgid.link/20261111064707.2568433-8-senozhatsky@chromium.org
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Yosry Ahmed <yosry@kernel.org>
Acked-by: Yosry Ahmed <yosry@kernel.org>
Acked-by: Nhat Pham <nphamcs@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Brian Geffon <bgeffon@google.com>
Cc: Minchan Kim <minchan@kernel.org>
Cc: Richard Chang <richardycc@google.com>

 mm/zswap.c |    9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

--- a/mm/zswap.c~zswap-do-not-free-the-entry-if-its-pool-is-null
+++ a/mm/zswap.c
@@ -787,10 +787,11 @@ static void zswap_entry_free(struct zswa
 	struct zswap_pool *pool = zswap_entry_pool(entry);
 
 	zswap_lru_del(entry);
-	if (!WARN_ON_ONCE(!pool)) {
-		zs_free(pool->zs_pool, entry->handle);
-		zswap_pool_put(pool);
-	}
+	if (WARN_ON_ONCE(!pool))
+		return;
+
+	zs_free(pool->zs_pool, entry->handle);
+	zswap_pool_put(pool);
 	if (entry->objcg) {
 		obj_cgroup_uncharge_zswap(entry->objcg, entry->length);
 		obj_cgroup_put(entry->objcg);
_

Patches currently in -mm which might be from senozhatsky@chromium.org are

zsmalloc-free-a-zspages-pages-in-one-batch.patch
zram-keep-the-hot-statistics-per-cpu.patch
zram-do-not-modify-cont-sysfs-store-buffers.patch
zram-avoid-rollback-uaf-in-zcomp_cpu_up_prepare.patch
zram-publish-streams-under-lock-in-zcomp_cpu_up_prepare.patch
zram-allocate-comp-only-if-it-is-supported.patch
zram-validate-level-before-allocation-in-zstd_setup_params.patch
zram-defer-wb_ctl-allocation-in-writeback_store.patch
zram-remove-out-label-in-recompress_store.patch
zram-create-debugfs-dir-after-register_blkdev-in-zram_init.patch
zram-respect-80-cols-limit-in-zram_meta_alloc.patch
zram-rename-mark_idle-to-mark_slots_idle.patch
zsmalloc-fix-spdx-license-identifier.patch
zram-use-spdx-license-identifier.patch
maintainers-add-mm-and-block-lists-to-zram-entry.patch

