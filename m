Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642736;
	b=H8UfsvmYYLRa0eJeKMf5Usb2vTFKbzln1jpcX5hgpkHUbgjXWWWGUaFFL7i9nfd+ITEP
	 IgdhEs9O6DVdTBVlQ/4g0g955Yg9JpAdTVGqgESR//w3EEShuCqLYOotuASlMWfGf7fp1
	 FvTT79M1GDQ/YhQQddCU1IUgWYCRe8DitWg7AdYmoNRefTtDNSqLcjghtd6nr4pUJhB36
	 Yio6fbZ/yaFfc9vHj9jMTVChlUqXAJBK/XJnakPlhJL6CPyOHIeqSW8kM2Jg9OinhBYyo
	 /m/ALw9K+UMRSY/i3OoEVL9CpmVantl3RkGrMuwXR6M7z0zG+MR1hV8GX5BShRq7I/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642736;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=93BqTZ06c83VsVjH8mxbaedWM2mchT/w3ehMGWanzZY=;
	b=HiTDg1s5Ae8hh7ph5NuDPoHCmQlpHpYsNUwhUl62NVX/TNfvJ777gvLh3a2Fvbif7YKY
	 IM/6ikOHL3jLPMtazistS7GoL/rFHpecgL4D0kPruS2AkR87VHKh+Tx8kSd6BcrMz2vGG
	 IhvrcQpc5lo/bIEhFVZBAmSo/qfBlC+sZ1D/diykc6W6WhVn6ps/v6ZPIcVmXZ7fdgO8V
	 eUwFznhFMFFi1cuWxeJ62TdXTxwBCINJ+aV1vDTGJ5uw2UB6HmXDCId9Lzctfildc4vw6
	 gabTzmXYpV/KpUZ23NKUU8Q2Kx1NoalYohXRdL0AavDEnqv9fHzdv1LRpKSlR1d7Whg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WStIJotH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6226606A32D
	for <mm-commits@vger.kernel.org>; Sat, 19 Dec 2026 01:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WStIJotH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5876E1F000D9;
	Sat, 19 Dec 2026 01:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797642736;
	bh=93BqTZ06c83VsVjH8mxbaedWM2mchT/w3ehMGWanzZY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=WStIJotHP73OYUI2ejBU9a7+q/QU5g7bgROPiZFCAF2lr6Qux+OFsFz1xiNKXs0Dd
	 w2nyD1jWmGWkh4MyfXj9xY9K8/pVA58Fjz6uzyMegXm6l8hKT95ZIRoVrIlaI+pR/v
	 uO5SkQulHv55C10FYH9s3bZrEK2BJZyt6QDcBZU8=
Date: Fri, 18 Dec 2026 17:12:15 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,siddh.raman.pant@oracle.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <4c301ac3fff1726a6a5d7dfe45ada3e40f269293.1797582668.git.siddh.raman.pant@oracle.com>
References: <4c301ac3fff1726a6a5d7dfe45ada3e40f269293.1797582668.git.siddh.raman.pant@oracle.com>
Subject: + ocfs2-check-the-space-used-by-xattr-values-and-value-roots.patch added to mm-nonmm-unstable branch
Message-Id: <20261219011216.5876E1F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: check the space used by xattr values and value roots
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-check-the-space-used-by-xattr-values-and-value-roots.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-check-the-space-used-by-xattr-values-and-value-roots.patch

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
Subject: ocfs2: check the space used by xattr values and value roots
Date: Fri, 18 Dec 2026 14:02:33 +0530

ocfs2_validate_xattr_entries_flat() and ocfs2_validate_xattr_bucket()
check the length of a local value, but compaction also moves its
alignment padding. For an external value, both checks cover only the
root header. The extent record that follows it can lie past the end
of the block.

Use ocfs2_xattr_value_size() in both checks so the entire local
value or external value root fits.

Link: https://patch.msgid.link/4c301ac3fff1726a6a5d7dfe45ada3e40f269293.1797582668.git.siddh.raman.pant@oracle.com
Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/xattr.c |   38 +++++++++++++++-----------------------
 1 file changed, 15 insertions(+), 23 deletions(-)

--- a/fs/ocfs2/xattr.c~ocfs2-check-the-space-used-by-xattr-values-and-value-roots
+++ a/fs/ocfs2/xattr.c
@@ -228,6 +228,14 @@ static int namevalue_size_xi(struct ocfs
 	return namevalue_size(xi->xi_name_len, xi->xi_value_len);
 }
 
+static int ocfs2_xattr_value_size(struct ocfs2_xattr_entry *xe)
+{
+	if (!ocfs2_xattr_is_local(xe))
+		return OCFS2_XATTR_ROOT_SIZE;
+
+	return OCFS2_XATTR_SIZE(le64_to_cpu(xe->xe_value_size));
+}
+
 static int namevalue_size_xe(struct ocfs2_xattr_entry *xe)
 {
 	u64 value_len = le64_to_cpu(xe->xe_value_size);
@@ -1147,8 +1155,7 @@ static int ocfs2_validate_xattr_entries_
 	for (i = 0; i < xattr_count; i++) {
 		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
 		size_t name_offset = le16_to_cpu(xe->xe_name_offset);
-		size_t value_offset;
-		u64 value_len = le64_to_cpu(xe->xe_value_size);
+		size_t value_offset, value_size;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1167,18 +1174,12 @@ static int ocfs2_validate_xattr_entries_
 					   "Invalid xattr in block %llu: entry %d value starts out of bounds\n",
 					   (unsigned long long)blkno, i);
 
-		if (ocfs2_xattr_is_local(xe)) {
-			if (value_len > nv_limit - value_offset)
-				return ocfs2_error(sb,
-						   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
-						   (unsigned long long)blkno,
-						   i);
-		} else if (sizeof(struct ocfs2_xattr_value_root) >
-			   nv_limit - value_offset) {
+		/* Cover value padding and the full extent root. */
+		value_size = ocfs2_xattr_value_size(xe);
+		if (value_size > nv_limit - value_offset)
 			return ocfs2_error(sb,
-					   "Invalid xattr in block %llu: entry %d value root is out of bounds\n",
+					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
-		}
 	}
 
 	return 0;
@@ -1300,7 +1301,6 @@ static int ocfs2_validate_xattr_bucket(s
 		size_t block_off = name_offset >> sb->s_blocksize_bits;
 		size_t block_offset = name_offset % nv_limit;
 		size_t value_offset;
-		u64 value_len = le64_to_cpu(xe->xe_value_size);
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1323,18 +1323,10 @@ static int ocfs2_validate_xattr_bucket(s
 					   "Invalid xattr bucket %llu: entry %d value starts out of bounds\n",
 					   (unsigned long long)blkno, i);
 
-		if (ocfs2_xattr_is_local(xe)) {
-			if (value_len > nv_limit - value_offset)
-				return ocfs2_error(sb,
-						   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
-						   (unsigned long long)blkno,
-						   i);
-		} else if (sizeof(struct ocfs2_xattr_value_root) >
-			   nv_limit - value_offset) {
+		if (ocfs2_xattr_value_size(xe) > nv_limit - value_offset)
 			return ocfs2_error(sb,
-					   "Invalid xattr bucket %llu: entry %d value root is out of bounds\n",
+					   "Invalid xattr bucket %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
-		}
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

