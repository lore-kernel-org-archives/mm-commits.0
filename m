Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313588;
	b=sfh7XwLbIsCuSNC8FaSVxHWbZr/LyMHbD7f4GJFxjYIwyX6q6mI+Wwu4u/vXjmvGi7Gl
	 1B9mb9CUflyCt69lNFhGiVhYbamKkOzhE88TBjiGtAS2RlUg0dOwzLywZYUwvjHiKaklX
	 uWmNQCVzZo11x6R/UpbeGo3UDnoVdBLX/JZxayfvnio1GPrCaB+AgzA5t3VdWf0wN0MrR
	 4ugq+UC0LEOp8nSFPDJsp76jmh4i/XaxxDYvRrm2FtnCSRmsjfURkHi7rz0n+Dyie7bYg
	 BLcracanek1s4Xeh8zc8NjkrlFlRMPIZJ+4u4ns7xc2AZzY8nCGszNaeouTcSuaIsgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313588;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=f3kbmgmyaN90DlLA2gxDDo6Rz+WfQ5hVclKusRORF98=;
	b=llZXa0IpzQNEfroCc4vt3JKSC0oTc2ovNbmrhj5EKwjVNANfCN8WnLnBGMaPz5mzw1wp
	 Hwf8EECGCLDJTbDDjqbLD4zqMiKt9U/NeIFauh1pIk/h3tVcrlMUvrvIbOTUUK7rz/3cv
	 yl67vdsN9fctYuXwm4EZ4yAbsNN/wkYTYPWD0QGI5Ply5IUVCLQt+0M+j9+ItzxAqFpp2
	 YsgljgEG0mCTMQZpyKrUjiiLB+7sfjw6XC0oLnt1mJUAjecGfkFIyLQ8rs7vTPq+AVgMd
	 0ek23wpFHAgH/uDpcYVyfipEQdYuhRVW/vYhUCUAPCL5uc4ZOhJz6WiKveOAM3EeJFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ERTTsN0q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDF4606A31D
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 05:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ERTTsN0q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AB461F00936;
	Tue, 15 Dec 2026 05:46:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313588;
	bh=f3kbmgmyaN90DlLA2gxDDo6Rz+WfQ5hVclKusRORF98=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ERTTsN0qMSM3ZRg674ez2MHZAwsGrx/sHHqTds3LFTwvvAk/M7vQOtL0+Z2fHPKPi
	 BcsqipKFA/6qP5p/1Ozz8FjLcSOy34cW+YGJHaccnyl0XLuMudHnWw3oFB9X8DKESr
	 cynQknPhE/ekA4YZNrJVdVq/sSRWnoOcjZE3x1z4=
Date: Mon, 14 Dec 2026 21:46:27 -0800
To: mm-commits@vger.kernel.org,phillip@squashfs.org.uk,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209235049.821595-9-phillip@squashfs.org.uk>
References: <20261209235049.821595-9-phillip@squashfs.org.uk>
Subject: [merged mm-nonmm-stable] squashfs-fix-offset-in-squashfs_read_inode-trace-statements.patch removed from -mm tree
Message-Id: <20261215054628.0AB461F00936@smtp.kernel.org>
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
Date: Wed, 09 Dec 2026 23:50:34 +0000

The offset used in the TRACE statements has been advanced past the start
of the inode header by the squashfs_read_metadata() call.  This means
the offset printed is incorrect.

Fix this by using the original offset, which is obtained by calling
squashfs_inode_offset(ino).

Link: https://patch.msgid.link/20261209235049.821595-9-phillip@squashfs.org.uk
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


