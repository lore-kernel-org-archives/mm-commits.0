Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942361;
	b=mF7g050CFZITBkP8I+4GneLeIXU8LFqnsqTC/JEquV1SyqnccyBLCNVg2SuXmvfx16Oj
	 jnoHmh72NBvlDOwviE13ORNWiiynNybUXGyIEyLmC/X9UqaM+v7Pyc0zTtFMtX03mmAEU
	 N+yb3AD1zv5dznnSCBIJZZADwRoABx0k/sLsW3VVsT2QFRGuHOKV4f4/Eqmdn5/cOqH/S
	 kARJbL0JxtLYPSfWZwJebw1aQWiLsT9WqKbLvaz4fHrVgJowLvobMJ9GYA7JRx50NDNcd
	 x2BlyB9yp4iUzNT50b0+e4biHwC01sgcv6ImU3LBp4caWG/6sk/8LDIq6IeAqUpv9nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942361;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=V2T4zUkX1LwqX6Y+HPIL2/lY1j5y5EeLgqhDqGJdlbk=;
	b=cdHYWKPfssPP5/tR5NeTjIvE4fCkt2vhQGOHfCQzKpbqwkiMLUjIJbibSmXKPKXS4jBh
	 wOsR0s6jrNFRMWhr3zxZg7HyI4vG326R+qskoNC7gRtQtY66ji3BSyd8WUlkt8w0Oz5XF
	 2gEcwFszWcTKu7Uqi89qHhxL7decfoOl1Kpimne23gKqLn2rMCnedH9fMRx1aUBoLKcmR
	 Lzx5dD9dNpsVYn6MnYDtbTtxVp41xqNz6M7S0DNaqAQOKl7+UphrEYYHAVRolLiVH6BUc
	 jp6SASUhx8GBJRMLstRdSal7Ll/9hJBjC5Chnd6oEJrzTiSbwnz2NlGjcb026CAS7dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0+kINP3i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4034B606A31A;
	Thu, 10 Dec 2026 22:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0+kINP3i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A75F1F0092B;
	Thu, 10 Dec 2026 22:39:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942361;
	bh=V2T4zUkX1LwqX6Y+HPIL2/lY1j5y5EeLgqhDqGJdlbk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0+kINP3ivl8FmnqMPgyWPhI4hJK9VkiEnCVZRDC7c6wJ0GNfT99Wo/wFddBNT5Zl0
	 2vP4nMidLvSVIIYafuFk+dHUlbYFnv6RE1bzyfIUKksJWsRQDc3aYJh+xduVVU7JuK
	 ZVRckJYarP1vLKS2ENULhZg4VSwiOkXHwAcq4QdY=
Date: Thu, 10 Dec 2026 14:39:20 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,
	syzbot+73641b60a3bc11dfca8c@syzkaller.appspotmail.com,stable@vger.kernel.org,
	baoli.zhang@intel.com,akpm@linux-foundation.org,nickolai@csail.mit.edu
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261024014344.830116-1-nickolai@csail.mit.edu>
References: <20261024014344.830116-1-nickolai@csail.mit.edu>
Subject: [merged mm-stable] xarray-initialise-the-offset-of-a-new-root-node.patch removed from -mm tree
Message-Id: <20261210223921.0A75F1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: xarray: initialise the offset of a new root node
has been removed from the -mm tree.  Its filename was
     xarray-initialise-the-offset-of-a-new-root-node.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Nickolai Zeldovich <nickolai@csail.mit.edu>
Subject: xarray: initialise the offset of a new root node
Date: Fri, 23 Oct 2026 21:43:44 -0400

xas_alloc() sets node->offset only when the new node has a parent.  A root
node can retain a nonzero offset from its previous use in the slab.  While
xas_expand() links that root below a new one, an RCU walker can read the
stale offset and then the new parent pointer.  It can resume at the wrong
slot and report an entry at the wrong index or skip entries.

Initialize the offset to zero when allocating a root.  The old root
already has that offset when xas_expand() links it beneath the new root,
so remove the store to its offset during expansion.

Link: https://patch.msgid.link/20261024014344.830116-1-nickolai@csail.mit.edu
Fixes: 58d6ea3085f2 ("xarray: Add XArray unconditional store operations")
Signed-off-by: Nickolai Zeldovich <nickolai@csail.mit.edu>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: <syzbot+73641b60a3bc11dfca8c@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=73641b60a3bc11dfca8c
Tested-by: Baoli Zhang <baoli.zhang@intel.com>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: <stable@vger.kernel.org>

 lib/xarray.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/lib/xarray.c~xarray-initialise-the-offset-of-a-new-root-node
+++ a/lib/xarray.c
@@ -387,6 +387,8 @@ static void *xas_alloc(struct xa_state *
 		parent->count++;
 		XA_NODE_BUG_ON(node, parent->count > XA_CHUNK_SIZE);
 		xas_update(xas, parent);
+	} else {
+		node->offset = 0;
 	}
 	XA_NODE_BUG_ON(node, shift > BITS_PER_LONG);
 	XA_NODE_BUG_ON(node, !list_empty(&node->private_list));
@@ -617,10 +619,8 @@ static int xas_expand(struct xa_state *x
 		 * Now that the new node is fully initialised, we can add
 		 * it to the tree
 		 */
-		if (xa_is_node(head)) {
-			xa_to_node(head)->offset = 0;
+		if (xa_is_node(head))
 			rcu_assign_pointer(xa_to_node(head)->parent, node);
-		}
 		head = xa_mk_node(node);
 		rcu_assign_pointer(xa->xa_head, head);
 		xas_update(xas, node);
_

Patches currently in -mm which might be from nickolai@csail.mit.edu are


