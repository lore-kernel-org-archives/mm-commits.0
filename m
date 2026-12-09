Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837064;
	b=UK2/G3t82sIaVRUrVQ+RxfLZGW0SQ6TUMtnbtTvP0MNpDSgq2sSTqakUBRr0CALiAuu4
	 4LyXtYoFqEQ8QuB9oqLn+5SrQCTsXUpFln3slad7yliOg3FIzmN9VcLi/vX8zTcA5lFQu
	 dH8AuF6V4X9cNelmIuQmy5Co3w7EK3AmceOj4yG9YK8vgLdGUuhdVjUMvxx0Y8hHCaGqt
	 h5WzTMdcwqdbdrCQRFUOXJeP876K8GbWkTQLAdgCl/QZ2ExXCOnvy9xhXyLaRGO7AkwX5
	 YJwWW/ZjYJp7stXPvKZ/9nmJbbR98fSR/Xsq2r0f8fxgouzvPpXhGP1aMZOBkpqrpHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837064;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=xwCEcFqyVxUpQPA9hRZjXOozJk1zqp4kASZqEcnVMj8=;
	b=O4g9qqRj+Uz47XvzlClp/mRpWn2GsosSgo5NlkKGzmc6iHVwyzW//UEJIl5mj3xso3yq
	 cyc9xBqsWFDe5u/q46Tm+YJ0DB63x8Zz16E23nKd8Ew5fZMSmNPiahVcm9+8ZY2O8JBFx
	 Rr1m2X/NRIwEiGmEm8KcMyNe10szWOd6+uu+U4hTbGS4TYhZYxhwmISUCwhNAQeiwvi7l
	 A4DNeb/UhIEG6et8LmHQkSMBVUyfyRQHOFNinQi73RSMebtTwPVbMZgEVhSWjATc5UCkx
	 t0AeC084MSdekWinCg3pkNWQVU6ml26seUwn7lYqhy2tEx+brSp7OY+mu8YVzUmdX6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OgAVy4jR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFF3606A338
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OgAVy4jR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA3731F0092B;
	Wed,  9 Dec 2026 17:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837064;
	bh=xwCEcFqyVxUpQPA9hRZjXOozJk1zqp4kASZqEcnVMj8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=OgAVy4jRrMmOya8HDXaFVB0hXwMnnvbxzPPHRt0PY5AQLsqFraf/LLSO82XP/dzBp
	 Wz60qmuWGcR3BA/p/xt6enrnLsU5kvi45Kpmt2Z/HRA2W9/d2YNMABI6gI6N7a0u+A
	 yJoAsejLAbIdfkbzgEV2m3ciIvP6hSO3xmUbXak0=
Date: Wed, 09 Dec 2026 09:24:23 -0800
To: mm-commits@vger.kernel.org,phillip@squashfs.org.uk,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261125014737.347231-8-phillip@squashfs.org.uk>
References: <20261125014737.347231-8-phillip@squashfs.org.uk>
Subject: [merged mm-nonmm-stable] squashfs-fix-offset-in-squashfs_read_inode-trace-statements.patch removed from -mm tree
Message-Id: <20261209172423.DA3731F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Squashfs: fix offset in squashfs_read_inode() TRACE statements
has been removed from the -mm tree.  Its filename was
     squashfs-fix-offset-in-squashfs_read_inode-trace-statements.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Phillip Lougher <phillip@squashfs.org.uk>
Subject: Squashfs: fix offset in squashfs_read_inode() TRACE statements
Date: Wed, 25 Nov 2026 01:47:21 +0000

The offset used in the TRACE statements has been advanced past the start
of the inode header by the squashfs_read_metadata() call.  This means
the offset printed is incorrect.

Fix this by using the original offset, which is obtained by calling
squashfs_inode_offset(ino).

Link: https://patch.msgid.link/20261125014737.347231-8-phillip@squashfs.org.uk
Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 fs/squashfs/inode.c |   22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

--- a/fs/squashfs/inode.c~squashfs-fix-offset-in-squashfs_read_inode-trace-statements
+++ a/fs/squashfs/inode.c
@@ -184,7 +184,8 @@ int squashfs_read_inode(struct inode *in
 
 		TRACE("File inode %x:%x, start_block %llx, block_list_start "
 			"%llx, offset %x\n", squashfs_inode_blk(ino),
-			offset, squashfs_i(inode)->start, block, offset);
+			squashfs_inode_offset(ino),
+			squashfs_i(inode)->start, block, offset);
 		break;
 	}
 	case SQUASHFS_LREG_TYPE: {
@@ -244,7 +245,8 @@ int squashfs_read_inode(struct inode *in
 
 		TRACE("File inode %x:%x, start_block %llx, block_list_start "
 			"%llx, offset %x\n", squashfs_inode_blk(ino),
-			offset, squashfs_i(inode)->start, block, offset);
+			squashfs_inode_offset(ino), squashfs_i(inode)->start,
+			block, offset);
 		break;
 	}
 	case SQUASHFS_DIR_TYPE: {
@@ -266,7 +268,8 @@ int squashfs_read_inode(struct inode *in
 		squashfs_i(inode)->parent = le32_to_cpu(sqsh_ino->parent_inode);
 
 		TRACE("Directory inode %x:%x, start_block %llx, offset %x\n",
-				squashfs_inode_blk(ino), offset,
+				squashfs_inode_blk(ino),
+				squashfs_inode_offset(ino),
 				squashfs_i(inode)->start,
 				le16_to_cpu(sqsh_ino->offset));
 		break;
@@ -293,7 +296,8 @@ int squashfs_read_inode(struct inode *in
 		squashfs_i(inode)->parent = le32_to_cpu(sqsh_ino->parent_inode);
 
 		TRACE("Long directory inode %x:%x, start_block %llx, offset "
-				"%x\n", squashfs_inode_blk(ino), offset,
+				"%x\n", squashfs_inode_blk(ino),
+				squashfs_inode_offset(ino),
 				squashfs_i(inode)->start,
 				le16_to_cpu(sqsh_ino->offset));
 		break;
@@ -337,8 +341,8 @@ int squashfs_read_inode(struct inode *in
 		}
 
 		TRACE("Symbolic link inode %x:%x, start_block %llx, offset "
-				"%x\n", squashfs_inode_blk(ino), offset,
-				block, offset);
+				"%x\n", squashfs_inode_blk(ino),
+				squashfs_inode_offset(ino), block, offset);
 		break;
 	}
 	case SQUASHFS_BLKDEV_TYPE:
@@ -361,7 +365,8 @@ int squashfs_read_inode(struct inode *in
 		squashfs_i(inode)->parent = 0;
 
 		TRACE("Device inode %x:%x, rdev %x\n",
-				squashfs_inode_blk(ino), offset, rdev);
+				squashfs_inode_blk(ino),
+				squashfs_inode_offset(ino), rdev);
 		break;
 	}
 	case SQUASHFS_LBLKDEV_TYPE:
@@ -386,7 +391,8 @@ int squashfs_read_inode(struct inode *in
 		squashfs_i(inode)->parent = 0;
 
 		TRACE("Device inode %x:%x, rdev %x\n",
-				squashfs_inode_blk(ino), offset, rdev);
+				squashfs_inode_blk(ino),
+				squashfs_inode_offset(ino), rdev);
 		break;
 	}
 	case SQUASHFS_FIFO_TYPE:
_

Patches currently in -mm which might be from phillip@squashfs.org.uk are


