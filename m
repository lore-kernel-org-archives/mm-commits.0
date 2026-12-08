Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759770;
	b=J/+UHeDC++6C22W+/IZEA/X52cFf2L0QgO0dJDuBtuk8/V0O/kV+wmLVnZCRux45X66T
	 gneBc0dUU/xWBgmFVTsnULOvTodir7VoZPVtwIQQY0BLhVhTkIE8yYwxp5oA/01UBbFYN
	 drxU+IQWOhLdOyD6XPmnWuv+Dlel1V+cjCXo2Xcci2SNA1aRl96p3k820zy0aykXMh9HX
	 nkGGwr60KZP2ly048HcFvaqJIpi6fZrjVCg/sgT8neREBJpjOxLlKdDV0ZEchq7HMJSFk
	 Wp2LUHWYFM7d1RXsQTwtSIh5IJ8pbZPgBXjtvXJ7Zw8cUj0lA4IIaCkaTpBlcMhuiIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759770;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=aXNzuIFBD6qZJXTsXUjGCkLZeo7w5oZDxb1uSJPOWmE=;
	b=nkSKsC/8FIr1bbZuSO8TexoMMveWKClSpo0Nm0w6u442pnxPE0JgWBEKLAZIgT6V9rus
	 MdjI+HKEVYbCminmXirb2TJKPZUiHJv3ctYn4TY9A3ubauYPsWcpzU55X5+BiS020Olk4
	 4wXz6G8Kv2EsMfVN83RucOgXjwQTT+cn15N858SU01TPkbUOmRUhDbspMJ4cRtHhIIPQl
	 nRTpU4CVLEKRLMKESCyZDWGJDm2XexE3VElERn6qsdWrZps5pDlLeStS7S8kxLqosdy7a
	 00eypF+29un60xqcamralTTgcl+2PXSiNrXUIIwUsQYOr4QQOBRjvUJfgEa75xR+i4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KPJpAsBj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C58606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 19:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KPJpAsBj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94A291F0092B;
	Tue,  8 Dec 2026 19:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796759769;
	bh=aXNzuIFBD6qZJXTsXUjGCkLZeo7w5oZDxb1uSJPOWmE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=KPJpAsBjuL31kKWiyMcM7AUJWbhxMkVSBskLfX2W8dmA0kKxjbJcUA43JyGZ3w1zE
	 FldApSPhoP+7+m6zR/vK3zc2S+2Zi1RUsk1Rh4glb7z5eOA4AUIrdlkQBtgJT/Ba/7
	 pB/Qzz3SGxK1IF7WpBxPqoPaD3d6wU50SPTGUqrE=
Date: Tue, 08 Dec 2026 11:56:09 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,lkp@intel.com,
	jlbec@evilplan.org,heming.zhao@suse.com,joseph.qi@linux.alibaba.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207110417.733837-1-joseph.qi@linux.alibaba.com>
References: <20261207110417.733837-1-joseph.qi@linux.alibaba.com>
Subject: + ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch added to mm-nonmm-unstable branch
Message-Id: <20261208195609.94A291F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: use kmemdup() in ocfs2_filecheck_repair_inode_block()
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

This patch will later appear in the mm-nonmm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: ocfs2: use kmemdup() in ocfs2_filecheck_repair_inode_block()
Date: Mon,  7 Dec 2026 19:04:17 +0800

The dinode block snapshot is allocated with kmalloc() and then filled with
memcpy() of the same size.  kmemdup() does both in one call and is the
idiom already used elsewhere in ocfs2 for the same buffer snapshot.  No
functional change.

Link: https://patch.msgid.link/20261207110417.733837-1-joseph.qi@linux.alibaba.com
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261207111358.DjlJKfBq-lkp@intel.com/
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>

 fs/ocfs2/inode.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/fs/ocfs2/inode.c~ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block
+++ a/fs/ocfs2/inode.c
@@ -2291,10 +2291,9 @@ static int ocfs2_filecheck_repair_inode_
 	 * taken afterwards would record that stray flip rather than what was
 	 * read from disk.  A field by field undo would not restore it either.
 	 */
-	orig = kmalloc(sb->s_blocksize, GFP_NOFS);
+	orig = kmemdup(bh->b_data, sb->s_blocksize, GFP_NOFS);
 	if (!orig)
 		return -OCFS2_FILECHECK_ERR_FAILED;
-	memcpy(orig, bh->b_data, sb->s_blocksize);
 
 	rc = ocfs2_filecheck_validate_inode_block(sb, bh);
 	if (!rc)
_

Patches currently in -mm which might be from joseph.qi@linux.alibaba.com are

ocfs2-exempt-orphaned-dinodes-from-the-zero-nlink-check.patch
ocfs2-abstract-the-zero-nlink-or-mode-dinode-check.patch
ocfs2-abstract-the-dinode-i_blkno-mismatch-check.patch
ocfs2-abstract-the-dinode-ocfs2_valid_fl-check.patch
ocfs2-abstract-the-dinode-fs_generation-mismatch-check.patch
ocfs2-abstract-the-dinode-suballoc-slot-checks.patch
ocfs2-abstract-the-dinode-suballoc-bit-check.patch
ocfs2-abstract-the-dinode-orphaned-slot-check.patch
ocfs2-abstract-the-dinode-dio-orphaned-slot-check.patch
ocfs2-abstract-the-inline-data-dinode-guard-and-cluster-check.patch
ocfs2-abstract-the-inline-data-id_count-bound-check.patch
ocfs2-abstract-the-inline-data-i_size-bound-check.patch
ocfs2-abstract-the-fast-symlink-dinode-guard-and-size-check.patch
ocfs2-abstract-the-fast-symlink-nul-termination-check.patch
ocfs2-abstract-the-chain-list-dinode-guard-and-count-check.patch
ocfs2-abstract-the-chain-list-next-free-record-check.patch
ocfs2-abstract-the-chain-list-bits-per-cluster-check.patch
ocfs2-abstract-the-dinode-refcount-location-check.patch
ocfs2-abstract-the-zero-extent-list-count-check.patch
ocfs2-abstract-the-oversized-extent-list-count-check.patch
ocfs2-abstract-the-extent-list-next-free-record-check.patch
ocfs2-report-unrepairable-corruption-from-online-filecheck-fix.patch
ocfs2-check-dinode-nlink-and-mode-in-online-filecheck.patch
ocfs2-check-dinode-suballoc-slot-in-online-filecheck.patch
ocfs2-check-dinode-suballoc-bit-in-online-filecheck.patch
ocfs2-check-dinode-orphaned-slots-in-online-filecheck.patch
ocfs2-check-inline-data-dinodes-in-online-filecheck.patch
ocfs2-check-fast-symlink-dinodes-in-online-filecheck.patch
ocfs2-check-chain-list-dinodes-in-online-filecheck.patch
ocfs2-check-dinode-refcount-location-in-online-filecheck.patch
ocfs2-check-extent-list-dinodes-in-online-filecheck.patch
ocfs2-dont-bug_on-when-a-group-extend-leaves-too-few-free-bits.patch
ocfs2-validate-chain-allocator-clusters-per-group.patch
ocfs2-check-chain-allocator-clusters-per-group-in-online-filecheck.patch
ocfs2-keep-sub-page-overwrites-of-written-blocks-on-direct-i-o.patch
ocfs2-write-the-dio-zeroed-head-tail-buffers-out-before-completion.patch
ocfs2-make-buffered-writes-wait-for-in-flight-direct-writes.patch
ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

