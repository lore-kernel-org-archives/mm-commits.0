Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642752;
	b=sTBHtlr/+u6xbMKp92ZrOR3B5NWSM4H/RGsHJ3nv1N92npypmJPeQjKWy4KuRfvzQNBj
	 gNYWlW92JKvBxBHwA86Ir7evzcPeUOYP48PKGkxhaI1/EKrpLnjIg+yOpKKGC/JpKETBb
	 vwVNtyWmcCHsHeFOW5RCWn4CYubNhNVpgmC+AhMG/O7AiEl+LmBLGFcwZqHqFS20DHmWx
	 nDfpwTZ1i/F+heNRlSPK3PEJRN12nZceNP4VSX4FACk6830g2SH2RtkW90ZsgVvnSm9pO
	 rBFgnN1p5yF4z32ha3zusrjeNKh+BdCMTjH6SoIMX71spSsJl5JWaX44s2NdcKZkO+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642752;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=rbmkfP50Y5/8eQf9ikkyICnhtEHUt1G9Oib6fh/+Go0=;
	b=hy+5AwTpB2u4xHGsA39TByCxq6Rx3SeboBtkjwHfY1Xo6Qq17h8GicycFck6jvWMU3Gc
	 KPSVGRxHhusRs5ov6QVUAA2ipKecKMw38qQJ9TZMAprgTBWmOGEQxhttv20/FLqVbQ2vL
	 XK/vmYZftKNkvq9bLXMUSiHm2Pt1bONXFDDaAUKo44YTo/C4FgyiYhtNcAk4hrctQn/H4
	 8K4RdE/ZzvIQAkdJmyEBt+TR73BdDZgl3SwO2/v1dUi1C9FFVLdHAG9v1XEDYWUsSynG0
	 hftg+60yZwV193aGx+DaTZGzGBEPzcJ0shNN9Cl2JJlVONPE6UI5/0pbyuq7wdknuDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ikbdIoO2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964F4606A32D
	for <mm-commits@vger.kernel.org>; Sat, 19 Dec 2026 01:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ikbdIoO2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CB981F000D9;
	Sat, 19 Dec 2026 01:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797642752;
	bh=rbmkfP50Y5/8eQf9ikkyICnhtEHUt1G9Oib6fh/+Go0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ikbdIoO2hDjpB7KwQbwUNlb/W8QmwVQVMWKAM8NvVFEHOyVi5CYDXC3/tbuF1+0u4
	 oo2V0WSSqVdFPZvtn6k6RzmjDzb0DTIbpdf2JAUGm0MJndLAwgBp9bPU+BDSWOqeIj
	 2pND/7K5h9B3mzHyhqxUdYLAnrUKlz9WYuDTs9Z8=
Date: Fri, 18 Dec 2026 17:12:31 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,siddh.raman.pant@oracle.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <ce3b21577c4e997e288f91d4eb8c5d05cb18b3e3.1797582668.git.siddh.raman.pant@oracle.com>
References: <ce3b21577c4e997e288f91d4eb8c5d05cb18b3e3.1797582668.git.siddh.raman.pant@oracle.com>
Subject: + ocfs2-use-the-bucket-accessor-when-restoring-xattr-search.patch added to mm-nonmm-unstable branch
Message-Id: <20261219011232.4CB981F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: use the bucket accessor when restoring xattr search
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-use-the-bucket-accessor-when-restoring-xattr-search.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-use-the-bucket-accessor-when-restoring-xattr-search.patch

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
Subject: ocfs2: use the bucket accessor when restoring xattr search
Date: Fri, 18 Dec 2026 14:02:40 +0530

ocfs2_xattr_update_xattr_search() compares candidate names using a
bucket-relative offset from the first buffer. Cluster alignment keeps
the whole bucket in one page, so valid names are already reached
correctly.

ocfs2_validate_xattr_bucket() already documents that the entry array
is contiguous across the bucket's buffer heads and that cluster
alignment keeps the whole bucket in one page. It rejects an unaligned
bucket block number before accessing the entry array. Here,
ocfs2_xattr_create_index_block() places the bucket at the start of a
newly allocated cluster. The conversion adjusts each xe_name_offset
to be relative to the whole bucket.

Let's resolve the offset with ocfs2_xattr_bucket_get_name_value() and
select the corresponding buffer, matching the other lookup paths, so
that we avoid inlined cross-buffer pointer arithmetic past xs->end
(which can also trick less intelligent AI models into a false OOB).

When both names are empty and the namespaces match, skip the buffer
lookup. The old memcmp() read zero bytes even when an empty pair
pointed just past the last buffer.

Link: https://patch.msgid.link/ce3b21577c4e997e288f91d4eb8c5d05cb18b3e3.1797582668.git.siddh.raman.pant@oracle.com
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/xattr.c |   24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

--- a/fs/ocfs2/xattr.c~ocfs2-use-the-bucket-accessor-when-restoring-xattr-search
+++ a/fs/ocfs2/xattr.c
@@ -4919,16 +4919,32 @@ static void ocfs2_xattr_update_xattr_sea
 	count = le16_to_cpu(xs->header->xh_count);
 	for (i = 0; i < count; i++) {
 		struct ocfs2_xattr_entry *xe = &xs->header->xh_entries[i];
+		int block_off, name_off;
 
 		if (ocfs2_xattr_get_type(xe) != xi->xi_name_index)
 			continue;
+
 		if (xe->xe_name_len != xi->xi_name_len)
 			continue;
-		if (!memcmp(xs->base + le16_to_cpu(xe->xe_name_offset),
-			    xi->xi_name, xi->xi_name_len)) {
-			xs->here = xe;
-			return;
+
+		/* Empty names already match; no buffer access is needed. */
+		if (xi->xi_name_len) {
+			const char *name;
+
+			if (ocfs2_xattr_bucket_get_name_value(inode->i_sb,
+							      xs->header, i,
+							      &block_off,
+							      &name_off))
+				continue;
+
+			name = bucket_block(xs->bucket, block_off) + name_off;
+
+			if (memcmp(name, xi->xi_name, xi->xi_name_len))
+				continue;
 		}
+
+		xs->here = xe;
+		return;
 	}
 
 	/*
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

