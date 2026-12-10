Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929115;
	b=iK3giVreJmtJtrUDItFh40rPJEQw5+VBL4jQyotDoHDBHSbsrJ7kFCmwPbohKOwuU/mW
	 u4JSG6fglgvqUBYXocpBUx2KpcRpVICFzABQ8zUg4IXW6oHdMrmkdIpZaTd68UrMvO+fX
	 KzqO650iz1bDKYCKgW39kstTNRwHK93McZs9/s2Z+C0IoFXpnzzY3G91kwVza2ec9zhYZ
	 XTNKtHcOHblO0Rz5Ht1OUDzfwD5k5CWG2mnwFPtjJf/tTolViVrehbD9y50C8kYRPDYDm
	 EQf13Ws7Z3cy4wpY7i9l0HlKsgzIL3s3GuStaadQtwQb41ACZFNQJAmJtAHgwIYBxow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929115;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=kHssvqNUiyG8LzBRISCSm5vRAamjJaK2lJVcjNxHHRo=;
	b=OhyK2qNIS2491sV2K2WaWRW8zMfDaGwAMtl5gg73Pi1GGc3LyL62/JujfpAz8ejqcMLk
	 IkNVNCQ6xFSITyhP81tqXO6VoaWj0PmKNetHk1qWZsO9R7errv+qtKt2Q2BCScKcSPvPi
	 DtSQahulv3m7CcIMuXgm20p8tzcvEXjK9bKFjwxWpnbD1Mp5yhq95SsAD1m10yjUX9cN4
	 AeGYEka912FYVFKUlJojRLEcxu5L/lG5r77RuGyMDN+jd8u7DEDMq1btISf6UM+7WC4pR
	 R0N588wAxNJxlNSB7y6L5SLzc0DPpXdAkYnLaHVJWfoPlZMx6q3uh+5N66lZV7UpzNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BpcBzxNq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D324606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 18:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BpcBzxNq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56CF1F00936;
	Thu, 10 Dec 2026 18:58:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796929115;
	bh=kHssvqNUiyG8LzBRISCSm5vRAamjJaK2lJVcjNxHHRo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=BpcBzxNqeWBEQ6gaKw6qU/i6b6in8sYFvLhnVuaaGumE6EsA8FQ8FcGqlfMX4gldo
	 K/IcuEhx3Q1FAM3bqSKbqBN2oE0IO7QJ+Mtr6CYuT01nQK4RQeUqFcLgwCt+mEUc1u
	 HcEVJBNwc2W5jjsjB9OeTgWGeAZYEb+K1hgbDrRo=
Date: Thu, 10 Dec 2026 10:58:34 -0800
To: mm-commits@vger.kernel.org,osalvador@kernel.org,muchun.song@linux.dev,
	lihongbo22@huawei.com,david@kernel.org,brauner@kernel.org,
	studyjinhuang@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261210111950.852198-1-studyjinhuang@gmail.com>
References: <20261210111950.852198-1-studyjinhuang@gmail.com>
Subject: + hugetlbfs-fix-stale-i_mode-in-hugetlbfs_destroy_inode-tracepoint.patch added to mm-unstable branch
Message-Id: <20261210185834.E56CF1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: hugetlbfs: fix stale i_mode in hugetlbfs_destroy_inode tracepoint
has been added to the -mm mm-unstable branch.  Its filename is
     hugetlbfs-fix-stale-i_mode-in-hugetlbfs_destroy_inode-tracepoint.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/hugetlbfs-fix-stale-i_mode-in-hugetlbfs_destroy_inode-tracepoint.patch

This patch will later appear in the mm-unstable branch at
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
From: Jin Huang <studyjinhuang@gmail.com>
Subject: hugetlbfs: fix stale i_mode in hugetlbfs_destroy_inode tracepoint
Date: Thu, 10 Dec 2026 04:19:50 -0700

If security_inode_alloc() fails in inode_init_always(), e.g.  because the
LSM inode blob cannot be allocated, alloc_inode() passes the inode
straight to ->destroy_inode().  hugetlbfs_destroy_inode() then emits the
hugetlbfs_destroy_inode event, which records i_mode, but nothing has set
i_mode yet: hugetlbfs_get_inode() sets it only after new_inode() returns,
and inode_init_always() does not reset it.  The event thus reports the
mode of the hugetlbfs inode that last used the slab object, next to ino 0:

  hugetlbfs_destroy_inode: dev 0,62 ino 0 mode 0100751 size 0 nlink 1 ...

Zero i_mode in hugetlbfs_alloc_inode(), as xfs_inode_alloc() does.

Link: https://patch.msgid.link/20261210111950.852198-1-studyjinhuang@gmail.com
Fixes: 014ad7c42a69 ("hugetlbfs: use tracepoints in hugetlbfs functions.")
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-e475efcf-eddb-4811-8c0f-aa346aae02fc
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Hongbo Li <lihongbo22@huawei.com>
Cc: Christian Brauner <brauner@kernel.org>

 fs/hugetlbfs/inode.c |    1 +
 1 file changed, 1 insertion(+)

--- a/fs/hugetlbfs/inode.c~hugetlbfs-fix-stale-i_mode-in-hugetlbfs_destroy_inode-tracepoint
+++ a/fs/hugetlbfs/inode.c
@@ -1208,6 +1208,7 @@ static struct inode *hugetlbfs_alloc_ino
 		hugetlbfs_inc_free_inodes(sbinfo);
 		return NULL;
 	}
+	p->vfs_inode.i_mode = 0;
 	return &p->vfs_inode;
 }
 
_

Patches currently in -mm which might be from studyjinhuang@gmail.com are

hugetlbfs-fix-stale-i_mode-in-hugetlbfs_destroy_inode-tracepoint.patch

