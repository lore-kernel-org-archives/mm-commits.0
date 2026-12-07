Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605947;
	b=wx2dzGE7KsOILJELuAdHSm0rMDRAdPIOacRLfbPj0eDwU2i/W2aAPs4JZ5PGCh0MQEdJ
	 NBhlemN/PlGas6lsrW9rL5zYIDQCPXBuCQtMTMnKxm2FwbZ9OxNFmVYozSJzlJKMdiQjZ
	 QrPLHZBPI/eZvKghGBEeV2e/2ErTfxx5GMv+htW7PpZDeaqC0uSAtV8FUtBPWAnyB+N7g
	 K1N6ObWoTbJWJModJT+XXo6JTblAbRRnS2Ilfhd0kBEcrTbaddd2IZa+cRHF8YMKR8Ykk
	 VA0RDt68hdpttKWtdoAGVJfYikS2V3Y/9B98f5CDM5xyElkI/pnUQaUrQ+cTe65JzyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605947;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=a+kml9h0QdsNV3ny1K+BUTT9urigvVDN0GFKCSTi2nE=;
	b=e+ofg5EcL1TEGwnPCKW2FvcYAQGYCCOotMFmH876PW2elS64cXYArUKfXV7iT/JPESwa
	 DfUCkk7v6SNbdsycd7Rz4MIUVaQ6Uj5quvIvSDdcO/hKMGPBeX4J3W+k7hS8t65acJfj1
	 ohgdxwjzZnmZYhZwddoj0DbHPRHJHwt77J7DgrdTIOLs4VXISzukn+Ktit8kT7ZhPXliQ
	 fpxzVS/+nZbqTubQhflBNV9trMAoIu5sbp+0mk6qxelGJieyA3XEtJm5hkdxnACOucr2I
	 EH+bAbNprvQ7AE7SD2bE2SqEVRFOIjgcu/LgYMhvpMaQTcVHA7Ew42F0/cv0f61pNcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Xb4OstWg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725EB606A31F
	for <mm-commits@vger.kernel.org>; Mon,  7 Dec 2026 01:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Xb4OstWg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D8D31F0093B;
	Mon,  7 Dec 2026 01:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796605947;
	bh=a+kml9h0QdsNV3ny1K+BUTT9urigvVDN0GFKCSTi2nE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Xb4OstWg27oEUED2zlfyHsTjbo78t3nM3CjuQCRL4p3xZZLwEAgd/scbkNXEYppuo
	 Jd4OmSDwA5cTlhNc/vh4cAn2lh/1zSC3RJ+y4mONjq8JDKTlguBBn/XJqr5nIYNaNj
	 tMXdHyBz2zAIlO4L2buAb2EXcj0igDCvOlWVjJRE=
Date: Sun, 06 Dec 2026 17:12:26 -0800
To: mm-commits@vger.kernel.org,njavali@marvell.com,mkp@kernel.org,
	james.bottomley@hansenpartnership.com,gr-qlogic-storage-upstream@marvell.com,
	jun930436@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205230723.96179-2-jun930436@gmail.com>
References: <20261205230723.96179-2-jun930436@gmail.com>
Subject: + lib-btree-fix-btree_remove-of-a-key-0-that-is-not-in-the-tree.patch added to mm-nonmm-unstable branch
Message-Id: <20261207011227.3D8D31F0093B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: lib/btree: fix btree_remove() of a key 0 that is not in the tree
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     lib-btree-fix-btree_remove-of-a-key-0-that-is-not-in-the-tree.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/lib-btree-fix-btree_remove-of-a-key-0-that-is-not-in-the-tree.patch

This patch will later appear in the mm-nonmm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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

lib-list_sort-drop-stale-reference-to-plug_ctx_cmp.patch
lib-btree-fix-btree_remove-of-a-key-0-that-is-not-in-the-tree.patch
lib-btree-stop-btree_get_prev-from-wrapping-around-below-key-0.patch

