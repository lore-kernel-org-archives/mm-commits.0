Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313602;
	b=qO2NQIKnfHRWA0qPsF2UxuOM4yGHKohriO52YTdSeOU7RoBxNEVqJ+svxaoZbnELDwkT
	 3hxWI1Ou24HYzXo2qbT1rglbUJV9uXIK22dgzNSJspFJsdmypJYYn6w6KDlJnCrgJZkkF
	 I9GTyJMexCRKhyZMnZAZvpuoOR0H9Fg9rxgzJ6MaTOtZjFDVRERd3EuWKJ7lf8f8gDfb1
	 pfCFqn1wTUJY/mTgFtpM44ELBFXOjUdxH6a2GMFyTYrFTik67yaK6xMc05shjvsFU2/4z
	 Y7bEIlHH0O8U8XdqQ+x0cU7OGF5PHpc72O8ukm4OO35Lkc6E9VB0QsYTH0zxh/oNStQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313602;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=TlyzqHQtwfQ9S2qnJs16AEISTsep8lxq0FQGI6J5FJU=;
	b=pFoMha9tJHwxXSgS8dlQEK7FZLAoYuw2kHnq2Y4oF/1cpBEyD9fPy9YuGX2TFEIEoMaJ
	 RV1Sptgd4GWoiHhqKSLzgYYF4iIJzvStRl2ovXUXubLmpTk/GdsK+9v2Z6Si3kTvyYMpQ
	 /T/S4f+pZeB8jIY1swI8MigNIuqRxU07ypuYC9seknbjkW0g3opcQKNds/pbhkzYInQEb
	 hI1J/T0PSd6p2VwljvW8nBmP0IEdwRdkBcsdruKs86RSNz741OVHJSKbDlfuZ2dMoGsef
	 dQjl5bLRZHiFdnBgnVg+v2fmqtz/nGEdDdts9kbxjaCz+dR51BHo2odk8m7g57GUnIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="U4z7N/mp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B47606A31D
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 05:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=U4z7N/mp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA9C61F00936;
	Tue, 15 Dec 2026 05:46:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313601;
	bh=TlyzqHQtwfQ9S2qnJs16AEISTsep8lxq0FQGI6J5FJU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=U4z7N/mpfkiHvDtq7jZLJ4Tmr01hmX84xwIg1G0Xbg8FOypGflIFrEOYpERZYLoeW
	 WLsS2OpeEXWarmDuUGaueBBTksxG/Qcc89f1RKy9hF2QeZidFzCrPT6KM4orMwkuuk
	 4AajEKuFdzifwTSfE7WuPJVDzC69+BGFcsfPjHNk=
Date: Mon, 14 Dec 2026 21:46:41 -0800
To: mm-commits@vger.kernel.org,phillip@squashfs.org.uk,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209235049.821595-17-phillip@squashfs.org.uk>
References: <20261209235049.821595-17-phillip@squashfs.org.uk>
Subject: [merged mm-nonmm-stable] squashfs-add-more-sanity-checking-to-squashfs_block_size.patch removed from -mm tree
Message-Id: <20261215054641.BA9C61F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Squashfs: add more sanity checking to squashfs_block_size()
has been removed from the -mm tree.  Its filename was
     squashfs-add-more-sanity-checking-to-squashfs_block_size.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Phillip Lougher <phillip@squashfs.org.uk>
Subject: Squashfs: add more sanity checking to squashfs_block_size()
Date: Wed, 09 Dec 2026 23:50:42 +0000

Squashfs_block_size() sanity checks the data and fragment block sizes
read from disk.  However, it doesn't do all the sanity checking that
it could do.  This means the results of detectably invalid block sizes
are passed down to squashfs_read_data().

This situation is sub-optimal because in the case of fragment
blocks, a fragment cache buffer has to obtained (with possible
waits for a free buffer etc.) before squashfs_read_data() is called.

In both fragment and data block cases if the buffer is compressed, it
means a free decompressor may be obtained (with possible waits for a
decompressor) by squashfs_read_data(), only to have the decompression
fail.

In both these cases this adds unnecessary overhead which may impact
performance, and this is with values that should have been detected
earlier.

This commit adds extra sanity checking to trap additional incorrect
values.

Reproducer
==========

The reproducer generates a Squashfs filesystem and then corrupts the
block size value for file zero block 0.  If the exploit succeeds this
corrupted value is not detected, and an incorrect data block location is
passed to the decompressor via squashfs_read_data() which then fails at
that point.

====================================================================
#!/bin/bash

ARGS="-quiet -no-progress -no-fragments -noI -no-sparse -comp gzip -b 128K"
ARGS+=" -action uncompressed@name(zero2)"

finish() {
	popd 2>&1 > /dev/null
	rm -rf $DIR
	exit 1
}

DIR=$(mktemp -d)

pushd $DIR 2>&1 > /dev/null

echo Create Squashfs filesystem with two files

truncate -s 256K zero
truncate -s 1M zero2

if ! mksquashfs zero zero2 img.sqsh $ARGS; then
	echo Failed to create Squashfs filesystem
	finish
fi

echo Corrupt the data block size for block 0 in file zero.
echo This starts at byte offset 1049004

echo -en "\x01\x00\x02\x00" | dd of=img.sqsh seek=1049004 bs=1 count=4 conv=notrunc status=none

echo Mount the filesystem to /mnt

if ! mount -t squashfs img.sqsh /mnt; then
	echo Mount of Squashfs filesystem failed
	finish
fi

echo Read the file zero.
echo If the exploit succeeds, dmesg should show the following:
echo "SQUASHFS error: zlib decompression failed, data probably corrupt"
echo "SQUASHFS error: Failed to read block 0x20061: -5"
echo "SQUASHFS error: zlib decompression failed, data probably corrupt"
echo "SQUASHFS error: Failed to read block 0x20061: -5"
echo "SQUASHFS error: Unable to read data cache entry [20061]"
echo "SQUASHFS error: Unable to read page, block 20061, size 95"

dd if=/mnt/zero bs=1024 skip=128 count=1

popd 2>&1> /dev/null

rm -rf $DIR
====================================================================

Link: https://patch.msgid.link/20261209235049.821595-17-phillip@squashfs.org.uk
Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 fs/squashfs/file.c             |    8 ++++---
 fs/squashfs/fragment.c         |    2 -
 fs/squashfs/squashfs_fs.h      |    6 -----
 fs/squashfs/squashfs_helpers.h |   32 +++++++++++++++++++++++++++++++
 4 files changed, 38 insertions(+), 10 deletions(-)

--- a/fs/squashfs/file.c~squashfs-add-more-sanity-checking-to-squashfs_block_size
+++ a/fs/squashfs/file.c
@@ -166,6 +166,7 @@ static long long read_indexes(struct sup
 {
 	int err, i;
 	long long block = 0;
+	struct squashfs_sb_info *msblk = sb->s_fs_info;
 	__le32 *blist = kmalloc(PAGE_SIZE, GFP_KERNEL);
 
 	if (blist == NULL) {
@@ -185,7 +186,7 @@ static long long read_indexes(struct sup
 		}
 
 		for (i = 0; i < blocks; i++) {
-			int size = squashfs_block_size(blist[i]);
+			int size = squashfs_data_size(blist[i], msblk->block_size);
 			if (size < 0) {
 				err = size;
 				goto failure;
@@ -333,6 +334,7 @@ static int read_blocklist_ptrs(struct in
 {
 	long long blks;
 	__le32 size;
+	struct squashfs_sb_info *msblk = inode->i_sb->s_fs_info;
 	s64 res = fill_meta_index(inode, index, start, offset, block);
 
 	TRACE("read_blocklist: res %lld, index %lld, start 0x%llx, offset 0x%x, block 0x%llx\n",
@@ -362,7 +364,7 @@ static int read_blocklist_ptrs(struct in
 			sizeof(size));
 	if (res < 0)
 		return res;
-	return squashfs_block_size(size);
+	return squashfs_data_size(size, msblk->block_size);
 }
 
 static inline int read_blocklist(struct inode *inode, s64 index, u64 *block)
@@ -722,7 +724,7 @@ static loff_t seek_hole_data(struct file
 			goto finished;
 
 		for (i = 0; i < indexes; i++) {
-			length = squashfs_block_size(blist[i]);
+			length = squashfs_data_size(blist[i], msblk->block_size);
 			if (length < 0) {
 				offset = length;
 				goto finished;
--- a/fs/squashfs/fragment.c~squashfs-add-more-sanity-checking-to-squashfs_block_size
+++ a/fs/squashfs/fragment.c
@@ -54,7 +54,7 @@ int squashfs_frag_lookup(struct super_bl
 		return size;
 
 	*fragment_block = le64_to_cpu(fragment_entry.start_block);
-	return squashfs_block_size(fragment_entry.size);
+	return squashfs_frag_size(fragment_entry.size, msblk->block_size);
 }
 
 
--- a/fs/squashfs/squashfs_fs.h~squashfs-add-more-sanity-checking-to-squashfs_block_size
+++ a/fs/squashfs/squashfs_fs.h
@@ -101,12 +101,6 @@
 #define SQUASHFS_XATTR_VALUE_OOL        256
 #define SQUASHFS_XATTR_PREFIX_MASK      0xff
 
-static inline int squashfs_block_size(__le32 raw)
-{
-	u32 size = le32_to_cpu(raw);
-	return (size >> 25) ? -EIO : size;
-}
-
 /* cached data constants for filesystem */
 #define SQUASHFS_CACHED_BLKS		8
 
--- a/fs/squashfs/squashfs_helpers.h~squashfs-add-more-sanity-checking-to-squashfs_block_size
+++ a/fs/squashfs/squashfs_helpers.h
@@ -203,4 +203,36 @@ static inline s16 squashfs_xattr_offset(
 {
 	return xattr & 0xffff;
 }
+
+static inline int squashfs_block_size(u32 size, s32 block_size)
+{
+	/* reject any size with bits set where they should not be */
+	if ((size & ~SQUASHFS_COMPRESSED_BIT_BLOCK) > block_size)
+		return -EIO;
+
+	/* a zero size block will never have SQUASHFS_COMPRESSED_BIT_BLOCK set */
+	if (size == SQUASHFS_COMPRESSED_BIT_BLOCK)
+		return -EIO;
+
+	return size;
+}
+
+static inline int squashfs_data_size(__le32 raw, s32 block_size)
+{
+	return squashfs_block_size(le32_to_cpu(raw), block_size);
+}
+
+static inline int squashfs_frag_size(__le32 raw, s32 block_size)
+{
+	int size = squashfs_block_size(le32_to_cpu(raw), block_size);
+
+	if (size < 0)
+		return size;
+
+	/* a fragment block can't be zero size */
+	if (size == 0)
+		return -EIO;
+
+	return size;
+}
 #endif
_

Patches currently in -mm which might be from phillip@squashfs.org.uk are


