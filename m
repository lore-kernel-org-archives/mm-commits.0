Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837020;
	b=nM94GDS7ZpvMTa66Zc28dXq1KkedGrHpOKX1LJAlU1Nqi7+lw4Duu/dsBjVDSWKUR3kA
	 l2f227R/lNN1qoi8fPKJ3rvMIKKzGMshSKBJ8ya/3bll/EyV6O/tcQoR5H4lYzFb3Lffz
	 8p4yAJ5ftu0Z5xdaIRJWLsqUyYu4Oh+leQMIxstgxSMh5RjAGNkvSrJWdHvzdsYZ+E6m4
	 M8mjsXe4zFR9SE4Yw+0ir+QKS8u5husqZGzgWCZjURP2vNsORZergfnDP5eWHOvEgLUhx
	 wGRCZvHspew6+P8Tczl25xiNm/B2hvGXTKomxjKw/e4bHh6kH+MDEMJqcqiLPtsby7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837020;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=MNsphreVtpPpgSyI4eH29g5uUo/Y1TvXCQFkHsMJoyc=;
	b=XARmnPLAJurQpo5uJEJh8H/lwZ2bEWNXeBT4nQSo9IYeSjoUv0Og01QGddAiFlXvDW+1
	 aqlCiezViXiy4Az1mrPw9KBNExYK5mfQwgIznX4QSi0f7wYJYuGwcGIH3RScu59t5h3VQ
	 RNB6Wz4hwgiANDei/UpEKINtNz06spmxAcTPv+FcWTEP4rg3HiALkIHmTrIu27JX+6k4N
	 +pwksKv3V4Vk79MF3cSgEU5cH4veUXm9/3lJVbVJAE1B7ks2/5KNal2TukrUIuwwLs5zI
	 1JWaCTCbAldjDV7cerf3rcuCU9NZ+OU+FPAUdmZ83oVyNcokGY1bIUErf2bFNvA5Knw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vhbYJDJn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B0E606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vhbYJDJn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8E3E1F0092B;
	Wed,  9 Dec 2026 17:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837020;
	bh=MNsphreVtpPpgSyI4eH29g5uUo/Y1TvXCQFkHsMJoyc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=vhbYJDJn0bmLntRW8VZ/mlnSGR+h3N0+SFwO2GaPY1l93Bltx3F9KNLXzYAf8wzRE
	 BwjZWa1qZwftvQrq8aHqBbuPduudPOLobNt82N4moiPZZHFZ2OLyPPZHdJzcW6c0L1
	 S41rJ2dAaUOydMu4gO8FK4kh4Cjo3cdv14E9rFv4=
Date: Wed, 09 Dec 2026 09:23:39 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-12-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-12-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-inline-data-id_count-bound-check.patch removed from -mm tree
Message-Id: <20261209172339.D8E3E1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the inline data id_count bound check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-inline-data-id_count-bound-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the inline data id_count bound check
Date: Mon, 09 Nov 2026 20:21:01 +0800

Fold the id_count against ocfs2_max_inline_data_with_xattr() test into a
predicate.

The comparison stays signed.  ocfs2_max_inline_data_with_xattr() returns
int and subtracts the unvalidated on-disk i_xattr_inline_size from the
space available in the inode block, so it can go negative on small block
sizes.  Caching it in an unsigned local would turn a negative maximum
into a huge bound and silently accept the oversized id_count.  The
message keeps its %d for the same reason.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-12-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-inline-data-id_count-bound-check
+++ a/fs/ocfs2/inode.c
@@ -174,6 +174,19 @@ static bool ocfs2_dinode_has_inline_clus
 	return le32_to_cpu(di->i_clusters) != 0;
 }
 
+static bool ocfs2_dinode_has_oversized_inline_data(struct super_block *sb,
+						   struct ocfs2_dinode *di)
+{
+	/*
+	 * The maximum is a signed int and can go negative, because
+	 * i_xattr_inline_size is itself unvalidated.  Keep the comparison
+	 * signed: an unsigned bound would turn a negative maximum into a
+	 * huge one and let the oversized id_count through.
+	 */
+	return le16_to_cpu(di->id2.i_data.id_count) >
+		ocfs2_max_inline_data_with_xattr(sb, di);
+}
+
 void ocfs2_set_inode_flags(struct inode *inode)
 {
 	unsigned int flags = OCFS2_I(inode)->ip_attr;
@@ -1747,8 +1760,7 @@ int ocfs2_validate_inode_block(struct su
 			goto bail;
 		}
 
-		if (le16_to_cpu(data->id_count) >
-		    ocfs2_max_inline_data_with_xattr(sb, di)) {
+		if (ocfs2_dinode_has_oversized_inline_data(sb, di)) {
 			rc = ocfs2_error(sb,
 					 "Invalid dinode #%llu: inline data id_count %u exceeds max %d\n",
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

