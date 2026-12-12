Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065515;
	b=sabVuzZGkgDBOHMgpyo49Go4MOY0w+T05y4Ao2DSnlK6a4KAbKtSMnDr9o6EcCn9xyXp
	 lAEidWOXnDOda3f4Xl3bEwwHYgFq/Nag7TJCA6uPEaPSVQd6Bx7OfhYsLxI9U/JB6KLew
	 U6QVOy66UNp0eFGF9zqN9ZDykWO95u5YNILQoSNG5vzq+f7tiz/j5802qCzeafOfLNIqn
	 /F+J45kkBfYHR7LcpyDV+ByROp++5RysgAOTwdlKwXjq5zeLDzP0pQFlKgAg0niug665t
	 N2br8BDxjUGXZXbaYMUDgt+Iblc3XH13MIkiMuhlf/DytYjCbXBeosbrmyrk3pMj+fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065515;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=qUNpb9sgpXd4SQQiRt0FdQtSN+lz6KPEzHTV8BBkivs=;
	b=h2Hprf3ReFTc/5CAMfok/3EDd02syTGBThdQc/iOty6avc8q4t/lgzzGDbX6Az1jStyN
	 OFR4XxodM25SbJR2rb6xv1Aj0/bT4pNdeB9BB3tZqY5lJ+Qq8WgWoA+WE/7FjvoBYnQEV
	 56u7DY0Woq/tvHRZTjgoQQYxXsDbDtxHi3G25/7mDROYvJvo7RrAQgLcW5leWuudu7hVk
	 R1y8+FtpfdQ1F1MkfeGqoB6dK5VGN5+qylpxd4YeFa8gbkN1Hs6oGOCzXMEBnFwgVxSjE
	 hZp8MNseLQ7dkNbN8OpPwkYdqobI/Dp+oLwcUm5NNJZz8ogGUJgeJK4zb+CDTzi3jQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uUBqclhe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB801606A338
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uUBqclhe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 843CB1F01568;
	Sat, 12 Dec 2026 08:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065515;
	bh=qUNpb9sgpXd4SQQiRt0FdQtSN+lz6KPEzHTV8BBkivs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uUBqclheNZWD8gJg4xzjLeoQLqxFoHDlZ2mYMuFScuua/YzPulwh5EwvdF0CcD6ju
	 8MW31OeFA2B3iI78M4M1EMkSbMGAkJ/5gX8AMcsobfWhGD4Qvo7B0/19SfuJRmIrfv
	 ble2Ugx6NzKFtP7z5lhZ0MGOsv3HbpIBVU66Ugug=
Date: Sat, 12 Dec 2026 00:51:55 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,sj@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129191416.92575-5-sj@kernel.org>
References: <20261129191416.92575-5-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-sysfs-schemes-drop-redundant-and-racy-zero-target_value-check.patch removed from -mm tree
Message-Id: <20261212085155.843CB1F01568@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/sysfs-schemes: drop redundant and racy zero target_value check
has been removed from the -mm tree.  Its filename was
     mm-damon-sysfs-schemes-drop-redundant-and-racy-zero-target_value-check.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/sysfs-schemes: drop redundant and racy zero target_value check
Date: Sun, 29 Nov 2026 11:14:12 -0800

DAMON sysfs interface disallowed zero target_value because it could
result in divide-by-zero in damos_quota_store().  Because similar checks
were duplicated to other DAMON API callers, a patch series that starts
with commit 610c4438fb66 ("mm/damon/core: error
damos_commit_quota_goal() for zero target_value") added a same check in
the core layer central parameters, and dropped redundant checks in
DAMON_LRU_SORT and DAMON_SAMPLIE_MTIER.  It forgot to drop that in the
DAMON sysfs interface.

Now the zero target_value check in DAMON sysfs interface is only
redundant.  Further, it has a time-of-check to time-of-use (toctou) race
with target_value_store().  It can confuse readers to believe [1] the
division-by-zero can still happen.  Drop the redundant and racy check.

Link: https://patch.msgid.link/20261129191416.92575-5-sj@kernel.org
Link: https://lore.kernel.org/20261021005234.94107-1-sj@kernel.org [1]
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Enze Li <lienze@kylinos.cn>

 mm/damon/sysfs-schemes.c |    3 ---
 1 file changed, 3 deletions(-)

--- a/mm/damon/sysfs-schemes.c~mm-damon-sysfs-schemes-drop-redundant-and-racy-zero-target_value-check
+++ a/mm/damon/sysfs-schemes.c
@@ -2917,9 +2917,6 @@ static int damos_sysfs_add_quota_score(
 		struct damos_sysfs_quota_goal *sysfs_goal =
 			sysfs_goals->goals_arr[i];
 
-		if (!sysfs_goal->target_value)
-			continue;
-
 		goal = damos_new_quota_goal(sysfs_goal->metric,
 				sysfs_goal->complement,
 				sysfs_goal->target_value);
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

