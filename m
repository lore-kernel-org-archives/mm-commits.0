Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946250;
	b=vr+tVY+eVelmEar663GPg51cCqyVVT2YTmnUaiLU+5ygbMvHLsO8cfsnRllg6fsd16pd
	 GBf4G2gOiEgrNCwXqv7FVC4e5xOC44vOEUyGk1gTV5ikVY75GCzU+sG5lx0HJsbRuI6Rb
	 Gn6aF4xMxqGNu55Cm0Gi9ilUgzy8fQ6rrA1Ndbc7EwyYq0zKFJbZW6A1Rj6OpcW64OLPI
	 /EfxspZ4tYa4NrZ/+rbkPOAexHnZoDKOxJVt4yV6cAek74bpt8cnw5RilIClMVELPI1Mh
	 3+FVEJQ7jK4V+O6Zv6O6za2GVrlvMMqd8p7GdATwyBJfGnFfiyDeh7rCBO2CbHkDeeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946250;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=GEmJW+TNBu4CS8iIyDO1H2pjylC+5F1fBRDf8cQNnuU=;
	b=J3Rywh7anp/aGdvwJ1KBt3O1+uvJQ/DRoRiawWCkfBoR8eViGrM0IFUuJL/hMJE5YLct
	 OC6DVVuTg7Et/zHrtgFjlNofTGHVaATgMP5qQpgW6GPpG9WVz0ZJvg9jWIIDPi+YzQEyU
	 nP59UVrR727j9EhYviqAgqA1izpDThn9XYY+e8Cqk32/VE9AsEQcC8otW4pi0hEoZxj5y
	 DZpxHvmJmW9ekTO04RyEQwX2mtUWLneaAkThwPgd7NliJHG+AHOJ95QCUHxWBJqze9WGN
	 gFlZx9RPwqaGF9pEyZrMhfp/P2/vmB2hdGUiJhlUapZ/NWAKtYR6FZZdb4D4T6CX0KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="C4gd/e0p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DB8606A330
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=C4gd/e0p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CDCC1F00936;
	Thu, 10 Dec 2026 23:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946250;
	bh=GEmJW+TNBu4CS8iIyDO1H2pjylC+5F1fBRDf8cQNnuU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=C4gd/e0pdX93OD4rWvr9aDnrDEmH3rqJlOX9BTmvdoP+p4Y4mO3OSVLnBj8xcVafM
	 ZU+UsFBtlgaLTpTcDpYoKEimY0k8rFGBk3LnMyNJ9SwzWlnXNlYZ/dIPI9Ejj12+jc
	 c04IqCjNtN19bxaeufG0G0Iuo00OmEh3h8pqjdfk=
Date: Thu, 10 Dec 2026 15:44:09 -0800
To: mm-commits@vger.kernel.org,hirofumi@mail.parknet.co.jp,
	artem122novak@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261126213723.36535-1-artem122novak@gmail.com>
References: <20261126213723.36535-1-artem122novak@gmail.com>
Subject: [merged mm-nonmm-stable] fs-fat-fix-typos-in-comments.patch removed from -mm tree
Message-Id: <20261210234410.3CDCC1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fs/fat: fix typos in comments
has been removed from the -mm tree.  Its filename was
     fs-fat-fix-typos-in-comments.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Artem Novak <artem122novak@gmail.com>
Subject: fs/fat: fix typos in comments
Date: Thu, 26 Nov 2026 15:37:23 -0600

Correct spelling and grammar in two FIXME comments in the FAT inode and
FAT entry code.

Link: https://patch.msgid.link/20261126213723.36535-1-artem122novak@gmail.com
Signed-off-by: Artem Novak <artem122novak@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>

 fs/fat/fatent.c |    2 +-
 fs/fat/inode.c  |    6 ++++--
 2 files changed, 5 insertions(+), 3 deletions(-)

--- a/fs/fat/fatent.c~fs-fat-fix-typos-in-comments
+++ a/fs/fat/fatent.c
@@ -376,7 +376,7 @@ int fat_ent_read(struct inode *inode, st
 	return ops->ent_get(fatent);
 }
 
-/* FIXME: We can write the blocks as more big chunk. */
+/* FIXME: We can write the blocks as a bigger chunk. */
 static int fat_mirror_bhs(struct super_block *sb, struct buffer_head **bhs,
 			  int nr_bhs)
 {
--- a/fs/fat/inode.c~fs-fat-fix-typos-in-comments
+++ a/fs/fat/inode.c
@@ -109,8 +109,10 @@ int fat_add_clusters(struct inode *inode
 	err = fat_alloc_chain(inode, &cluster, nr_cluster);
 	if (err)
 		return err;
-	/* FIXME: this cluster should be added after data of this
-	 * cluster is writed */
+	/*
+	 * FIXME: this cluster should be added after data of this
+	 * cluster is written
+	 */
 	err = fat_chain_add(inode, cluster, nr_cluster);
 	if (err)
 		fat_free_clusters(inode, cluster);
_

Patches currently in -mm which might be from artem122novak@gmail.com are


