Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837012;
	b=LxYFIDekaPVnTx3bLy2kWWto3u2WDx1kSCo2TbbqINdHlygou08ATRRKpRSmW7BSzPC2
	 tZobCplbe5U554ySbc9/LI+e2oUGkLTMXLZEYBd9tdcRkJYFcUA1OsvWPmehDLzZkyJhX
	 nY9G6hwHc9avvIGThjQ1O5fYCJBfrCGbhNGqxiFng/2Ify84CrvHJd1pPntwL/GvBId9l
	 XgYnqcGL+SAFEJvRnofJ6LO7sAjuM3ysgTdKF39vssMEd4d6i/CZYYaFAXBMRWcv64Hoy
	 mDmZ7fFy1hzQByjqb936lsa+YS3enCKt9A3ymuWTpbmRK8tT9Y2H+6Id7P6mm0tXITw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837012;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=AnKRtT9FqT03iR7rFxTRTIvdq3SunDLi/cyIr965fRE=;
	b=42EJXL8d/asVadYX/CUCoA+TOjlVAf3NPWL1p1aKvVPpMFFODy0rVkKegfe6V6aWjwPl
	 UrescKRJNLhiOBJ7LXI774mtB0eK4PSaCNCIlPglrAxoxVVNDEj9YSGMdfpe0UDVAq+bo
	 yPv3RIt8KnvSkOhgK5DukiA2SFa1S9qFMzLiFR97ga/zZlxS7jRjTRSVH/EDuTcBPHFe/
	 p6qCwM5fbeHUXHTkuA0QSGnnzks86IpCYn6oeQf9QEh9xZ4XQxswq4IFVYjdgZdsVMW9Q
	 LPuRG4h9pWS7Lm7TQbvfqXzNZeBHygmiJe755qsKIp8Cm5mA9nhpKBHIJa6HqelOumw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dyueGySW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66401606A33B
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dyueGySW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F4B51F00936;
	Wed,  9 Dec 2026 17:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837012;
	bh=AnKRtT9FqT03iR7rFxTRTIvdq3SunDLi/cyIr965fRE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=dyueGySW/kisQm/BmDS4fs0rhH0yO7VPjQKKwytHVxHpu5vE4/C0b/FYX0wuiCUnp
	 hq5jJFjbYqpIDTMdl+pV4TaMvoDn6SkRWoPO0lFHBzAXAqq5/YzrGhv53ews+lTYJS
	 oJx00BqgKYIEgmmgzfRC0w53Kka1B8f0xWabQva0=
Date: Wed, 09 Dec 2026 09:23:31 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-6-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-6-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-dinode-fs_generation-mismatch-check.patch removed from -mm tree
Message-Id: <20261209172332.2F4B51F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the dinode fs_generation mismatch check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-dinode-fs_generation-mismatch-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the dinode fs_generation mismatch check
Date: Mon, 09 Nov 2026 20:20:55 +0800

The comparison against OCFS2_SB(sb)->fs_generation is open-coded in the
normal validator, the filecheck validator and the repair path.  Fold it
into a shared predicate.

Each call site keeps its own log message and return code: the normal
validator escalates through ocfs2_error(), filecheck reports
OCFS2_FILECHECK_ERR_GENERATION, and repair rewrites the field.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-6-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-dinode-fs_generation-mismatch-check
+++ a/fs/ocfs2/inode.c
@@ -92,6 +92,12 @@ static bool ocfs2_dinode_has_no_valid_fl
 	return !(le32_to_cpu(di->i_flags) & OCFS2_VALID_FL);
 }
 
+static bool ocfs2_dinode_has_wrong_fs_generation(struct super_block *sb,
+						 struct ocfs2_dinode *di)
+{
+	return le32_to_cpu(di->i_fs_generation) != OCFS2_SB(sb)->fs_generation;
+}
+
 static bool ocfs2_valid_inode_mode(umode_t mode)
 {
 	return fs_umode_to_ftype(mode) != FT_UNKNOWN;
@@ -1542,8 +1548,7 @@ int ocfs2_validate_inode_block(struct su
 		goto bail;
 	}
 
-	if (le32_to_cpu(di->i_fs_generation) !=
-	    OCFS2_SB(sb)->fs_generation) {
+	if (ocfs2_dinode_has_wrong_fs_generation(sb, di)) {
 		rc = ocfs2_error(sb,
 				 "Invalid dinode #%llu: fs_generation is %u\n",
 				 (unsigned long long)bh->b_blocknr,
@@ -1868,8 +1873,7 @@ static int ocfs2_filecheck_validate_inod
 		goto bail;
 	}
 
-	if (le32_to_cpu(di->i_fs_generation) !=
-	    OCFS2_SB(sb)->fs_generation) {
+	if (ocfs2_dinode_has_wrong_fs_generation(sb, di)) {
 		mlog(ML_ERROR,
 		     "Filecheck: invalid dinode #%llu: fs_generation is %u\n",
 		     (unsigned long long)bh->b_blocknr,
@@ -1964,8 +1968,7 @@ static int ocfs2_filecheck_repair_inode_
 		     (unsigned long long)le64_to_cpu(di->i_blkno));
 	}
 
-	if (le32_to_cpu(di->i_fs_generation) !=
-	    OCFS2_SB(sb)->fs_generation) {
+	if (ocfs2_dinode_has_wrong_fs_generation(sb, di)) {
 		di->i_fs_generation = cpu_to_le32(OCFS2_SB(sb)->fs_generation);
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

