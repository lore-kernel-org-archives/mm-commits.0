Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837024;
	b=fwEAMNG9ahNLXeAuGFE++iKRtsIEPfhoMu5pQQ3oL7d0iROTXVjZb6DOYrWABXGs4Zfz
	 4iHQwS7N5NrpEA1iQ/7qrP+4fps5GBD9n9NJ6QcxNf8EoIdhB5WaU6cW4CzcweM/j52sc
	 9udlL/cxgCloIOo300w2sRb6Qahg5xPVsMq4uTuSu1JpSqTHXX0SyEU9TZywcP/Q/tnjZ
	 DO1kCQ9UB3MX4YG1yv6qaZI1yPCs6S4efK3LkHp0PSspvDCULmv3ZGSSEakjupBbB69Ro
	 +f90wGcybTliB+o4ENHpleYN13s5hxgrVmNCdieQTXfnkFPuBhIKSyGjIb1tFqkSBqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837024;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=WROl23z+ru787hQUaOXbQH3R+t6OM1w1fyhbs3cLWks=;
	b=B6KwAHgSizExjNT2tAkeVHwjS0TRiBkr1Maxp11OrisGSVNs79atZN9CUbd9UIeBGneo
	 iKZs2zE9uPjma9jGiC6Amf1niVEyEL4CJYOBhtz/9d8TO7fl+xZaq7p4iSsqirD/f556q
	 22wXVx4646UECf2S8evwplT8R7y3wMm115/cx+9jrTtP4pGQraZA9t7aVawfgWngUe4K6
	 l5bnpr4UrOiDzKmtfLwWj+OVd6+iTKQWamFGfH3ml9NsZqCeLlJGWUrGN9gppCBnMtSd/
	 pPQAv31vW8EQdzK8wjY53leZSQp3NqSuNc7HDvpfkgoCnagXAHOgVyqho45Ahnce2iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=13y5l51h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F77606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=13y5l51h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF30B1F0092B;
	Wed,  9 Dec 2026 17:23:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837023;
	bh=WROl23z+ru787hQUaOXbQH3R+t6OM1w1fyhbs3cLWks=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=13y5l51h6GMKAAIc+p4zOOQJIFPkk+10745AEPJ4AdUt3EkqZqTeeGHSsR4dYMNhk
	 LhR+QuGm+sC7k4RQBRe8d5B+VFXFw3fqJFxKO12eGcFAVcIU9vlQEsKprgMA5k/qgm
	 tS0K+mB5FMAmlHXf8BoXQuoZMzmzjrP63uNFc4os=
Date: Wed, 09 Dec 2026 09:23:43 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-15-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-15-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-fast-symlink-nul-termination-check.patch removed from -mm tree
Message-Id: <20261209172343.AF30B1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the fast symlink NUL-termination check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-fast-symlink-nul-termination-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the fast symlink NUL-termination check
Date: Mon, 09 Nov 2026 20:21:04 +0800

Fold the strnlen() test into a predicate that bounds the read itself
against ocfs2_fast_symlink_chars(), which is exactly the space available
for id2.i_symlink in the inode block.

The open-coded version was only safe because the preceding i_size check
had already bailed: i_size comes from disk, so an unbounded strnlen() on
i_size + 1 bytes can run past the end of the buffer.  Keeping that
ordering dependency implicit in a helper would be fragile, especially
once the filecheck variant starts calling it, so the predicate returns
false for an oversized i_size and leaves that case to
ocfs2_dinode_has_oversized_fast_symlink().

At the existing call site the size check still runs first, so behaviour
is unchanged.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-15-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-fast-symlink-nul-termination-check
+++ a/fs/ocfs2/inode.c
@@ -207,6 +207,25 @@ static bool ocfs2_dinode_has_oversized_f
 	return le64_to_cpu(di->i_size) >= ocfs2_fast_symlink_chars(sb);
 }
 
+static bool ocfs2_dinode_has_unterminated_fast_symlink(struct super_block *sb,
+						       struct ocfs2_dinode *di)
+{
+	u64 i_size = le64_to_cpu(di->i_size);
+
+	/*
+	 * Bound the strnlen() here rather than relying on the caller having
+	 * rejected an oversized i_size first.  i_size comes from disk, and
+	 * ocfs2_fast_symlink_chars() is exactly the space available in the
+	 * inode block, so without this bound the read can run past it.
+	 * An oversized i_size is reported by
+	 * ocfs2_dinode_has_oversized_fast_symlink() instead.
+	 */
+	if (i_size >= ocfs2_fast_symlink_chars(sb))
+		return false;
+
+	return strnlen((char *)di->id2.i_symlink, i_size + 1) != i_size;
+}
+
 void ocfs2_set_inode_flags(struct inode *inode)
 {
 	unsigned int flags = OCFS2_I(inode)->ip_attr;
@@ -1812,7 +1831,7 @@ int ocfs2_validate_inode_block(struct su
 			goto bail;
 		}
 
-		if (strnlen((char *)di->id2.i_symlink, i_size + 1) != i_size) {
+		if (ocfs2_dinode_has_unterminated_fast_symlink(sb, di)) {
 			rc = ocfs2_error(sb,
 					 "Invalid dinode #%llu: fast symlink is not NUL-terminated at i_size %llu\n",
 					 (unsigned long long)bh->b_blocknr,
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

