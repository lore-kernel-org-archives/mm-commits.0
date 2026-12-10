Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942367;
	b=noQnJk2Jxp9i7gyF/ymOFF5DhpoStXNi5P5wLZGFXaETt40U5ISO2DrwN4ZlibSR4irv
	 SD1FAmo5jSRESbl6niwXsCBag0FYdPcKjaPnxIfK6uHohQctdhYMyLS/q3/mCmj8omKor
	 neP8HuVvUF43+lXjebLWPZY1kpqVH3iX5lOtu07Rf53Ladri81F6ao3azZl45mWKJ4tiJ
	 2u5xF5QAnErUzee3M1AOK0pjPCfMmsZz+LYVObBzBEaUU0I+zewt6TOYh4xrldHkdHVT0
	 WQkOqSD6WNCtM986BGeIzv7We9lGkFxVtP/RfftRYXZAtCG98C3UuwuIJnx0fdbvHhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942367;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ZQgMuDu+UZ34ZjpFK7icoBJA20Tkkk97InRzNawhK0U=;
	b=RV8pelckvaQuMOmbEN1Hkf1xf9MnVfMBTrc5+Wx20zHNm4iY3aTxOkW4HwJE90GPqsSE
	 DYmYX10Gx1erLshmb/eYGcSWPHyZfay3gJNULEfQdr4Aws3dWhUnvcFMdhC5ybJ0s4YvG
	 PVbs0SCEEna2Zqy1/T8PKyr8BLhUYYJvxKpdT3+4WpVk2sBjColEirQpUvTiEtvj1obg3
	 4k7CG4xfenkkZnzNO4LBgbRahMJzGXlADGpm+yXXbA3GHxZcWGJtQMS6N2/evU1a3fRzF
	 OeSBqLgjVonO86OZC4ka7burN3DN27rWpfPWkzGfw1yXw2x5C9oUjtkbtsjCTbyND3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XLVVwgPA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488ED606A330
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XLVVwgPA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10F0F1F00A04;
	Thu, 10 Dec 2026 22:39:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942367;
	bh=ZQgMuDu+UZ34ZjpFK7icoBJA20Tkkk97InRzNawhK0U=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=XLVVwgPAM8SFH2SplZVbIG8J1o4eIgNo7jvD6cDGon7s04o+xvx45fAaXbTotaQq7
	 7bkLZ+JoOriCvVx59jQIkJ66DCT5+TyiVlTH3PcDXzOckvJDBU4hjYWmjy8ri2OIQU
	 P5zNr1+pAGdbngdvqHeQqKrivlWJ7NZBrpaHeIOE=
Date: Thu, 10 Dec 2026 14:39:26 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	shakeel.butt@linux.dev,qi.zheng@linux.dev,mhocko@kernel.org,ljs@kernel.org,
	kasong@tencent.com,hannes@cmpxchg.org,david@kernel.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	zhuhui@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261116061158.333826-1-hui.zhu@linux.dev>
References: <20261116061158.333826-1-hui.zhu@linux.dev>
Subject: [merged mm-stable] mm-mglru-use-a-smaller-batch-in-fill-drain_evictable.patch removed from -mm tree
Message-Id: <20261210223927.10F0F1F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: use a smaller batch in fill/drain_evictable()
has been removed from the -mm tree.  Its filename was
     mm-mglru-use-a-smaller-batch-in-fill-drain_evictable.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hui Zhu <zhuhui@kylinos.cn>
Subject: mm/mglru: use a smaller batch in fill/drain_evictable()
Date: Mon, 16 Nov 2026 14:11:58 +0800

lru_gen_change_state() migrates folios in batches of up to MAX_LRU_BATCH
(4096) folios under lruvec_lock_irq().  A full batch keeps local
interrupts off for up to about a millisecond, and CPUs contending for the
same lru_lock spin with interrupts disabled for that long.

The caller already drops the lock and reschedules between batches, and the
restart protocol does not depend on the batch size: both functions make
monotone progress, so a smaller batch only shortens the irq-off section. 
Use MIN_LRU_BATCH (64) instead, bounding it to about 15us.  This is a cold
path that runs once per kill-switch toggle; the extra
unlock/resched/relock round trips cost a few percent of wall time on an
otherwise idle machine.

Same change as commit 6e9be217a3ce ("mm/mglru: use a smaller batch for
reclaim") made for try_to_shrink_lruvec().

Link: https://patch.msgid.link/20261116061158.333826-1-hui.zhu@linux.dev
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>

 mm/vmscan.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/mm/vmscan.c~mm-mglru-use-a-smaller-batch-in-fill-drain_evictable
+++ a/mm/vmscan.c
@@ -5451,7 +5451,7 @@ static bool __maybe_unused state_is_vali
 static bool fill_evictable(struct lruvec *lruvec)
 {
 	enum lru_list lru;
-	int remaining = MAX_LRU_BATCH;
+	int remaining = MIN_LRU_BATCH;
 
 	for_each_evictable_lru(lru) {
 		int type = is_file_lru(lru);
@@ -5496,7 +5496,7 @@ static bool fill_evictable(struct lruvec
 static bool drain_evictable(struct lruvec *lruvec)
 {
 	int gen, type, zone;
-	int remaining = MAX_LRU_BATCH;
+	int remaining = MIN_LRU_BATCH;
 
 	for_each_gen_type_zone(gen, type, zone) {
 		struct list_head *head = &lruvec->lrugen.folios[gen][type][zone];
_

Patches currently in -mm which might be from zhuhui@kylinos.cn are

mm-mglru-reset-the-mm-iteration-cursor-in-try_to_inc_max_seq_nowalk.patch
mm-memcg-fix-zero-throttle-delay-on-32-bit-kernels.patch
mm-memcg-fix-memoryhigh-throttle-lost-to-u64-overflow.patch
revert-mm-memcg-skip-the-rcu-lock-when-the-memcg-is-not-dying.patch

