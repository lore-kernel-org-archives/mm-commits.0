Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946294;
	b=nveg3I6TiAB0D9ZyCNYGMsWeOc1NkPWNiAr4CbaixVhRoY/r5ffAXXFKBHiFhE2aNjqh
	 nyoKk+wTk8e/ONXARNwIH+y9manSFGWCg1z/Cm2yxVYXvF4QQZAMro5taeA2S5jVHt+5l
	 V3srX2q1DcDn8a2qTfgZ/aVPjlAE/G6Fv8rq2yNJzkdRuEEYHKU3dbZVoUCNc5dRb6sPz
	 WDrvmhO2Kn6Ot1q6g0USzln9iSk7I3hFOHRX2ewV8hHGhmI4G7uUpc+fs4+y6fVhkIGp2
	 9j0PB5BYZFhM9slAWr2DWMtki2vxd/jI4oLkXFs02RkGCPPqE5sTgbo9DofVZEdaq5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946294;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=BsdNTns8FA2J7EipJwdplsA9Kw0wL7yvjKWZKeiXUto=;
	b=KP5sO4esUF77tuqeOUMaFBS6Yd5jr1k2eK50B+cxGub9L/gWfB1mOohQKfzFUWgNeJ0E
	 JPVrO/54BY4paZJU0Zh935DNVKdfFi5C0zrFNBMm+BcNHtu61Bw/CZW+qFbF1D0/2jy40
	 K8kunnQx7vdslD3Y4fL3w20Ewz8Xo+h1w+5rwVcv3w/RedFuiJPU7heLXpx2qU4FehlVh
	 F9+OOrJrpQdGWjJnH/JWRkz0s2zC9u63v5EtzFQr1xLdm1NmJzZ8rvHylR8W1jbZA/Wfk
	 1pAJYkQsZw/An6yYF0FI7qh2BODJmbwggqX/ee5AcQrUzUwfthqHmdJ2hNtm9CNuE0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gHTrz80G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF15606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gHTrz80G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBDF91F0092B;
	Thu, 10 Dec 2026 23:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946293;
	bh=BsdNTns8FA2J7EipJwdplsA9Kw0wL7yvjKWZKeiXUto=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=gHTrz80GLRg01e5JigDFPYr4+z/xvo90sOjTUXQTdFUN7MgZgHVJPn3gwF6wkbKkV
	 kadrlQ6wsNvd/+/jItyUOhhgoDHpVF3dYxSW+CjzJuKNtXHCk6weegR+3T+0r6FekB
	 J12abMUG2JUafj8EkJjPUk7CtJZ3nIFv8PvFiGi0=
Date: Thu, 10 Dec 2026 15:44:53 -0800
To: mm-commits@vger.kernel.org,njavali@marvell.com,mkp@kernel.org,
	james.bottomley@hansenpartnership.com,gr-qlogic-storage-upstream@marvell.com,
	jun930436@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205230723.96179-2-jun930436@gmail.com>
References: <20261205230723.96179-2-jun930436@gmail.com>
Subject: [merged mm-nonmm-stable] lib-btree-fix-btree_remove-of-a-key-0-that-is-not-in-the-tree.patch removed from -mm tree
Message-Id: <20261210234453.CBDF91F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/btree: fix btree_remove() of a key 0 that is not in the tree
has been removed from the -mm tree.  Its filename was
     lib-btree-fix-btree_remove-of-a-key-0-that-is-not-in-the-tree.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Jyun-An Chen <jun930436@gmail.com>
Subject: lib/btree: fix btree_remove() of a key 0 that is not in the tree
Date: Sun, 06 Dec 2026 07:07:22 +0800

Patch series "lib/btree: fix two bugs with key 0".

Unused slots in a lib/btree node hold key 0, and inner node keys can
be lowered to 0, so key 0 is not handled correctly in two places.
Patch 1 fixes btree_remove() of a key 0 that is not in the tree, which
drops another entry from the tree and can write in front of the node.
Patch 2 fixes btree_get_prev() wrapping around below key 0, which makes
a btree_for_each_safe*() loop never terminate.

The only in-tree user of lib/btree is qla2xxx, and I could not find a
path there that hits either bug, so this is not known to fix a problem
that users see today.  Key 0 is a valid key, though, and these fixes
keep a future user of the library from running into them.


This patch (of 2):

Unused slots in a btree node hold key 0 and a NULL value.  When
btree_remove() is called for key 0 and the tree does not contain it,
getpos() stops at the first unused slot of the leaf (pos == fill), and
keycmp() reports a match.  btree_remove_level() then removes that slot:
nothing is shifted, and clearpair(geo, node, fill - 1) wipes the
smallest real entry of the leaf, which is dropped from the tree without
its value being returned to the caller.  If the leaf is the empty root
node left behind after the last entry was removed, fill is 0 and
clearpair() writes in front of the node.  If the leaf is full, pos is
geo->no_pairs and keycmp() reads a value slot as if it were a key.

For example, with keys 1..5 in a btree32, btree_remove() of key 0
returns NULL, and afterwards btree_lookup() of key 1 returns NULL too.

Treat pos == fill as a miss.

Link: https://lore.kernel.org/20261205230723.96179-1-jun930436@gmail.com
Link: https://patch.msgid.link/20261205230723.96179-2-jun930436@gmail.com
Fixes: 5db53f3e80de ("[LogFS] add new flash file system")
Signed-off-by: Jyun-An Chen <jun930436@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: James Bottomley <james.bottomley@hansenpartnership.com>
Cc: Martin K. Petersen <mkp@kernel.org>
Cc: Nilesh Javali <njavali@marvell.com>
Cc: QLOGIC ML <gr-qlogic-storage-upstream@marvell.com>

 lib/btree.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/lib/btree.c~lib-btree-fix-btree_remove-of-a-key-0-that-is-not-in-the-tree
+++ a/lib/btree.c
@@ -600,7 +600,7 @@ static void *btree_remove_level(struct b
 	node = find_level(head, geo, key, level);
 	pos = getpos(geo, node, key);
 	fill = getfill(geo, node, pos);
-	if ((level == 1) && (keycmp(geo, node, pos, key) != 0))
+	if (level == 1 && (pos == fill || keycmp(geo, node, pos, key) != 0))
 		return NULL;
 	ret = bval(geo, node, pos);
 
_

Patches currently in -mm which might be from jun930436@gmail.com are


