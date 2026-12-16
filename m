Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381393;
	b=oo77aEqhQatqEO6NdzMrF+rlX8WoM2TguJOO0xcVn99hNBgdT5KSUW341gPYwpUiidFt
	 lzCMkIJSbZFY+GI/8jkFduBE39GrrNGakEguYBgu/HTuA2H1mT/TdXkpc9mbZrcZIMC90
	 pqf4JyJjryVjMSgvGs5zPhPAcptKBmIf+FimbXn54Dli/QfH47pVLbfkgyZGINBVaH/6h
	 Pm9iR5rKmLKOWz58/ktEAHCOIFn77r0LAJKboS1bRUUZeuD1WcILv7eH2HlrVd6okYr6j
	 Br9oxmo44FlKGD+QGcd78/ce5ccxL0cc8xJKWF4h+3ctYFXALZiFjeaTsJa57krjcWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381393;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=cXoWo+B1eI+7YQ9APvALIbLQtnyNlLZtymnJuy39vqg=;
	b=vbJ8RluMkfBAECRd2uEO5s2lsY5Otkj2bmLETy+rJW47qdLlV8+FJdep7iA8lhgCCMwa
	 v/WgJopRfyxpH/oz7g1RR7cZxqeYvFyZqBhoMS4mjWHw3O0sRfvnHRTlwl23vDUs3HZjM
	 CMW7S+Te612G5xGxnyRon1AyTp9kmgQT3wFg1qZ+mA0FyPt63OVpxfr4YjA2DP+ay7RtD
	 yXtilXQxj1uqgrodh1oJmV+JpLg8cPMNkXyHP59dLpju0GiqpOCr6P+ccFprsKm5L99OB
	 S8MrUADyQKYMYUJcwaAbYW5T3BKrw+nePMA3jEhAOnbpdFHJoMHwQnQnyGFBuBBIb9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OJk6WKb3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC59606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OJk6WKb3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 901911F00936;
	Wed, 16 Dec 2026 00:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381393;
	bh=cXoWo+B1eI+7YQ9APvALIbLQtnyNlLZtymnJuy39vqg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=OJk6WKb32S6QtwNrfrfB5DRxGVHnqdLe0G6qdPR1Cd6v2/HX9ubBFQ6Smyu0Q6qeA
	 I1jLlKWQ6LTXUyWrY5hjmfDZH1r0bc85WdWyFjk/u0Br36ucwyl73FjeX6iVzTiEtZ
	 Yi3LHaLQCOrNg2URuQ3qr5GsBjQ47yo63UgVmtu0=
Date: Tue, 15 Dec 2026 16:36:33 -0800
To: mm-commits@vger.kernel.org,zhuhui@kylinos.cn,zhangbo56@xiaomi.com,
	yuanchu@google.com,weixugc@google.com,wangzicheng@honor.com,
	surenb@google.com,sidchintamaneni@gmail.com,shakeel.butt@linux.dev,
	rppt@kernel.org,ridong.chen@linux.dev,qi.zheng@linux.dev,mhocko@kernel.org,
	lyugaofei@xiaomi.com,liuxiang.277@bytedance.com,lianux.mm@gmail.com,
	liam@infradead.org,kunwu.chan@gmail.com,kasong@tencent.com,hui.zhu@linux.dev,
	hannes@cmpxchg.org,baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,
	axelrasmussen@google.com,baohua@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261114200803.23129-16-baohua@kernel.org>
References: <20261114200803.23129-16-baohua@kernel.org>
Subject: [merged mm-stable] mm-mglru-make-swappiness=1-file-reclaim-more-aggressive.patch removed from -mm tree
Message-Id: <20261216003633.901911F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: make swappiness=1 file reclaim more aggressive
has been removed from the -mm tree.  Its filename was
     mm-mglru-make-swappiness=1-file-reclaim-more-aggressive.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
Subject: mm/mglru: make swappiness=1 file reclaim more aggressive
Date: Sun, 15 Nov 2026 04:08:02 +0800

In MGLRU, swappiness=200 favors anon reclaim, while swappiness=1 favors
file reclaim.  Swappiness=0 allows only file reclaim, while swappiness=201
allows only anon reclaim.  Thus, swappiness=1 and swappiness=200 are
counterparts for file and anon reclaim, respectively.

Before this patchset, get_type_to_scan() always returned LRU_GEN_ANON for
swappiness=200 and LRU_GEN_FILE for swappiness=1.

For swappiness=200, file_factor is set to 0 at higher reclaim priorities. 
Similarly, for swappiness=1, anon_factor is set to 0 at higher reclaim
priorities.  This makes the two settings behave similarly, although the
thresholds differ slightly based on testing.

This allows file pages to be reclaimed more aggressively and benefits
workloads that prioritize file reclaim by using swappiness=1.

Link: https://patch.msgid.link/20261114200803.23129-16-baohua@kernel.org
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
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
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: wangzicheng <wangzicheng@honor.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Bo Zhang <zhangbo56@xiaomi.com>
Cc: Hui Zhu <zhuhui@kylinos.cn>
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

 mm/vmscan.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/mm/vmscan.c~mm-mglru-make-swappiness=1-file-reclaim-more-aggressive
+++ a/mm/vmscan.c
@@ -4960,7 +4960,11 @@ static void lru_gen_balance_scan(struct
 	anon_weight = nr[LRU_GEN_ANON] + nr[LRU_GEN_FILE] / size_bias;
 	file_weight = nr[LRU_GEN_FILE] + nr[LRU_GEN_ANON] / size_bias;
 
-	anon_factor = (u64)swappiness * refault_rate[LRU_GEN_FILE] * anon_weight;
+	if (swappiness == MIN_SWAPPINESS + 1)
+		anon_factor = sc->priority <= AGING_PRIORITY ?
+			      refault_rate[LRU_GEN_FILE] * anon_weight : 0;
+	else
+		anon_factor = (u64)swappiness * refault_rate[LRU_GEN_FILE] * anon_weight;
 	if (swappiness == MAX_SWAPPINESS)
 		file_factor = sc->priority < AGING_PRIORITY ?
 			      refault_rate[LRU_GEN_ANON] * file_weight : 0;
_

Patches currently in -mm which might be from baohua@kernel.org are

mm-swap-update-stale-comments-in-get_swap_device.patch
tools-mm-thp_swap_allocator_test-also-print-swapin-counters.patch

