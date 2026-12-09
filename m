Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837017;
	b=dn+dInp3a3KJsNfW7sCSbmqlVGcDUEuyGZ8aKBf7Y2EaTHoELW8WoNSDt+2QKWM8qRD0
	 QSwdb3poTGBGN8kA3HgVpdaPgbu2p0hvDVlvnmT5UWbOLAoHRc9B9mTSp5bGO1WQB8O6O
	 muDXDfxklWX/2vWVT6z9eBdtCrUYBAyonrGsUdEDkxxxwIqlxXYRgra44QlmZ7PYyGNhk
	 FjuhXAvmbTcLym2aOpzo2RVnZrJswy385PHt+o1OT3T+wh9koYWkPgK4IfeZpe8kPXlEK
	 voX1EsNcDHwUlhgaWBIAHGNtLjb0TzT2mA/yNUEBIojDzjmrr1rlrb8yge3ovX41iSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837017;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=XZJ+pU3/XVdUt10CWdCyrQ6IqzpgOD4gGZfs0lK/giI=;
	b=gBaMvT9bkkme6HACz/UQM46PR8+SrvAujDZnoV6kqqP3+iEDd+ETthOLW6KFo2vPkngu
	 whA84UrbXgpxTt7TJyvBO5Id/E3dzpH0UUibnMUxZCpdGlkLsf6fPMqOwNjo0qaWmRkJ8
	 qxNESptWbKK9saCZR6CkLvat4N+6zeEZs5MdCmrnjVN2N29qj5vagFFv3Rs9UjFwePDU1
	 noGfAjPIMuJTFCmiVEWBrqlGbSkTl9pmeAGiKqVXyTBZuhHZ3SA6vTj0sqSVTSXcic9co
	 oVi5tCN4Hw5dkE+Y0FCaOzSCedmHgSeH2z3zxLHLqDTC1KiDhLXk9/ibq2Kt+ozOtDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="HFw08vH/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 867B8606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HFw08vH/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 508FE1F0092B;
	Wed,  9 Dec 2026 17:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837017;
	bh=XZJ+pU3/XVdUt10CWdCyrQ6IqzpgOD4gGZfs0lK/giI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=HFw08vH/XlJwI/2Abi+v/2eMgdJ1VptKe7ikkaBAzqcMS7j8RprWZLrnxJ4ifTu+T
	 LbstzpIuJuMg5F+9WYBgQha6fUWsXkD5X4Lobq62VxdXVA6SZ8wkepj2XrFOPj13N2
	 ZhzuXdElRDur+YKufyUagg9OVRTeXJ1mdcAdpMCw=
Date: Wed, 09 Dec 2026 09:23:36 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-10-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-10-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-dinode-dio-orphaned-slot-check.patch removed from -mm tree
Message-Id: <20261209172337.508FE1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the dinode DIO orphaned slot check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-dinode-dio-orphaned-slot-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the dinode DIO orphaned slot check
Date: Mon, 09 Nov 2026 20:20:59 +0800

Fold the OCFS2_DIO_ORPHANED_FL guarded i_dio_orphaned_slot range test
into a predicate, mirroring the orphaned slot one.  The flag test stays
inside it for the same reason: the slot field is only meaningful while
the inode is DIO orphaned.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-10-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-dinode-dio-orphaned-slot-check
+++ a/fs/ocfs2/inode.c
@@ -124,6 +124,13 @@ static bool ocfs2_dinode_has_bad_orphane
 		le16_to_cpu(di->i_orphaned_slot) >= OCFS2_SB(sb)->max_slots;
 }
 
+static bool ocfs2_dinode_has_bad_dio_orphaned_slot(struct super_block *sb,
+						   struct ocfs2_dinode *di)
+{
+	return (le32_to_cpu(di->i_flags) & OCFS2_DIO_ORPHANED_FL) &&
+		le16_to_cpu(di->i_dio_orphaned_slot) >= OCFS2_SB(sb)->max_slots;
+}
+
 static bool ocfs2_valid_inode_mode(umode_t mode)
 {
 	return fs_umode_to_ftype(mode) != FT_UNKNOWN;
@@ -1628,8 +1635,7 @@ int ocfs2_validate_inode_block(struct su
 		goto bail;
 	}
 
-	if ((le32_to_cpu(di->i_flags) & OCFS2_DIO_ORPHANED_FL) &&
-	    le16_to_cpu(di->i_dio_orphaned_slot) >= OCFS2_SB(sb)->max_slots) {
+	if (ocfs2_dinode_has_bad_dio_orphaned_slot(sb, di)) {
 		rc = ocfs2_error(sb, "Invalid dinode %llu: DIO orphaned slot %u\n",
 				 (unsigned long long)bh->b_blocknr,
 				 le16_to_cpu(di->i_dio_orphaned_slot));
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

