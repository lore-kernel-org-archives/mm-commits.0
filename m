Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642734;
	b=ZN0niadFK8PfZYWnY/h+IpggXvSnx7mliXYNkJELw1huqTy6V1wMicjHzjKV8jmgXeKi
	 CXDp+g6NDLv9Hl1+rD7DO1TL7Pufjb7aRM1A7QeTse5Ad2t4w7iQ73lnfXTifvcflIFxr
	 306P56Q8dcrqvjczJ4WJQDxjeLD2p9w+XM2NGIX4RIz3+ZjiHf/irJWYWJ8L1itnKH5lA
	 9WUPSmwoDV8s5MIuaPI7OlOiz/HTBQQjotZp93+Y7d39AiDDoo3AF0lG5bsez866V+B4A
	 MqrhD1Ehsv5JZRTYxAsj1Ld183b6+Ti1cteDag+PeRpMV2UqmIumKVoZpMrTsfX0QPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642734;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ETNuOCI5M0dTTylinTX/Ot5kxOch8Vk/qs7AsV9LeEE=;
	b=QHngSXkcB+2MEqwJQwKRvjCMx15hn5rj6/u0mJBVzc5MVA0LQOh5oUpMrlbSq8QEiiDv
	 LuK+GTj0c0NSU8BoTWMGhZeGl8+QVWs1cyhvseZRN/vR7WO3hdH3hsh0wEDtJ5tLPRnts
	 ghASj+1jXPUicQrN/o772Be3cSHcJJUMc7Fb975oWEFa87HDKonAK1NAgl5FXZz/dwxDG
	 PDNG2oU8nW8XAriq8oSjT6QnX2Lzjt/a2spNP6aapTdz/c71XAOhSbvb8mNqMbXsvyEt2
	 c98PqTaqUs/0J9v5mIt8N9xdVaHKl8xlBJyEOrn2ueWAHNdqyNKNRYMzCmlrni8Q+wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="s/NWtF9u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C8B606A32F
	for <mm-commits@vger.kernel.org>; Sat, 19 Dec 2026 01:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=s/NWtF9u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F92F1F000D9;
	Sat, 19 Dec 2026 01:12:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797642734;
	bh=ETNuOCI5M0dTTylinTX/Ot5kxOch8Vk/qs7AsV9LeEE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=s/NWtF9uuoWRUOAjShpK6IzTPuzClctAkz90H3Glj7Nt91vFEKk+eXuAzueGhnYsP
	 vLnhXLw+qrkudXlLq0KSYAey7OiG084NZHbulkOGEk4fTvP6fI57Ndxw0npBacgkGa
	 WcOwR7SwbzAsc8Loh//0Zcec9QDn//+SoBqOcp1I=
Date: Fri, 18 Dec 2026 17:12:13 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,siddh.raman.pant@oracle.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <18578c063ca3379b67669d8cb1802123348e6ce5.1797582668.git.siddh.raman.pant@oracle.com>
References: <18578c063ca3379b67669d8cb1802123348e6ce5.1797582668.git.siddh.raman.pant@oracle.com>
Subject: + ocfs2-check-the-layout-of-cached-xattr-blocks.patch added to mm-nonmm-unstable branch
Message-Id: <20261219011214.0F92F1F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: check the layout of cached xattr blocks
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-check-the-layout-of-cached-xattr-blocks.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-check-the-layout-of-cached-xattr-blocks.patch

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
Subject: ocfs2: check the layout of cached xattr blocks
Date: Fri, 18 Dec 2026 14:02:32 +0530

An inode's metadata cache records disk block numbers. A cache hit
skips the read validator, even if the block entered the cache through
a different path. In particular, an external xattr value is plain data
and reading it does not run a metadata validator.

On a corrupt filesystem, an inode can point to its own on-disk inode
as its xattr block. Lookup then interprets inode fields as attribute
names and values. Another way to reach the same bypass is for an
external value and the inode's xattr block to share a disk block.
Reading the value first lets subsequent xattr operations use entries
that would have failed validation on a disk read. If setxattr()
reuses an entry whose value size is zero but whose extent root still
claims allocated clusters, resizing can fail. The error path assumes
the old size was nonzero and hits BUG_ON(!orig_value_size).

Reject a pointer to the inode itself and check the block layout on
every xattr block lookup. Keep the layout check in the disk validator
too, so a malformed block fails before the read can mark it cached.
Keep checksum verification in the disk validator because a dirty
buffer can carry its previous checksum until the journal freezes it
for writing.

Link: https://patch.msgid.link/18578c063ca3379b67669d8cb1802123348e6ce5.1797582668.git.siddh.raman.pant@oracle.com
Link: https://sashiko.dev/#/patchset/cover.1796629656.git.siddh.raman.pant@oracle.com?part=7
Fixes: 970e4936d7d1 ("ocfs2: Validate metadata only when it's read from disk.")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/xattr.c |   38 ++++++++++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 6 deletions(-)

--- a/fs/ocfs2/xattr.c~ocfs2-check-the-layout-of-cached-xattr-blocks
+++ a/fs/ocfs2/xattr.c
@@ -416,6 +416,8 @@ static int ocfs2_validate_xattr_entries_
 					     size_t region_size);
 static int ocfs2_validate_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
 				       u64 blkno);
+static int ocfs2_check_xattr_block_layout(struct super_block *sb,
+					  struct buffer_head *bh);
 
 /* Read the xattr bucket at xb_blkno */
 static int ocfs2_read_xattr_bucket(struct ocfs2_xattr_bucket *bucket,
@@ -497,7 +499,6 @@ static int ocfs2_validate_xattr_block(st
 				      struct buffer_head *bh)
 {
 	int rc;
-	struct ocfs2_extent_list *el;
 	struct ocfs2_xattr_block *xb =
 		(struct ocfs2_xattr_block *)bh->b_data;
 
@@ -514,9 +515,15 @@ static int ocfs2_validate_xattr_block(st
 	if (rc)
 		return rc;
 
-	/*
-	 * Errors after here are fatal
-	 */
+	return ocfs2_check_xattr_block_layout(sb, bh);
+}
+
+static int ocfs2_check_xattr_block_layout(struct super_block *sb,
+					  struct buffer_head *bh)
+{
+	struct ocfs2_extent_list *el;
+	struct ocfs2_xattr_block *xb =
+		(struct ocfs2_xattr_block *)bh->b_data;
 
 	if (!OCFS2_IS_VALID_XATTR_BLOCK(xb)) {
 		return ocfs2_error(sb,
@@ -613,12 +620,31 @@ static int ocfs2_read_xattr_block(struct
 	int rc;
 	struct buffer_head *tmp = *bh;
 
+	if (xb_blkno == OCFS2_I(inode)->ip_blkno)
+		return ocfs2_error(inode->i_sb,
+				   "Inode %llu points to itself as its xattr block\n",
+				   (unsigned long long)xb_blkno);
+
 	rc = ocfs2_read_block(INODE_CACHE(inode), xb_blkno, &tmp,
 			      ocfs2_validate_xattr_block);
+	if (rc)
+		return rc;
 
-	/* If ocfs2_read_block() got us a new bh, pass it up. */
-	if (!rc && !*bh)
+	/*
+	 * A cache hit can return a block previously read as external value
+	 * data. Check its layout before interpreting it as xattr metadata.
+	 * Only verify ECC on disk reads because the journal updates the
+	 * checksum when it freezes the buffer for writing.
+	 */
+	rc = ocfs2_check_xattr_block_layout(inode->i_sb, tmp);
+	if (rc) {
+		/* The block may later be allocated to this inode. */
+		ocfs2_remove_from_cache(INODE_CACHE(inode), tmp);
+		if (!*bh)
+			brelse(tmp);
+	} else if (!*bh) {
 		*bh = tmp;
+	}
 
 	return rc;
 }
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

