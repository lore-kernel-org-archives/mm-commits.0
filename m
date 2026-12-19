Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642728;
	b=I6IXT8HnZXaXdS70RoNEKU1SRAOoWW3JdCeYv6+SJhFf/GxwdDveMHxfuEOi7suj7Y0M
	 0+vbAZQ218cBYeFKabzj7EP41cFZxAFSCy1JuaFvK5eLRn9XQmAwQLEOCHAkW00eQY7Ou
	 0cVeGjjmAUBBL2t+jjA9gNPp5eEpM/2PdtJeARzTFAfZ7dXrFvvp4150CHGrzyjjX0Zju
	 Myq/Q3CeB0eu9H/oNXLx2cZwa4ph/0R46AW0/u1Gyz7jlv+SxHFoLE6oCC7zwtO/BPrn2
	 koBp4bbNnYC+UIej8duhSCCkMNOFVfu6Sdx49LcOA4zIQmcX+AFD8zmJk+lnKrwwmnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642728;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=/YQBh7XFB7/UBvqujTXxZ7CxNi5uUFD4wVMNnZ+somE=;
	b=tguaBmgtPJ5t1WaNAq746lPeBghDqGVmsF+vlDq3ww+k7E1Ovm54D2/stKdE4v9JWNuv
	 IHL4L32BVx8ZTDV8iclYT8l7VnSJQJthouZ1tYD0slznEJpyNahKCaPuSf8i9TAMkPz1T
	 Fvo/+5ZKiODLyzYFyOUkkwM5agzJ5dlHDIlhCxjXFd0YKaF00PMAa/saNrjRc6EHyNfkk
	 qGz5LVHanUiP8rZcGxNiD7W89pdskZFqGHL0IWdLssHBnbVrxwFcBLYIdauM0TmmQqJUP
	 CmsMlHdyHrcFLaTpA6RVTzFzIy/6Ff1RkqBf9Oy44Q6tk5edSb9/gVA83yFMU6BcNcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="X/WtQ6ss";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DDE606A32D
	for <mm-commits@vger.kernel.org>; Sat, 19 Dec 2026 01:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=X/WtQ6ss
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CF371F000D9;
	Sat, 19 Dec 2026 01:12:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797642727;
	bh=/YQBh7XFB7/UBvqujTXxZ7CxNi5uUFD4wVMNnZ+somE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=X/WtQ6ssvNtVCsVCWgwW0uEKDBouWbUK0+jW2tunPGHzs89lrWNPeorp2w9Y9yv9s
	 VpCmnPhA/QqMavuWIqJJxiX3BOP67uGn+eNXcz4Et8pH24fpAH8y9k9V4xXsjiFEPP
	 Crz8A//vdrAqbkkwUhOAY1NpsuU74wHWoQZOFGWA=
Date: Fri, 18 Dec 2026 17:12:06 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,siddh.raman.pant@oracle.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <2f5d25b6e894f4223d5ae6e8302e94d6d0b5bef1.1797582668.git.siddh.raman.pant@oracle.com>
References: <2f5d25b6e894f4223d5ae6e8302e94d6d0b5bef1.1797582668.git.siddh.raman.pant@oracle.com>
Subject: + ocfs2-reject-local-xattrs-with-both-an-empty-name-and-an-empty-value.patch added to mm-nonmm-unstable branch
Message-Id: <20261219011207.5CF371F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: reject local xattrs with both an empty name and an empty value
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-reject-local-xattrs-with-both-an-empty-name-and-an-empty-value.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-reject-local-xattrs-with-both-an-empty-name-and-an-empty-value.patch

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
Subject: ocfs2: reject local xattrs with both an empty name and an empty value
Date: Fri, 18 Dec 2026 14:02:29 +0530

Patch series "Sashiko inspired OCFS2 fixes", v8.


This patch (of 12):

ocfs2_validate_xattr_entries_flat() allows xe_name_offset to equal
region_size when both the name and local value are empty. Converting
the block to a bucket moves that offset to OCFS2_XATTR_BUCKET_SIZE.
If the entry survives the update, ocfs2_validate_xattr_bucket()
rejects it on the next read and makes the filesystem read-only.

Even an empty pair that starts inside its block can reach the end.
ocfs2_xa_block_wipe_namevalue() can shift it there when removing
another entry. ocfs2_defrag_xattr_bucket() can also place it there
when packing a bucket, and the next lookup uses a nonexistent buffer.

Reject an empty local pair in ocfs2_validate_xattr_entry(), which
checks both blocks and buckets. An ACL has an empty name and a
value. A named attribute can still have an empty value.

A Sashiko review of another patch exposed this missing bounds check.

Link: https://lore.kernel.org/cover.1797582668.git.siddh.raman.pant@oracle.com
Link: https://patch.msgid.link/2f5d25b6e894f4223d5ae6e8302e94d6d0b5bef1.1797582668.git.siddh.raman.pant@oracle.com
Link: https://sashiko.dev/#/patchset/20261204152650.349289-1-siddh.raman.pant@oracle.com?part=2
Fixes: 012255961c9e ("ocfs2: Enable xattr set in index btree")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261204120536.161006-1-siddh.raman.pant@oracle.com?part=1
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/xattr.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/fs/ocfs2/xattr.c~ocfs2-reject-local-xattrs-with-both-an-empty-name-and-an-empty-value
+++ a/fs/ocfs2/xattr.c
@@ -242,6 +242,11 @@ static int ocfs2_validate_xattr_entry(st
 {
 	u64 value_len = le64_to_cpu(xe->xe_value_size);
 
+	if (ocfs2_xattr_is_local(xe) && !xe->xe_name_len && !value_len)
+		return ocfs2_error(sb,
+				   "Xattr in block %llu has neither a name nor a value\n",
+				   (unsigned long long)blkno);
+
 	if (value_len > OCFS2_XATTR_INLINE_SIZE &&
 	    ocfs2_xattr_is_local(xe))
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

