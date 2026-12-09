Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837093;
	b=MoUVI8jinZVCtxw+S3vJmpQDIkY6A7rDC/BKAfTB8klgZsBXXwKh9t0eyr+mrXIR+BuS
	 YO2q0CZw5E5UXfuJbtSXGGx0oLTaUe6CvfO2+ouv1s/0KYsZAEv//XyGNPUfXhRFel/fD
	 r5S9EWgslvjsNXEgiqp/O/G85FrO5VxEA7Jq1Ulic+aHrkZOUftqvBrmssmHRl858quCo
	 LXu1WI85yzxi9TmMXItiFgYgY6X9LXt2NGDFyzy2k8sNehzy+0CXOmxPA2VLaROk7Y1lk
	 FDYjqiNZPjG9z/2y1DDT3blChBB6bTJACLLZwwOZha7TEols9AVK/wNV78VhUmJW3sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837093;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=hNE2zgemxtiUNZpEbOn/eiHxXqrYE12griBAlfqsTiU=;
	b=RMyR6h6nqI/g+bKyAoi8WXZkD3b0jx2l8L2xhX5G9c2dnsDn1S+nw0hi9bUIlcH63Ot1
	 CT7zGUVhpCBmJ7+SgjbMW2A1sgujWDNZyanD9kXrmx2Oescrk9GXgbTZrUEwsocIRYUhu
	 pzTLFih1cvx0zoij4xQY+bqVg+G1cmLNXGWVguJpK19BlPdYrwutGT8NNYzdBx97OVFz3
	 M8RMlce/0bjRcRXUPrrql70aYdecIbsfeLpMb8FTSXOdK1JPiMaAJljMuflslpbfteGAK
	 Uv1nY5Ui7Qbvi3DC2bpV2+Hv4mmm5lb6Zac6kMeGpR6vFuLLiMwMi/dp2DmpQxjhmwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hsJU+MUN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31945606A33A
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hsJU+MUN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F136C1F0092B;
	Wed,  9 Dec 2026 17:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837093;
	bh=hNE2zgemxtiUNZpEbOn/eiHxXqrYE12griBAlfqsTiU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=hsJU+MUNGhpqGsW67z9bNRPMZ1X8284tbT+a3l7YGmtgKSZh1Cr7QHvimhula7llU
	 WBsMqvXPIVO+roKalXyV2XvoEjlSRjyShY+KcQ/cvIzAHjSOWwcQKqH++wfk/pXQ7u
	 rpEx+mgOL2J5SMyvo8RoIFvbUGwqKGtUpCWQ9JQM=
Date: Wed, 09 Dec 2026 09:24:52 -0800
To: mm-commits@vger.kernel.org,phillip@squashfs.org.uk,
	christian.loehle@arm.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20260912145314.788588-1-christian.loehle@arm.com>
References: <20260912145314.788588-1-christian.loehle@arm.com>
Subject: [merged mm-nonmm-stable] squashfs-identify-device-in-mount-errors.patch removed from -mm tree
Message-Id: <20261209172452.F136C1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: squashfs: identify device in mount errors
has been removed from the -mm tree.  Its filename was
     squashfs-identify-device-in-mount-errors.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Christian Loehle <christian.loehle@arm.com>
Subject: squashfs: identify device in mount errors
Date: Sat, 12 Sep 2026 15:53:14 +0100

Squashfs mount failures reported through fs_context do not identify the
backing device, fix this by printing the block device.

Repeated automount failures used to be ambiguous, for example:
  Filesystem uses "xz" compression. This is not supported

All of the affected errors occur after get_tree_bdev() has opened the
block device and setup_bdev_super() has assigned sb->s_bdev.  Use it to
identify the failing Squashfs image even when the mount is retried.  For
example, the error above now reads:
  Filesystem on loop0 uses "xz" compression. This is not supported

Link: https://patch.msgid.link/20260912145314.788588-1-christian.loehle@arm.com
Signed-off-by: Christian Loehle <christian.loehle@arm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Phillip Lougher <phillip@squashfs.org.uk>

 fs/squashfs/super.c |   48 ++++++++++++++++++++++++------------------
 1 file changed, 28 insertions(+), 20 deletions(-)

--- a/fs/squashfs/super.c~squashfs-identify-device-in-mount-errors
+++ a/fs/squashfs/super.c
@@ -151,26 +151,26 @@ static int squashfs_parse_param(struct f
 }
 
 static const struct squashfs_decompressor *supported_squashfs_filesystem(
-	struct fs_context *fc,
+	struct super_block *sb, struct fs_context *fc,
 	short major, short minor, short id)
 {
 	const struct squashfs_decompressor *decompressor;
 
 	if (major < SQUASHFS_MAJOR) {
-		errorf(fc, "Major/Minor mismatch, older Squashfs %d.%d "
-		       "filesystems are unsupported", major, minor);
+		errorf(fc, "Unsupported older Squashfs %d.%d filesystem on %pg",
+		       major, minor, sb->s_bdev);
 		return NULL;
 	} else if (major > SQUASHFS_MAJOR || minor > SQUASHFS_MINOR) {
-		errorf(fc, "Major/Minor mismatch, trying to mount newer "
-		       "%d.%d filesystem", major, minor);
+		errorf(fc, "Major/Minor mismatch, trying to mount newer %d.%d filesystem on %pg",
+		       major, minor, sb->s_bdev);
 		errorf(fc, "Please update your kernel");
 		return NULL;
 	}
 
 	decompressor = squashfs_lookup_decompressor(id);
 	if (!decompressor->supported) {
-		errorf(fc, "Filesystem uses \"%s\" compression. This is not supported",
-		       decompressor->name);
+		errorf(fc, "Filesystem on %pg uses \"%s\" compression. This is not supported",
+		       sb->s_bdev, decompressor->name);
 		return NULL;
 	}
 
@@ -217,7 +217,8 @@ static int squashfs_fill_super(struct su
 	TRACE("Entered squashfs_fill_superblock\n");
 
 	if (!devblksize) {
-		errorf(fc, "squashfs: unable to set blocksize\n");
+		errorf(fc, "squashfs: unable to set blocksize on %pg\n",
+		       sb->s_bdev);
 		return -EINVAL;
 	}
 
@@ -246,7 +247,8 @@ static int squashfs_fill_super(struct su
 	sblk = squashfs_read_table(sb, SQUASHFS_START, sizeof(*sblk));
 
 	if (IS_ERR(sblk)) {
-		errorf(fc, "unable to read squashfs_super_block");
+		errorf(fc, "unable to read squashfs_super_block on %pg",
+		       sb->s_bdev);
 		err = PTR_ERR(sblk);
 		sblk = NULL;
 		goto failed_mount;
@@ -271,7 +273,7 @@ static int squashfs_fill_super(struct su
 
 	/* Check the MAJOR & MINOR versions and lookup compression type */
 	msblk->decompressor = supported_squashfs_filesystem(
-			fc,
+			sb, fc,
 			le16_to_cpu(sblk->s_major),
 			le16_to_cpu(sblk->s_minor),
 			le16_to_cpu(sblk->compression));
@@ -295,8 +297,8 @@ static int squashfs_fill_super(struct su
 	 * block size (by default 128K).  This is currently not supported.
 	 */
 	if (PAGE_SIZE > msblk->block_size) {
-		errorf(fc, "Page size > filesystem block size (%d).  This is "
-		       "currently not supported!", msblk->block_size);
+		errorf(fc, "Page size > filesystem block size (%d) on %pg is not supported",
+		       msblk->block_size, sb->s_bdev);
 		goto failed_mount;
 	}
 
@@ -355,7 +357,8 @@ static int squashfs_fill_super(struct su
 	msblk->read_page = squashfs_cache_init("data",
 		SQUASHFS_READ_PAGES, msblk->block_size);
 	if (IS_ERR(msblk->read_page)) {
-		errorf(fc, "Failed to allocate read_page block");
+		errorf(fc, "Failed to allocate read_page block for %pg",
+		       sb->s_bdev);
 		err = PTR_ERR(msblk->read_page);
 		goto failed_mount;
 	}
@@ -394,7 +397,8 @@ static int squashfs_fill_super(struct su
 	err = squashfs_read_xattr_id_table(sb, msblk->xattr_id_table,
 				&msblk->xattr_table, &msblk->xattr_ids);
 	if (err < 0) {
-		errorf(fc, "unable to read xattr id index table");
+		errorf(fc, "unable to read xattr id index table on %pg",
+		       sb->s_bdev);
 		if (err != -ENOTSUPP)
 			goto failed_mount;
 	}
@@ -405,7 +409,7 @@ allocate_id_index_table:
 	msblk->id_table = squashfs_read_id_index_table(sb,
 		le64_to_cpu(sblk->id_table_start), next_table, msblk->ids);
 	if (IS_ERR(msblk->id_table)) {
-		errorf(fc, "unable to read id index table");
+		errorf(fc, "unable to read id index table on %pg", sb->s_bdev);
 		err = PTR_ERR(msblk->id_table);
 		msblk->id_table = NULL;
 		goto failed_mount;
@@ -421,13 +425,15 @@ allocate_id_index_table:
 	err = squashfs_read_inode_lookup_table(sb, msblk->lookup_table,
 			next_table, msblk->inodes);
 	if (err < 0) {
-		errorf(fc, "unable to read inode lookup table");
+		errorf(fc, "unable to read inode lookup table on %pg",
+		       sb->s_bdev);
 		goto failed_mount;
 	}
 
 	err = squashfs_inode_lookup_start(sb, 1);
 	if (err < 0) {
-		errorf(fc, "unable to read inode lookup table");
+		errorf(fc, "unable to read inode lookup table on %pg",
+		       sb->s_bdev);
 		goto failed_mount;
 	}
 	next_table = msblk->lookup_table_start = err;
@@ -450,13 +456,15 @@ handle_fragments:
 	err = squashfs_read_fragment_index_table(sb, msblk->fragment_table,
 			next_table, fragments);
 	if (err < 0) {
-		errorf(fc, "unable to read fragment index table");
+		errorf(fc, "unable to read fragment index table on %pg",
+		       sb->s_bdev);
 		goto failed_mount;
 	}
 
 	err = squashfs_frag_lookup_start(sb, 0);
 	if (err < 0) {
-		errorf(fc, "unable to read fragment index table");
+		errorf(fc, "unable to read fragment index table on %pg",
+		       sb->s_bdev);
 		goto failed_mount;
 	}
 	next_table = msblk->fragment_table_start = err;
@@ -502,7 +510,7 @@ check_directory_table:
 	return 0;
 
 insanity:
-	errorf(fc, "squashfs image failed sanity check");
+	errorf(fc, "squashfs image on %pg failed sanity check", sb->s_bdev);
 failed_mount:
 	squashfs_cache_delete(msblk->block_cache);
 	squashfs_cache_delete(msblk->fragment_cache);
_

Patches currently in -mm which might be from christian.loehle@arm.com are


