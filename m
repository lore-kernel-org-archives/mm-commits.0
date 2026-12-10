Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946298;
	b=u1AF251OVv5u4F5iazvguDAv1xLQthxW2YUbw4eTpUnfBbg7TcemUmSCx582uVR3SxRd
	 Ah9N7OfibjIGhEz5uL/3uXrc2V9OD5VrxiVr1BNhWWfOV1bA5fkpwn8ZeNWgoIECKhRx5
	 /8+ON8PW9mZYlVxw/058F5t7yuys2Zf5ke+zW1hXXYqEZHxuHI50+1moJ8MBpRAxahCwH
	 rZ63GaEyNRMKjOUA4zWCIFtMFWN2Jf/Uqso4zHt0v6TAGS9ZPFJdvJnBDY9vJjHgTNO2h
	 lXk8wYBRfISnr3FOWcJqgjkG4Tbjgl6cGsmoRnECGvm5UEneClHQiXdOwkoQzpYcQSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946298;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=PBmDaGGvrxJYWYuU6N2GSzqckDBqogFPHSvUqHU9a0M=;
	b=Gs46nAMY7uLtYVL65NwRaOJSf4qyeNL7IFw8AuNn6nH9fwvmI2a70FQWccas/4GMCWIg
	 ODk0OX6Lm92HL1ZqgMmICMEY7PARSPmaSL3Td5K6wzt8SKk2UCzkASzlap6br/RF/mAaU
	 lsxoraoXXo08sXdmf4ko6EB/bFrnd2O49KhGApVvpCRxBGXIEzd0rDYvHskh0wKcYwpFA
	 lpQ2OKsy8a33TUTeSr2Afnki0hoTsE7hzvwRVcnFj3OVLgldHCOEig50K2yEU0QQbBDBT
	 9A4uEft2Kiji5zDd/JY5iNTYAq/uWmUX5kcEj7dbVY80/eKoSfq2D/HFoswF48/RY4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SF4zADl7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3958606A330
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=SF4zADl7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D46E1F00936;
	Thu, 10 Dec 2026 23:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946298;
	bh=PBmDaGGvrxJYWYuU6N2GSzqckDBqogFPHSvUqHU9a0M=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=SF4zADl7K2CExSApUUMn5c5gSuDTfoZ57zurxARHvm4/ZyTWMhSVemxzGLvTKFS3E
	 K36cP9/BEGjUymMZfeVeMp/3juabjj+TpuQSJ0IjRx6AjlucU4xLcmpqwtTK1XCTkf
	 y9hWZiVwdMCStGfYnV62HcfkJhqzuvlhOe+kmBho=
Date: Thu, 10 Dec 2026 15:44:58 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,lkp@intel.com,
	jlbec@evilplan.org,heming.zhao@suse.com,joseph.qi@linux.alibaba.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207110417.733837-1-joseph.qi@linux.alibaba.com>
References: <20261207110417.733837-1-joseph.qi@linux.alibaba.com>
Subject: [merged mm-nonmm-stable] ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch removed from -mm tree
Message-Id: <20261210234458.8D46E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ocfs2: use kmemdup() in ocfs2_filecheck_repair_inode_block()
has been removed from the -mm tree.  Its filename was
     ocfs2-use-kmemdup-in-ocfs2_filecheck_repair_inode_block.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


