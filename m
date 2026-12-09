Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836989;
	b=KdfiNwP3Vh9+q/zDzd2vcl2KEVHoeE1e5frDyglmgPXxmwcuspCIFSZx2oOM+HtvB8wG
	 XiYeB3I3dlun3UyTApedvvrbalMV3/nqUkW/DMFir9n696sj+WbkVcULm5XB4nm8/K0s7
	 uzVOczbTPby7QD1aU7G5EWrYMtNA1rBu1eU+Avl+GPbOKvjCTYorEOlZEio9TDDk55mCP
	 K5fm7nfMyy50N9U+hkoqJcz21uhZLouKet5frN8D8qSWnyoXN6seq36eFGx+rppynsbu2
	 5/kouJc5sgWA/QN+aDf7hVJ5Ax47c5TeZan4iGh3tQURnpvIyClCbTpEbQ7/dl3XmdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836989;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=zsIfXqWBXa20Uc0Lq4uvJxoZPwi/NhCq13wtn4Elnz0=;
	b=vUNbsZfuL85v3yvwp/3OADo2Ou3dmhdFYgdES2Yvf+tke+dXogJFDZ/fs02cTnjYQyXu
	 Leyjax0RidTV3Sn1He6QRXsQ9E41LDwziAOibZ+UdEMG3vkYVux8fwNgn6BUMVKqC9+o2
	 gHD1FEFw9GABsZbgHWFO/cJafTnm1jFL9EbYttNPRZulDg+hpDOP6c8+a0Vs9pCrbDdUj
	 Hz3VDP59NqT0EqdvhFeAbfJYEoF754tQqy9K2jy3KfRhcdAncP/Udki5sDP88O13EYH/r
	 qcP91zUBNgDhRP5DKqcmDwMnpurmG3g2bNxgY+MEifE1sL8BUQasabuTTXt85oW/0TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RsSCkcGi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D693606A338;
	Wed,  9 Dec 2026 17:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RsSCkcGi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB0941F0092B;
	Wed,  9 Dec 2026 17:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836989;
	bh=zsIfXqWBXa20Uc0Lq4uvJxoZPwi/NhCq13wtn4Elnz0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=RsSCkcGi6XZrOt5pXXYK7LK6XtErCnDeuKxArGUCqastHE+7l7lDfjwQooYYNB9f1
	 DA/M605VwXvoXHtuTRTzm8CqrsPDThnehLxG8SqUEMQi8FsnoLpIW1WL1jH6yet0qu
	 ZFHWdNRoig2L35o6kVMTnIOMuY1O0D4nqtbKMWWU=
Date: Wed, 09 Dec 2026 09:23:08 -0800
To: mm-commits@vger.kernel.org,tim.c.chen@linux.intel.com,
	stable@vger.kernel.org,hughd@google.com,david@kernel.org,
	baolin.wang@linux.alibaba.com,dennylin0707@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261028051826.23058-1-dennylin0707@gmail.com>
References: <20261028051826.23058-1-dennylin0707@gmail.com>
Subject: [merged mm-nonmm-stable] shmem-clamp-negative-used-block-samples-in-statfs.patch removed from -mm tree
Message-Id: <20261209172308.DB0941F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: shmem: clamp negative used-block samples in statfs
has been removed from the -mm tree.  Its filename was
     shmem-clamp-negative-used-block-samples-in-statfs.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hungyu Lin <dennylin0707@gmail.com>
Subject: shmem: clamp negative used-block samples in statfs
Date: Wed, 28 Oct 2026 05:18:26 +0000

percpu_counter_sum() holds the counter lock while scanning the per-CPU
values, but local updates can still proceed. Concurrent allocation and
freeing on different CPUs can therefore produce a negative sample even
though the number of used tmpfs blocks cannot be negative.

shmem_statfs() subtracts this sample from max_blocks, reporting more free
blocks than the filesystem's total. With a one-page file being written
and truncated on separate CPUs, GNU df reports negative used space, for
example 67108864 total bytes, -28672 used and 67137536 available.

Use percpu_counter_sum_positive() to clamp a negative sample to zero.
This keeps the existing best-effort accounting in statfs and does not
change allocation or limit enforcement.

Link: https://patch.msgid.link/20261028051826.23058-1-dennylin0707@gmail.com
Fixes: 7e496299d4d2 ("tmpfs: make tmpfs scalable with percpu_counter for used blocks")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Tim Chen <tim.c.chen@linux.intel.com>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Hugh Dickins <hughd@google.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/shmem.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/shmem.c~shmem-clamp-negative-used-block-samples-in-statfs
+++ a/mm/shmem.c
@@ -4083,7 +4083,7 @@ static int shmem_statfs(struct dentry *d
 		buf->f_blocks = sbinfo->max_blocks;
 		buf->f_bavail =
 		buf->f_bfree  = sbinfo->max_blocks -
-				percpu_counter_sum(&sbinfo->used_blocks);
+				percpu_counter_sum_positive(&sbinfo->used_blocks);
 	}
 	if (sbinfo->max_inodes) {
 		buf->f_files = sbinfo->max_inodes;
_

Patches currently in -mm which might be from dennylin0707@gmail.com are

hugetlbfs-report-inode-limits-without-a-memory-subpool.patch

