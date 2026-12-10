Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884508;
	b=uQsc+4CbjxKukI2N1OHrtKBr3ipqkzgLiz7U9QmwcLTZc7f+n4AXASWeUsziPfFR4oCy
	 9lZF9/zr9fFYFdjsNFkB9yIp0E8p/cEDcOSD92K72sulP/EjKAb6d36VJk7t34LIk1hrW
	 jBI0IfdzX8kET+s2XKMEAX+xVoAaNGMpHFNEVC9+knHeri6HjeIbA3cRgyIAO0J/2pc4S
	 Ijr7zYg7VO7G2ehOQ5rjD5CGrJXYzoR2GVSVVfgEAnCaZ+AoYXXlelGriWnFU8QnRLTop
	 1nxNlx3ARyBqLFfwJ4zVHFFDedOMQL3hqR3QKVEu1+O03+esZr+iYTxjJ4x/JxuWaQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884508;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=7Ux4C2d+QaJg3np98jl+yXAHFaVs8l3e2djOhZRjeg0=;
	b=NeZyjmhiw39MmzcPTpeRdn7/3ln7ENwC34XXxW7oFzMHnnQ/9m4OOgWkaBw8pyDb2jej
	 ddpzzlNlzj2wJH4NGLCf0o1g4hLSXC4fmbmtnZFa++qKY+KpEbCnBxG9/jQbhRZeydXp0
	 w5ZGQ92pzMqAgHxa70C0yKiQMECJD8n+hhVnVGaCdXFCd33PqMStTNQ9LgcbCUMvHTvXf
	 4fOOKRgiuWycqgc8ZlRqIhwt8C112LnI06tjZbdbKz/26vn2uTho8ZcJPbpu9/GLq7x0e
	 HhjWUK4Qm0dIyvduzLJfUfuhFRsHgcVBsRonXcDENj/LhTG2+Xy91hjjmbv5UTCPReA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DlmCVkWe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A954606A325;
	Thu, 10 Dec 2026 06:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DlmCVkWe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04FA11F0092B;
	Thu, 10 Dec 2026 06:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796884508;
	bh=7Ux4C2d+QaJg3np98jl+yXAHFaVs8l3e2djOhZRjeg0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DlmCVkWeyiqtmIMglr2J0ZVOaaKlOlbO6c0ABFxV8OYGJSjW7UBH+rpZYvhEhGgj/
	 u+Oz0rSXsm2Dt3AuajtlW06WTZ0JogQffhXX/Ybtfjj3J5Aaf21xmL6X+WK1XNNta2
	 DE9wyQ3KROxhZE9A3/PcIsLtZ6XpgTDGlwWyOMHw=
Date: Wed, 09 Dec 2026 22:35:07 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,mark@fasheh.com,
	joseph.qi@linux.alibaba.com,jlbec@evilplan.org,heming.zhao@suse.com,
	djwong@kernel.org,anhnh.4work@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261206-kbug-l1981-v1-1-88598e038644@gmail.com>
References: <20261206-kbug-l1981-v1-1-88598e038644@gmail.com>
Subject: + ocfs2-respect-the-destination-layout-when-remapping-inline-data.patch added to mm-nonmm-unstable branch
Message-Id: <20261210063508.04FA11F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: respect the destination layout when remapping inline data
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-respect-the-destination-layout-when-remapping-inline-data.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-respect-the-destination-layout-when-remapping-inline-data.patch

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
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Subject: ocfs2: respect the destination layout when remapping inline data
Date: Sun, 06 Dec 2026 21:39:34 -0600

A whole-file remap from an inline-data file calls
ocfs2_duplicate_inline_data() on the existing destination.  That helper is
meant for a new reflink target.  It sets id_count to the source's value
and copies id_count bytes.  If the destination has inline xattrs and the
source has none, the destination loses them and is left with an id_count
above its limit.  If the destination has allocated clusters, its extent
list is overwritten.

On a default mkfs.ocfs2 volume, a plain cp of a 12-byte file into a
directory with a default ACL succeeds.  After a remount, the copy fails
validation and the volume goes read-only:

  Invalid dinode #17944: inline data id_count 3896 exceeds max 3640

Copy only i_size bytes and keep the destination's id_count.  If the
destination is not inline-data and has no clusters, make it inline first. 
If the data does not fit or the destination has clusters, return
-EOPNOTSUPP and do not log it as an error.

Found by a static analysis tool.

Link: https://patch.msgid.link/20261206-kbug-l1981-v1-1-88598e038644@gmail.com
Fixes: 29ac8e856cb3 ("ocfs2: implement the VFS clone_range, copy_range, and dedupe_range features")
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Darrick J. Wong <djwong@kernel.org>
Cc: <stable@vger.kernel.org>

 fs/ocfs2/file.c         |    3 +-
 fs/ocfs2/refcounttree.c |   52 ++++++++++++++++++++++++++++++++++++--
 2 files changed, 52 insertions(+), 3 deletions(-)

--- a/fs/ocfs2/file.c~ocfs2-respect-the-destination-layout-when-remapping-inline-data
+++ a/fs/ocfs2/file.c
@@ -3119,7 +3119,8 @@ static loff_t ocfs2_remap_file_range(str
 		up_write(&OCFS2_I(inode_out)->ip_alloc_sem);
 	if (remapped < 0) {
 		ret = remapped;
-		mlog_errno(ret);
+		if (ret != -EOPNOTSUPP)
+			mlog_errno(ret);
 		goto out_unlock;
 	}
 
--- a/fs/ocfs2/refcounttree.c~ocfs2-respect-the-destination-layout-when-remapping-inline-data
+++ a/fs/ocfs2/refcounttree.c
@@ -4656,6 +4656,54 @@ out:
 	return remapped_bytes > 0 ? remapped_bytes : ret;
 }
 
+/* Copy inline data to t_inode, which keeps its own layout. */
+static int ocfs2_remap_inline_data(struct buffer_head *s_bh,
+				   struct inode *t_inode,
+				   struct buffer_head *t_bh,
+				   loff_t len)
+{
+	int ret;
+	handle_t *handle;
+	struct ocfs2_super *osb = OCFS2_SB(t_inode->i_sb);
+	struct ocfs2_inode_info *t_oi = OCFS2_I(t_inode);
+	struct ocfs2_dinode *s_di = (struct ocfs2_dinode *)s_bh->b_data;
+	struct ocfs2_dinode *t_di = (struct ocfs2_dinode *)t_bh->b_data;
+	bool t_inline = t_oi->ip_dyn_features & OCFS2_INLINE_DATA_FL;
+
+	if (t_inline) {
+		if (len > le16_to_cpu(t_di->id2.i_data.id_count))
+			return -EOPNOTSUPP;
+	} else if (t_oi->ip_clusters != 0 ||
+		   len > ocfs2_max_inline_data_with_xattr(t_inode->i_sb, t_di)) {
+		return -EOPNOTSUPP;
+	}
+
+	handle = ocfs2_start_trans(osb, OCFS2_INODE_UPDATE_CREDITS);
+	if (IS_ERR(handle)) {
+		ret = PTR_ERR(handle);
+		mlog_errno(ret);
+		goto out;
+	}
+
+	ret = ocfs2_journal_access_di(handle, INODE_CACHE(t_inode), t_bh,
+				      OCFS2_JOURNAL_ACCESS_WRITE);
+	if (ret) {
+		mlog_errno(ret);
+		goto out_commit;
+	}
+
+	if (!t_inline)
+		ocfs2_set_inode_data_inline(t_inode, t_di);
+	memcpy(t_di->id2.i_data.id_data, s_di->id2.i_data.id_data, len);
+
+	ocfs2_journal_dirty(handle, t_bh);
+
+out_commit:
+	ocfs2_commit_trans(osb, handle);
+out:
+	return ret;
+}
+
 /* Set up refcount tree and remap s_inode to t_inode. */
 loff_t ocfs2_reflink_remap_blocks(struct inode *s_inode,
 				  struct buffer_head *s_bh,
@@ -4683,8 +4731,8 @@ loff_t ocfs2_reflink_remap_blocks(struct
 	if (pos_in == pos_out && pos_in == 0 && len == i_size_read(s_inode) &&
 	    i_size_read(t_inode) <= len &&
 	    (OCFS2_I(s_inode)->ip_dyn_features & OCFS2_INLINE_DATA_FL)) {
-		ret = ocfs2_duplicate_inline_data(s_inode, s_bh, t_inode, t_bh);
-		if (ret)
+		ret = ocfs2_remap_inline_data(s_bh, t_inode, t_bh, len);
+		if (ret && ret != -EOPNOTSUPP)
 			mlog_errno(ret);
 		goto out;
 	}
_

Patches currently in -mm which might be from anhnh.4work@gmail.com are

ocfs2-respect-the-destination-layout-when-remapping-inline-data.patch

