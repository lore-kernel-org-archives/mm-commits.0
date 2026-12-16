Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381383;
	b=FMOnSFcs6U6YblFozz79KfjPBNndOC1Pj8lSvUsi/RJExbIswlCphKpj8UxyRYkPBqfl
	 gTtMR4JmrFy9Rll1s7rBtoq2dgV19+ONS7MH91Gv686SiAGs4/ViHOMZcPJ1kdkb6JRqo
	 8nExvyhe9xGOTnKz6ceVYPYUL59A8YL05Sa+j9blC1s0rY7rqMgAhkIPuiw2BZ6Y238jh
	 pxuDy/h19DUOCFmLCGjjOzWO+OQPphOPqL+4qGL2zA0Xn5Q1eryoYr59yr1Nmfk/Ldz6X
	 AWrXi/6Lf+6S27+wtnD1NX1YHIKLDbf9EeyBFrv3vSA0Kmjq0sz/g/nItj8yecZgcgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381383;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=klN59bZDtPt675QvTOdmyAxtO89C+6f0HuPBncaYHM8=;
	b=uHjimJEJSItneIFS+VagA5gdaI8tsldR/6Xos6VCmjFdKZY0azkteyGlmMqfxQ9VYKPg
	 lispgSX64gi4z4yvcdLL/LThXv6Y4e8MMntM569KS6F+m9DoZHiETbQXwHqhid+VHrlAo
	 5852kHXp4uc8zEhpChtFiSlcpgOWJBJZ4tASUnAyPgWg7Kro79qOJcHiwSF7rsq7dc9xo
	 vib8Yp+ScSRnHeenvzzehkJ4bkLV7MlEvGWpgnVRyT1p4HshQx50OnNGmAoa3pNYzY16H
	 Vf9EP1jeUyur6jPWhVLc1/5Dwx3T4Vq85V/tUnXcpKcCluBzDxGN2uGfAj2Tstr1Xgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=E2ZB5Agd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E82606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=E2ZB5Agd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60A121F00936;
	Wed, 16 Dec 2026 00:36:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381383;
	bh=klN59bZDtPt675QvTOdmyAxtO89C+6f0HuPBncaYHM8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=E2ZB5Agd383vNWpEhXOTgeh/kUTr0rPPBzaSJMvOGywhvj4dflVVAiHoDLuHqz4zE
	 OtDcx3mTMwEwrZb/+w+iuiiNrvsPv4JfPpCfi39cK5CGIFs9DGgKYTyX/N/yr0AjY3
	 NYRWG0+pV2nqvwm6DaOtHtXr5JDi3mVi92GI0zuw=
Date: Tue, 15 Dec 2026 16:36:22 -0800
To: mm-commits@vger.kernel.org,zhuhui@kylinos.cn,zhangbo56@xiaomi.com,
	yuanchu@google.com,weixugc@google.com,wangzicheng@honor.com,
	surenb@google.com,sidchintamaneni@gmail.com,shakeel.butt@linux.dev,
	rppt@kernel.org,ridong.chen@linux.dev,qi.zheng@linux.dev,mhocko@kernel.org,
	lyugaofei@xiaomi.com,liuxiang.277@bytedance.com,lianux.mm@gmail.com,
	liam@infradead.org,kunwu.chan@gmail.com,kasong@tencent.com,hui.zhu@linux.dev,
	hannes@cmpxchg.org,baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,
	axelrasmussen@google.com,baohua@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261114200803.23129-14-baohua@kernel.org>
References: <20261114200803.23129-14-baohua@kernel.org>
Subject: [merged mm-stable] mm-mglru-reduce-lru-lock-contention-by-shrinking-folio-batches-in-inc_min_seq.patch removed from -mm tree
Message-Id: <20261216003623.60A121F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: reduce LRU lock contention by shrinking folio batches in inc_min_seq
has been removed from the -mm tree.  Its filename was
     mm-mglru-reduce-lru-lock-contention-by-shrinking-folio-batches-in-inc_min_seq.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: mm/mglru: reduce LRU lock contention by shrinking folio batches in inc_min_seq
Date: Sun, 15 Nov 2026 04:08:00 +0800

Reduce the number of folios moved from the oldest generation to the
second-oldest generation in each batch.  This shortens the time the lruvec
lock is held, allowing concurrent LRU operations to make progress and
significantly reducing LRU lock contention.

Link: https://patch.msgid.link/20261114200803.23129-14-baohua@kernel.org
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: <hui.zhu@linux.dev>
Cc: Kunwu Chan <kunwu.chan@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: wang lian <lianux.mm@gmail.com>
Cc: <liuxiang.277@bytedance.com>
Cc: <lyugaofei@xiaomi.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: wangzicheng <wangzicheng@honor.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Bo Zhang <zhangbo56@xiaomi.com>
Cc: Hui Zhu <zhuhui@kylinos.cn>
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

 mm/vmscan.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/vmscan.c~mm-mglru-reduce-lru-lock-contention-by-shrinking-folio-batches-in-inc_min_seq
+++ a/mm/vmscan.c
@@ -3914,7 +3914,7 @@ static inline void flush_lru_batch(struc
 static bool inc_min_seq(struct lruvec *lruvec, int type, int swappiness)
 {
 	int zone;
-	int remaining = MAX_LRU_BATCH;
+	int remaining = MIN_LRU_BATCH;
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
 	int hist = lru_hist_from_seq(lrugen->min_seq[type]);
 	int new_gen, old_gen = lru_gen_from_seq(lrugen->min_seq[type]);
_

Patches currently in -mm which might be from baohua@kernel.org are

mm-swap-update-stale-comments-in-get_swap_device.patch
tools-mm-thp_swap_allocator_test-also-print-swapin-counters.patch

