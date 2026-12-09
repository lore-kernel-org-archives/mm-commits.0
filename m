Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837038;
	b=HDuNPAZQWqNWsejgZC9QHUPNPiKSJWkqm1cDxAX+/gG61SDezRFWaExj81bDrjt5okNH
	 oOka9c1vIUdCfm5Iyhc9dqtdvQZnvv55mf4EsDl2y1fiWmQqJCORqKg1nY0AGavTnVMbF
	 wEvGNXcu5bkCeVDHoCWxx+/PBu6w9DG2kQRNoDf06+oDzReGic9QpwcxCr8BCfv0vPOHk
	 +xoaCtCvwXMqKX562gVpkA87wLmIq7oxIcCrc6iSB21zzw1Wu124reHrMv9qhTcCOiAGs
	 4QVRKCzwQ9f9VRbmlb2Oa9FlJrMClu/Y075ivuaPuzpth0Qsxdtj2W8EQTWrB6LNOFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837038;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=gB7u0kpwukLEDjx/NTWqXDUJPGsj9f5XamBmY79gESw=;
	b=m5gDH4n6V/tqYciWGrTC4i6fvGXMLFXISo1AoduIrXGvCG/qAoT5AyMccJf64ZK7uQYP
	 duR/uZrHqJ8il4HAWAa9jAXLCGypHHiTc566L1f7mGVNTCFJSGzBGiKOOAYAtfAvjw0NG
	 yeTMQH2IcNfC7M/SKPG+y2ZNcKRdezfRsYGm85sCxrzRaoAc1fsTs3weT5itEioOjAqeU
	 Vi6dcANebSkw9U/CE1q+7I9PQGpjhI31panw7FJk1HJ6sBryW05H6AxdAEREmnuoAbTuI
	 n/RnCpuOKy+++OeFLy55NRYYREyVvllESIhDUClFXZuwZYdIJu0ZJKZVL8Jy02QMijA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uIoFpAnT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489D3606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uIoFpAnT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12F811F0092B;
	Wed,  9 Dec 2026 17:23:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837038;
	bh=gB7u0kpwukLEDjx/NTWqXDUJPGsj9f5XamBmY79gESw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uIoFpAnTrcWNvnqtj6XSEfz+iePYryi05JsCvqqqwMIF6vJxCkAM3Okq8FVqK41La
	 5lF7K9tf2vacIQl+pD2dyPBaDNWJnAW9IVuR4NH1lpyUpGFdGDMiYGlQqb0RUBKlS/
	 j7hK202KyhuUS3wOH/uwUh6ynW14uUnSD5fvD3Fo=
Date: Wed, 09 Dec 2026 09:23:57 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-26-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-26-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-check-dinode-suballoc-bit-in-online-filecheck.patch removed from -mm tree
Message-Id: <20261209172358.12F811F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: check dinode suballoc bit in online filecheck
has been removed from the -mm tree.  Its filename was
     ocfs2-check-dinode-suballoc-bit-in-online-filecheck.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: check dinode suballoc bit in online filecheck
Date: Mon, 09 Nov 2026 20:21:15 +0800

Wire the suballoc bit range predicate into the filecheck validator.  A
suballocator group bitmap lives in a single block, so a bit at or beyond
ocfs2_suballoc_bits_per_block() can never be valid; accepting it would
later trip the BUG_ON() in _ocfs2_free_suballoc_bits() when the inode is
deleted.

Link: https://patch.msgid.link/20261109122121.21473-26-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/fs/ocfs2/inode.c~ocfs2-check-dinode-suballoc-bit-in-online-filecheck
+++ a/fs/ocfs2/inode.c
@@ -2047,6 +2047,15 @@ static int ocfs2_filecheck_validate_inod
 		goto bail;
 	}
 
+	if (ocfs2_dinode_has_bad_suballoc_bit(sb, di)) {
+		mlog(ML_ERROR,
+		     "Filecheck: invalid dinode #%llu: suballoc bit %u\n",
+		     (unsigned long long)bh->b_blocknr,
+		     le16_to_cpu(di->i_suballoc_bit));
+		rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+		goto bail;
+	}
+
 	if (!ocfs2_valid_inode_mode(le16_to_cpu(di->i_mode))) {
 		mlog(ML_ERROR,
 		     "Filecheck: invalid dinode #%llu: mode 0%o has unknown file type\n",
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

