Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942360;
	b=uAu1nzBy2WajF6L+zUEOHI2UrO/KHhO4b48rvUkTKzQt2VxWG31Z8b7sXmZ0azuIXKq4
	 XSYlepzlWfHx2PRwsq1ey+9s4h1D05qWBA6Vs7zC/EMAhJr/DzvW2HBI9znrJgv81EyHQ
	 E39TzDC2f4RbgFBtL0rSsP7B6zhLWVs7kGuq/uyBroOszY4tM8PhfCZQ+/nN7jgqEKg5b
	 P9ME1HWxHBA8ATFML5pU62l4PR1FdaYHjhWHE0ciUYOkjtwCedihPA/DXCWBZ5omfJbus
	 eQIZbHSOmsBOrD3YxZv7PliTLplgQWJAu9s4XaaQJ82HwvY/0op1nUVcZpOO/zHkcdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942360;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=Lpkz+4t8/KQleFNmIVGKnM0DUr1XSsCB35Evj193ahI=;
	b=sJ+lEfFt0LJbJwHqDIzwNpct5lzxYa1XQ9EJFZ3V6r1Pt7rbOQSCnKQWjegkvSPF7nfC
	 aWv9Nlt8dOAYC0yud51E2wE6qItWXho8kjP0YBmhVfun9xD9LHgYYfcuxb3cM9S4npi83
	 fbqylNy8Tw+DG5iRhlP3iimxmEbuX7t+0wzYyjqpYc36CvecQyCXwo8IHNUrQnUdhKMzS
	 Ejs4MNQkzKFzqoily/IA5I+n6K2W6WGIktQNL79W14ZUXfTqwErA5bVPQlNsEdlDmYlQa
	 MWtpk7UlejjJY1EQLPiSXTn5dk3UXWC8IkrHNA8q0fOkXm4kL4XXtm8RqBe3ejr8rpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=V4uAAe4Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15828606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=V4uAAe4Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D26621F00A04;
	Thu, 10 Dec 2026 22:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942359;
	bh=Lpkz+4t8/KQleFNmIVGKnM0DUr1XSsCB35Evj193ahI=;
	h=Date:To:From:Subject;
	b=V4uAAe4ZLxDZX94m3Z/+HTjJhUzFw8oBT8Tf1xlzRK2G0/qaO5valN0qX6WFlUren
	 lXS547WdeuB8IhOkHmmRc2IjVN95Nw8cPuKLO87dyBYWBMw3YRaiWtx+Rz14i8pElp
	 PywXkwSj4+bmN42rkR5ks0OFZGIpfyMwceMYq99A=
Date: Thu, 10 Dec 2026 14:39:19 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,
	syzbot+73641b60a3bc11dfca8c@syzkaller.appspotmail.com,baoli.zhang@intel.com,
	nickolai@csail.mit.edu,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] lib-test_xarray-check-the-offset-of-new-root-nodes.patch removed from -mm tree
Message-Id: <20261210223919.D26621F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/test_xarray: check the offset of new root nodes
has been removed from the -mm tree.  Its filename was
     lib-test_xarray-check-the-offset-of-new-root-nodes.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Nickolai Zeldovich <nickolai@csail.mit.edu>
Subject: lib/test_xarray: check the offset of new root nodes
Date: Fri, 23 Oct 2026 21:43:44 -0400

Patch series "xarray: initialise the offset of a new root node", v2.

An RCU XArray walker can read a stale root offset just before another
thread grows the tree and links that root beneath a new one.  The walker
can then return an entry with the wrong index or skip entries.  Check the
root offset after slab reuse and initialize it on allocation.


This patch (of 2):

Free XArray nodes whose offsets are nonzero, then check that roots
created by xas_create() and xas_expand() have offset zero. An old
root with a stale offset can make a concurrent iterator resume in
the wrong slot after expansion.

Link: https://lore.kernel.org/r/20261024014344.830116-1-nickolai@csail.mit.edu
Signed-off-by: Nickolai Zeldovich <nickolai@csail.mit.edu>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Baoli Zhang <baoli.zhang@intel.com>
Cc: <syzbot+73641b60a3bc11dfca8c@syzkaller.appspotmail.com>

 lib/test_xarray.c |   33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

--- a/lib/test_xarray.c~lib-test_xarray-check-the-offset-of-new-root-nodes
+++ a/lib/test_xarray.c
@@ -370,6 +370,38 @@ static noinline void check_xa_shrink(str
 	}
 }
 
+static noinline void check_xa_root_offset(struct xarray *xa)
+{
+	DEFINE_XARRAY(tmp);
+	struct xa_node *node;
+
+	/* Free two nodes with non-zero offsets so the slab can reuse them */
+	xa_store_index(&tmp, 0, GFP_KERNEL);
+	xa_store_index(&tmp, 5UL << XA_CHUNK_SHIFT, GFP_KERNEL);
+	xa_store_index(&tmp, 6UL << XA_CHUNK_SHIFT, GFP_KERNEL);
+	xa_store_index(&tmp, 7UL << XA_CHUNK_SHIFT, GFP_KERNEL);
+	xa_erase_index(&tmp, 5UL << XA_CHUNK_SHIFT);
+	xa_erase_index(&tmp, 6UL << XA_CHUNK_SHIFT);
+	rcu_barrier();
+
+	/* A root created by xas_create() must have offset 0 */
+	XA_BUG_ON(xa, xa_store_index(xa, 1, GFP_KERNEL));
+	rcu_read_lock();
+	node = xa_to_node(xa_head(xa));
+	XA_BUG_ON(xa, node->offset != 0);
+	rcu_read_unlock();
+
+	/* And so must a root created by xas_expand() */
+	XA_BUG_ON(xa, xa_store_index(xa, XA_CHUNK_SIZE, GFP_KERNEL));
+	rcu_read_lock();
+	node = xa_to_node(xa_head(xa));
+	XA_BUG_ON(xa, node->offset != 0);
+	rcu_read_unlock();
+
+	xa_destroy(xa);
+	xa_destroy(&tmp);
+}
+
 static noinline void check_insert(struct xarray *xa)
 {
 	unsigned long i;
@@ -2336,6 +2368,7 @@ static int xarray_checks(void)
 	check_xa_load(&array);
 	check_xa_mark(&array);
 	check_xa_shrink(&array);
+	check_xa_root_offset(&array);
 	check_xas_erase(&array);
 	check_insert(&array);
 	check_cmpxchg(&array);
_

Patches currently in -mm which might be from nickolai@csail.mit.edu are


