Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837033;
	b=SIoQ3SuGxVLpwNqJ19XuvVng0T8ELmbBGU9CxR1F1M8iNZKCwb4HpUHRflolzWAnE9Ux
	 mz0XBqBqN9Azo22WHXg3LTYYbjX6VEt0o29qWyuIx0jM22zvP3afhMBndW+8UqGr7rV/l
	 mytjlYtjqFeCepJQm+LXYci4zXyE/u8MnHuGNm9U+Rqxq3S18VNSlGoup9dIdFkLZ/rGc
	 5ocuqXD1HTsVO0Q08rFaRBtaXma+C0oFc/0t9ulxL608zGprwPgzYQl3eWArdb+dNIorK
	 ZReXxcBNo79zLD35uUSc3Lz9qIyYKEbruQ/kwb7x/ykqF8DOu2NJpSaw8LLUxbJmGZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837033;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=xMcEcxWbSIObVPv/CQZVD2vcsnloMz9zwMMMpNHW3P0=;
	b=rhktx0gYQvWPfajiKsH/TpT5CYPahe5R8mVIoES+9Ldm8u7m47CJUCT6ncbfVSGjIEVH
	 Yp+R/eTsgd4Cr7g6IHEVSc76P8ftO2IEhI2CjZevPwXvX7QtHP4Lv49IEHa+WNhetXHoX
	 /if6H2fA2uuuMb9LGFZse/3gUQMx9YzYARIHTjNRrnmLl9Bw6/3cuF7nQlBc9oSzxzr6m
	 Ab5vKNl883Gy9oVSNmXmpI/dSLW4289YiuuDBnXGw98fQoC3+CWiTn4hBbGX8wJ9tviLm
	 EuGOQNU8TWJa3PYJ8jAOeoRt/5T+YaOmrN5wvbvp7b3pUqvnyYfT5U7F6QOSI3nMpaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qFFlJ7RY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC00606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qFFlJ7RY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC1DD1F0092B;
	Wed,  9 Dec 2026 17:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837033;
	bh=xMcEcxWbSIObVPv/CQZVD2vcsnloMz9zwMMMpNHW3P0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=qFFlJ7RYNLDJP38FhogfaDFMIW/4yTmgEeahSl/CaTsWdSmAEHR9DP251g5FqRNQf
	 2Ckg0ormOFuxFk29Sz7mp1L4mlBwNTRw3aE+r+dsx2SBVcfArz0KqZpwVF0QwX6aDg
	 ABdauqy5Yw8AS28Og7chrJInMih2M/reQOVQRPy8=
Date: Wed, 09 Dec 2026 09:23:52 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-22-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-22-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-extent-list-next-free-record-check.patch removed from -mm tree
Message-Id: <20261209172352.DC1DD1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the extent list next free record check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-extent-list-next-free-record-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the extent list next free record check
Date: Mon, 09 Nov 2026 20:21:11 +0800

Fold the l_next_free_rec against l_count test into a predicate and use it
in both ocfs2_validate_inode_block() and
ocfs2_filecheck_repair_inode_block(), which open-coded the same
comparison.  Repair keeps its ocfs2_dinode_has_extents() guard, which
selects the id2.i_list union arm.

This completes the split of ocfs2_validate_inode_block()'s open-coded
conditions into ocfs2_dinode_has_*() predicates.  Every return code and
log message stayed at its call site, so the normal validator still
escalates through ocfs2_error() while filecheck reports its own
OCFS2_FILECHECK_ERR_* codes without touching the error handling state.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-22-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-extent-list-next-free-record-check
+++ a/fs/ocfs2/inode.c
@@ -278,6 +278,12 @@ static bool ocfs2_dinode_has_oversized_e
 		ocfs2_extent_recs_per_inode(sb);
 }
 
+static bool ocfs2_dinode_has_bad_extent_next_free(struct ocfs2_dinode *di)
+{
+	return le16_to_cpu(di->id2.i_list.l_next_free_rec) >
+		le16_to_cpu(di->id2.i_list.l_count);
+}
+
 void ocfs2_set_inode_flags(struct inode *inode)
 {
 	unsigned int flags = OCFS2_I(inode)->ip_attr;
@@ -1939,7 +1945,7 @@ int ocfs2_validate_inode_block(struct su
 					 ocfs2_extent_recs_per_inode(sb));
 			goto bail;
 		}
-		if (next_free > count) {
+		if (ocfs2_dinode_has_bad_extent_next_free(di)) {
 			rc = ocfs2_error(sb,
 					 "Invalid dinode %llu: extent list l_next_free_rec %u exceeds l_count %u\n",
 					 (unsigned long long)bh->b_blocknr, next_free, count);
@@ -2110,7 +2116,7 @@ static int ocfs2_filecheck_repair_inode_
 	}
 
 	if (ocfs2_dinode_has_extents(di) &&
-	    le16_to_cpu(di->id2.i_list.l_next_free_rec) > le16_to_cpu(di->id2.i_list.l_count)) {
+	    ocfs2_dinode_has_bad_extent_next_free(di)) {
 		di->id2.i_list.l_next_free_rec = di->id2.i_list.l_count;
 		changed = 1;
 		mlog(ML_ERROR,
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

