Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837044;
	b=Lo0Zh8BbLey9tdZRTJuORcmgGv7k2FMQci6tfT16yBFTGmMSJk8pws1Rxb5/drauP1nN
	 h/Usy5b0PXgIRx/zNIO1fVM/NrzWxcIw2SCW6ifwlsLdZqMG0gxKtdibDHOpx/HceJBmM
	 iTDrtcvhynP3aou7COgjS6L9JEFl2Znss6PaJR54myQzqc9vU8QXd4cn1eH0htNS0QL1I
	 SGQyMvAnZCGm6znGrMDizIlXcyjA1Fc1cgxqJNmK/G5X8N321jYCcmqT7zXtwb3ug9vXP
	 NWZh3I8eJ7KPiu+0K450S4U63HVzmqm4V5xu8GJZs0fuMExydf6qH9puOmp9ACEXmFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837044;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=VMPS6D91uMMYs6RxKfoCQBFzYCYtaCSOy2S04UgM7CE=;
	b=vnwVzX1TkTllNgra2Wp9Toz+alYkCp1xsdsl9eYRhzunDT+FDjQNr2rNA7ZI06aQBH/o
	 Ws8g5tvV3csghAQuWJjo2PKlTy/vx1JC1umyhmc8EyIbtIdvcEz7pQzs1wMyZVcG7lMPE
	 2MjlSi63xCFQHIrYl9LEuanx7Yxkbp7mj7z1ftCvWD3EVWfv5GIrv9mjQ6AaPBJNPx/OD
	 uOiKFV5ODWrtOeLgKgd/jpjhQ9fbsMWMwNRC7Ts6+zhsQfxmlcIEppX853Tp0bC/G8+Zg
	 B4vH331ZdQx9znnpH/NUKvVN8UvRvh4E58SUuL+/a1TF0NH6wswT7/9WiLljuYY9EhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=l4rZJBvg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9380606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=l4rZJBvg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92B1B1F0092B;
	Wed,  9 Dec 2026 17:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837044;
	bh=VMPS6D91uMMYs6RxKfoCQBFzYCYtaCSOy2S04UgM7CE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=l4rZJBvghiGFhsKeZbHN52g09RFgro/aDBUd6UoAy51PcrlzaSAf6IdPxadX+a87g
	 OO5ez57ovXvrhP119k5gVPLN2kLrmFWxSrF6EqBqlkD7tanGV02vMTAmHH2UgRO5R/
	 uG3aqpB/mUsjdV8U6tVtaFCQvzebVSsdQfnBshnA=
Date: Wed, 09 Dec 2026 09:24:04 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-31-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-31-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-check-dinode-refcount-location-in-online-filecheck.patch removed from -mm tree
Message-Id: <20261209172404.92B1B1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: check dinode refcount location in online filecheck
has been removed from the -mm tree.  Its filename was
     ocfs2-check-dinode-refcount-location-in-online-filecheck.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: check dinode refcount location in online filecheck
Date: Mon, 09 Nov 2026 20:21:20 +0800

Wire the OCFS2_HAS_REFCOUNT_FL without i_refcount_loc predicate into the
filecheck validator.  A reflink-capable inode with no refcount tree
location cannot be reflinked or have its refcount tree removed cleanly.

Link: https://patch.msgid.link/20261109122121.21473-31-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/fs/ocfs2/inode.c~ocfs2-check-dinode-refcount-location-in-online-filecheck
+++ a/fs/ocfs2/inode.c
@@ -2196,6 +2196,14 @@ static int ocfs2_filecheck_validate_inod
 		}
 	}
 
+	if (ocfs2_dinode_has_refcount_without_loc(di)) {
+		mlog(ML_ERROR,
+		     "Filecheck: inode #%llu has refcount flag but no i_refcount_loc\n",
+		     (unsigned long long)bh->b_blocknr);
+		rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+		goto bail;
+	}
+
 bail:
 	return rc;
 }
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

