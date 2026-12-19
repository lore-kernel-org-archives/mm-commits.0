Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642748;
	b=bfELHRrkgY42b2GhTMNIuMHcS3ufPXLe3TEU0SGMdqcZ8V3Qi+gBBXjZkj399CSLJl2Y
	 HkXqBrV7C9SdaZGh3pwHzaYypCdmDG+QxJpxA17bv8dCeZThH6YIf+E4mbO3xO1UtZrzY
	 2Dcv79EKki2JAl8/6eHnEPSBGa0wShpV47f5cIprGZpbQJ+7sR2nwiV++T8cDf9KYOZ27
	 S5pd5YGOwA7C5UNXzJwgO0JXssqXaIg8e/yHcmdHU1HkwFB6xZ3wToRqYVm5309aP0dWO
	 wPr4PLgGN8tI4t9+k4/a7Ol0h7nKT9SxLhwiNoYGnsy4f9iUcqGrPriEtpgFDQrBYbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642748;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=oMxpiXeRjlJ5W5m+5chQU/AnDbAuKZLPUUvKE9bL/eA=;
	b=zcF6GQmGjFLNxdHJ48xHDd8KoGWhyvhbL9yUImZPkZqGDp1hX5bHOvgcroeClkfVF4C5
	 tMrXfE9agdGtbhjX8juWxGc0qd+Dsy14G6cjdnct7/lMkHEh2cY5LBBzusYwHIBqMx7rI
	 RwARe90w3hMc5VZjMjn5E1xc1Acn201er9AoPQdRxkSX4a8Zh9pnthUThhxgJSKI+rgiS
	 a/gvxLKFvro9ztTaH+VVkrpY+MwjGdIWrCfh+sObU2xP+Ul3QQWDKZ3oEyobggCQz+xpI
	 hsUJ2cVNBKuuXMhtjibrYLxtgjxr7MR9KsU9i7Sw6hZRqAIZUvSIHSV8vIvr1ods0WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NeTBW5Oa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26279606A32D
	for <mm-commits@vger.kernel.org>; Sat, 19 Dec 2026 01:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NeTBW5Oa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B882C1F000D9;
	Sat, 19 Dec 2026 01:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797642747;
	bh=oMxpiXeRjlJ5W5m+5chQU/AnDbAuKZLPUUvKE9bL/eA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=NeTBW5OaK7J3Yscr+lAayaVz6lTC5JR3W4TtsWCc+ColRzyrj0uwijfv2zg2fKTuD
	 XUp/D3JNdxUxXFwPfLuMfSM6er/CxIO9RzhsUdjyZnQse9jr4PN8bZw3yXwwYvlRQA
	 FMVPDYfbhpNo2lWfzLeJ1Ea6yXMVl29HkErXDPTw=
Date: Fri, 18 Dec 2026 17:12:27 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,siddh.raman.pant@oracle.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <2258ac160528cc5ed9f9073abb9eeae895db2c64.1797582668.git.siddh.raman.pant@oracle.com>
References: <2258ac160528cc5ed9f9073abb9eeae895db2c64.1797582668.git.siddh.raman.pant@oracle.com>
Subject: + ocfs2-copy-all-xattr-names-and-values-when-converting-a-block.patch added to mm-nonmm-unstable branch
Message-Id: <20261219011227.B882C1F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: copy all xattr names and values when converting a block
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-copy-all-xattr-names-and-values-when-converting-a-block.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-copy-all-xattr-names-and-values-when-converting-a-block.patch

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
From: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Subject: ocfs2: copy all xattr names and values when converting a block
Date: Fri, 18 Dec 2026 14:02:38 +0530

ocfs2_cp_xattr_block_to_bucket() starts copying names and values at
the offset in the last entry. Resizing an earlier xattr can move its
name and value to a lower offset without changing its position in the
entry array. If the block then fills up, conversion skips those bytes
and the resized attribute can no longer be found.

Find the lowest name offset across all entries, as the block allocator
already does, and copy from there to the end of the block.

Link: https://patch.msgid.link/2258ac160528cc5ed9f9073abb9eeae895db2c64.1797582668.git.siddh.raman.pant@oracle.com
Fixes: 012255961c9e ("ocfs2: Enable xattr set in index btree")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/xattr.c |   27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

--- a/fs/ocfs2/xattr.c~ocfs2-copy-all-xattr-names-and-values-when-converting-a-block
+++ a/fs/ocfs2/xattr.c
@@ -2077,11 +2077,10 @@ static int ocfs2_xa_block_can_reuse(stru
 		namevalue_size_xi(xi);
 }
 
-static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
+static int ocfs2_xattr_min_offset(struct ocfs2_xattr_header *xh, int free_start)
 {
-	struct ocfs2_xattr_header *xh = loc->xl_header;
 	int i, count = le16_to_cpu(xh->xh_count);
-	int offset, free_start = loc->xl_size;
+	int offset;
 
 	for (i = 0; i < count; i++) {
 		offset = le16_to_cpu(xh->xh_entries[i].xe_name_offset);
@@ -2092,6 +2091,11 @@ static int ocfs2_xa_block_get_free_start
 	return free_start;
 }
 
+static int ocfs2_xa_block_get_free_start(struct ocfs2_xa_loc *loc)
+{
+	return ocfs2_xattr_min_offset(loc->xl_header, loc->xl_size);
+}
+
 static int ocfs2_xa_block_check_space(struct ocfs2_xa_loc *loc,
 				      struct ocfs2_xattr_info *xi)
 {
@@ -4805,7 +4809,6 @@ static void ocfs2_cp_xattr_block_to_buck
 	int i, blocksize = inode->i_sb->s_blocksize;
 	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
 	u16 offset, size, off_change;
-	struct ocfs2_xattr_entry *xe;
 	struct ocfs2_xattr_block *xb =
 				(struct ocfs2_xattr_block *)xb_bh->b_data;
 	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
@@ -4822,11 +4825,8 @@ static void ocfs2_cp_xattr_block_to_buck
 		memset(bucket_block(bucket, i), 0, blocksize);
 
 	/*
-	 * An empty block has no names or values to carry over, and the
-	 * xh_entries[count - 1] below would be xh_entries[-1].  Leave the
-	 * bucket empty, but carry over the hash ocfs2_xa_remove_entry() left
-	 * in the block's xh_entries[0] so that the bucket still holds the key
-	 * it is looked up by.
+	 * An empty bucket still needs the hash ocfs2_xa_remove_entry()
+	 * left in the block's first entry.
 	 */
 	if (!count) {
 		xh->xh_num_buckets = cpu_to_le16(1);
@@ -4837,13 +4837,12 @@ static void ocfs2_cp_xattr_block_to_buck
 	}
 
 	/*
-	 * Since the xe_name_offset is based on ocfs2_xattr_header,
-	 * there is a offset change corresponding to the change of
-	 * ocfs2_xattr_header's position.
+	 * Resizing an xattr can move its name/value pair below the last
+	 * entry's pair. Copy from the lowest name offset in the block.
 	 */
 	off_change = offsetof(struct ocfs2_xattr_block, xb_attrs.xb_header);
-	xe = &xb_xh->xh_entries[count - 1];
-	offset = le16_to_cpu(xe->xe_name_offset) + off_change;
+	offset = ocfs2_xattr_min_offset(xb_xh, blocksize - off_change);
+	offset += off_change;
 	size = blocksize - offset;
 
 	/* copy all the names and values. */
_

Patches currently in -mm which might be from siddh.raman.pant@oracle.com are

ocfs2-reject-local-xattrs-with-both-an-empty-name-and-an-empty-value.patch
ocfs2-reject-xattr-names-that-overlap-the-header-or-entries.patch
ocfs2-reject-xattr-bucket-entries-that-overlap-the-header.patch
ocfs2-check-the-layout-of-cached-xattr-blocks.patch
ocfs2-check-the-space-used-by-xattr-values-and-value-roots.patch
ocfs2-validate-the-extent-list-in-external-xattr-value-roots.patch
ocfs2-reject-invalid-short-external-xattr-values.patch
ocfs2-reject-misaligned-xattr-name-offsets.patch
ocfs2-reject-overlapping-entries-in-xattr-blocks.patch
ocfs2-copy-all-xattr-names-and-values-when-converting-a-block.patch
ocfs2-exclude-holes-from-the-xattr-buckets-name-value-length.patch
ocfs2-use-the-bucket-accessor-when-restoring-xattr-search.patch

