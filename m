Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942328;
	b=RJLooTZpQDT6+z97oxmhVMDDFWc8K5d6wfW8ohX32dtwgV9KLozaDThnrcDm4mGvIa6h
	 a0lqP2nkdMAd7vybZNO9GTgQBKkXGGFAXtBLnMSoeqAeuOgEeU/ioEIH6ZAEn7IkLJzII
	 B1IQHuNTHhaZO4xn6Nkea1tVJvYl680wowUjgV85pIDVb2zGV8QKHpePN5cqCtSCFGTmH
	 yYmtkzCy9D8pzTxpaaOPUta9+FYFLxt9gI3eZW33mTqUxYVPvDUef1tinwheep31cgeGg
	 pVSoCjRVJiOSTs65OREejwYXFHWHZQUwcOH0hjnRZBL9I5u6YTiXG41+mEOkJ8w1t1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942328;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=DK7CkRRv8rxii264qC+PsIWi6jeIETcOBsX+B4knlJA=;
	b=R488I6JkzmPEUrTE5eLxqgox7N3DVEmvzLhfbjmjczaB2fA+Fo7Cz94RNIO88bQpuLGp
	 lftq5wy8g6tGymvmPC5mf9lHdrogGPrk9N81c4FqMYDSX3OzWx54A/J7l8zWlDnrSUUcI
	 aVCCx1wz7JyaYSBE2l/3wQ3UTOyRKM5ZjYmE3a8LaASPQ1TZKwQ/KIqc1rxZ3F2mGgaL/
	 QRqY1K/y40ROiPYU4iGgDQDOT5bjWpdi210EzLkyV6tB+JXKzHA7hgqTwtWkqPAznA2+k
	 9Zwpa9bNVMPOSoRHaOpzTy37AWllydvVqxkDTZKyKUEjHhrOXlg4B/yJgo2lOIwNWSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="Dp/vK0xx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747B5606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Dp/vK0xx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 164EE1F00936;
	Thu, 10 Dec 2026 22:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942328;
	bh=DK7CkRRv8rxii264qC+PsIWi6jeIETcOBsX+B4knlJA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Dp/vK0xxEVn8460QA149p3W7N/U/99Z4iE2Vnvf+noEIH49tFPy/zgXH2N6mpe9aY
	 i0/Q8eV0/8jBTgS7I9Dc6GoNh3XrjTFkb5uGjDnIqu1XqX3/PxYXrBNJE7Qf7P/2bj
	 GXccdUXB4xsMIh0EUcIyEJ2xCCNdMoCX5IdhHLkQ=
Date: Thu, 10 Dec 2026 14:38:47 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,surenb@google.com,
	liam@infradead.org,dchar@cslab.ece.ntua.gr,andrewjballance@gmail.com,
	aliceryhl@google.com,florian.schmaus@codasip.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261102-maple-tree-fix-slab-corruption-v2-1-d0037f04ecd6@codasip.com>
References: <20261102-maple-tree-fix-slab-corruption-v2-1-d0037f04ecd6@codasip.com>
Subject: [merged mm-stable] test_maple_tree-test-maple_range_64-node-below-the-root-in-rcu-mode.patch removed from -mm tree
Message-Id: <20261210223848.164EE1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: test_maple_tree: test maple_range_64 node below the root in RCU mode
has been removed from the -mm tree.  Its filename was
     test_maple_tree-test-maple_range_64-node-below-the-root-in-rcu-mode.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Florian Schmaus <florian.schmaus@codasip.com>
Subject: test_maple_tree: test maple_range_64 node below the root in RCU mode
Date: Mon, 02 Nov 2026 10:14:10 +0100

Commit baed735a956f ("maple_tree: fix maple_range_64 crashes in RCU mode")
fixed mt_free_walk() taking the metadata in the last slot of a
maple_range_64 node with 15 children for a child node.  The bug only
affects nodes at least two levels above the leaves.  The test added along
with the fix, check_range64_in_rcu(), uses a height 3 tree, in which the
root is the only such node.

The height 3 tree only exposes the bug because the same commit also
removed mt_clear_meta(), which used to clear the metadata of the root.  On
the code before that commit, the bug is only reachable below the root, and
the height 3 tree is destroyed without a crash.  If the metadata of the
root were cleared again, the existing test would no longer detect the bug.

Add a height 4 tree in which a child of the root has 15 children and keeps
its metadata in the last slot.  5191 insertions produce such a tree on a
64-bit build.  Destroying it crashes without the mt_free_walk() fix, with
or without mt_clear_meta().  For example, on the code before the fix, the
userspace test harness reports:

  lib/maple_tree.c:4755:27: runtime error: member access within
  misaligned address 0x00000000000e for type 'struct maple_node'

Link: https://patch.msgid.link/20261102-maple-tree-fix-slab-corruption-v2-1-d0037f04ecd6@codasip.com
Signed-off-by: Florian Schmaus <florian.schmaus@codasip.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Cc: Alice Ryhl <aliceryhl@google.com>
Cc: Andrew Ballance <andrewjballance@gmail.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Dimitris Charisis <dchar@cslab.ece.ntua.gr>

 lib/test_maple_tree.c |   13 +++++++++++++
 1 file changed, 13 insertions(+)

--- a/lib/test_maple_tree.c~test_maple_tree-test-maple_range_64-node-below-the-root-in-rcu-mode
+++ a/lib/test_maple_tree.c
@@ -3738,6 +3738,19 @@ static noinline void __init check_range6
 
 	mtree_destroy(mt);
 	rcu_barrier();
+
+	nr_entries = 5191; /* Height 4. Root child has 15 children + metadata */
+
+	MT_BUG_ON(mt, !mtree_empty(mt));
+	mt_init_flags(mt, MT_FLAGS_USE_RCU);
+
+	for (i = 0; i < nr_entries; i++) {
+		MT_BUG_ON(mt, mtree_test_insert_range(mt, i*10, i*10 + 9,
+						      xa_mk_value(i)));
+	}
+
+	mtree_destroy(mt);
+	rcu_barrier();
 }
 
 /*
_

Patches currently in -mm which might be from florian.schmaus@codasip.com are


