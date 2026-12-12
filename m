Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065550;
	b=kD4Z1X9g2t1K639YTaD9E5tu2FY+agNA6sOWlXEL1lDxqCJQtzRW0Xq6tHhvayy/64A4
	 30mUAmFQZrzK/8lbCrizpXOno51P1BDEZxPuSeyfiRqpRwd7AP2qQdzhSxqlJIsu8Zmua
	 tXaAeoIGCOPbvuQAjVF+wJ2VzmisQgCocMnR8mTkwaLMvcYBgobRexiK/yt7SQYZ+8iui
	 BHtO1eKcvw3ujWGFYonfqV8gCcBVmHMCj24+mD64Mml1pDyvhxFMCljGH2KZUTpcLZ2I1
	 +Umd6vutA0lRuItw3gdRTg/urASCu+tEUBuob3llNWMTlomWpUDYcPg7ui9iW6FCCHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065550;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4o3TPuq5a8y7y3pbHKFQXqaT0/lXFZk8cTktj0aPOHE=;
	b=pFLz0l9R7xBYev4CJII9SHjHuvJ+kmRPTp3v/5lYSNFcBoigrvnPMeXhwB+YqKJPl2Oa
	 vKZvPvuJRvQFhCPNLi6KKJ5c8DNm1XZPXrRLq5pR4UX2OLfjxIPvNHfEO1qhnOAOEn54j
	 /H9Lv8BNyHZ/YgKG1jTED6anohi9pIjZ0my6Po62KsW+ETeT5FtSWm0+hmxaMm5RkrsFK
	 7OzAiNbD+RLy7+yS7BDRHCakocsoQySg/XwSrS9uC/XdkUH4fz2xE1wowPwjps4iMzgCt
	 rSyBYitFwnVjQB483W0Bd4v+c/qmEFK8jYZs8BWmSMgXw3cdwIkERNwPFrI8CxA1UXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=J1Kb3z4W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0D5606A32C;
	Sat, 12 Dec 2026 08:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=J1Kb3z4W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6212C1F01567;
	Sat, 12 Dec 2026 08:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065550;
	bh=4o3TPuq5a8y7y3pbHKFQXqaT0/lXFZk8cTktj0aPOHE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=J1Kb3z4WGfwp3RhgiaAVFcE4ysMd0sje7lqtWoU9BIwAxqHb39sv4ggX37H6wNOQV
	 BnlV3N9VGMgmUUku3iu9qhUe/HW7sXQWflDEzwe78V5Mq2wYSETLmD82j1ZSoDvSim
	 /qBFbR5s6V+wg4Ikt4Te1nj7Vvn5jFSPrsoOTBxk=
Date: Sat, 12 Dec 2026 00:52:29 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	stable@vger.kernel.org,shakeel.butt@linux.dev,qi.zheng@linux.dev,
	mhocko@kernel.org,liuqiqi@kylinos.cn,kasong@tencent.com,hannes@cmpxchg.org,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	axelrasmussen@google.com,zelin.deng@linux.alibaba.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261130064652.184634-1-zelin.deng@linux.alibaba.com>
References: <20261130064652.184634-1-zelin.deng@linux.alibaba.com>
Subject: [merged mm-stable] mm-vmscan-fix-inverted-free-page-check-in-allow_direct_reclaim.patch removed from -mm tree
Message-Id: <20261212085230.6212C1F01567@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: vmscan: fix inverted free page check in allow_direct_reclaim()
has been removed from the -mm tree.  Its filename was
     mm-vmscan-fix-inverted-free-page-check-in-allow_direct_reclaim.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Zelin Deng <zelin.deng@linux.alibaba.com>
Subject: mm: vmscan: fix inverted free page check in allow_direct_reclaim()
Date: Mon, 30 Nov 2026 14:46:52 +0800

Commit 4bd22a7ae574 ("mm: fix duplicate accounting of free pages in
should_reclaim_retry()") removed the free-page fallback from
zone_reclaimable_pages() and added an explicit check in
allow_direct_reclaim().

Before that change, allow_direct_reclaim() skipped a zone only when it had
neither reclaimable nor free pages.  The new check was inverted: it skips
a zone when it has no reclaimable pages but does have free pages.  It also
keeps a zone that has neither, adding its watermark without adding any
free pages.

As a result, allow_direct_reclaim() can keep returning false and leave
direct reclaimers throttled even though free pages are available.

Negate the free-page test to restore the previous behavior while keeping
free pages out of zone_reclaimable_pages().

Link: https://patch.msgid.link/20261130064652.184634-1-zelin.deng@linux.alibaba.com
Fixes: 4bd22a7ae574 ("mm: fix duplicate accounting of free pages in should_reclaim_retry()")
Signed-off-by: Zelin Deng <zelin.deng@linux.alibaba.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: liuqiqi <liuqiqi@kylinos.cn>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Kairui Song <kasong@tencent.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: <stable@vger.kernel.org>

 mm/vmscan.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/vmscan.c~mm-vmscan-fix-inverted-free-page-check-in-allow_direct_reclaim
+++ a/mm/vmscan.c
@@ -6805,7 +6805,8 @@ static bool allow_direct_reclaim(pg_data
 		return true;
 
 	for_each_managed_zone_pgdat(zone, pgdat, i, ZONE_NORMAL) {
-		if (!zone_reclaimable_pages(zone) && zone_page_state_snapshot(zone, NR_FREE_PAGES))
+		if (!zone_reclaimable_pages(zone) &&
+		    !zone_page_state_snapshot(zone, NR_FREE_PAGES))
 			continue;
 
 		pfmemalloc_reserve += min_wmark_pages(zone);
_

Patches currently in -mm which might be from zelin.deng@linux.alibaba.com are


