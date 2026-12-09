Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837011;
	b=MWwBCydQ/RRv05nfVMzKg+nXuFWZMPWGh+cak1LlZ+NOE8OTRexwf64Bq7Dh3IodNrsz
	 Yx2RKGUxsVMmTkqW9+jXbuZflQPtd6pyKJb4U8FPODrJslAXKxrZJrY9UBiOpReOuI2/U
	 k+u7XX1e1dmY36Pl/dcr9No9UskjEBI5pQrq1cvRbCENPjDVW0BU87Xhds/GwKiK9tgCP
	 OlO/rb9rPXYbZjbGWu0wTnT/fEWq9BUvGFOQFnauTRcVWGCR9i6Fn+VJ+tYVmsO3eftXe
	 YacJWbDjGnJEsrewNdefNNxTeqpiALB03x1zqVSHzYsvGlU25J9yNtuKklJi/xT/ztg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837011;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=8LWgnNJZReHoHEpfK1vNPddJW2aY5zKjRRG9EGljHe0=;
	b=ZQpQFWm1Lg+56DytucUoZMgHzxNtcvJq3PxnB33OuzHo4ktTw4mjr/UVRGdu4e2WgPzO
	 5ijC+OKrkkYpM9HzDtkQRnEk1swC5JqQYY9kOXirCqIYXl7Vz0rK/CFtO94OyOBUlMSIm
	 hQzEJ5/SaJx5Wx7ypQ4iJWo7NJyL4rXILYjFoUzPfp8o7Xg7J100G4V0EtJUgUu7A/tan
	 vLJrB3CExFBrKj749bJGdHWC5PMMTAY5f1VuYFySzPUbE/T6jmKKdcjRgL/HD+yVnMGmN
	 PyzZKVWJ17yey4fooiT46ssJIGN1/Xx1Hvmzd+nDzDROEZtF8eLhCROXmKKxX+yB2vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="Kqc8ouT/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E2B606A338
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Kqc8ouT/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9DF71F0092B;
	Wed,  9 Dec 2026 17:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837011;
	bh=8LWgnNJZReHoHEpfK1vNPddJW2aY5zKjRRG9EGljHe0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Kqc8ouT/ZM47maKENmyT+bXwUYA3HtbDWytbmtOx1MWuhXuc3GNWSMGf1UyRAz5d7
	 vPdQjFYvNcjuG5pMBkv4wwU277TxlmfojZTw0T/eD9xpy3ChfGSr9pJKPWsPAAixnU
	 78ADZmT/p+LiJRULdPG1YyJWlCFdZo7tuRanrEtY=
Date: Wed, 09 Dec 2026 09:23:30 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-5-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-5-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-dinode-ocfs2_valid_fl-check.patch removed from -mm tree
Message-Id: <20261209172330.D9DF71F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the dinode OCFS2_VALID_FL check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-dinode-ocfs2_valid_fl-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the dinode OCFS2_VALID_FL check
Date: Mon, 09 Nov 2026 20:20:54 +0800

The test for a dinode without OCFS2_VALID_FL is open-coded three times,
and the two spellings have already drifted apart: the normal validator
uses le32_to_cpu(di->i_flags) & OCFS2_VALID_FL while filecheck and repair
use di->i_flags & cpu_to_le32(OCFS2_VALID_FL).  Fold them into one
predicate using the le32_to_cpu() form.

Byteswapping is a bit permutation, so both spellings test the same
on-disk bit on either endianness.  The BUG_ON() in ocfs2_populate_inode()
is left alone; it asserts an invariant the validator has already
established rather than validating on-disk state.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-5-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-dinode-ocfs2_valid_fl-check
+++ a/fs/ocfs2/inode.c
@@ -87,6 +87,11 @@ static bool ocfs2_dinode_has_wrong_blkno
 	return le64_to_cpu(di->i_blkno) != blkno;
 }
 
+static bool ocfs2_dinode_has_no_valid_flag(struct ocfs2_dinode *di)
+{
+	return !(le32_to_cpu(di->i_flags) & OCFS2_VALID_FL);
+}
+
 static bool ocfs2_valid_inode_mode(umode_t mode)
 {
 	return fs_umode_to_ftype(mode) != FT_UNKNOWN;
@@ -1530,7 +1535,7 @@ int ocfs2_validate_inode_block(struct su
 		goto bail;
 	}
 
-	if (!(le32_to_cpu(di->i_flags) & OCFS2_VALID_FL)) {
+	if (ocfs2_dinode_has_no_valid_flag(di)) {
 		rc = ocfs2_error(sb,
 				 "Invalid dinode #%llu: OCFS2_VALID_FL not set\n",
 				 (unsigned long long)bh->b_blocknr);
@@ -1854,7 +1859,7 @@ static int ocfs2_filecheck_validate_inod
 		goto bail;
 	}
 
-	if (!(di->i_flags & cpu_to_le32(OCFS2_VALID_FL))) {
+	if (ocfs2_dinode_has_no_valid_flag(di)) {
 		mlog(ML_ERROR,
 		     "Filecheck: invalid dinode #%llu: OCFS2_VALID_FL "
 		     "not set\n",
@@ -1943,7 +1948,7 @@ static int ocfs2_filecheck_repair_inode_
 		return -OCFS2_FILECHECK_ERR_INVALIDINO;
 	}
 
-	if (!(di->i_flags & cpu_to_le32(OCFS2_VALID_FL))) {
+	if (ocfs2_dinode_has_no_valid_flag(di)) {
 		/* Cannot just add VALID_FL flag back as a fix,
 		 * need more things to check here.
 		 */
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

