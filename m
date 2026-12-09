Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794994;
	b=PNSom9vySaasKtrWMlpexeFnOJnIOMzcwbh0rY5a5iXPhPD9zQlKYTo13YBWDNvyzr5n
	 1oVFQoIwFz+HG7hDiD3YGaODLP4ywCd8tUdEQEQHGETdnY8t13ShM/Nfi3+/mqKHD9MAp
	 a6mPUcl31Tmt4aFS48If0Kd50/BKxzkt5/+GWaddAI4YhE9JGBS22ZxO0DOxFj1ucS6vx
	 hY0F3RwwLBwg1gYs9pi8Ta+JPIHZ6XJ/oC/BjZ74bHhJXU4x6YPC8T6bMHKaGdkLogl1e
	 skepYesh06dgyjauFm0b97XXL5DdWXmcHTiPK1YxffhBqaiJ1RNNpb+nxSlTY6qUc9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794994;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=WFUiAtzYGLjzUU5MSAt7EKYTW3CDvwBjFGCHhNOLG+o=;
	b=am9w2GvVcCFEJD2vlAwUkxWwNU5c5L/+mBGdJaxBTUclbbW16ub91LL91A2QCs7R0MMr
	 5qn4SpF7jKyQfaFbD/pPzfzkLcxHli7Tk0X2zx1vCqzItfHAKF0XqAhqv6RZBlkiEWdZO
	 JX35HQGlkDYERFcEsnS9SBndOff8Ta6haiiBsxrhiy0fA0gGsK+5+wOn5773tJ/8LfYp9
	 m7i52uP7M+TCmmrh7qbG+JIuJ87A8pgXZdWnbsnb5DTYkaWYD44AoQnz4lnGCBKJkoGXH
	 3AsnEfdtZnmE3G43F9voKLpPdCiMP469pzTiV7Vo93vemM/DDgs/lgJRHlwta85V5ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="j8b4nlq/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8072D606A33A
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=j8b4nlq/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49AF51F00936;
	Wed,  9 Dec 2026 05:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794994;
	bh=WFUiAtzYGLjzUU5MSAt7EKYTW3CDvwBjFGCHhNOLG+o=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=j8b4nlq//8S4vY4juLggpiNwvptPcePZGiuJ2r31AR/gqDx+/q9+GI0y0EuYcrUUy
	 r6zN0hjRvOww//eMXtku7WJfrR8mX5+cQ/jHiYN9OC0/PJnpjM4mR+vYMrvxCxMWwk
	 QqAzQ8T29Uz45VKt38GmuG+jklD/q4B74cpGIAPg=
Date: Tue, 08 Dec 2026 21:43:13 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,sh@gentwo.org,
	ruanjinjie@huawei.com,manuelebnerli@mailbox.org,lienze@kylinos.cn,
	jm5905938@gmail.com,jaeyeon.lee.dev@gmail.com,adrianhuang0701@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261102150757.93058-2-sj@kernel.org>
References: <20261102150757.93058-2-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-core-remove-unnecessary-zero-initialization-in-damon_new_ctx.patch removed from -mm tree
Message-Id: <20261209054314.49AF51F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/core: remove unnecessary zero-initialization in damon_new_ctx()
has been removed from the -mm tree.  Its filename was
     mm-damon-core-remove-unnecessary-zero-initialization-in-damon_new_ctx.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>
Subject: mm/damon/core: remove unnecessary zero-initialization in damon_new_ctx()
Date: Mon, 02 Nov 2026 07:07:48 -0800

Patch series "mm/damon: various fixes and cleanup of code, test, and docs".

Fix and cleanup various parts of DAMON including its code, test, and
documentation.

Optimize the efficiency and monitoring accuracy of DAMON code with the
first five patches.  Remove unnecessary initializations in
damon_new_ctx() with patch 1 from Adrian Huang (Lenovo).  Align MMU
notifier ranges when clearing PTE/PMD young bits with patches 2 and 3
from Shubhang Kaushik (Ampere) and Aveline Noir.  Avoid DAMON_STAT idle
time percentile overflow on 32-bit architectures, and optimize out
unnecessary folio LRU isolation from DAMOS_MIGRATE action, with
patches 4 and 5 from Aveline Noir, respectively.

Fix and cleanup tests and documents with remaining four patches.  Let
sysfs.py test does not hang when it is executed under interactive
terminal with patch 6 from Jaeyeong Lee.  Fix typos, grammatical errors
and styles in DAMON_RECLAIM comments and DAMON_LRU_SORT user documents
with patches 7 and 8 from Manuel.  Finally, document how to disable
watermarks of DAMON_RECLAIM with patch 9 from Jinjie Ruan.


This patch (of 9):

damon_new_ctx() allocates the context structure using kzalloc(),
which already initializes all fields to zero.

The explicit initialization of passed_sample_intervals,
next_aggregation_sis, and next_ops_update_sis is therefore redundant.
In addition, they are later initialized by kdamond_init_ctx() before use.

Remove the unnecessary assignments to simplify the code.

Link: https://lore.kernel.org/20261102150757.93058-1-sj@kernel.org
Link: https://patch.msgid.link/20261102150757.93058-2-sj@kernel.org
Signed-off-by: Adrian Huang (Lenovo) <adrianhuang0701@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>
Cc: Enze Li <lienze@kylinos.cn>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: Jaeyeon Lee <jaeyeon.lee.dev@gmail.com>
Cc: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: "Shubhang Kaushik (Ampere)" <sh@gentwo.org>

 mm/damon/core.c |    5 -----
 1 file changed, 5 deletions(-)

--- a/mm/damon/core.c~mm-damon-core-remove-unnecessary-zero-initialization-in-damon_new_ctx
+++ a/mm/damon/core.c
@@ -919,11 +919,6 @@ struct damon_ctx *damon_new_ctx(void)
 	ctx->attrs.aggr_interval = 100 * 1000;
 	ctx->attrs.ops_update_interval = 60 * 1000 * 1000;
 
-	ctx->passed_sample_intervals = 0;
-	/* These will be set from kdamond_init_ctx() */
-	ctx->next_aggregation_sis = 0;
-	ctx->next_ops_update_sis = 0;
-
 	mutex_init(&ctx->kdamond_lock);
 	INIT_LIST_HEAD(&ctx->call_controls);
 	mutex_init(&ctx->call_controls_lock);
_

Patches currently in -mm which might be from adrianhuang0701@gmail.com are

fs-proc-task_mmu-avoid-spurious-seq_file-warning-on-interrupted-vma-lookup.patch

