Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837009;
	b=aZTPyGOfKQ1cDZmVJmv4Y2EoKop6lGM96TfMXwfPfQDAa6Oo0pf5Sup2xZNDG/Kcg9bL
	 Ow9e1qzAqElKD6aOLaQhPpCyfKpa9esNYYnAfjWnclfpG5FrBj+y6MYAYI/mNguKOozY+
	 7YKNu1dMYY/Be4XMAf7J6R8c1Rb1eCdSjkXhm0i/1exczQJeomkNHWGgj8RIzkUL+z07t
	 /6ubTQJAfqlNLnUQdsP5jld6t0o5Jcqb6oLMtyuQ4KPvPt37LpZBvJ6kVNobHPVRfF+b1
	 sZgwsKW7ymYE0qztxYJtniWDXD0EfgPaTrN8s1TdLWmaK8Q2HID/5KHjtL8lKKMqQKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837009;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=6Xethfuv66ucmHcI14EenZ/0XDHui7BP2y/lsTafgyk=;
	b=chdQFIJKyOzovotemD0cTABcZqjtm0h8LUSixSXcVcDZnAUnPMdIx0kRto4wBTy9xlvY
	 Lawfy6dKqauBDHyadSluBSCgjsriZ1ei3JjSLqE8/OeQLMuvK6Ye4DoYaaI47WHcCF9HL
	 5r2EHq/+dI5r0B9OgAMMoehDLUUPH9pGXumsFdEYbU1hlq2qYBD1iuAmdnazeYCfpJuWR
	 mkO1uy+71HMU2kCByYxc++Roy1RUdA1LavbeI0SF00Fe+QTYdUOoI9IrdgplYYh3k86yU
	 l4z81MpK1TxVprL6td5IGKmYR4yW/DeVTjtLwWguqcFmNyfX3ovAdczsyz8wxrfrhFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Y551r9KK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE082606A336
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Y551r9KK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 930A81F00936;
	Wed,  9 Dec 2026 17:23:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837009;
	bh=6Xethfuv66ucmHcI14EenZ/0XDHui7BP2y/lsTafgyk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Y551r9KKTk4pGpujVrp21sfma8HTngAU193KIIJADPdA4t1BfecZwwXY489O4XP9S
	 H+xoG+Lrdg1x9PPHwNoV0pyxZPzBM1jtbA7PCrfjK6JEN2lEpYoTjqGxIM/ni2kawI
	 Zy5hdjWRWNe5Aeh1+EIrFgeyXuLld8HWWDRooHpY=
Date: Wed, 09 Dec 2026 09:23:29 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-4-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-4-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-dinode-i_blkno-mismatch-check.patch removed from -mm tree
Message-Id: <20261209172329.930A81F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the dinode i_blkno mismatch check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-dinode-i_blkno-mismatch-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the dinode i_blkno mismatch check
Date: Mon, 09 Nov 2026 20:20:53 +0800

The same i_blkno against b_blocknr comparison is open-coded in
ocfs2_validate_inode_block(), ocfs2_filecheck_validate_inode_block() and
ocfs2_filecheck_repair_inode_block().  Fold it into a shared predicate.

Each call site keeps its own log message and return code: the normal
validator escalates through ocfs2_error(), filecheck reports
OCFS2_FILECHECK_ERR_BLOCKNO, and repair rewrites the field.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-4-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-dinode-i_blkno-mismatch-check
+++ a/fs/ocfs2/inode.c
@@ -82,6 +82,11 @@ static bool ocfs2_dinode_has_zero_nlink_
 	return !ocfs2_read_links_count(di) || !di->i_mode;
 }
 
+static bool ocfs2_dinode_has_wrong_blkno(struct ocfs2_dinode *di, u64 blkno)
+{
+	return le64_to_cpu(di->i_blkno) != blkno;
+}
+
 static bool ocfs2_valid_inode_mode(umode_t mode)
 {
 	return fs_umode_to_ftype(mode) != FT_UNKNOWN;
@@ -1518,7 +1523,7 @@ int ocfs2_validate_inode_block(struct su
 		goto bail;
 	}
 
-	if (le64_to_cpu(di->i_blkno) != bh->b_blocknr) {
+	if (ocfs2_dinode_has_wrong_blkno(di, bh->b_blocknr)) {
 		rc = ocfs2_error(sb, "Invalid dinode #%llu: i_blkno is %llu\n",
 				 (unsigned long long)bh->b_blocknr,
 				 (unsigned long long)le64_to_cpu(di->i_blkno));
@@ -1840,7 +1845,7 @@ static int ocfs2_filecheck_validate_inod
 	} else if (rc)
 		goto bail;
 
-	if (le64_to_cpu(di->i_blkno) != bh->b_blocknr) {
+	if (ocfs2_dinode_has_wrong_blkno(di, bh->b_blocknr)) {
 		mlog(ML_ERROR,
 		     "Filecheck: invalid dinode #%llu: i_blkno is %llu\n",
 		     (unsigned long long)bh->b_blocknr,
@@ -1945,7 +1950,7 @@ static int ocfs2_filecheck_repair_inode_
 		return -OCFS2_FILECHECK_ERR_VALIDFLAG;
 	}
 
-	if (le64_to_cpu(di->i_blkno) != bh->b_blocknr) {
+	if (ocfs2_dinode_has_wrong_blkno(di, bh->b_blocknr)) {
 		di->i_blkno = cpu_to_le64(bh->b_blocknr);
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

