Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796863126;
	b=f1ONnvgT2I4FN608CcSMkmYmKrH0SXMmrlOLOeNP7QjNm1RaZv9xZlvzAnbbCPGQ6/XX
	 yC8yUA/lIJqUmeCHHzYL3OJJ7E2BK0npA+5w7zgDe/6I0/yyj76MB3f44JDMxRt2usAey
	 mJYI7GSHWOQmM9MYP42bxYafwWQSJlI464ou6Lo3TiM8Mm6uNshGwne6uPlDgs10H5csh
	 Fi8hqtdYc6VRBHmHfEUX+qqwYYVb4DjYkEJ0pqMQKlhR8JnrTd/0TaXuabeOu4kxmkUcr
	 R+B/4t2bHynYpvPYQljVSF4aRYrgDpRDt7xHRJAoYsAVQNkmBwWCjaVm6fL8EmeaEtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863126;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ZVk6LkFcF/VgJPMRdiihFTbISD5z+KC4LcMfkWr2ZGM=;
	b=U3LgCHrpF3Fx5IkpJee/E4ZZBrKDYvt6+GGYe/URt0TVkBJe1+oquOw3p27LZpKKuxBL
	 o7phO3DmGvfG1iX5aUWfDIYk0Kr87FP1iSTB2Pv9i1LFN/A1T0Plt4uhPyuuV5sLJMb7B
	 BEf+t9APcxcNOh0T8KCHWpkAy/r9gjbv1MLchS1HDT7aEWeQHldG6x8kQdJNkagQqaBGW
	 eI+mqXouGzhSipUsmFVr//YimUU7j6JxqdGMO6E7+oDAYvaRnve/oh4kU2HW0HaLTPGdq
	 6vszIn5KzFjaSOlTLzpHeMImcP8Yq11UypWhfp4k2TobGd1EdLC3VxICjuAhzDoiHOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mhbrwaoa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B50606A323
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 00:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mhbrwaoa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20EFD1F00936;
	Thu, 10 Dec 2026 00:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796863126;
	bh=ZVk6LkFcF/VgJPMRdiihFTbISD5z+KC4LcMfkWr2ZGM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mhbrwaoaO1eXfWSl5VAkgQDpL9bJ6yG+0iPk8tGkZ2zLCB/5Q165cLa7Pc+Z8cRt+
	 qtlf1GSeIacGjSsICSPkoBDqC/j0GLmtNZSVnSMuZynAoG/BQJ1GXTN7uMEaGdzD04
	 u6tnrcGt8pFYI//l8QJyDnG6PX1kla8047PXPyhY=
Date: Wed, 09 Dec 2026 16:38:45 -0800
To: mm-commits@vger.kernel.org,phillip@squashfs.org.uk,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209235049.821595-24-phillip@squashfs.org.uk>
References: <20261209235049.821595-24-phillip@squashfs.org.uk>
Subject: + squashfs-check-index-isnt-greater-than-s64_max-in-squashfs_read_data.patch added to mm-nonmm-unstable branch
Message-Id: <20261210003846.20EFD1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: Squashfs: check index isn't greater than S64_MAX in squashfs_read_data()
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     squashfs-check-index-isnt-greater-than-s64_max-in-squashfs_read_data.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/squashfs-check-index-isnt-greater-than-s64_max-in-squashfs_read_data.patch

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
From: Phillip Lougher <phillip@squashfs.org.uk>
Subject: Squashfs: check index isn't greater than S64_MAX in squashfs_read_data()
Date: Wed, 09 Dec 2026 23:50:49 +0000

The previous commits in this patch-set now sanity check index before
squashfs_read_data() is called.  However, it is always wise to take
a belts and braces approach and sanity check at the lowest level to
trap any values that could slip through.

Link: https://patch.msgid.link/20261209235049.821595-24-phillip@squashfs.org.uk
Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 fs/squashfs/block.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/fs/squashfs/block.c~squashfs-check-index-isnt-greater-than-s64_max-in-squashfs_read_data
+++ a/fs/squashfs/block.c
@@ -297,6 +297,15 @@ int squashfs_read_data(struct super_bloc
 	int res;
 	int offset;
 
+	/*
+	 * Reject index values greater than possible filesystem size (S64_MAX).
+	 * This also ensures the index variable doesn't overflow in the function.
+	 */
+	if (index > S64_MAX) {
+		res = -EIO;
+		goto out;
+	}
+
 	if (length) {
 		/*
 		 * Datablock.
_

Patches currently in -mm which might be from phillip@squashfs.org.uk are

squashfs-fix-regression-in-squashfs_copy_cache.patch
squashfs-convert-squashfs_compressed_-to-inline-functions.patch
squashfs-convert-squashfs_inode_-and-squashfs_mkinode-to-inline-functions.patch
squashfs-convert-squashfs_fragment_-to-inline-functions.patch
squashfs-convert-squashfs_lookup_-to-inline-functions.patch
squashfs-convert-squashfs_id_-to-inline-functions.patch
squashfs-convert-squashfs_xattr_-to-inline-functions.patch
squashfs-fix-offset-in-squashfs_read_inode-trace-statements.patch
squashfs-dont-compute-start-or-alloc-memory-on-empty-directory-or-index.patch
squashfs-fix-fragment-bytes-overflow-on-32-bit-architectures.patch
squashfs-fix-fragment-index-table-length-too-large-exploit.patch
squashfs-sanity-check-inode-metadata-block-location.patch
squashfs-sanity-check-directory-metadata-block-location.patch
squashfs-widen-xattr-count-variables-and-add-sanity-check.patch
squashfs-very-large-files-can-exceed-an-int-or-size_t.patch
squashfs-add-more-sanity-checking-to-squashfs_block_size.patch
squashfs-sanity-check-fragment-block-location-and-range.patch
squashfs-sanity-check-block-list-sizes-and-range.patch
squashfs-dont-store-large-export-table-indexes-in-memory.patch
squashfs-dont-store-large-fragment-table-indexes-in-memory.patch
squashfs-dont-store-large-xattr-id-table-indexes-in-memory.patch
squashfs-fix-variables-in-directory-code-and-add-more-sanity-checks.patch
squashfs-check-index-isnt-greater-than-s64_max-in-squashfs_read_data.patch

