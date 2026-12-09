Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837035;
	b=wy4Z2yizSDpwqwF0QCq5lSVAfHbwJi/EsUCdlE/yEZszTRzVhJKJ+uMzeYAgYioHOH6y
	 pbzcoFdLXRhe5TzmZGrs/S7oFNmtaGMacimK983MdOyu3Qxih2j7Im1N1Fduo4o5pCLvS
	 mP3EaxcZlJSuP6f36nbJtGVRoh4dIaqhMjsnQq+5d8rlk9IGPFCRn/msdf0P/lzj9ICf6
	 A1e1weSDK8qsSSv6/8Q9ao26nomMQY6BteHVIqr7YYlo4/lwk1vBYLhSNFgm8Bxh0+pbN
	 LKq60UXJOxK1oXxLhTsCc+h1EXvsdjTiGnJn4/AqWYRQf0EgUPznOrKxMCcLSOkp9/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837035;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=eN0x6mSx9ISCkV7N9KQjFxWwUh/ITt1WeyKIgqhGpng=;
	b=XnzGpHzZLc+rAPnIClYD6p7cKGDvFr7d5FybSgnEu/sHsVSsCdQYRzxO539l8v63ScqU
	 WhcMA+7h2b+zOKTI95QVlIPpFwKuri2cMpljtM4RwRrm/zwLAIxrcZbfMsmI4r9fp68oJ
	 5litR/0nvwxM5yh09y3EqdB/BpyLiPwdEFAOrua7UgnnR59rG777GEZ1PiOs10VAvrcAP
	 M4k9b0t26DtZh9XRsxgAJb5kHd0NYsypinYyY4+6D6Q5GJNwreHgwSvxdRHIuMSjzdf7q
	 qyxaCNshVqxFAfDIBQfe9DD1tLPGAXRFgwZxIM6siVeJ9D1SwXyZRWb3gESFa6fC22Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="RJb6Ak/3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03D5606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RJb6Ak/3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BA621F0092B;
	Wed,  9 Dec 2026 17:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837035;
	bh=eN0x6mSx9ISCkV7N9KQjFxWwUh/ITt1WeyKIgqhGpng=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=RJb6Ak/3S6BE0F50YaAIz7f61raKRGpq7eUVEjka2FyPzQXUKo86oNyiuEzyYs19U
	 wSzgsPaSUguqDHcA+0sNkpZd/MPl3q9d3NHPwxGMBOIMwh7KE2bRwvhFAN60MBvHdl
	 iyh8x3/HErGIyz9fuJdNKWzSCY/4IR/UD9QN7y1Y=
Date: Wed, 09 Dec 2026 09:23:55 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-24-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-24-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-check-dinode-nlink-and-mode-in-online-filecheck.patch removed from -mm tree
Message-Id: <20261209172355.7BA621F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: check dinode nlink and mode in online filecheck
has been removed from the -mm tree.  Its filename was
     ocfs2-check-dinode-nlink-and-mode-in-online-filecheck.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: check dinode nlink and mode in online filecheck
Date: Mon, 09 Nov 2026 20:21:13 +0800

The filecheck validator shares most of its conditions with
ocfs2_validate_inode_block(), but skips the zero nlink or mode check.
Wire it in using the predicate the two now share.

Filecheck reports OCFS2_FILECHECK_ERR_INVALIDINO and logs with the
Filecheck prefix rather than calling ocfs2_error(), which would escalate
to ocfs2_handle_error() and could force the filesystem read-only while
an administrator is only asking for a diagnosis.

The check is placed after the ecc and signature gate so that the
existing coupling is preserved: a bad signature still overrides a
checksum failure with INVALIDINO, and every later check still runs only
on an ecc-clean block.

Link: https://patch.msgid.link/20261109122121.21473-24-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/fs/ocfs2/inode.c~ocfs2-check-dinode-nlink-and-mode-in-online-filecheck
+++ a/fs/ocfs2/inode.c
@@ -2020,6 +2020,15 @@ static int ocfs2_filecheck_validate_inod
 		goto bail;
 	}
 
+	if (ocfs2_dinode_has_zero_nlink_or_mode(di)) {
+		mlog(ML_ERROR,
+		     "Filecheck: invalid dinode #%llu: nlink = %u or mode = %u\n",
+		     (unsigned long long)bh->b_blocknr,
+		     ocfs2_read_links_count(di), le16_to_cpu(di->i_mode));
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

