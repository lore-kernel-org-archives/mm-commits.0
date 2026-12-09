Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794932;
	b=3hAGjq3C6q+WmTGD36NkOmTg+wqxXiS6yaIFGZ8Y/WMt9f1edCu5kKlzweGgPVwF02G4
	 n/uYxPUgm+rZl1RbMR5DTrpXxVGcagiYCSxPmMATRDzaTDk9OgPg3yaXcRpz5CpJeh5c0
	 pUSVaGliU9F5uJCG+1P4v+7UHcTtg+su3ySWbCTm/eIr+A5kzwR4y52mfbmnHE0Fp0Irg
	 SvoiodAw0enj28COJ6i4An3tEA8ySQw4dltzsKHugqniUKWRyvisA1qOh8P9cTY41MQIK
	 IqEvUD3qrR8A4CWtXtFdwD4PKzY93ZDGgh7t0R6IUYVHYJvm7ffl3q0BgoTtJfzcK0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794932;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=3eLfrUHHoMQ1bbP5HklCQRVojIZOJ/Tt8E3bP801gJ8=;
	b=K/ulVPhNXWBsyKWfHyURTS2XkEcGDTXHYC3Xjf6t4kos3R4g7LCqho4T5KwASMbjNfAK
	 MXpN8NAofLyGFJUOCzWyvnFiOJ2/d/52jCUHXS/mU6S4pr1CnzgI9Qh6nQxmk7vgQ+VcU
	 WNH2N2B99Izbp2WEiGYupU7pw3z+dx2lSrqC+/n1/R/zvvBo7fSe+GMnO8Zt58/VtR4cM
	 p6v3FtlnKA31i11b1uO6M8pJLB9jwNYrysx3Mz4r8qLoUjx52j6GNdvE06fMxcf8UnJSq
	 mq0LG82EAycp3gpon6JM0fn45fbZFulex2TKTnUz1WU1BdOPo1tIHPpfkxhl9jOxLQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wv1Rce6F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54064606A320;
	Wed,  9 Dec 2026 05:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wv1Rce6F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C29A31F00936;
	Wed,  9 Dec 2026 05:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794931;
	bh=3eLfrUHHoMQ1bbP5HklCQRVojIZOJ/Tt8E3bP801gJ8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=wv1Rce6FgvMzrx1NSn5zjAL/AEevmixApKMfOa007PpV7K6Mg830MuvPzEH72TEQD
	 762GNFe6famwyTcysXJDGDpNUyFdAbOZb4iLIgTtlzHlI3sRzvDtGJ3YVWzE49beqx
	 rT6ee+E1heIqpN1h201yBkcM/wbaVKQC9Ve5ITxs=
Date: Tue, 08 Dec 2026 21:42:11 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,pjw@kernel.org,
	muchun.song@linux.dev,glider@google.com,elver@google.com,dvyukov@google.com,
	aou@eecs.berkeley.edu,alex@ghiti.fr,liuyun01@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <7e0fc28c73fbb594c296f6121ca506392511ba5e.1793242457.git.liuyun01@kylinos.cn>
References: <7e0fc28c73fbb594c296f6121ca506392511ba5e.1793242457.git.liuyun01@kylinos.cn>
Subject: [merged mm-stable] kfence-fix-pool-cleanup-on-metadata-allocation-failure.patch removed from -mm tree
Message-Id: <20261209054211.C29A31F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: kfence: fix pool cleanup on metadata allocation failure
has been removed from the -mm tree.  Its filename was
     kfence-fix-pool-cleanup-on-metadata-allocation-failure.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Jackie Liu <liuyun01@kylinos.cn>
Subject: kfence: fix pool cleanup on metadata allocation failure
Date: Thu, 29 Oct 2026 10:57:41 +0800

Patch series "kfence: fix pool allocation failure handling", v2.

Fix the cleanup address and page reuse window in failed late KFENCE
initialization. Also let RISC-V boot if the early pool reservation fails.

Patch 2 depends on patch 1. Patch 3 can be applied independently.


This patch (of 3):

kfence_init_late() saves __kfence_pool in addr before allocating the pool,
so addr is still NULL if metadata allocation fails. The error path then
tries to free pages using that address.

Set addr after pool allocation so cleanup frees the allocated pool.

Link: https://lore.kernel.org/cover.1793242457.git.liuyun01@kylinos.cn
Link: https://patch.msgid.link/7e0fc28c73fbb594c296f6121ca506392511ba5e.1793242457.git.liuyun01@kylinos.cn
Fixes: cabdf74e6b31 ("mm: kfence: allocate kfence_metadata at runtime")
Signed-off-by: Jackie Liu <liuyun01@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>
Cc: Dmitry Vyukov <dvyukov@google.com>
Cc: Paul Walmsley <pjw@kernel.org>
Cc: AlexandreGhiti <alex@ghiti.fr>
Cc: Albert Ou <aou@eecs.berkeley.edu>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: <stable@vger.kernel.org>

 mm/kfence/core.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/kfence/core.c~kfence-fix-pool-cleanup-on-metadata-allocation-failure
+++ a/mm/kfence/core.c
@@ -999,7 +999,7 @@ static int kfence_init_late(void)
 {
 	const unsigned long nr_pages_pool = KFENCE_POOL_SIZE / PAGE_SIZE;
 	const unsigned long nr_pages_meta = KFENCE_METADATA_SIZE / PAGE_SIZE;
-	unsigned long addr = (unsigned long)__kfence_pool;
+	unsigned long addr;
 	unsigned long free_size = KFENCE_POOL_SIZE;
 	int err = -ENOMEM;
 
@@ -1032,6 +1032,7 @@ static int kfence_init_late(void)
 						 GFP_KERNEL | __GFP_SKIP_KASAN);
 #endif
 
+	addr = (unsigned long)__kfence_pool;
 	if (!kfence_metadata_init)
 		goto free_pool;
 
_

Patches currently in -mm which might be from liuyun01@kylinos.cn are


