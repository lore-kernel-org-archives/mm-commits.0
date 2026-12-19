Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642741;
	b=VZYjEy5OW6BVA3jy8Ib5xLrMTKic5LMkEph0x1F0Jy56FPP1xJHk/zq+lcQoG8wvKqv3
	 Hh1tCin1nqFhYuQtGOHErX47U8IxGisayk6gp4bjxMnRSFUrW2bnJrNrX0JXL2BdKun9c
	 dtKa3O1HwgiY4NXKjG/Dng8X0+L6GEUfcCVqOAottGUlQNWzQ8JY6uB76sV6J7pMDHmg8
	 7k4irRzIhUPnbYRkm4E3YulHW3kI+Fun+kmWhSj+WLiAyCW2Rf0UoIwWjoWRyn7sgMj8L
	 Qd/Ohm33wQkajgPLlq5N01S/LXxb8MDjgBjLRO8DKQm+k2lYBP4YPagfS6Yrux4rbUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642741;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=SrHtPkhrjxNbq8FLP/vUSxTP32tkTeVEH5HKAAaXt6Q=;
	b=VHaTU1Q45hqJTqLaHQRPxd1ODEG/q5F/Wx2553H7wtqWLsNlz4FeWvF3nH9l+DcNYj9v
	 gfxTB/tsn6pYQ94tCwoKo5WXTJD2VnBDBd2mlo+/5+ARhUJT6OFTxXX5IMmODLNsxaJGU
	 idmbaMe+aEw6Vgwf1cO5BS5yu5zZZ471H1qAHdYkYuv8kuY2nqTjtyt7erdq+VJaHaJD/
	 R5vP5lQOuHx613HbypAhTUDnb7nVyNXsHlJVGYC1ebV2X0i4Vs5Gm1/CGqK3Uvnhaw7n4
	 x3ZVdN3LUAHNrXOpvMvbDEgKd/ZDXG9bJ4pHzH+a+SCIPyIdbh6YvWSnEJJeOk58biw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hKJVvMfu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74264606A32D
	for <mm-commits@vger.kernel.org>; Sat, 19 Dec 2026 01:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hKJVvMfu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0319B1F000D9;
	Sat, 19 Dec 2026 01:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797642741;
	bh=SrHtPkhrjxNbq8FLP/vUSxTP32tkTeVEH5HKAAaXt6Q=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=hKJVvMfuL6OsMshLB3P6ZE12cAvsLjjtdyhungOrMCM9AeOdsni0/bdovKc8PIfSJ
	 RThCsCLcpa2KOHxaq18X6agYjv2Nz9p/HefMp5GuRrXBWproMI2EzM6L6thU7qddSo
	 8BnV9ogDNcH3sPiUbGhMD5Bg5cq5pF4tx3Mj81Pk=
Date: Fri, 18 Dec 2026 17:12:20 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,siddh.raman.pant@oracle.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <6b5d223650666066a99aeadf229e676d857be9f1.1797582668.git.siddh.raman.pant@oracle.com>
References: <6b5d223650666066a99aeadf229e676d857be9f1.1797582668.git.siddh.raman.pant@oracle.com>
Subject: + ocfs2-reject-invalid-short-external-xattr-values.patch added to mm-nonmm-unstable branch
Message-Id: <20261219011221.0319B1F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: reject invalid short external xattr values
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-reject-invalid-short-external-xattr-values.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-reject-invalid-short-external-xattr-values.patch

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
Subject: ocfs2: reject invalid short external xattr values
Date: Fri, 18 Dec 2026 14:02:35 +0530

OCFS2 stores values up to OCFS2_XATTR_INLINE_SIZE locally. If a
short value is marked external, removal expects a value root, but
namevalue_size_xe() uses the value length to calculate its storage
size. The mismatch can hit BUG_ON() in ocfs2_xa_fill_value_buf().

Reject a nonzero external value at or below the inline size limit in
ocfs2_validate_xattr_entry(). A zero-length external value can be
journaled by ocfs2_xattr_bucket_value_truncate() during inode
deletion, after all its clusters have been removed. Allow that entry
and use its local flag to account for the root during compaction and
removal.

The value-root validator already checks that an empty external entry
has no clusters or live extent records before its storage is reused.

Link: https://patch.msgid.link/6b5d223650666066a99aeadf229e676d857be9f1.1797582668.git.siddh.raman.pant@oracle.com
Fixes: 3fc12afa0cea ("ocfs2: Provide ocfs2_xa_fill_value_buf() for external value processing")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/xattr.c |   12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

--- a/fs/ocfs2/xattr.c~ocfs2-reject-invalid-short-external-xattr-values
+++ a/fs/ocfs2/xattr.c
@@ -242,7 +242,7 @@ static int namevalue_size_xe(struct ocfs
 
 	BUG_ON((value_len > OCFS2_XATTR_INLINE_SIZE) &&
 	       ocfs2_xattr_is_local(xe));
-	return namevalue_size(xe->xe_name_len, value_len);
+	return OCFS2_XATTR_SIZE(xe->xe_name_len) + ocfs2_xattr_value_size(xe);
 }
 
 static int ocfs2_validate_xattr_entry(struct super_block *sb, u64 blkno,
@@ -262,6 +262,14 @@ static int ocfs2_validate_xattr_entry(st
 				   (unsigned long long)blkno,
 				   (unsigned long long)value_len);
 
+	/* Inode deletion can leave a truncated external value in a bucket. */
+	if (!ocfs2_xattr_is_local(xe) && value_len &&
+	    value_len <= OCFS2_XATTR_INLINE_SIZE)
+		return ocfs2_error(sb,
+				   "Invalid external xattr in block %llu: value size %llu\n",
+				   (unsigned long long)blkno,
+				   (unsigned long long)value_len);
+
 	return 0;
 }
 
@@ -2003,8 +2011,6 @@ static void ocfs2_xa_fill_value_buf(stru
 
 	/* Value bufs are for value trees */
 	BUG_ON(ocfs2_xattr_is_local(loc->xl_entry));
-	BUG_ON(namevalue_size_xe(loc->xl_entry) !=
-	       (name_size + OCFS2_XATTR_ROOT_SIZE));
 
 	loc->xl_ops->xlo_fill_value_buf(loc, vb);
 	vb->vb_xv =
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

