Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931886;
	b=zLH+Kv83arWrSFdU74gxAhNHpjcr+voA64S92rhL0EAF2NlwohuNhvt6mMUXaMW60q+M
	 FlxnUn0u4jlD9d3CpvWAcms/Df6ZtuzKTbRk7lXZL97kZMqceVe0JAR7N/yKX0HE29KUN
	 MKyLuLRe3P3nyDOk20eLAd5mIWnd9e/4RAtRcFbOEqhkKPHCLY5qZ+fqVcqEMvAPYbtW/
	 q8FOlRisLjjoLOKA2S+RswWFFiC9LU4K2cxvCGuyaz3wh3dZv5HODP9qb5jaFd3b4WZsl
	 H2fqcB49e9QA+RQ5mSwgZ7g9Bi3kLlN8G7z6iQYqD+2JpiRGNDufhI8GU4lZbJJ5LsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931886;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Ik4PbY5NFHikHLn641iHafQxxzHl5aZmzYcz1R+DgHE=;
	b=cvukX+JKg/VEctWzlgFSf/iJTLmDvkCIFFQJCecROWEgaqx0pr9RLUAwfMUdGZbcLQU0
	 yvc3fMGDlSonQV+2wm7XoQQ0ugHtcF9hWw+4NqLNRCi2VLfo+cguzE49asFQ2zSiMGujb
	 0al2n5AFCLFgHymTFpibFdCqOFHx2mu4RrdDkkSHK2Hw2nqDvFZ1aaNr3a2ctRvoYGmTM
	 zHp/i9qHUQzDuumGjBiQplsbsE8YDAud2qZPJZA0UcqnX4bq1tALeYPnZ7DHaaAeXs4GP
	 2doTL1Hw2l0zp/uHMcIl+UVnxFwcAW2Mt5QXOSlMiA90l67cjc+sfVHFTgfboSgN3+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="VOsVnN0/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB87D606A31A;
	Thu, 10 Dec 2026 19:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VOsVnN0/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49E521F00936;
	Thu, 10 Dec 2026 19:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796931886;
	bh=Ik4PbY5NFHikHLn641iHafQxxzHl5aZmzYcz1R+DgHE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=VOsVnN0/x5fRpKu8cWJOk6uoNica3/DAAxDwlkipa4nMrw6wPfDUWjzJE31bSo7E0
	 BX0FCCF7kCw7d/NbQOoUik82itWCDx3uPq/rf8YBsCIBdpKqUk5SaMRAvIED71QIKc
	 lkGNviqbUtrV34PwuXXeUWLp2wUyTc/0bSjkPpEo=
Date: Thu, 10 Dec 2026 11:44:45 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,mark@fasheh.com,
	joseph.qi@linux.alibaba.com,jiashengjiangcool@gmail.com,heming.zhao@suse.com,
	mar@talkjune.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <R6eWgzA9YeOO7e42o6uuK4vt8ZGMaORd5K7H@talkjune.com>
References: <R6eWgzA9YeOO7e42o6uuK4vt8ZGMaORd5K7H@talkjune.com>
Subject: + ocfs2-validate-the-extent-list-of-a-refcount-tree-root.patch added to mm-nonmm-unstable branch
Message-Id: <20261210194446.49E521F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: validate the extent list of a refcount tree root
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-validate-the-extent-list-of-a-refcount-tree-root.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-validate-the-extent-list-of-a-refcount-tree-root.patch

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
From: Mar Dominguez <mar@talkjune.com>
Subject: ocfs2: validate the extent list of a refcount tree root
Date: Thu, 10 Dec 2026 07:01:11 +0000

ocfs2_validate_refcount_block() checks rf_records of a refcount leaf but
skips a tree root (OCFS2_REFCOUNT_TREE_FL), on the grounds that its
rf_list is checked by ocfs2_validate_extent_block().  It is not: that
validator only runs on the extent blocks below the root, so l_count and
l_next_free_rec of the root list are used as read from disk.

ocfs2_get_refcount_rec() walks rf_list.l_recs[] down from l_next_free_rec
- 1 and __ocfs2_find_path() walks it up to l_next_free_rec, so a
copy-on-write write or a reflink on a refcount tree whose root says
l_next_free_rec = 0xffff indexes up to 1 MiB past the 4 KiB block, and an
oversized l_count lets the extent tree code insert records past it.  With
l_next_free_rec = 0, rec stays NULL in ocfs2_get_refcount_rec() and is
dereferenced.

ocfs2_get_refcount_rec() also passes the leaf a root record points to
straight to ocfs2_find_refcount_rec_in_rl().  If that leaf has
OCFS2_REFCOUNT_TREE_FL set, the rl_count/rl_used checks added by commit
4ca62df6bc07 ("ocfs2: validate rl_used against rl_count in refcount block
validator") are skipped for it, and rl_used is used unchecked.

Check l_count, l_next_free_rec and l_tree_depth of a tree root when the
block is read.  l_count is set from ocfs2_extent_recs_per_rb() when the
root is created and never changes.  A root never has zero records on disk:
ocfs2_remove_refcount_extent() turns it back into a leaf in the same
transaction that removes its last record.  l_tree_depth must be below
OCFS2_MAX_PATH_DEPTH, the size of an ocfs2_path: ocfs2_new_path() enforces
that with a BUG_ON(), ahead of the ocfs2_error() check in
__ocfs2_find_path().  In ocfs2_get_refcount_rec(), also fail if rec is
NULL (which an empty leaf extent block of a deeper tree can still cause,
without rejecting valid lookups below the leftmost leaf's e_cpos), and if
the leaf is itself a tree block.

Jiasheng Jiang posted a NULL-deref check in ocfs2_get_refcount_rec() in
January [1] without a reproducer; the images below are one.  Andrew
pointed at the root list gap in Sashiko's review of the rl_used patch [2].

Unpatched, on crafted images (x86_64 QEMU, clang 20 with KASAN and
UBSAN_BOUNDS, so l_recs[] is checked against __counted_by(l_count)):
- root l_next_free_rec = 0xffff, copy-on-write of a reflinked cluster:
    UBSAN: array-index-out-of-bounds in fs/ocfs2/refcounttree.c:1162:10
    index 65534 is out of range for type 'struct ocfs2_extent_rec[]'
- root l_next_free_rec = 0, same write:
    KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
    RIP: 0010:ocfs2_get_refcount_rec+0xdc3/0x1270
- a leaf with OCFS2_REFCOUNT_TREE_FL set, same write:
    UBSAN: array-index-out-of-bounds in fs/ocfs2/refcounttree.c:943:10
    index 2 is out of range for type 'struct ocfs2_refcount_rec[]'
    kernel BUG at fs/ocfs2/refcounttree.c:3278!

With this patch, the same images are rejected when the refcount block is
read, the write fails with -EROFS, and nothing is reported.  So is a root
with l_tree_depth = OCFS2_MAX_PATH_DEPTH.  An unmodified tree root with
two leaf blocks still works, including emptying the leftmost leaf and then
reflinking a cluster below the remaining leaf's e_cpos.

Found and written with an LLM coding assistant.

Link: https://patch.msgid.link/R6eWgzA9YeOO7e42o6uuK4vt8ZGMaORd5K7H@talkjune.com
Link: https://lore.kernel.org/ocfs2-devel/20260118190523.42581-1-jiashengjiangcool@gmail.com/ [1]
Link: https://lore.kernel.org/ocfs2-devel/20260710133355.7c0b0d781d148f1262138902@linux-foundation.org/ [2]
Fixes: e73a819db9c2 ("ocfs2: Add support for incrementing refcount in the tree.")
Signed-off-by: Mar Dominguez <mar@talkjune.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Jiasheng Jiang <jiashengjiangcool@gmail.com>
Cc: <stable@vger.kernel.org>

 fs/ocfs2/refcounttree.c |   59 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 56 insertions(+), 3 deletions(-)

--- a/fs/ocfs2/refcounttree.c~ocfs2-validate-the-extent-list-of-a-refcount-tree-root
+++ a/fs/ocfs2/refcounttree.c
@@ -147,10 +147,40 @@ static int ocfs2_validate_refcount_block
 	/*
 	 * rf_records (rl_count/rl_used/rl_recs[]) is only meaningful when
 	 * this block is not an interior tree block (OCFS2_REFCOUNT_TREE_FL);
-	 * in that case the same union bytes hold an extent list (rf_list)
-	 * instead, which is validated by ocfs2_validate_extent_block().
+	 * in that case the same union bytes hold the root extent list
+	 * (rf_list) instead.  ocfs2_validate_extent_block() only checks
+	 * the extent blocks below the root, so check rf_list here.
 	 */
-	if (!(le32_to_cpu(rb->rf_flags) & OCFS2_REFCOUNT_TREE_FL)) {
+	if (le32_to_cpu(rb->rf_flags) & OCFS2_REFCOUNT_TREE_FL) {
+		if (le16_to_cpu(rb->rf_list.l_count) !=
+		    ocfs2_extent_recs_per_rb(sb)) {
+			rc = ocfs2_error(sb,
+					 "Refcount block #%llu has an invalid l_count of %u\n",
+					 (unsigned long long)bh->b_blocknr,
+					 le16_to_cpu(rb->rf_list.l_count));
+			goto out;
+		}
+
+		if (!rb->rf_list.l_next_free_rec ||
+		    le16_to_cpu(rb->rf_list.l_next_free_rec) >
+		    le16_to_cpu(rb->rf_list.l_count)) {
+			rc = ocfs2_error(sb,
+					 "Refcount block #%llu has an invalid l_next_free_rec of %u (l_count %u)\n",
+					 (unsigned long long)bh->b_blocknr,
+					 le16_to_cpu(rb->rf_list.l_next_free_rec),
+					 le16_to_cpu(rb->rf_list.l_count));
+			goto out;
+		}
+
+		if (le16_to_cpu(rb->rf_list.l_tree_depth) >=
+		    OCFS2_MAX_PATH_DEPTH) {
+			rc = ocfs2_error(sb,
+					 "Refcount block #%llu has an invalid l_tree_depth of %u\n",
+					 (unsigned long long)bh->b_blocknr,
+					 le16_to_cpu(rb->rf_list.l_tree_depth));
+			goto out;
+		}
+	} else {
 		if (le16_to_cpu(rb->rf_records.rl_count) !=
 		    ocfs2_refcount_recs_per_rb(sb)) {
 			rc = ocfs2_error(sb,
@@ -1126,6 +1156,7 @@ static int ocfs2_get_refcount_rec(struct
 	struct super_block *sb = ocfs2_metadata_cache_get_super(ci);
 	struct ocfs2_refcount_block *rb =
 			(struct ocfs2_refcount_block *)ref_root_bh->b_data;
+	struct ocfs2_refcount_block *leaf_rb;
 
 	if (!(le32_to_cpu(rb->rf_flags) & OCFS2_REFCOUNT_TREE_FL)) {
 		ocfs2_find_refcount_rec_in_rl(ci, ref_root_bh, cpos, len,
@@ -1167,6 +1198,13 @@ static int ocfs2_get_refcount_rec(struct
 		}
 	}
 
+	if (!rec) {
+		ret = ocfs2_error(sb,
+				  "refcount tree %llu has an empty extent list\n",
+				  (unsigned long long)ocfs2_metadata_cache_owner(ci));
+		goto out;
+	}
+
 	if (found) {
 		ret = ocfs2_get_refcount_cpos_end(ci, ref_root_bh,
 						  eb, el, i, &cpos_end);
@@ -1186,6 +1224,21 @@ static int ocfs2_get_refcount_rec(struct
 		goto out;
 	}
 
+	/*
+	 * ocfs2_validate_refcount_block() only checks rf_records of
+	 * blocks without OCFS2_REFCOUNT_TREE_FL, so a leaf must not
+	 * carry it.
+	 */
+	leaf_rb = (struct ocfs2_refcount_block *)ref_leaf_bh->b_data;
+	if (le32_to_cpu(leaf_rb->rf_flags) & OCFS2_REFCOUNT_TREE_FL) {
+		ret = ocfs2_error(sb,
+				  "refcount tree %llu has a tree block %llu as a leaf\n",
+				  (unsigned long long)ocfs2_metadata_cache_owner(ci),
+				  (unsigned long long)ref_leaf_bh->b_blocknr);
+		brelse(ref_leaf_bh);
+		goto out;
+	}
+
 	ocfs2_find_refcount_rec_in_rl(ci, ref_leaf_bh, cpos, len,
 				      ret_rec, index);
 	*ret_bh = ref_leaf_bh;
_

Patches currently in -mm which might be from mar@talkjune.com are

ocfs2-validate-the-extent-list-of-a-refcount-tree-root.patch

