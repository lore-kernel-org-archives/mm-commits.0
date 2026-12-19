Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642743;
	b=fEZTCDV0rmdlkhb7Q/RDTzl/t2q3Oqqz4b45xo/ddfkyT4BC7WBkQMwRfAY/Y9z5d3oX
	 yv6zeUr5kHTrnlGF9Cq1idlAuoyUbC/njtol07HXmdogZDhIoA4PGHUjFKXQJ8oJBnODt
	 aj1D2XNoQ15HQGZXnDJii1ornjFvhexgPPwAkQM3J6cC6DbYzhDNbKtz1UvtWKyiQM6+d
	 f0X+cdxfjF2k4LGpVUPxde5jiZDsHk6U+7SVivgXJ3aPOCj5pqEAvLIt6mpLtiIVHc751
	 5C3OXOAgWGnq6NJH7Ra+l2dKaXsIrxwnkGVWzReGzXEO6RkGpYmH1pMv6oezKwYY2pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642743;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=PIPl3OSYNpX2EyDPb6JR6JKrw+za4xjPtz3l6BEDbFE=;
	b=Wm+S5i5M7zbS+aq3Xh7hFN5YuronOoHFCTKtmUONRJHFzhi5HAUFg5h5BfDvuVM5L+tA
	 s1ZsrFB1b1RmhLeuHj0Ugzud3SGeW83BwgSlxl9HU1ZPKBszBejcCMBcTIkmgNkqOLlUn
	 j89UZPUN09G9IJ6hGWuCWZWLBewmlGnBCLZyJPq1dJnrQ/j+oE3iFF7UDyj9q2Mi71lMo
	 XRoBxHDy5XH9c51RLRIS8RfMU1ws7dImqZUsOnI5uh/efv5FeVewNIMqWXeBGxyQIfZ9N
	 W1wqXVvraDLTdTmI7Nuxw+DRIC1O/d9vtzZGCoxo6ySE7mW8bd7yC5K4w7xA+AWnSlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=pmCtRklK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDDA606A32D
	for <mm-commits@vger.kernel.org>; Sat, 19 Dec 2026 01:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=pmCtRklK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C4BB1F000D9;
	Sat, 19 Dec 2026 01:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797642743;
	bh=PIPl3OSYNpX2EyDPb6JR6JKrw+za4xjPtz3l6BEDbFE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=pmCtRklKHI8eBDK8lo4lMm0T7v8kp67W54xKLkc4oqR4e3FLyUXaKPXXJUenqd84u
	 evK9zNtOnUx8kjWOcI/0tCisaVuTr4xUN9n8PDwzWVO9NJdAiTLBKhqqxqR4HatUFo
	 W7xOxet4oVW2W9o2Bc1zGAciCT14p+BxXF+ZtlQw=
Date: Fri, 18 Dec 2026 17:12:22 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,siddh.raman.pant@oracle.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <5150e5a60aef7fbf0d8578c1e62fb16aaabf9a6c.1797582668.git.siddh.raman.pant@oracle.com>
References: <5150e5a60aef7fbf0d8578c1e62fb16aaabf9a6c.1797582668.git.siddh.raman.pant@oracle.com>
Subject: + ocfs2-reject-misaligned-xattr-name-offsets.patch added to mm-nonmm-unstable branch
Message-Id: <20261219011223.3C4BB1F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: reject misaligned xattr name offsets
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-reject-misaligned-xattr-name-offsets.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-reject-misaligned-xattr-name-offsets.patch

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
Subject: ocfs2: reject misaligned xattr name offsets
Date: Fri, 18 Dec 2026 14:02:36 +0530

OCFS2 packs name/value pairs backwards from the end of xattr storage.
ocfs2_xa_block_add_namevalue() subtracts the aligned size of a new
pair from the lowest existing offset. If that offset is misaligned,
each new pair inherits the misalignment.

Check the alignment of xe_name_offset relative to the end of xattr
storage in ocfs2_validate_xattr_entries_flat().

Link: https://patch.msgid.link/5150e5a60aef7fbf0d8578c1e62fb16aaabf9a6c.1797582668.git.siddh.raman.pant@oracle.com
Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/xattr.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/fs/ocfs2/xattr.c~ocfs2-reject-misaligned-xattr-name-offsets
+++ a/fs/ocfs2/xattr.c
@@ -79,6 +79,7 @@ struct ocfs2_xattr_set_ctxt {
 #define OCFS2_XATTR_ROOT_SIZE	(sizeof(struct ocfs2_xattr_def_value_root))
 #define OCFS2_XATTR_INLINE_SIZE	80
 #define OCFS2_XATTR_HEADER_GAP	4
+#define OCFS2_XATTR_ALIGN	(OCFS2_XATTR_ROUND + 1)
 #define OCFS2_XATTR_FREE_IN_IBODY	(OCFS2_MIN_XATTR_INLINE_SIZE \
 					 - sizeof(struct ocfs2_xattr_header) \
 					 - OCFS2_XATTR_HEADER_GAP)
@@ -1231,6 +1232,11 @@ static int ocfs2_validate_xattr_entries_
 					   "Invalid xattr in block %llu: entry %d name is out of bounds\n",
 					   (unsigned long long)blkno, i);
 
+		if (!IS_ALIGNED(nv_limit - name_offset, OCFS2_XATTR_ALIGN))
+			return ocfs2_error(sb,
+					   "Invalid xattr in block %llu: entry %d name offset %zu is misaligned\n",
+					   (unsigned long long)blkno, i, name_offset);
+
 		value_offset = name_offset + OCFS2_XATTR_SIZE(xe->xe_name_len);
 		if (value_offset > nv_limit)
 			return ocfs2_error(sb,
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

