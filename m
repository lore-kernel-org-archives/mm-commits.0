Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381362;
	b=aQoS2P/I79nYC2WXK2nh2caTXSVMSoRtr5uZ8QHNdgOo06yCeH6q8n9HqOMRzxJZ4Whu
	 npJKg4M0GXQGJ2MFZ+dvYLQT5b6xLvXMTFT7/qbQf3E5aKt5ZZZI+uugkJGF0u9rMqzuC
	 tw3sHp8fsePiFn6kEjpHoXUMtXyuOeM5VrnCU/3xh2ndLySNRTb16D3OJPfRAfK7qvgHk
	 cV0riR46JF/eXH8FeQWf45BC9r5erq/1ALtErKf9hd8I4fK6OGIuAMakAKDNj2IkgX7Pi
	 cDULlIoUyz+woDSIIamSfWO8DUAXYTW7qiRhQtHujSNBOxF8j7R1a7egL/Xn6taokkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381362;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=WAveqg+x/NhTW2hnVcz4oZOSUjKxIl3I7RUPn/UXYWE=;
	b=kM37yjz4LGlsKmwrI++MiHB9/oQgmUrfAOPqYE65BtLqOyEwXNqDRFXmwVoxuvU2vSE9
	 XRLgcshGdXR//vzIuNSUixzkymKJu3uuNIgst9x9HJYVaQsChY85QOngJ8SJW4KkO7USk
	 Pg4/KVB88szhGykx61tsL9zcRVs+8HJryvrXulODTHnCI5yzd+cUMcWNFUF/SRm1Ckw/B
	 ihA76Kr7hzkLB0jnplK/2S3JXYc3qUTmBy8RDsW0xc29pI/c7lRENhmIfBZqn+dmBS7yR
	 LtzDej8KFF36vFB5DeyKaCcHx+k3XIGuDNpTQYeN9/awQk87uav04EdYiZltDy82zaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vFGjnDxl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DA5606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vFGjnDxl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F31921F00936;
	Wed, 16 Dec 2026 00:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381362;
	bh=WAveqg+x/NhTW2hnVcz4oZOSUjKxIl3I7RUPn/UXYWE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=vFGjnDxlgzb/x7croA9j1QhfXVToYbn5sjx55RBoiTDvAXJdO4Y0FctwukIdItkTp
	 4T6o3rSHfgyHvPNSuoRSrtTJ8jpRrIKxt9XyZ03slMl/3mYEc1w3ejT/AZligarfax
	 akSK+Ts9FrgVsvt6tEs35J3cvAeE5mC1Uyg55gLM=
Date: Tue, 15 Dec 2026 16:36:01 -0800
To: mm-commits@vger.kernel.org,zhuhui@kylinos.cn,zhangbo56@xiaomi.com,
	yuanchu@google.com,weixugc@google.com,wangzicheng@honor.com,
	surenb@google.com,sidchintamaneni@gmail.com,shakeel.butt@linux.dev,
	ryncsn@gmail.com,rppt@kernel.org,ridong.chen@linux.dev,qi.zheng@linux.dev,
	mhocko@kernel.org,lyugaofei@xiaomi.com,liuxiang.277@bytedance.com,
	lianux.mm@gmail.com,liam@infradead.org,kunwu.chan@gmail.com,
	hui.zhu@linux.dev,hannes@cmpxchg.org,chentao@kylinos.cn,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	kasong@tencent.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261114200803.23129-9-baohua@kernel.org>
References: <20261114200803.23129-9-baohua@kernel.org>
Subject: [merged mm-stable] mm-mglru-lift-youngest-gen-protection-for-higher-priority.patch removed from -mm tree
Message-Id: <20261216003601.F31921F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: lift youngest gen protection for higher priority
has been removed from the -mm tree.  Its filename was
     mm-mglru-lift-youngest-gen-protection-for-higher-priority.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kairui Song <kasong@tencent.com>
Subject: mm/mglru: lift youngest gen protection for higher priority
Date: Sun, 15 Nov 2026 04:07:55 +0800

The forced protection of younger generations contradicts the goal of
minimizing the I/O cost of reclaim.  Under high memory pressure, MGLRU can
repeatedly trigger premature OOMs, while the classic LRU does not.

The problem is that aging may fail to keep up with reclaim.  When this
happens, reclaimers may all abort prematurely because they see only empty
generations or just two generations remaining.

Proactive aging does not solve this problem either.  The number of threads
performing proactive aging is limited, while the number of concurrent
reclaimers can be much larger.  This is a fundamental limitation of MGLRU.
One possible solution is to use an aging lock.  However, the aging lock
introduces significant jitter under heavy memory pressure and has been
reported to cause noticeable lags on Android.

Furthermore, the generation-based reclaim model can conflict with the goal
of swappiness, which is to minimize I/O cost rather than blindly follow
folio hotness.  The previous commit allowed reclaimers running at
non-default priorities to reclaim up to `lrugen->max_seq`, while
reclaimers at the default priority could reclaim only up to
`lrugen->min_seq`.

This patch further refines generation protection based on reclaim
priority.  At the default priority, reclaimers can reclaim generations
down to `lrugen->max_seq - MIN_NR_GENS`.  As reclaim priority increases,
reclaimers are progressively allowed to reclaim younger generations.  With
this graduated protection, premature OOMs are no longer observed, while
swappiness is also respected.

Link: https://patch.msgid.link/20261114200803.23129-9-baohua@kernel.org
Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: <hui.zhu@linux.dev>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: wang lian <lianux.mm@gmail.com>
Cc: <liuxiang.277@bytedance.com>
Cc: <lyugaofei@xiaomi.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Ridong Chen <ridong.chen@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Kairui Song <ryncsn@gmail.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: wangzicheng <wangzicheng@honor.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Bo Zhang <zhangbo56@xiaomi.com>
Cc: Hui Zhu <zhuhui@kylinos.cn>
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Kunwu Chan <chentao@kylinos.cn>

 mm/vmscan.c |   10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

--- a/mm/vmscan.c~mm-mglru-lift-youngest-gen-protection-for-higher-priority
+++ a/mm/vmscan.c
@@ -4774,12 +4774,14 @@ static int scan_folios(unsigned long nr_
 	VM_WARN_ON_ONCE(!list_empty(list));
 
 	/*
-	 * Respect the gen hotness distribution at low priority to avoid
-	 * aging and scan cost, but prefer to satisfy the reclaimers request
-	 * when under pressure to respect swappiness more and reduce IO cost.
+	 * Respect hotness at default priority, and only reach into the
+	 * newest generation when under severe pressure, so hot folios are
+	 * not evicted as soon as priority is raised.
 	 */
 	if (sc->priority == DEF_PRIORITY)
-		seq = lrugen->min_seq[type];
+		seq = lrugen->max_seq - MIN_NR_GENS;
+	else if (sc->priority > DEF_PRIORITY / 2)
+		seq = lrugen->max_seq - 1;
 	else
 		seq = lrugen->max_seq;
 
_

Patches currently in -mm which might be from kasong@tencent.com are


