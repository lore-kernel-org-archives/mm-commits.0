Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438829;
	b=W+Gnlo6JcigMOUw3mRjfMa1ODC5tDwAlhuu08S9RawIdpCOz4M3uKhPwYMH7FtvRIFp/
	 CauB9a7+J1yGp5xa5zUFi8EmSF53v29sEB7rBI2tzIVUXqeXujXDN5L7FF64uCROBUmIq
	 k6KN5KC0e65Y6tMES/cNP4tElUkJj1d/4U0AQez6kZlKzIN9N9nfMXUMZ22tdM2OlOwdf
	 OFZOx8OcitWxjVr97iWAEpczZ6rSgEIrB1RvtsLjVFotus9g/XwxYlymza6GR4Hbt6nlb
	 vd75LPFvOQYgtBzmJSfTqSVY0o8axhmXJ3oFMuNFlmeR6BbtbBh3tx9/lidKYEUXw5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438829;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ipG2F3hhuhF9b11LTSO+VCvbKqcBSfikcPjvADXCoGY=;
	b=FFU0sFTrrRwjJTnv6VgXsraPZuoCrjrpGw55gO/VorZ6BdHXoledLm6x3J8V7N4CcZt0
	 G2b+s/Z9Yln4K7nKYsiZo3/v4OXOEHFrC1c3WuicJOOhjaDyBfbJMXINCukgRVq9R0VO0
	 09krwDZe9A+LRcQ87dFV6DAqGWEypG7k3CHcZpcaK7m8r8JKRMzceGiyylpVNXrzyZce7
	 dXtgqu3pGpCA8D9VbhduxsgBf38367LjhTE99sjA83nIlGxj3J7IuxFKNTwhXgAiUIpXv
	 sFOf1Y1NT+zGbwDAyj/acAj/q5m0wtc2AWRbvJA44WYp2B4MfUvlVr57EJc2k5INcYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DbebdtB7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66874606A31F
	for <mm-commits@vger.kernel.org>; Mon, 28 Dec 2026 06:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DbebdtB7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE9451F000D9;
	Mon, 28 Dec 2026 06:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798438828;
	bh=ipG2F3hhuhF9b11LTSO+VCvbKqcBSfikcPjvADXCoGY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DbebdtB7h7tkAF7t0IhQ/JwvImw1svSzI9U5sYjN2HczsZsty/HwSbgtFBn0BjP/I
	 UinI79iwGKRxDnjOK+jQi/tzdvEIA/yHxqF16o1zA/ffDlGl2UzU55pAkJUvB/4S47
	 Gjfq+bay6FGdwT7x1zv+SGXTcSp8CUpnpHo332j4=
Date: Sun, 27 Dec 2026 22:20:28 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,nickolai@csail.mit.edu,
	malhyuk97@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261212150802.177832-1-malhyuk97@gmail.com>
References: <20261212150802.177832-1-malhyuk97@gmail.com>
Subject: + xarray-clear-the-parent-slot-before-freeing-the-node.patch added to mm-new branch
Message-Id: <20261228062028.CE9451F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: xarray: clear the parent slot before freeing the node
has been added to the -mm mm-new branch.  Its filename is
     xarray-clear-the-parent-slot-before-freeing-the-node.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/xarray-clear-the-parent-slot-before-freeing-the-node.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
Subject: xarray: clear the parent slot before freeing the node
Date: Sun, 13 Dec 2026 00:08:02 +0900

xas_delete_node() passes the node to xa_node_free(), which queues it with
call_rcu(), before it clears the pointer that still reaches the node:
xa_head for a root node, or parent->slots[offset] otherwise.  A lockless
walker that loads that pointer after the grace period has started can
climb into the node through it and read the node after it is freed, the
same way xas_find(), xas_find_marked(), xas_next() and xas_prev() step
into a slot.

This is the teardown-side counterpart of the bug 9378306c5d3d ("xarray:
clear the new head's parent before freeing the old head") fixed in
xas_shrink().  radix_tree_delete_node() unlinks the node before freeing
it.

Clear xa_head / the parent slot before freeing the node.

Found by auditing the node teardown paths for the same free-before-unlink
ordering after 9378306c5d3d.

Link: https://patch.msgid.link/20261212150802.177832-1-malhyuk97@gmail.com
Fixes: 58d6ea3085f2 ("xarray: Add XArray unconditional store operations")
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Nickolai Zeldovich <nickolai@csail.mit.edu>
---
Tested on x86_64 with lockdep.  The reader was xa_find() from
/proc/net/dev, the writer was deletion of dummy network devices
(xa_erase() on net->dev_by_index).

Without the patch, 5 minutes unmodified: no failure, but 4032 of 4159
nodes were still linked from their parent when passed to call_rcu().
With a test delay that holds a reader in the node after the grace period
has started, and KASAN on, a hit in 20 seconds:

  BUG: KASAN: slab-use-after-free in xas_find+0x605/0x730

freed by the RCU callback of the node erased by unlist_netdevice().

With KASAN off, and the freed node made to be reallocated for another
xarray (staged by the test; 60 seconds of ordinary stores on another
CPU never got the node), xa_find() returned an entry of that other
xarray in 2 of 236 windows, and dev_seq_next() used it as a net_device:

  BUG: kernel NULL pointer dereference, address: 00000000000001a9
  RIP: dev_seq_next+0x56/0x80

With the patch and the same delays: 3267 windows, no KASAN or lockdep
report, 0 of 4159 nodes linked when freed, and in the 60 second run with
reuse no BUG, oops or WARNING.  test_xarray.ko passed 158825714 of
158825714.  Not run: other architectures, readers other than xa_find().

 lib/xarray.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/lib/xarray.c~xarray-clear-the-parent-slot-before-freeing-the-node
+++ a/lib/xarray.c
@@ -503,16 +503,17 @@ static void xas_delete_node(struct xa_st
 		parent = xa_parent_locked(xas->xa, node);
 		xas->xa_node = parent;
 		xas->xa_offset = node->offset;
-		xa_node_free(node);
 
 		if (!parent) {
 			xas->xa->xa_head = NULL;
 			xas->xa_node = XAS_BOUNDS;
+			xa_node_free(node);
 			return;
 		}
 
 		parent->slots[xas->xa_offset] = NULL;
 		parent->count--;
+		xa_node_free(node);
 		XA_NODE_BUG_ON(parent, parent->count > XA_CHUNK_SIZE);
 		node = parent;
 		xas_update(xas, node);
_

Patches currently in -mm which might be from malhyuk97@gmail.com are

xarray-clear-the-parent-slot-before-freeing-the-node.patch

