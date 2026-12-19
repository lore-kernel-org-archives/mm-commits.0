Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642732;
	b=TGaNB6dGd7brWR2uWokq23bYSZ0BQ0xDNjsTNusOUPs0RXteXD96vGIDMp1umt53bjlJ
	 jQ12qoNqMf8mKfMLWzLHkxzXpHnCvUgJiMbVtfLMwp3PvxHFlOa2ySFVJ84aCk+LfIhcB
	 pH2e7KWaTel5KQZBVDCI0uTIXQqSMbDvl2aw82p7Z6q6/5oe1Y294Wf4i8YOjM/8yvSXo
	 CiVb7Ks9GVDTgJ/3aJnVTgN03J5RbXdCoIYTxYWa2cD5hy1ndTvFM75tQJ52kk6/vRy4k
	 lS5k2WkDTEGPXIMHhaJ9y6w4+svI1wHbKSsjCkj1hO6yXKRo6x/Z+TRSXcisc3rR6Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642732;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ZpdVlk7+rBAn7i3QA6BlYR21HqeyyR8Wa2qlXrz2sY4=;
	b=huJHMxt2dfLRmfpT6z+X3qLvU7ninyoWRCIyVQYo+COC845Uc0moj2E04WgheeKWLQUI
	 SVi7pBbDloApT9Dhq8BWTyWTj+RVZiiiPX1RFX83jsryAr917FkZSzP8x9bAXY96z/xop
	 rPSL93XOQhgEDZMIQTs/NbDRn4e/Qfwre1nwORgd5ey6Nq/wnkK3FXbcI9r/p95LEgy6w
	 wz8UZV+HblkkuB7D7+fVlcjvkw9IZT7lX/ueE7HR4QAcH2piXkt1OHuF9Bn5LTxOiqJiv
	 wFaG5Pb9iajrCeBgkg6PtmpAI2C1yT57y6bmFazw3lbtPm1lMlCC13Th7nqt/WKAAow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bFCcesNL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4928D606A32D
	for <mm-commits@vger.kernel.org>; Sat, 19 Dec 2026 01:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bFCcesNL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9C651F000D9;
	Sat, 19 Dec 2026 01:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797642731;
	bh=ZpdVlk7+rBAn7i3QA6BlYR21HqeyyR8Wa2qlXrz2sY4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=bFCcesNLcgusou9Yh+Q+EdGFigS0lyBrjWcWkB/8izyS1B3E8Zr30kqwQCoy9XalP
	 h8Mfo9FQxzB7WqXjLOUWs9AwypKc6FIWo67D3/8luRjEzibAF0HOXlPM+WiJiEeDtF
	 n5HJiFh6DD51+JkEc2qsd36LZGy/TfVB411minrM=
Date: Fri, 18 Dec 2026 17:12:11 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,siddh.raman.pant@oracle.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <5cdcbc7e86e2708c1e02058fd66c8749d7a382fd.1797582668.git.siddh.raman.pant@oracle.com>
References: <5cdcbc7e86e2708c1e02058fd66c8749d7a382fd.1797582668.git.siddh.raman.pant@oracle.com>
Subject: + ocfs2-reject-xattr-bucket-entries-that-overlap-the-header.patch added to mm-nonmm-unstable branch
Message-Id: <20261219011211.C9C651F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: reject xattr bucket entries that overlap the header
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-reject-xattr-bucket-entries-that-overlap-the-header.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-reject-xattr-bucket-entries-that-overlap-the-header.patch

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
Subject: ocfs2: reject xattr bucket entries that overlap the header
Date: Fri, 18 Dec 2026 14:02:31 +0530

A bucket stores the xattr header and entry array before the names and
values. The bounds check allows a name to start inside the header. If
the name is empty, its value starts at that same offset and can overlap
xh_check, the field that stores the bucket's CRC and ECC.

OCFS2 computes those check values over the whole bucket with xh_check
cleared so the checksum does not include itself. To verify a read,
ocfs2_block_check_validate_bhs() saves the stored CRC and ECC, clears
xh_check in the cached buffer, recomputes the CRC, then restores the
saved fields. The caller holds osb_xattr_lock during verification and
releases it before validating the xattr entries.

Two readers can hold the inode and xattr locks in shared mode. While
one verifies the checksum, the other can read an external value root
that overlaps xh_check and see a zero cluster count in place of the
stored CRC.

Require each name to start after the entry array before computing a
pointer to its value. Use the bucket-relative offset because the entry
array can span multiple blocks.

Link: https://patch.msgid.link/5cdcbc7e86e2708c1e02058fd66c8749d7a382fd.1797582668.git.siddh.raman.pant@oracle.com
Fixes: 2cf82b46d5e4 ("ocfs2: validate external xattr entries when reading metadata")
Signed-off-by: Siddh Raman Pant <siddh.raman.pant@oracle.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/cover.1796465362.git.siddh.raman.pant@oracle.com?part=3
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>

 fs/ocfs2/xattr.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/ocfs2/xattr.c~ocfs2-reject-xattr-bucket-entries-that-overlap-the-header
+++ a/fs/ocfs2/xattr.c
@@ -1280,7 +1280,8 @@ static int ocfs2_validate_xattr_bucket(s
 		if (ret)
 			return ret;
 
-		if (name_offset >= region_size || block_off >= bucket->bu_blocks)
+		if (name_offset < struct_size(xh, xh_entries, xattr_count) ||
+		    name_offset >= region_size || block_off >= bucket->bu_blocks)
 			return ocfs2_error(sb,
 					   "Invalid xattr bucket %llu: entry %d name is out of bounds\n",
 					   (unsigned long long)blkno, i);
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

