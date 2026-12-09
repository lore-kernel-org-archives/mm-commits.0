Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836950;
	b=zCueiJ62Lpkylw7kMXfrZNfBFzF8DVJkQOjFZCGdC92Ltva4Qj9G2yNNthRJfgksgoSJ
	 RPwJ9x1GcHaQwtBsccteECpT5TCQ3IS/ZVdYPYmrK3SEe79yglyc6DjiNld9QXOR3OV+x
	 Y1vj5XwnFlk0O5sqERE/MFWsPl9/r4h79TIVKKXx3myE6tk9zP+R7l8BK4+acKk7YzQF6
	 LeipBpU0az1X5RgIhTn/z3OKYtBb/Fmedz98Cw0w9fk2Mon4Xnkytoyq1P39U7T96IRbs
	 U61wMJ+cxjhN0HScecXKVZz9bmpbE4ZUSnGJG7BZI5rNemPWVexvQbwSXcdleQOu1ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836950;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=5+sMzWIEcFhrHLarR4R+P/ncCGSH4niR6y7XlJinWvM=;
	b=XA32tNWgHNUkVGLbicuhxMjWY0QSrGdl9FzyBhCmbZ4UMlQtqbTC0qzRpQi4uHqyPRlL
	 ym5XVsx+G3Kb494uqtffXbGriR3aWXNtiTR3u1iexOtimo+O9c4eCc/50CDFPNk50LZ8q
	 yA2eR8bn5l4vPDqD6DRNGPgoWuiU98UaSqTWTByPnV/spdx8s+FcKYP2Buz/aYq9kk20U
	 9WnjNmJeMOfw7cPyQ/30r60uPJLn7HvsrBuYhwnHEEQx9HgSHiZC/Em7ODegYxGzsq4vA
	 myQF59+VZ/OtXl5fZWJdGOxFnZGSX5FSQEGw0MUh9aHg6tUDRanYh7CjIHDVrJZP95Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="DEB/JmTQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62691606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DEB/JmTQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E11A81F00A14;
	Wed,  9 Dec 2026 17:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836950;
	bh=5+sMzWIEcFhrHLarR4R+P/ncCGSH4niR6y7XlJinWvM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DEB/JmTQEeOgjMbPK5CZtR4KNyK4BVnMJo7kfOf1nkrzO264Ye/smggvj75jhL6PJ
	 q6aJZEOUBAB2+5TSxszV0tzq/EsSkJ/eNxTcb3QXVUb8DlPzP70hsoLRrsdxDbAum7
	 cdplxTMp33xEdUh3lpiTisTozc4mGmR3YSonLAHA=
Date: Wed, 09 Dec 2026 09:22:29 -0800
To: mm-commits@vger.kernel.org,richard120310@gmail.com,
	handyhandyman.adam@gmail.com,nickolai@csail.mit.edu,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261011115136.767838-1-nickolai@csail.mit.edu>
References: <20261011115136.767838-1-nickolai@csail.mit.edu>
Subject: [merged mm-nonmm-stable] lib-plist-add-a-plist_test-case-for-plist_requeue-on-the-last-priority-bucket.patch removed from -mm tree
Message-Id: <20261209172229.E11A81F00A14@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/plist: add a plist_test case for plist_requeue() on the last priority bucket
has been removed from the -mm tree.  Its filename was
     lib-plist-add-a-plist_test-case-for-plist_requeue-on-the-last-priority-bucket.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Nickolai Zeldovich <nickolai@csail.mit.edu>
Subject: lib/plist: add a plist_test case for plist_requeue() on the last priority bucket
Date: Sun, 11 Oct 2026 07:51:34 -0400

The plist_requeue() shortcut inserted the node at the head of the list
when the node was the first of the last priority bucket and had a
successor of the same priority, with an earlier bucket present (fixed by
43c91b152243 "lib/plist: fix plist_requeue() corrupting order in the last
bucket").

The CONFIG_DEBUG_PLIST self-test did not catch it: it only requeues nodes
it has just added, which are always the last of their bucket, so
plist_requeue() returned early every time.

Add a deterministic case for the failing shape: A(1) B(2) C(2), requeue B.
The expected result is A(1) C(2) B(2), with B at the end of the list; the
broken shortcut produced B(2) A(1) C(2).  Check it with a WARN() rather
than a BUG_ON(), and skip plist_test_check() when the warning fires, since
its BUG_ON()s would stop the boot on the misordered list; the node_list
and prio_list links of the result are still verified by plist_test_check()
when the order is right.

Boot-tested on QEMU virt with a riscv64 defconfig kernel plus
CONFIG_DEBUG_PLIST=y, built with LLVM=1.  With the fix applied the test
passes and the boot proceeds.  With the fix reverted the warning fires at
boot and the boot proceeds:

  [    0.864761] start plist test
  [    0.871849] ------------[ cut here ]------------
  [    0.871905] plist_requeue() put the node in front of the list
  [    0.872921] WARNING: lib/plist.c:295 at plist_test+0x33a/0x342, CPU#0: swapper/0/1
  ...
  [    0.885968] ---[ end trace 0000000000000000 ]---
  [    0.887060] end plist test

Link: https://patch.msgid.link/20261011115136.767838-1-nickolai@csail.mit.edu
Signed-off-by: Nickolai Zeldovich <nickolai@csail.mit.edu>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Adam Harshbarger <handyhandyman.adam@gmail.com>
Cc: I Hsin Cheng <richard120310@gmail.com>

 lib/plist.c |   21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

--- a/lib/plist.c~lib-plist-add-a-plist_test-case-for-plist_requeue-on-the-last-priority-bucket
+++ a/lib/plist.c
@@ -283,6 +283,27 @@ static int  __init plist_test(void)
 		plist_test_check(nr_expect);
 	}
 
+	/*
+	 * Requeue a node which is the first of the last priority run and has
+	 * a successor of the same priority, with an earlier run present: the
+	 * shortcut in plist_requeue() must append it at the end of the list,
+	 * not in front of the first run.  The random test above never
+	 * exercises this, since it only requeues nodes it has just added,
+	 * which are always the last of their run.  On failure warn and skip
+	 * plist_test_check(), which would BUG_ON() the misordered list.
+	 */
+	plist_head_init(&test_head);
+	for (i = 0; i < 3; i++) {
+		plist_node_init(test_node + i, i ? 2 : 1);
+		plist_add(test_node + i, &test_head);
+	}
+	plist_test_requeue(test_node + 1);
+	if (!WARN(plist_last(&test_head) != test_node + 1,
+		  "plist_requeue() put the node in front of the list\n"))
+		plist_test_check(3);
+	for (i = 0; i < 3; i++)
+		plist_del(test_node + i, &test_head);
+
 	printk(KERN_DEBUG "end plist test\n");
 
 	/* Worst case test for plist_add() */
_

Patches currently in -mm which might be from nickolai@csail.mit.edu are

lib-test_xarray-check-the-offset-of-new-root-nodes.patch
xarray-initialise-the-offset-of-a-new-root-node.patch

