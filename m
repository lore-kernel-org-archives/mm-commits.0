Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313583;
	b=ChEQ5Y8PwrDJF4T+GaWYOnoGjUCHO64EyqG3d30GbNDRALIEZwYo7Am0fmZFjA5xymNp
	 TN96vZAMn7HzhHrUokosuLm26OO2ila0bDh1FNafIs/7eIxC3g1Pe+tH495LpiI4Oryuy
	 gmwy0GU480dVzk3ipo3mcm43J33SmIMPJRWlYHoytEzR5NHEmyiYBtBYqWAB9L1JN1wKk
	 n9a1RC5yQxivEsn0c6C04VuwSfRCQK2szS9ssrqGKzDRDF3QLvSA0xXIicF23u/kzVFdb
	 sxXTeG47s3W7MBTD0FSPVIM8er9QNWoxDVsNP3tLhU9rQb/aLdm+ejEOQ1XyiSYRztw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313583;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=fNGUx2WW+H6Sh+UvZL2WDJtbO1+oSvIrn61tuWL+tMg=;
	b=E/U01u9V8Pf09iQDJWlFmj/nMFGPvZZJ3iOGm6xM/YIfpcTa21hzlIoYRWUlb1w1csiv
	 PAfxuiusEa8/mmldDf4y2qLarcBbVIe8E6eYEd12XNdxl9PxhoxHygCFAz1A3GZjnzl5Y
	 4Sp8AOAYhbujH+fc5tIxHG2ujeY5Vq6WzkIvf6CoFf53UrAsBPScqUj42+1lkGAcTx9UB
	 80m/O+z7pJX2UtYxgk1+SViQ4X8pFJQvwOafjfJUdweoURiBGI5cpc/tKcStQgPfWTpA3
	 aJUpqANQbbRennHqRrUpka88JPpQ3lqihYjLMO4pDlxK4jRojEUdBb2U0Gy9o/ZdalA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=X2YovyQQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA4E606A31D
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 05:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=X2YovyQQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D78281F00936;
	Tue, 15 Dec 2026 05:46:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313583;
	bh=fNGUx2WW+H6Sh+UvZL2WDJtbO1+oSvIrn61tuWL+tMg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=X2YovyQQaNhwlUjc26L9FDv2/vO1BqATwE+hHr3fZAbf02F3vBrrRrmV7Y3PiIDNL
	 d6ybQB8FzkLrmVZ3nUqwhULE+TE262W4fjWqgXsRzfRyU6MoetGFpLEjW5hQ4k6Crt
	 Sh2OID/DnP+0FkgbW4tW4Dtio825WVbgcTumgIrY=
Date: Mon, 14 Dec 2026 21:46:22 -0800
To: mm-commits@vger.kernel.org,phillip@squashfs.org.uk,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209235049.821595-6-phillip@squashfs.org.uk>
References: <20261209235049.821595-6-phillip@squashfs.org.uk>
Subject: [merged mm-nonmm-stable] squashfs-convert-squashfs_lookup_-to-inline-functions.patch removed from -mm tree
Message-Id: <20261215054622.D78281F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Squashfs: convert SQUASHFS_LOOKUP_* to inline functions
has been removed from the -mm tree.  Its filename was
     squashfs-convert-squashfs_lookup_-to-inline-functions.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Phillip Lougher <phillip@squashfs.org.uk>
Subject: Squashfs: convert SQUASHFS_LOOKUP_* to inline functions
Date: Wed, 09 Dec 2026 23:50:31 +0000

Convert old fashioned #define macros into inline functions.  This has
the following improvements:

1. Inline functions are typed, which makes the width and signedness of
   input and outputs explicit, which reduces errors.

2. The inline functions enable more sanity checking to be added in
   later commits.

3. Inline functions are easier to read than #define macros, which
   improves code comprehension.

Link: https://patch.msgid.link/20261209235049.821595-6-phillip@squashfs.org.uk
Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 fs/squashfs/export.c           |    9 +++++----
 fs/squashfs/squashfs_fs.h      |   16 ----------------
 fs/squashfs/squashfs_helpers.h |   27 +++++++++++++++++++++++++++
 3 files changed, 32 insertions(+), 20 deletions(-)

--- a/fs/squashfs/export.c~squashfs-convert-squashfs_lookup_-to-inline-functions
+++ a/fs/squashfs/export.c
@@ -31,6 +31,7 @@
 #include "squashfs_fs.h"
 #include "squashfs_fs_sb.h"
 #include "squashfs_fs_i.h"
+#include "squashfs_helpers.h"
 #include "squashfs.h"
 
 /*
@@ -39,8 +40,8 @@
 static long long squashfs_inode_lookup(struct super_block *sb, int ino_num)
 {
 	struct squashfs_sb_info *msblk = sb->s_fs_info;
-	int blk = SQUASHFS_LOOKUP_BLOCK(ino_num - 1);
-	int offset = SQUASHFS_LOOKUP_BLOCK_OFFSET(ino_num - 1);
+	int blk = squashfs_lookup_block(ino_num - 1);
+	int offset = squashfs_lookup_block_offset(ino_num - 1);
 	u64 start;
 	__le64 ino;
 	int err;
@@ -115,8 +116,8 @@ static struct dentry *squashfs_get_paren
 __le64 *squashfs_read_inode_lookup_table(struct super_block *sb,
 		u64 lookup_table_start, u64 next_table, unsigned int inodes)
 {
-	unsigned int length = SQUASHFS_LOOKUP_BLOCK_BYTES(inodes);
-	unsigned int indexes = SQUASHFS_LOOKUP_BLOCKS(inodes);
+	unsigned int length = squashfs_lookup_block_bytes(inodes);
+	unsigned int indexes = squashfs_lookup_blocks(inodes);
 	int n;
 	__le64 *table;
 	u64 start, end;
--- a/fs/squashfs/squashfs_fs.h~squashfs-convert-squashfs_lookup_-to-inline-functions
+++ a/fs/squashfs/squashfs_fs.h
@@ -107,22 +107,6 @@ static inline int squashfs_block_size(__
 	return (size >> 25) ? -EIO : size;
 }
 
-/* inode lookup table defines */
-#define SQUASHFS_LOOKUP_BYTES(A)	((A) * sizeof(u64))
-
-#define SQUASHFS_LOOKUP_BLOCK(A)	(SQUASHFS_LOOKUP_BYTES(A) / \
-					SQUASHFS_METADATA_SIZE)
-
-#define SQUASHFS_LOOKUP_BLOCK_OFFSET(A)	(SQUASHFS_LOOKUP_BYTES(A) % \
-					SQUASHFS_METADATA_SIZE)
-
-#define SQUASHFS_LOOKUP_BLOCKS(A)	((SQUASHFS_LOOKUP_BYTES(A) + \
-					SQUASHFS_METADATA_SIZE - 1) / \
-					SQUASHFS_METADATA_SIZE)
-
-#define SQUASHFS_LOOKUP_BLOCK_BYTES(A)	(SQUASHFS_LOOKUP_BLOCKS(A) *\
-					sizeof(u64))
-
 /* uid/gid lookup table defines */
 #define SQUASHFS_ID_BYTES(A)		((A) * sizeof(unsigned int))
 
--- a/fs/squashfs/squashfs_helpers.h~squashfs-convert-squashfs_lookup_-to-inline-functions
+++ a/fs/squashfs/squashfs_helpers.h
@@ -78,4 +78,31 @@ static inline s32 squashfs_fragment_inde
 {
 	return squashfs_fragment_indexes(fragments) * sizeof(long long);
 }
+
+/* inode lookup table defines */
+static inline s64 squashfs_lookup_bytes(u32 inodes)
+{
+	return (s64) inodes * sizeof(s64);
+}
+
+static inline s32 squashfs_lookup_block(u32 inodes)
+{
+	return squashfs_lookup_bytes(inodes) / SQUASHFS_METADATA_SIZE;
+}
+
+static inline s16 squashfs_lookup_block_offset(u32 inodes)
+{
+	return squashfs_lookup_bytes(inodes) % SQUASHFS_METADATA_SIZE;
+}
+
+static inline s32 squashfs_lookup_blocks(u32 inodes)
+{
+	return (squashfs_lookup_bytes(inodes) + (SQUASHFS_METADATA_SIZE - 1)) /
+		SQUASHFS_METADATA_SIZE;
+}
+
+static inline s32 squashfs_lookup_block_bytes(u32 inodes)
+{
+	return squashfs_lookup_blocks(inodes) * sizeof(long long);
+}
 #endif
_

Patches currently in -mm which might be from phillip@squashfs.org.uk are


