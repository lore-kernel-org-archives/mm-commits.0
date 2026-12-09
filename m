Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837008;
	b=BtCb5v51jle71iwE465G9Ii5tr+QS8/iaJnobDAsgxHm3fjmG3kmEUNk5xoxCg1XOuWq
	 Nl7dfe29W8ZZY5RXNhNp2432/O6SSPLFcUlRQmdp905tHJR7cCa8i+xEXMQ6GsCXdxiW0
	 aSE6t3e80jNubU1jcVEig1v2f5OfTbzOu/APyCxwAIoHYkJb8RK0toXe0L6RqY/BfOpfW
	 CctQGpVlqt6af7+uXP542M/vO3tz+eiy0S57Rm7s/cVYqwbTM3y7HdSFyynmfC5KvHTfF
	 Fpym0hv2yZ/2h16Pr743LSPRHGgXHEJtnvbKL1OQjl/OOpveBzi5uB4jMeJwILEUvgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837008;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=H017qFwvb+OkVfQ8lHI+lXhNTjljzoX2nsxksPRTghA=;
	b=XQjvu5wOQjoJNmlqI0cFqLENt4QF7PTLq/YIr/CzqCB1cUYlkTErz5XolJ1Ey0VVJnys
	 aqFd6FaGK1rRIgLYEo8Rq5agM+RL0y8l4OF+9NVEsd0uovl4NKuhOAZptz3y1L+LFshnZ
	 NZ4oIHL5slvdlVt2np1gRwcpT/2u9hMEVjcjjmpHmOppVt5rEe60Hr02R4YGnunn4cjmb
	 7wSmu/uV/W+adcn7z3E0XYJAnj879619UELtnDeE2H0nzcaqLsNl7pnrJ47nqtKYyE9nf
	 mHP++v1l7q2paoMqd4ihJM1FRXhp6jhUKUQxN4yL8EicxLZuFtIH9F+x3XbjzBx6ERA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JLBZXfoI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83654606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JLBZXfoI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E55C1F0092B;
	Wed,  9 Dec 2026 17:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837008;
	bh=H017qFwvb+OkVfQ8lHI+lXhNTjljzoX2nsxksPRTghA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=JLBZXfoIiSPOgYLA9HzvqwTDzYdFBhjLkwt/vql0ktiMYgjc6rUU/8n+ic/UwgTw7
	 7Fb++jfPhTYy5mcSPkp8/125gd6X+RZcxHp1ESje1v8sR5jqyiVmPoWALoYnPZHwyW
	 CajJBfrAcbqfg+j612Cp/Xn3zOvq3+S74Y7nS9aE=
Date: Wed, 09 Dec 2026 09:23:27 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-3-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-3-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-zero-nlink-or-mode-dinode-check.patch removed from -mm tree
Message-Id: <20261209172328.4E55C1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the zero nlink or mode dinode check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-zero-nlink-or-mode-dinode-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the zero nlink or mode dinode check
Date: Mon, 09 Nov 2026 20:20:52 +0800

ocfs2_validate_inode_block() open-codes the test for a dinode that has
no links or no mode.  Fold the condition into a predicate so it reads
like the neighbouring ocfs2_dinode_has_*() helpers, and so the filecheck
variant can share it.

Reuse ocfs2_read_links_count() rather than testing i_links_count and
i_links_count_hi separately.  OCFS2_LINKS_HI_SHIFT is 16 and both fields
are 16 bits wide, so the combined count is zero exactly when both raw
fields are zero.

The OCFS2_ORPHANED_FL carve-out moves into the predicate along with the
rest of the condition, in the same early-return style as
ocfs2_dinode_has_size_without_clusters().

The return code and the log message stay at the call site: filecheck
reports the same conditions with a different code and must not call
ocfs2_error().

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-3-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-zero-nlink-or-mode-dinode-check
+++ a/fs/ocfs2/inode.c
@@ -67,6 +67,21 @@ static int ocfs2_filecheck_validate_inod
 static int ocfs2_filecheck_repair_inode_block(struct super_block *sb,
 						      struct buffer_head *bh);
 
+static bool ocfs2_dinode_has_zero_nlink_or_mode(struct ocfs2_dinode *di)
+{
+	/*
+	 * An open-unlinked inode legitimately has a zero link count on disk:
+	 * ocfs2_unlink() drops the last link and ocfs2_orphan_add() sets
+	 * OCFS2_ORPHANED_FL, while OCFS2_VALID_FL is only cleared later by
+	 * ocfs2_remove_inode().  DIO orphans keep their link count, so they
+	 * need no exemption here.
+	 */
+	if (le32_to_cpu(di->i_flags) & OCFS2_ORPHANED_FL)
+		return false;
+
+	return !ocfs2_read_links_count(di) || !di->i_mode;
+}
+
 static bool ocfs2_valid_inode_mode(umode_t mode)
 {
 	return fs_umode_to_ftype(mode) != FT_UNKNOWN;
@@ -1482,15 +1497,7 @@ int ocfs2_validate_inode_block(struct su
 		goto bail;
 	}
 
-	/*
-	 * An open-unlinked inode legitimately has a zero link count on disk:
-	 * ocfs2_unlink() drops the last link and ocfs2_orphan_add() sets
-	 * OCFS2_ORPHANED_FL, while OCFS2_VALID_FL is only cleared later by
-	 * ocfs2_remove_inode().  DIO orphans keep their link count, so they
-	 * need no exemption here.
-	 */
-	if (!(le32_to_cpu(di->i_flags) & OCFS2_ORPHANED_FL) &&
-	    ((!di->i_links_count && !di->i_links_count_hi) || !di->i_mode)) {
+	if (ocfs2_dinode_has_zero_nlink_or_mode(di)) {
 		mlog(ML_ERROR, "Invalid dinode #%llu: "
 			"Corrupt state (nlink = %u or mode = %u) detected!\n",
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

