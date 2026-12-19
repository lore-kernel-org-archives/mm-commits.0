Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642746;
	b=knoV7Cnqr4c3QR+RM7pbEPaWCPsk6k1xqSFFIp1cmuxkaSmILdMXDn7P9FjAmN3iMmw3
	 NB6wL7W2KlUWoeYErnAhMopKEHSLABTga4xidm440vBFRcbm8nJUvzAeWkWXfr+0zwcpJ
	 f7taAMdJXFxse0w6bNxQ6hN2okAasuUfJinhzuAVUv75yk1m6OBFCyFI4cmOa7bLtAkLS
	 X5V8bxUJrQfEwLj6Q/EBWmxN6vsWu5TP5ZJ0Pbg61Z7xg+kZ0E157DXBYn+iRh6vk0VyW
	 jGi0rTBnMaFXValEf/bwgBr9AS98oWC1zFAuyCdD4rkaAeicwMU/5aJcSr0PUBHArwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642746;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=92r8oO0/4wufmFmnlXFIptB25OWjRs2xcUNCatnlASs=;
	b=EynmpFVSS2kPCN7mNbRYFSEeKQ1V6B0m7HTVqbfg32V6zBT37OXw3TNHphrXAEI1NT7y
	 0apu7TmuufCC+PjWpTGvN65u/7wbr7dLX+3SCU8xAYAhA53c19IPJa6hkHbpWv/WAWd7R
	 e5X3RvZ5RfVEhupfJcsbXbnqwl/xkAUAdPo39i1oJe9CGhB9/R1H9CO524lt+p+VUMUwN
	 s8ZSoqc7tFrc3DCCwzua8fmcKslNmC6d/E8am8hxRVe072Ts322KKFqfOiiDltT9Wa0yE
	 tfMBKwMR3K6tPxs8fQ+KkX9t4t05X0Kc1KZ2RxuUiCJESx0/1Q5sTQxQDVKu1SeRuTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YUvSoJQm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E621F606A32D
	for <mm-commits@vger.kernel.org>; Sat, 19 Dec 2026 01:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YUvSoJQm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7756F1F000D9;
	Sat, 19 Dec 2026 01:12:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797642745;
	bh=92r8oO0/4wufmFmnlXFIptB25OWjRs2xcUNCatnlASs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=YUvSoJQm5AoB+ScpfRDQXqaazfn2ENL8UpEMHXfQVfubur5ipw7NEy8h4yOzPGxCq
	 gEKfJMkK0LVOW2+HgQzf8NySoyXtltph6hv3YQ3nJt279ykPwTg38t4Va4I+ZG3Mb1
	 E96kh9h6k271poYVKFriMf9bG7cbvIgRtxm8a/6w=
Date: Fri, 18 Dec 2026 17:12:25 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,siddh.raman.pant@oracle.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <4bb51960c8e66f2c192f60a8c2182c685c52877f.1797582668.git.siddh.raman.pant@oracle.com>
References: <4bb51960c8e66f2c192f60a8c2182c685c52877f.1797582668.git.siddh.raman.pant@oracle.com>
Subject: + ocfs2-reject-overlapping-entries-in-xattr-blocks.patch added to mm-nonmm-unstable branch
Message-Id: <20261219011225.7756F1F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: reject overlapping entries in xattr blocks
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-reject-overlapping-entries-in-xattr-blocks.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-reject-overlapping-entries-in-xattr-blocks.patch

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
Subject: ocfs2: reject overlapping entries in xattr blocks
Date: Fri, 18 Dec 2026 14:02:37 +0530

ocfs2_validate_xattr_entries_flat() checks each entry in isolation.
If two name/value pairs overlap, removing one can shift the other's
name past the end of the block. Copying the cached block into a
bucket carries the bad offset into the next name comparison.

Use a bitmap to track the storage occupied by each pair, including
alignment padding and space for an external value root. Reject a pair
that overlaps another before compaction can move it.

A Sashiko review of another patch exposed this missing overlap check.

Link: https://patch.msgid.link/4bb51960c8e66f2c192f60a8c2182c685c52877f.1797582668.git.siddh.raman.pant@oracle.com
Fixes: cf1d6c763fbc ("ocfs2: Add extended attribute support")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261204152650.349289-1-siddh.raman.pant@oracle.com?part=1
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/xattr.c |   18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

--- a/fs/ocfs2/xattr.c~ocfs2-reject-overlapping-entries-in-xattr-blocks
+++ a/fs/ocfs2/xattr.c
@@ -9,6 +9,7 @@
  * Copyright (C) 2001-2003 Andreas Gruenbacher, <agruen@suse.de>
  */
 
+#include <linux/bitmap.h>
 #include <linux/capability.h>
 #include <linux/fs.h>
 #include <linux/types.h>
@@ -1196,15 +1197,16 @@ static int ocfs2_validate_xattr_entries_
 					     struct ocfs2_xattr_header *xh,
 					     size_t region_size)
 {
+	DECLARE_BITMAP(used, OCFS2_MAX_BLOCKSIZE / OCFS2_XATTR_ALIGN) = {};
 	u16 xattr_count = le16_to_cpu(xh->xh_count);
 	size_t entries_limit = region_size;
 	size_t nv_limit = region_size;
 	size_t max_entries;
 	int i, ret;
 
-	if (region_size < sizeof(*xh))
+	if (region_size < sizeof(*xh) || region_size > OCFS2_MAX_BLOCKSIZE)
 		return ocfs2_error(sb,
-				   "Invalid xattr in block %llu: region size %zu is too small\n",
+				   "Invalid xattr in block %llu: invalid region size %zu\n",
 				   (unsigned long long)blkno, region_size);
 
 	max_entries = (entries_limit - sizeof(*xh)) /
@@ -1219,7 +1221,7 @@ static int ocfs2_validate_xattr_entries_
 	for (i = 0; i < xattr_count; i++) {
 		struct ocfs2_xattr_entry *xe = &xh->xh_entries[i];
 		size_t name_offset = le16_to_cpu(xe->xe_name_offset);
-		size_t value_offset, value_size;
+		size_t value_offset, value_size, first, end;
 
 		ret = ocfs2_validate_xattr_entry(sb, blkno, xe);
 		if (ret)
@@ -1250,6 +1252,16 @@ static int ocfs2_validate_xattr_entries_
 					   "Invalid xattr in block %llu: entry %d value is out of bounds\n",
 					   (unsigned long long)blkno, i);
 
+		first = name_offset / OCFS2_XATTR_ALIGN;
+		end = (value_offset + value_size) / OCFS2_XATTR_ALIGN;
+
+		if (find_next_bit(used, end, first) < end)
+			return ocfs2_error(sb,
+					   "Invalid xattr in block %llu: entry %d overlaps another entry\n",
+					   (unsigned long long)blkno, i);
+
+		bitmap_set(used, first, end - first);
+
 		ret = ocfs2_validate_xattr_value_root(sb, blkno, xe,
 						      (void *)xh + value_offset);
 		if (ret)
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

