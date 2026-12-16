Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379544;
	b=ea2HNOu9ruYnazj50/S5OlkoqBdy8oxqCz60CnH6Y4RPhP5dhlvZREaUcylCSObn+MYI
	 r3JycfPtPwcRHewQjJ34Lg3q2tNlDgzAKLME4Aoukc5nieTI3VgbTQ8LpsOJcqASzMXKX
	 SMxy6VoVcl3d1NonAXZWKv8i/UuF54hSDXJyfhNcXFn8Z/KEUwFsGyqi6CGebGpQfTEgI
	 AK8Phq5SjI8PXZRGr0urbzf01WlavN+TVcirRYkFmW6Vyk7EAySfFQU1uDNU3M5Fg2n6J
	 g/dMyV6TWr9tfheRMLfxFnbW5l0Cz2YhmWz2/rlcpszBMZgnuKJWtWNZsC/e7U0ZbDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379544;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=FfTHDAL7a/7RW73r7Js1ora3+HAaf9P5vq7p135u0BQ=;
	b=UOxVOiIjoQHv9WxHnltOxP/cxEXPHZ67aSQLl4DDwYlLipG5kLJfulwM8TS4UPo6nBnb
	 SsnRRk093/AU8MHajfMkJqrJ6KaODrAM5//vx7ILtnd/On6R4cTDrWKNTEgsGRCvoTtSR
	 kKIPA0zgimvJkt8jHH8cmO1scXlSF0FGEyd2vw6MqOl76QGJZ7XffcnYdorUGEKOcStXc
	 mydxS7pCb4S+w3ARJxXwhbnClzShJ1mxZQ+ToZfrRrOHwjqGo36TGTg7McG3hhXk7kbs5
	 6WGQH5+P3ZI6wl1TPvzyuyNklFFwd1oso7pvEnhBpetLZsPF5jgY9IWXI8AotFN2QLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="dR/H2SmQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D91E606A322
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dR/H2SmQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA3821F00936;
	Wed, 16 Dec 2026 00:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797379544;
	bh=FfTHDAL7a/7RW73r7Js1ora3+HAaf9P5vq7p135u0BQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=dR/H2SmQ+uyyz5TDTHMyn/3yobht654Na28FnZ3nV0dzFyR3hEvf9mVgGPJ6g8HA/
	 8KKnEb02BOpv/S05Jvj1mS6UCehxFW6xKfKHYKxBaw5Gqy2+XMB/BQ8WyLYl+tV4Dx
	 TnBRpVo85DZbxH7cGCl3//81ftDTfnwHl6/5oTH0=
Date: Tue, 15 Dec 2026 16:05:43 -0800
To: mm-commits@vger.kernel.org,zhuhui@kylinos.cn,zhangbo56@xiaomi.com,
	yuanchu@google.com,weixugc@google.com,wangzicheng@honor.com,
	surenb@google.com,sidchintamaneni@gmail.com,shakeel.butt@linux.dev,
	rppt@kernel.org,ridong.chen@linux.dev,qi.zheng@linux.dev,mhocko@kernel.org,
	lyugaofei@xiaomi.com,liuxiang.277@bytedance.com,lianux.mm@gmail.com,
	liam@infradead.org,kunwu.chan@gmail.com,kasong@tencent.com,hui.zhu@linux.dev,
	hannes@cmpxchg.org,baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,
	axelrasmussen@google.com,baohua@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261114214438.70148-1-baohua@kernel.org>
References: <20261114214438.70148-1-baohua@kernel.org>
Subject: [folded-merged] mm-mglru-run-aging-when-one-type-is-drained-fix.patch removed from -mm tree
Message-Id: <20261216000543.EA3821F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fix-mm-mglru-Run-aging-when-one-type-is-drained.patch
has been removed from the -mm tree.  Its filename was
     mm-mglru-run-aging-when-one-type-is-drained-fix.patch

This patch was dropped because it was folded into mm-mglru-run-aging-when-one-type-is-drained.patch

------------------------------------------------------
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: fix-mm-mglru-Run-aging-when-one-type-is-drained.patch
Date: Sun, 15 Nov 2026 10:24:32 +1300

address Sashiko issues

Link: https://patch.msgid.link/20261114214438.70148-1-baohua@kernel.org
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/sashiko-outbox-215014@kernel.org
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: <hui.zhu@linux.dev>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kunwu Chan <kunwu.chan@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: wang lian <lianux.mm@gmail.com>
Cc: <liuxiang.277@bytedance.com>
Cc: <lyugaofei@xiaomi.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Ridong Chen <ridong.chen@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: wangzicheng <wangzicheng@honor.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Bo Zhang <zhangbo56@xiaomi.com>
Cc: Hui Zhu <zhuhui@kylinos.cn>

 mm/vmscan.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/mm/vmscan.c~mm-mglru-run-aging-when-one-type-is-drained-fix
+++ a/mm/vmscan.c
@@ -4790,6 +4790,9 @@ static int scan_folios(unsigned long nr_
 		seq = lrugen->max_seq;
 
 	seq = lruvec_populated_min_seq(lruvec, type, sc->reclaim_idx + 1, seq);
+	if (seq < lrugen->min_seq[type])
+		return 0;
+
 	*scanned_seq = seq;
 	gen = lru_gen_from_seq(seq);
 	max_gen = lru_gen_from_seq(max_seq);
@@ -5274,7 +5277,7 @@ static bool try_to_shrink_lruvec(struct
 
 		if (!scanned) {
 			/* Retry once if aging advanced max_seq */
-			if (retried || new_seq == READ_ONCE(lruvec->lrugen.max_seq))
+			if (retried || max_seq == READ_ONCE(lruvec->lrugen.max_seq))
 				break;
 			retried = true;
 		}
_

Patches currently in -mm which might be from baohua@kernel.org are

mm-mglru-avoid-placing-rejected-folios-below-populated-gen.patch
mm-mglru-run-aging-when-one-type-is-drained.patch
mm-mglru-restrict-eviction-accounting-to-eligible-zones.patch
mm-mglru-reduce-lru-lock-contention-by-shrinking-folio-batches-in-inc_min_seq.patch
mm-mglru-make-swappiness=1-file-reclaim-more-aggressive.patch
mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command-fix.patch
mm-swap-remove-unused-swap_entry_order.patch
mm-mglru-reparent-without-aging-the-parent-memcg-fix.patch
mm-swap-update-stale-comments-in-get_swap_device.patch
tools-mm-thp_swap_allocator_test-also-print-swapin-counters.patch

