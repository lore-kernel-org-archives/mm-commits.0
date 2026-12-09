Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837019;
	b=IZiaOEsZfmB5ArlEfjMvV2SPrQ/8VEfpo5/cptXrl6W9uFq5gtOs6ZVKE8I8SQNLRYYL
	 EPbUhWW9Segl4XRgF/aEsioJAxVVrnOjQPlGzHHdsqAd1pzWwCuHTON+LuQ7t4RIvmhCu
	 NLubu4e45hl1bA2oiCRHbIuABt0YMyTjo6mgPjz0sg5qdXDmekGxhwGLP2RTM+BE1ZMUe
	 nIsfNj5ECt0Dl2ZB6rBL/BDc+O4657GHImsexwsjd0JhzBA3skjkkncLRGFwVpYzHIlxt
	 S3hAuDrtuwU4AB9c12D4BHu30Brt4M6QXjhmH2FniDuHxfAwipg5Uzpe+/k9QzMrfZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837019;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=/ufkGrzW3GPGz3SRwZzMJkj2xiKdqhmhTBFA7vJrnXk=;
	b=zePwXLu3JntsPOqNQxXx+bVUAcXfYbcM0Prw28cKSs4Kf07V3Q8vi4VhKY5diZiznByp
	 ccIDOIHp1s6EESbNfdXQ1jZZnG3c96C7crQmeQR01Z0z+cOCtmEKjO9s6J8OqoGxA3vPX
	 hQVerAJVU0vPHtZI3h66cRt/SExROQmRK+huak/UOfDK7IW75gckTW+Is3FHpGQUpkM4X
	 jfotDcRVIQJIHjw7v1MrIf+/hFkLJ8CGcN3Owr+iFjKjumge27yZxlvOdbj7CqZ7sqv7B
	 yY/OTc9ASIj0RByOh2FvtdN0VvKXk4VCMoWMJyfyWzh1Q7vSVYiMqLYV4LYX/4kut+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lApKcfs2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14557606A330
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=lApKcfs2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94FEE1F0092B;
	Wed,  9 Dec 2026 17:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837018;
	bh=/ufkGrzW3GPGz3SRwZzMJkj2xiKdqhmhTBFA7vJrnXk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=lApKcfs2sdYDMrKRjzlzTT4cyri3h5KY/9OahMXxIpmD7nY6eQWxGVmO2vCFaDHEz
	 NufKvDREbSxRhMaURvRKzWnY7PXi1bv/72TRAmBXar6kgTI2ToCeCDw1Pt+hXXwIPX
	 VegKwHnPV27vrqJ/x266z9qlkJrZRuThccesD47A=
Date: Wed, 09 Dec 2026 09:23:38 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-11-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-11-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-inline-data-dinode-guard-and-cluster-check.patch removed from -mm tree
Message-Id: <20261209172338.94FEE1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the inline data dinode guard and cluster check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-inline-data-dinode-guard-and-cluster-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the inline data dinode guard and cluster check
Date: Mon, 09 Nov 2026 20:21:00 +0800

Introduce ocfs2_dinode_has_inline_data() for the OCFS2_INLINE_DATA_FL
test that selects the id2.i_data union arm, and
ocfs2_dinode_has_inline_clusters() for the rule that an inline-data
inode must not also have allocated clusters.

The guard stays above the sub-checks: reading id_count or i_clusters
against the wrong id2 arm would produce false positives on valid inodes.

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-11-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |   14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-inline-data-dinode-guard-and-cluster-check
+++ a/fs/ocfs2/inode.c
@@ -164,6 +164,16 @@ static bool ocfs2_dinode_has_size_withou
 	return !ocfs2_sparse_alloc(OCFS2_SB(sb)) && S_ISREG(mode);
 }
 
+static bool ocfs2_dinode_has_inline_data(struct ocfs2_dinode *di)
+{
+	return le16_to_cpu(di->i_dyn_features) & OCFS2_INLINE_DATA_FL;
+}
+
+static bool ocfs2_dinode_has_inline_clusters(struct ocfs2_dinode *di)
+{
+	return le32_to_cpu(di->i_clusters) != 0;
+}
+
 void ocfs2_set_inode_flags(struct inode *inode)
 {
 	unsigned int flags = OCFS2_I(inode)->ip_attr;
@@ -1726,10 +1736,10 @@ int ocfs2_validate_inode_block(struct su
 	if (rc)
 		goto bail;
 
-	if (le16_to_cpu(di->i_dyn_features) & OCFS2_INLINE_DATA_FL) {
+	if (ocfs2_dinode_has_inline_data(di)) {
 		struct ocfs2_inline_data *data = &di->id2.i_data;
 
-		if (le32_to_cpu(di->i_clusters)) {
+		if (ocfs2_dinode_has_inline_clusters(di)) {
 			rc = ocfs2_error(sb,
 					 "Invalid dinode %llu: %u clusters\n",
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

