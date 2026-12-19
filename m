Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642739;
	b=tCAGEJMp2rzo4n/4iN8X8F7Ct43U3xZTKZeU5g46SJ4uVfM11pFBvBaNQX4Logyobzte
	 toHPViiSVMbYXp4e8bjaI7eFhwPOx1TGxJPI7I0IVF+r4jDnxbA2YhGFa9p0YK5ikf3A9
	 BvkOXWIdqi6rSnzb37tsYpG7gpJONIw21oXDYsR0DLYYIEuE/ykMMmf4y4p9TYhmJ0nln
	 tZlJp0koi0e4JuDKokftScpZ9CUK96KXDLa0l6Yg2pdEYqoGaByEcQbB4zIqZ1k/WPrGX
	 /6kpPbHF9Gx1OkXieVbw0IC16e7WEaTRvso1YOV0YYW11fVJUh93h4wAcC64V9y8ctQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642739;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=3G6e3unytxp3gsOZW0L3vrrK+0cLHs/Zu9Cdx3zfr/A=;
	b=MGHHp1PSBFO7wzJHQMgB0+nCNk+37fcA7hnuJMem1hIbCWyOR6aLxfhfo3SiAWJQ1wcT
	 1d7J+yTOJ8PQXeki1caNU51boTOZgJcwnYacUS3uKrxwKwCxe3oxNbPIetxGkCMUsjc8A
	 Uj8dRPVg3LF+Aa5tWid4SEh1DILfpkhyoJLxKKfjRBynzKOHp2LjJkCNgEgnRAcsygvtD
	 fKidqhl2D2GUtP05k5l4Aj099PG51USIQceDdJNSGXNeMuSnLaJ/pxsp88ClO5PcuOraH
	 GMoYqU3o4n5sD3RZH0MntLLGBB5OTygcLqenXxiDR6EzCTqE3Qx3fdsfX+Y5Z+Z3p/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=rv8xNbz2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154DA606A332
	for <mm-commits@vger.kernel.org>; Sat, 19 Dec 2026 01:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=rv8xNbz2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 971201F000D9;
	Sat, 19 Dec 2026 01:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797642738;
	bh=3G6e3unytxp3gsOZW0L3vrrK+0cLHs/Zu9Cdx3zfr/A=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=rv8xNbz2ogGWQeSq3g5rlew5tYV3ewPH/Cv6TeX3yTj/Rad1C+AZ+9fLMShovSk+o
	 XRiyVL+SUQ/ivt1Lin+ftZyxcqGrPTkfnwu2vaT69mYAe+BKRrQxtPbZfkpdmCaDUQ
	 pnlbqNm26EfLEidttv60ujSmTbocWD6zYyL7WA/g=
Date: Fri, 18 Dec 2026 17:12:18 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,siddh.raman.pant@oracle.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <32efe1e2b61fdc8e0b3e48b4e24fa6db1cc778ee.1797582668.git.siddh.raman.pant@oracle.com>
References: <32efe1e2b61fdc8e0b3e48b4e24fa6db1cc778ee.1797582668.git.siddh.raman.pant@oracle.com>
Subject: + ocfs2-validate-the-extent-list-in-external-xattr-value-roots.patch added to mm-nonmm-unstable branch
Message-Id: <20261219011218.971201F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: validate the extent list in external xattr value roots
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-validate-the-extent-list-in-external-xattr-value-roots.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-validate-the-extent-list-in-external-xattr-value-roots.patch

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
Subject: ocfs2: validate the extent list in external xattr value roots
Date: Fri, 18 Dec 2026 14:02:34 +0530

OCFS2 stores a large extended attribute's value in data clusters.
After the attribute name it stores the root of an extent tree that
locates those clusters. The root has room for one extent record. That
record describes a contiguous run of clusters in a leaf root or points
to a child block in a deeper tree.

The root can fit in its block even when its on-disk counts are wrong.
l_count gives the root's capacity and l_next_free_rec gives the number
of records in use. If the latter exceeds one, getxattr() can scan past
the root looking for a cluster. If one record is in use and l_count
is two, the allocator sees a free slot. Growing the value into a
second, noncontiguous run can then write an extent record past the
root. If the root ends at a block boundary, the write goes beyond the
buffer.

Validate both counts before passing the root to the extent code. The
single slot is in use when the value owns clusters. Check the depth
against the extent path capacity and require an interior root to have
a child record and a pointer to the last leaf block. Inode deletion can
journal a zero-length external value after freeing its clusters, so
accept its empty root with one unused slot.

Link: https://patch.msgid.link/32efe1e2b61fdc8e0b3e48b4e24fa6db1cc778ee.1797582668.git.siddh.raman.pant@oracle.com
Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/xattr.c |   67 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

--- a/fs/ocfs2/xattr.c~ocfs2-validate-the-extent-list-in-external-xattr-value-roots
+++ a/fs/ocfs2/xattr.c
@@ -265,6 +265,61 @@ static int ocfs2_validate_xattr_entry(st
 	return 0;
 }
 
+static int ocfs2_validate_xattr_value_root(struct super_block *sb, u64 blkno,
+					   struct ocfs2_xattr_entry *xe,
+					   const void *value)
+{
+	struct ocfs2_xattr_value_root xv;
+	u16 count, next_free, depth;
+	u32 clusters;
+	u64 last_eb_blk;
+
+	if (ocfs2_xattr_is_local(xe))
+		return 0;
+
+	/* Name/value pairs need not be aligned for 64-bit accesses. */
+	memcpy(&xv, value, sizeof(xv));
+	count = le16_to_cpu(xv.xr_list.l_count);
+	next_free = le16_to_cpu(xv.xr_list.l_next_free_rec);
+	depth = le16_to_cpu(xv.xr_list.l_tree_depth);
+	clusters = le32_to_cpu(xv.xr_clusters);
+	last_eb_blk = le64_to_cpu(xv.xr_last_eb_blk);
+
+	/*
+	 * OCFS2_XATTR_ROOT_SIZE leaves room for one extent record after
+	 * the header. An empty root keeps that slot available for growth.
+	 * Once clusters are allocated, lookup needs the record to find them.
+	 */
+	if (count != 1 || next_free != !!clusters)
+		return ocfs2_error(sb,
+				   "Invalid xattr value root in block %llu: count %u, next free %u, clusters %u\n",
+				   (unsigned long long)blkno, count, next_free,
+				   clusters);
+
+	/*
+	 * A leaf root maps the data directly. An interior root uses its
+	 * record to point to a child and tracks the rightmost leaf in
+	 * xr_last_eb_blk. The root itself takes one slot in an ocfs2_path.
+	 */
+	if (depth >= OCFS2_MAX_PATH_DEPTH || (depth && !next_free) ||
+	    !!depth != !!last_eb_blk)
+		return ocfs2_error(sb,
+				   "Invalid xattr value root in block %llu: depth %u, last extent block %llu\n",
+				   (unsigned long long)blkno, depth,
+				   (unsigned long long)last_eb_blk);
+
+	/*
+	 * Inode deletion can journal a bucket after truncating an external
+	 * value to zero. The entry still has a root at that point, and
+	 * truncation has already removed all its data extents.
+	 */
+	if (!le64_to_cpu(xe->xe_value_size) && clusters)
+		return ocfs2_error(sb,
+				   "Empty external xattr in block %llu has %u clusters\n",
+				   (unsigned long long)blkno, clusters);
+
+	return 0;
+}
 
 static int ocfs2_xattr_bucket_get_name_value(struct super_block *sb,
 					     struct ocfs2_xattr_header *xh,
@@ -1180,6 +1235,11 @@ static int ocfs2_validate_xattr_entries_
 			return ocfs2_error(sb,
 					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
+
+		ret = ocfs2_validate_xattr_value_root(sb, blkno, xe,
+						      (void *)xh + value_offset);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
@@ -1301,6 +1361,7 @@ static int ocfs2_validate_xattr_bucket(s
 		size_t block_off = name_offset >> sb->s_blocksize_bits;
 		size_t block_offset = name_offset % nv_limit;
 		size_t value_offset;
+		const void *value;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1327,6 +1388,12 @@ static int ocfs2_validate_xattr_bucket(s
 			return ocfs2_error(sb,
 					   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
+
+		value = bucket_block(bucket, block_off) + value_offset;
+		ret = ocfs2_validate_xattr_value_root(sb, blkno + block_off,
+						      xe, value);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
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

