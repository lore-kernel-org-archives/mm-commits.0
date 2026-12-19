Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642750;
	b=HlcTUSz57HKTE0i1LYoJzn85DMa09DWPcYNEgu+tKLgo3LyBZT7+COHcL4O266Xc0atm
	 7RUH74dtsVlP/6gERvNYs9WStZs8qF7I/d1iQ+SvrEKU2POcNcfmuPX7oLUTU9puAHjDL
	 1V+Rz5ani9xLmwfh9QfOaKSp6ZF+81/dAgag0p+IW7AKQHbiqfL9And5xFpLJHLmdzgqL
	 OmtDSwViyPFBlYIcyVLjIkMiEcv/7+BTWXW5PJNVnigJxKZoor1xllZkxS7jF0y77D3Jl
	 179Bg3N2a80juv33WYKz7s9cpIpM6/Z1KQs4pCvzH3hZI54vt/lyrJgZ2MzdnM4U5Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642750;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=V6Juat8SnVSxvjGfEwfURY02OlXVm6664jpZqmMorL4=;
	b=B3ppMOMFGjonniPdd/Ce4MTXSa5ilQiGqiolHXEnpSUvBQj/3OxnwfETGeTzPGeeY0R1
	 n2/T+6vWt3sGisyXAG3iSFOw3MjMZFjhhMpEjTuG0eitZklu9i6u0G3SOtu2L2/gnKtQE
	 k4oioNNloeY/4rCwq7eY61+5XXvPMkQlts3XzDUI9UnuH4U1M/DeW0LgTyTBFwaJxzu/B
	 vQLUPcCYhfc3VvNpAv6a6m3ha+XqVIM4sxv0+A+B1Z8uliJ+7gF+6GXEEFJsgFoBSjR9D
	 LCxWd7XifO8OxWOvHnAXY1DG66w0wnsdcUESaiw46uL+Uj5uEzhD/4WwbICol+8ku8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tAwdJdNM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C3D606A32D
	for <mm-commits@vger.kernel.org>; Sat, 19 Dec 2026 01:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tAwdJdNM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04D821F000D9;
	Sat, 19 Dec 2026 01:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797642750;
	bh=V6Juat8SnVSxvjGfEwfURY02OlXVm6664jpZqmMorL4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=tAwdJdNMnasQ4gfJmEKUfacNNMfbr84hMuO/mlJ/Fw2k37mdIHjOj2mBjmqYAfg9b
	 3YRrgg2psi1wLouW7cmnC1yVfNcGgWYULLS2kwXzURU0HsfR4gYDthKI9DsILtDTo4
	 dHH/3AmJy9AdCjlbT+0D4m46lrUSq2U6zJ4rlFR8=
Date: Fri, 18 Dec 2026 17:12:29 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,siddh.raman.pant@oracle.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <49a7db58969bed684895968da0e97027e7d5c446.1797582668.git.siddh.raman.pant@oracle.com>
References: <49a7db58969bed684895968da0e97027e7d5c446.1797582668.git.siddh.raman.pant@oracle.com>
Subject: + ocfs2-exclude-holes-from-the-xattr-buckets-name-value-length.patch added to mm-nonmm-unstable branch
Message-Id: <20261219011230.04D821F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: exclude holes from the xattr bucket's name/value length
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-exclude-holes-from-the-xattr-buckets-name-value-length.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-exclude-holes-from-the-xattr-buckets-name-value-length.patch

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
Subject: ocfs2: exclude holes from the xattr bucket's name/value length
Date: Fri, 18 Dec 2026 14:02:39 +0530

A reflink made without preserving security attributes copies the flat
xattr block and drops the entries for ACLs and security xattrs. Their
payloads can leave holes between a surviving name/value pair and the
end of the block.

On conversion to an indexed bucket, the span copied from the lowest
name offset includes those holes. Using that span for xh_name_value_len
causes fsck.ocfs2 to report XATTR_VALUE_LEN_INVALID on an otherwise
readable bucket. On a 512-byte block filesystem, dropping a five-entry
ACL and converting the clone produced a length of 536 instead of 496.

Keep the span for the copy and xh_free_start. Sum each entry's occupied
space while rebasing its offset and store that sum in xh_name_value_len.

Link: https://patch.msgid.link/49a7db58969bed684895968da0e97027e7d5c446.1797582668.git.siddh.raman.pant@oracle.com
Fixes: 0fe9b66c65f3 ("ocfs2: Add preserve to reflink.")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/xattr.c |   19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

--- a/fs/ocfs2/xattr.c~ocfs2-exclude-holes-from-the-xattr-buckets-name-value-length
+++ a/fs/ocfs2/xattr.c
@@ -4808,7 +4808,7 @@ static void ocfs2_cp_xattr_block_to_buck
 {
 	int i, blocksize = inode->i_sb->s_blocksize;
 	int blks = ocfs2_blocks_per_xattr_bucket(inode->i_sb);
-	u16 offset, size, off_change;
+	u16 offset, size, off_change, name_value_len = 0;
 	struct ocfs2_xattr_block *xb =
 				(struct ocfs2_xattr_block *)xb_bh->b_data;
 	struct ocfs2_xattr_header *xb_xh = &xb->xb_attrs.xb_header;
@@ -4851,7 +4851,6 @@ static void ocfs2_cp_xattr_block_to_buck
 	/* Init new header now. */
 	xh->xh_count = xb_xh->xh_count;
 	xh->xh_num_buckets = cpu_to_le16(1);
-	xh->xh_name_value_len = cpu_to_le16(size);
 	xh->xh_free_start = cpu_to_le16(OCFS2_XATTR_BUCKET_SIZE - size);
 
 	/* copy all the entries. */
@@ -4860,11 +4859,21 @@ static void ocfs2_cp_xattr_block_to_buck
 	size = count * sizeof(struct ocfs2_xattr_entry);
 	memcpy(target + offset, (char *)xb_xh + offset, size);
 
-	/* Change the xe offset for all the xe because of the move. */
+	/*
+	 * Rebase the offsets and count each pair. Dropping ACLs or security
+	 * xattrs during a reflink can leave holes in the copied region.
+	 */
 	off_change = OCFS2_XATTR_BUCKET_SIZE - blocksize +
 		 offsetof(struct ocfs2_xattr_block, xb_attrs.xb_header);
-	for (i = 0; i < count; i++)
-		le16_add_cpu(&xh->xh_entries[i].xe_name_offset, off_change);
+
+	for (i = 0; i < count; i++) {
+		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
+
+		le16_add_cpu(&xe->xe_name_offset, off_change);
+		name_value_len += namevalue_size_xe(xe);
+	}
+
+	xh->xh_name_value_len = cpu_to_le16(name_value_len);
 
 	trace_ocfs2_cp_xattr_block_to_bucket_end(offset, size, off_change);
 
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

