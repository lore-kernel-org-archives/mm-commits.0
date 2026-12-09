Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837047;
	b=IqneIZW485MMzV1EKd+noxAtlM4phpnJbuHNSv0HZLfCKDOwETiCl+Uyf88M2WkMkeSQ
	 kLuBdrsHwZM8pLg6ZoPWUqvnF+eldD+uw0SJ8dZsgHqqz/5bU0QxzHFCe+MNagbKSltRI
	 pe+u95QzCbdo3hoxajQtAnL5k7+Yq4xGnAzoFOa4DXHZXEcyFnKxwncqIhfGQJFtpGLaP
	 opWG8PmJVcZ5VP/19yuwkBMXXplBSIuSUVSqskvj85SWZJjOUImKf1G9cT8ah8J4o48oY
	 Mgifzh8BNrTteUsrgqOvBMrBJGs1T1XClmkbH4RCJq0cyOryg+smb+08JSSsFzdHwQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837047;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ierQCw8mVb2oE1tQAaLJW1WJp2L3jxND3P5y5xJ4fFA=;
	b=YCnzPYq1EhqvH6ffMedtdEtDMm/VuVId+NRIp+TSYVtWG6pLB1kZbwg1FCqilr/qQw69
	 9c6JA8/ruq/xx33tA1id1jgovw0w92B58CXLUtm/Y18IBiecjAfndPeC1oLQi+QyZvdOS
	 W+CPnVlOu/9Fiim3U/+79VEgeEWxAC/AiST7hjEzb7R0tXZw7k65QWKR9ZfsNKjU3IA/6
	 uLrBJ/yWxOxPjr7x8UsfITVq/vsxlZOCzqpBdhDiamIfzmHX3ZOvULCkECl9FHRp0BZ2l
	 9jRrzDGvrQT7efIBnyxFwgSfsNxMYQJCmj/21tPLcLJWQ/MEIam7Kyd6BnP0dwbiBCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="R9R/5xRZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E403606A335
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=R9R/5xRZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336CA1F0092B;
	Wed,  9 Dec 2026 17:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837047;
	bh=ierQCw8mVb2oE1tQAaLJW1WJp2L3jxND3P5y5xJ4fFA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=R9R/5xRZppTwBU4SUL6cToXir2BgnT9Fcr0vS/l8Gimxpo2EiMkw8V0LAAkl/61Sa
	 RR0gmaCM6t7lmjx2mZqQDw3smUdLomkTUAULyNMdUPVJVzKtDVWYqdvqSiFTxEeL2C
	 nCHrMWCHcIcpwwZlJxlaRLWA9RWV87bKZYazJoqs=
Date: Wed, 09 Dec 2026 09:24:06 -0800
To: mm-commits@vger.kernel.org,raemoar63@gmail.com,hch@lst.de,
	fredrik.noring@gmail.com,david@davidgow.net,brendan.higgins@linux.dev,
	amit.patole@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261106-kunit-genalloc-v1-1-ba1ea397dfd8@gmail.com>
References: <20261106-kunit-genalloc-v1-1-ba1ea397dfd8@gmail.com>
Subject: [merged mm-nonmm-stable] lib-genalloc-dont-dereference-a-null-pool-in-gen_pool_dma_alloc.patch removed from -mm tree
Message-Id: <20261209172407.336CA1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/genalloc: don't dereference a NULL pool in gen_pool_dma_[z]alloc()
has been removed from the -mm tree.  Its filename was
     lib-genalloc-dont-dereference-a-null-pool-in-gen_pool_dma_alloc.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Amit Patole <amit.patole@gmail.com>
Subject: lib/genalloc: don't dereference a NULL pool in gen_pool_dma_[z]alloc()
Date: Fri, 06 Nov 2026 09:02:32 -0500

Patch series "lib/genalloc: fix a NULL pool check and add KUnit tests".

genalloc has no unit tests, so patch 2 adds a KUnit suite.  Writing it
turned up that gen_pool_dma_alloc() and gen_pool_dma_zalloc() crash on a
NULL pool, while the other DMA helpers return NULL as gen_pool_dma_alloc()
originally did.  Patch 1 restores the check; no in-tree caller passes a
NULL pool, so it is not marked for stable.

Tested on UML with a kunitconfig of CONFIG_KUNIT=y and
CONFIG_GENALLOC_KUNIT_TEST=y: 12/12 pass with patch 1, and
genalloc_dma_test crashes without it.


This patch (of 2):

gen_pool_dma_alloc() returned NULL for a NULL pool since it was added. 
Commit cf394fc5f715 ("lib/genalloc.c: Add algorithm, align and zeroed
family of DMA allocators") moved that check into
gen_pool_dma_alloc_algo(), but gen_pool_dma_alloc() now reads pool->algo
and pool->data before calling it, so a NULL pool is dereferenced instead. 
gen_pool_dma_zalloc(), added by the same commit, has the same problem. 
The _algo() and _align() variants still return NULL.

All in-tree callers check the pool before calling, so this is not known to
be reachable today, but the four entry points disagree and the original
behaviour is easy to restore.  Check for a NULL pool before dereferencing
it.

Found by a KUnit test for lib/genalloc.c, which crashed in
gen_pool_dma_alloc(NULL, ...) on UML.  An AI coding assistant (Claude Opus
5.5) was used to write that test and this change; with it the test passes.

Link: https://lore.kernel.org/20261106-kunit-genalloc-v1-0-ba1ea397dfd8@gmail.com
Link: https://patch.msgid.link/20261106-kunit-genalloc-v1-1-ba1ea397dfd8@gmail.com
Fixes: cf394fc5f715 ("lib/genalloc.c: Add algorithm, align and zeroed family of DMA allocators")
Signed-off-by: Amit Patole <amit.patole@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Christoph Hellwig <hch@lst.de>
Cc: Brendan Higgins <brendan.higgins@linux.dev>
Cc: David Gow <david@davidgow.net>
Cc: Rae Moar <raemoar63@gmail.com>
Cc: Fredrik Noring <fredrik.noring@gmail.com>

 lib/genalloc.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/lib/genalloc.c~lib-genalloc-dont-dereference-a-null-pool-in-gen_pool_dma_alloc
+++ a/lib/genalloc.c
@@ -340,6 +340,9 @@ EXPORT_SYMBOL(gen_pool_alloc_algo_owner)
  */
 void *gen_pool_dma_alloc(struct gen_pool *pool, size_t size, dma_addr_t *dma)
 {
+	if (!pool)
+		return NULL;
+
 	return gen_pool_dma_alloc_algo(pool, size, dma, pool->algo, pool->data);
 }
 EXPORT_SYMBOL(gen_pool_dma_alloc);
@@ -418,6 +421,9 @@ EXPORT_SYMBOL(gen_pool_dma_alloc_align);
  */
 void *gen_pool_dma_zalloc(struct gen_pool *pool, size_t size, dma_addr_t *dma)
 {
+	if (!pool)
+		return NULL;
+
 	return gen_pool_dma_zalloc_algo(pool, size, dma, pool->algo, pool->data);
 }
 EXPORT_SYMBOL(gen_pool_dma_zalloc);
_

Patches currently in -mm which might be from amit.patole@gmail.com are


