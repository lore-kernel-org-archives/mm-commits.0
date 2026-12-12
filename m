Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065597;
	b=g2Q03ysgj0YJ9jEcSd/G2+a4YyTOye4cJ6DRj/vD1dnNF8tfpXHXTw1gResU/Kqm3Zdw
	 RoNsnNVzQ5BeXyvLR5oFS+AG0G96hwzytlPHOtXVDnF81G5+NkFeVh2SwbwsTcxMJIBAB
	 P6zdsC5uqSNI/n27wBR6C0xUsiETr0iDgFQ8QneEfkqR9xropPwH0tHmaEJiEPthVNQiS
	 3ka/0NGmP9TjgBOLYw3irE2yMieOhos7PUDaWL8l1px2sSZf+4ERwPPgKnukcrxkDsTBw
	 aMoxENWNrHqd/WFtW3z8YoTNj5BjetkC+jpIWy0AWtfqHxIssBQ1wnyHWkcy96yU9SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065597;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=NFHF46iQzfhYOSflWGZzl1AVVOu8TTQ0hr55FVDYalc=;
	b=AE36qMePSUJuZpyWE11vxGei3VYdQEy+lBfS+6LWzBmLeDkD9nZAeL/46c4+F+4slmni
	 JrDci6Z5WllTpzPVTkeB+Rxiu4syjY5Se2+M/8c7Is3rr9Dg0J0kAK/yxdJN1+BuFKp4X
	 1J7jpZEgylRUHgXp8d7R7iSvQbq6yH9voNTiKyb0GSdX4IsqEn8CWXnTm6Y/MDYihzxVG
	 Vt5V6oIhO0r1mMIY5kagB53Q8/BVv2UQAwnChX20NqA1uzHqv3K2EVrP2lNGRGUJU1hVo
	 SEq18cjJ+wgb4klI4wHH9xa5UD9/wus5/bH6Jpy2GpbBIBr5LX+YBvEcfdNLHUfMicg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=awoNB5C8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B9D606A31A
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=awoNB5C8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 806C41F00936;
	Sat, 12 Dec 2026 08:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065597;
	bh=NFHF46iQzfhYOSflWGZzl1AVVOu8TTQ0hr55FVDYalc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=awoNB5C85S9sZvtLch+Bq6KYbUQfplyOt0qmJJGkRikXMjmX6FfMHyw8T5Knf1hPy
	 5IWAI+6Js996gFoAd/XI4WZ47Ae5diF4LYN/tQU4OYF/jckiDZLkQU0G5lKR2CjaCs
	 ppteyxR14EmWbhm3bFs/J/BLSG34wPbYkjUIxPDc=
Date: Sat, 12 Dec 2026 00:53:17 -0800
To: mm-commits@vger.kernel.org,zihengw03@163.com,leon@kernel.org,jgg@ziepe.ca,
	apopple@nvidia.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261205074354.83986-1-zihengw03@163.com>
References: <20261205074354.83986-1-zihengw03@163.com>
Subject: [merged mm-stable] lib-test_hmm-serialize-chunk-removal-with-migration.patch removed from -mm tree
Message-Id: <20261212085317.806C41F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/test_hmm: serialize chunk removal with migration
has been removed from the -mm tree.  Its filename was
     lib-test_hmm-serialize-chunk-removal-with-migration.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: lib/test_hmm: serialize chunk removal with migration
Date: Sat, 05 Dec 2026 14:37:30 -0800

Concurrent HMM_DMIRROR_MIGRATE_TO_DEV and HMM_DMIRROR_RELEASE ioctls on
the same HMM test device can crash the kernel.  Chunk allocation publishes
the new chunk under devmem_lock, then drops that lock before adding its
pages to the free list and using one for migration.  The release ioctl can
unmap and free the chunk in that interval.  The migration ioctl then uses
pages which no longer belong to the device.

Serialize device migration with chunk removal through a separate mutex. 
Take it before migration acquires mmap_read_lock(), and hold it through
the migration and its result handling.  Chunk allocation still takes
devmem_lock internally; removal takes the new mutex before devmem_lock. 
This keeps removal from overtaking a migration without holding devmem_lock
across the migration path.

This affects only kernels which load CONFIG_TEST_HMM and processes with
access to the HMM test device.  The race was found by source inspection;
no runtime reproducer has been run.

A/B testing: on A, RELEASE freed a newly published chunk before migration
prepared its page.  The test detected this and stopped before the unsafe
access; the migration ioctl returned an error.  On B, migration completed
successfully before RELEASE removed the chunk.

Link: https://lore.kernel.org/r/20261205074354.83986-1-zihengw03@163.com
Fixes: ad4c365221b0 ("hmm-tests: add test for migrate_device_range()")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Ziheng Wei <zihengw03@163.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Leon Romanovsky <leon@kernel.org>

 lib/test_hmm.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/lib/test_hmm.c~lib-test_hmm-serialize-chunk-removal-with-migration
+++ a/lib/test_hmm.c
@@ -116,6 +116,7 @@ struct dmirror_device {
 	unsigned int		devmem_count;
 	struct dmirror_chunk	**devmem_chunks;
 	struct mutex		devmem_lock;	/* protects the above */
+	struct mutex		migration_lock;	/* excludes chunk removal */
 
 	unsigned long		calloc;
 	unsigned long		cfree;
@@ -1586,6 +1587,7 @@ static void dmirror_device_remove_chunks
 {
 	unsigned int i;
 
+	mutex_lock(&mdevice->migration_lock);
 	mutex_lock(&mdevice->devmem_lock);
 	if (mdevice->devmem_chunks) {
 		for (i = 0; i < mdevice->devmem_count; i++) {
@@ -1612,6 +1614,7 @@ static void dmirror_device_remove_chunks
 		mdevice->devmem_chunks = NULL;
 	}
 	mutex_unlock(&mdevice->devmem_lock);
+	mutex_unlock(&mdevice->migration_lock);
 }
 
 static long dmirror_fops_unlocked_ioctl(struct file *filp,
@@ -1650,7 +1653,9 @@ static long dmirror_fops_unlocked_ioctl(
 		break;
 
 	case HMM_DMIRROR_MIGRATE_TO_DEV:
+		mutex_lock(&dmirror->mdevice->migration_lock);
 		ret = dmirror_migrate_to_device(dmirror, &cmd);
+		mutex_unlock(&dmirror->mdevice->migration_lock);
 		break;
 
 	case HMM_DMIRROR_MIGRATE_TO_SYS:
@@ -1879,6 +1884,7 @@ static int dmirror_device_init(struct dm
 
 	dev = MKDEV(MAJOR(dmirror_dev), id);
 	mutex_init(&mdevice->devmem_lock);
+	mutex_init(&mdevice->migration_lock);
 	spin_lock_init(&mdevice->lock);
 
 	cdev_init(&mdevice->cdevice, &dmirror_fops);
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

