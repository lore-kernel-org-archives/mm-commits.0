Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946284;
	b=lNTtqdZJr2wKa6IVJ5YsMyNkHjxPKKMGll4vyTKGu4YH71enaeg0IwT2jOKsq2lnPRv6
	 RZLZcouDa6OXv9rxpwmZ52OQ/YTupAH3t7S3K0RfjlnELFvhqNNIWxUxXYbKba+LYAd/Y
	 k03dp+P/2lY1xBWHS+51Nq3EPQ8WLcSMubaNSGrU26uurjsUSAT3S0jnYlEak+jV4+M06
	 SDCpWmiPjAT0iY6g92xJnpw2P7+SQO43Ec+WxxKXqUUT3D7d3CdP5w5g5kC4v34UGbrgn
	 ruFDGxOXOx2f5KIgzCXyOKWFRNFITl2vqef73ku434tn2ovvwbwOfINopGpkF5z9YWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946284;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=l+p+4u+7W8dR0/7GBdlK+wWcdYb/mGngKVQ3jfNFyzI=;
	b=tD6NZrLSsGkcs7xHLZLIB+ehLShf7g2J5WbBRAP0DsM5HwccloZcRp3ibldpQ2/Wtmnd
	 SV61h2xnErJPDemR3c/yYYqYhBgPpnp7QBhe5yYWJ2qnWrTX45HLSAwGehqEXFMcqHfI+
	 IpeOpiYP8jIHq0k32e7w2LDlzhf3/AmfjdQekrt1haIRiKQVG1EETzbfcbbIKBnSaiJri
	 /0h7zfrTFP79/28Hqbs0aMG8sG+BMeXRNntY5C3HXsmHoDL8g6Br3byIpZOIONtMLIOy2
	 /OjPD6kwd9XzneKXnDD1a/bipubB5OIy7uv3tsnn+UGU09FMW4zgEoRkdz4bulzpLJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bi23YQIj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67189606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bi23YQIj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31F621F0092B;
	Thu, 10 Dec 2026 23:44:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946284;
	bh=l+p+4u+7W8dR0/7GBdlK+wWcdYb/mGngKVQ3jfNFyzI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=bi23YQIjf1w44aKuNs7x4c9ncUNZXLLcreV5WyRd7lU7/1uh26+SakrClXh4oK2i7
	 jtNhbEM+ENR+Ez26dMZ6rzAw0YrMLnQ4QtqVG6vQIxY9rzuBDJTaN7TdL64vmM1H6I
	 cmD28e1YoIO+WH5CWSlps5GVv+q+iJbVpduj5ooY=
Date: Thu, 10 Dec 2026 15:44:43 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,hch@lst.de,heming.zhao@suse.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205143959.704982-5-joseph.qi@linux.alibaba.com>
References: <20261205143959.704982-5-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-refactor-ocfs2_lock_allocators-and-add-a-dio-variant.patch removed from -mm tree
Message-Id: <20261210234444.31F621F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: refactor ocfs2_lock_allocators() and add a dio variant
has been removed from the -mm tree.  Its filename was
     ocfs2-refactor-ocfs2_lock_allocators-and-add-a-dio-variant.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Heming Zhao <heming.zhao@suse.com>
Subject: ocfs2: refactor ocfs2_lock_allocators() and add a dio variant
Date: Sat, 05 Dec 2026 22:39:53 +0800

ocfs2_lock_allocators() derives the worst case number of extent records
from clusters_to_add + 2 * extents_to_split, which assumes the caller
inserts one record per cluster.  A direct write does not: it allocates its
whole contiguous range with a single ocfs2_add_inode_data() call, and
ocfs2_add_clusters_in_btree() makes exactly one ocfs2_insert_extent()
call, so at most one record is added.  It does not split an extent either,
because unwritten extents are converted when the io is done.

Factor the reservation into __ocfs2_lock_allocators() taking
max_recs_needed directly.  ocfs2_lock_allocators() keeps its current
computation, and ocfs2_lock_allocators_dio() passes one record when there
is anything to allocate.

Reserving metadata is still driven by ocfs2_num_free_extents(), which
counts the free records in the rightmost leaf - the same block
ocfs2_figure_insert_type() tests - so a tree that needs to grow still gets
a metadata reservation.

No functional change for existing callers.

Link: https://patch.msgid.link/20261205143959.704982-5-joseph.qi@linux.alibaba.com
Signed-off-by: Heming Zhao <heming.zhao@suse.com>
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Co-developed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Christoph Hellwig <hch@lst.de>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/suballoc.c |   50 ++++++++++++++++++++++++++++++++++++------
 fs/ocfs2/suballoc.h |    5 ++++
 2 files changed, 49 insertions(+), 6 deletions(-)

--- a/fs/ocfs2/suballoc.c~ocfs2-refactor-ocfs2_lock_allocators-and-add-a-dio-variant
+++ a/fs/ocfs2/suballoc.c
@@ -3242,15 +3242,20 @@ int ocfs2_release_clusters(handle_t *han
  *
  * File systems which don't support holes call this from
  * ocfs2_extend_allocation().
+ *
+ * @clusters_to_add is the number of data clusters to reserve.
+ * @max_recs_needed is the worst case number of extent records this
+ * allocation can add.  It is not always @clusters_to_add: a direct write
+ * inserts its whole contiguous range with one ocfs2_add_inode_data() call.
  */
-int ocfs2_lock_allocators(struct inode *inode,
-			  struct ocfs2_extent_tree *et,
-			  u32 clusters_to_add, u32 extents_to_split,
-			  struct ocfs2_alloc_context **data_ac,
-			  struct ocfs2_alloc_context **meta_ac)
+static int __ocfs2_lock_allocators(struct inode *inode,
+				   struct ocfs2_extent_tree *et,
+				   u32 clusters_to_add,
+				   u32 max_recs_needed,
+				   struct ocfs2_alloc_context **data_ac,
+				   struct ocfs2_alloc_context **meta_ac)
 {
 	int ret = 0, num_free_extents;
-	unsigned int max_recs_needed = clusters_to_add + 2 * extents_to_split;
 	struct ocfs2_super *osb = OCFS2_SB(inode->i_sb);
 
 	*meta_ac = NULL;
@@ -3315,6 +3320,39 @@ out:
 }
 
 /*
+ * Reserve for an allocation which may add one extent record per cluster.  A
+ * buffered write inserts each cluster separately, and splitting an unwritten
+ * extent can add two more records.
+ */
+int ocfs2_lock_allocators(struct inode *inode,
+			  struct ocfs2_extent_tree *et,
+			  u32 clusters_to_add, u32 extents_to_split,
+			  struct ocfs2_alloc_context **data_ac,
+			  struct ocfs2_alloc_context **meta_ac)
+{
+	return __ocfs2_lock_allocators(inode, et, clusters_to_add,
+				       clusters_to_add + 2 * extents_to_split,
+				       data_ac, meta_ac);
+}
+
+/*
+ * A direct write allocates its whole contiguous range with a single
+ * ocfs2_add_inode_data() call, which inserts at most one extent record, and
+ * it does not split an extent here (unwritten extents are converted when the
+ * io is done).
+ */
+int ocfs2_lock_allocators_dio(struct inode *inode,
+			      struct ocfs2_extent_tree *et,
+			      u32 clusters_to_add,
+			      struct ocfs2_alloc_context **data_ac,
+			      struct ocfs2_alloc_context **meta_ac)
+{
+	return __ocfs2_lock_allocators(inode, et, clusters_to_add,
+				       clusters_to_add ? 1 : 0,
+				       data_ac, meta_ac);
+}
+
+/*
  * Read the inode specified by blkno to get suballoc_slot and
  * suballoc_bit.
  */
--- a/fs/ocfs2/suballoc.h~ocfs2-refactor-ocfs2_lock_allocators-and-add-a-dio-variant
+++ a/fs/ocfs2/suballoc.h
@@ -203,6 +203,11 @@ int ocfs2_lock_allocators(struct inode *
 			  u32 clusters_to_add, u32 extents_to_split,
 			  struct ocfs2_alloc_context **data_ac,
 			  struct ocfs2_alloc_context **meta_ac);
+int ocfs2_lock_allocators_dio(struct inode *inode,
+			      struct ocfs2_extent_tree *et,
+			      u32 clusters_to_add,
+			      struct ocfs2_alloc_context **data_ac,
+			      struct ocfs2_alloc_context **meta_ac);
 
 int ocfs2_test_inode_bit(struct ocfs2_super *osb, u64 blkno, int *res);
 
_

Patches currently in -mm which might be from heming.zhao@suse.com are


