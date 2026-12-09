Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837030;
	b=HTgb7HJsBEhIXW3658umEfarxEyFyuRiBq77VdmFnEIeb96XOAq8gQYFJTAuVCk49Q+Z
	 87B+zij1ZaRQ0KcjuOlZcwwwbnzYz3yq4BLQMoPAg4+pmScfk4j2R00y/FGU2KhNbKP+4
	 OWEmeQtd6oJP/+tNe4lU+7Qa5YPvI3waQ8fyScBZNw+WiclRm8VlYC67p9kq6oTEJeCuM
	 IINyKa+4zC93YZ6+KVUxi49uuzHslpqn3zdM+BHHfmT/2HCKyIgrdpMkZdN9Ovn03J/of
	 cwQXx+jWzF0yBT+ujlWeN0/tPMvKtD1VsdoJSXR4T4Y5Cjqut7IltN2LEj0i9w0UxIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837030;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=rpEGCEkhwWbffKeysKjZ+PsnyoFbhfCuAbIMGkyP9Jk=;
	b=UQk3rcd2P0Lolp8y178yjvuWOhVPJ3wWakBjW27G0dAQpI/vSRRInVApQ34+5ain55zc
	 3oaE0Co+xNK02dy3CsHxxpl9Aq0Xqza9MQkzv9jRwaRcWVGpDnBXyXq5I/ZTyQNvPMgBa
	 wbZLELkL0q19yl5BBDeDW65CSE8FyIz1rcmRF5MQayB7ng8TSPyMAr1nhybm/n1hLZWuj
	 d1FLSIJ22jOtmnLdOb8l4HlVpD3WvMAUKMx0Hsld6TLIV4+5paqArQsDthMBpWMIFJV9m
	 w0FLyxAsrejsdBSna+fsNz6ZYCYUIdfQuyYXlYljK1NitsopGV4vpkc+fmUInGJbGxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Un84jAYu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A14606A330
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Un84jAYu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499A51F0092B;
	Wed,  9 Dec 2026 17:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837030;
	bh=rpEGCEkhwWbffKeysKjZ+PsnyoFbhfCuAbIMGkyP9Jk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Un84jAYuv6FLdTzBRnvnl1eC7Wl28rVoJkZ3G8cscYMXHaDKn8+P5xROsUhdRPgZz
	 EwgV3hAqZ6nkHXpXfoOoTa2LWnNbeVL9JsFtcVJonwilkqrGQ76orhd4YL8m0uvRmU
	 SDqln7sM3uxRif/Bx5AVleuvRdAvLCJl81/LPt4Y=
Date: Wed, 09 Dec 2026 09:23:49 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,jlbec@evilplan.org,
	heming.zhao@suse.com,joseph.qi@linux.alibaba.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261109122121.21473-20-joseph.qi@linux.alibaba.com>
References: <20261109122121.21473-20-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-abstract-the-zero-extent-list-count-check.patch removed from -mm tree
Message-Id: <20261209172350.499A51F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: abstract the zero extent list count check
has been removed from the -mm tree.  Its filename was
     ocfs2-abstract-the-zero-extent-list-count-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: abstract the zero extent list count check
Date: Mon, 09 Nov 2026 20:21:09 +0800

Fold the l_count == 0 test into a predicate, the first of the extent list
group guarded by ocfs2_dinode_has_extents().

No functional change intended.

Link: https://patch.msgid.link/20261109122121.21473-20-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/fs/ocfs2/inode.c~ocfs2-abstract-the-zero-extent-list-count-check
+++ a/fs/ocfs2/inode.c
@@ -260,6 +260,11 @@ static bool ocfs2_dinode_has_refcount_wi
 		!di->i_refcount_loc;
 }
 
+static bool ocfs2_dinode_has_zero_extent_count(struct ocfs2_dinode *di)
+{
+	return le16_to_cpu(di->id2.i_list.l_count) == 0;
+}
+
 void ocfs2_set_inode_flags(struct inode *inode)
 {
 	unsigned int flags = OCFS2_I(inode)->ip_attr;
@@ -1908,7 +1913,7 @@ int ocfs2_validate_inode_block(struct su
 		u16 count = le16_to_cpu(el->l_count);
 		u16 next_free = le16_to_cpu(el->l_next_free_rec);
 
-		if (count == 0) {
+		if (ocfs2_dinode_has_zero_extent_count(di)) {
 			rc = ocfs2_error(sb,
 					 "Invalid dinode %llu: extent list l_count is zero\n",
 					 (unsigned long long)bh->b_blocknr);
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

