Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837039;
	b=YHXUlTtor0BoEwEtPyMNP4TlOw0TnKCq/+xSZSZ1WBLnBdi5BrmoUPwDZwPgqutU7yIN
	 LToTDibZ1b/7PcJFXlrPSk2ydTqz4M9hBQZjGUDQSX4FNsZvv0HliI282qY6BfFDM3IM5
	 AELXpftUk1ahhv10kxXBqgXcDPZWhCVfDNj5seJO4dcC/Eq7rmiPsfWTpUtfo52Y3y3Ff
	 4ZvTjCxSLx7Mo8o43xMaYfs8p7LaH8wwe4Z1EWfC96dAK4MBCEEMIzROwYnvxnFbttoHq
	 I65OyvNjt9W58Y2FFdcTBOBeeJ9aaQhouC/chRRo01wGm5E6Rq4xUVqTOBXD/gkSqXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837039;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=pDDEA619Rc3FPLJ2IIqIW7mp688QKoWQ8qnHKvcZhfo=;
	b=HMjmOEFEGhpzrCMmaM73jeZPdNP9aQ4U3jaM/5QI/OUGKEFKR5eymRy5XULLQKtlYpSk
	 iJjKLXodt4yr/fWBqVsiKLFWO001V5kV+ky7UkbhBzTKJeD+NkCHPrakoILn72TRmyJHy
	 nNiGdY8T/EuKyYbPajn6OjcFzjKXCOe5M8RoDb8MlX3OrSwXVHPib+eHPzJyKhz/C6W7U
	 FWi+zTeeOI21Q9d4wn1sIdXMPptmZrj1p6jfXuymKab1xtwpR4K5A5duLiDmxb5veSMV8
	 7EHEU0rhmo6DeKcX34vJC7HziVimDUumkWJuXxI5t+CWQMe/FRdf0gbSP7TsFuQ+N/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nQxYucwz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936BA606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nQxYucwz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E0D71F00936;
	Wed,  9 Dec 2026 17:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837039;
	bh=pDDEA619Rc3FPLJ2IIqIW7mp688QKoWQ8qnHKvcZhfo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=nQxYucwzf0Hwx2ciD/w4nWOVWWpcd5zNcP1+fU+wFKVonVUOb67KyH1S/s1vTZ5iN
	 dNDVXuUVin7wvqFFW+SDx4ZFf8De5aK2CTsQLrcvId81FlhUBiA/YTgsRFzin03oco
	 YwCnw9IpFBivdz7tkYOrSzRp0uS1V0DpEyLi1Sog=
Date: Wed, 09 Dec 2026 09:23:58 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-27-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-27-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-check-dinode-orphaned-slots-in-online-filecheck.patch removed from -mm tree
Message-Id: <20261209172359.5E0D71F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: check dinode orphaned slots in online filecheck
has been removed from the -mm tree.  Its filename was
     ocfs2-check-dinode-orphaned-slots-in-online-filecheck.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: check dinode orphaned slots in online filecheck
Date: Mon, 09 Nov 2026 20:21:16 +0800

Wire both orphaned slot predicates into the filecheck validator.  Each
predicate keeps its flag guard, so a stale slot field on an inode that
is not orphaned is still accepted.

Link: https://patch.msgid.link/20261109122121.21473-27-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

--- a/fs/ocfs2/inode.c~ocfs2-check-dinode-orphaned-slots-in-online-filecheck
+++ a/fs/ocfs2/inode.c
@@ -2056,6 +2056,24 @@ static int ocfs2_filecheck_validate_inod
 		goto bail;
 	}
 
+	if (ocfs2_dinode_has_bad_orphaned_slot(sb, di)) {
+		mlog(ML_ERROR,
+		     "Filecheck: invalid dinode #%llu: orphaned slot %u\n",
+		     (unsigned long long)bh->b_blocknr,
+		     le16_to_cpu(di->i_orphaned_slot));
+		rc = -OCFS2_FILECHECK_ERR_INVALIDINO;
+		goto bail;
+	}
+
+	if (ocfs2_dinode_has_bad_dio_orphaned_slot(sb, di)) {
+		mlog(ML_ERROR,
+		     "Filecheck: invalid dinode #%llu: DIO orphaned slot %u\n",
+		     (unsigned long long)bh->b_blocknr,
+		     le16_to_cpu(di->i_dio_orphaned_slot));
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

