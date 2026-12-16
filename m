Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381311;
	b=n/a6mgWYWgWTNMnf+veFC7J4X9s02vhA0BMWbuJHwwssdlGV9UDXW8iW0UgVvCwy1laF
	 4vJgBYXTCzSWJ49GStVp+89y5FqfGE2lrKYVIFYM4emV72pL8xV4U4oV85Dww68hrm6nL
	 3sxCF05PTv+2IV5FsjLr+aJ/P6BFI3p2ZqeK+rT4KLZcGXdvnpU0hR9s9B8Hw7q/++lya
	 6xef3cql3pKhiAMN8TWH46fFFKSITjvT11RtVj31HvvuaEKdXsKQu0IhBaT4k26Z+bg3u
	 d0pRx46i9neUYIhfHF+ETXDBL59/vZgqPXm8d0WDhpUQ7rebbzrg+MNEkPZsnU5bQYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381311;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=yI9u8vbgzaZJ2ctwIXzabQyuM85Ws3kpdbz5lH/PTUE=;
	b=y/udNpWqllcb4ovw2je2T5Fg9NnV9GtKXF0+fl3NtHa449qPfoOqD/o9FKfwsvzo1FtD
	 V0jbFtekZTULIENSMXqJ8VQUZiuGi29M7nun9jY+v/Wuhc0k2OlFFEy/TYoxQpvTCtOc2
	 WNzzmU/7xkw+/E5nJYKj6BUzVDGGigQKeAox7xuYGeXXX+IjpO/FL3GSFwOiyA7d3U2lA
	 f1VukJqPaI9/IZjpY/nd9KP6Ce/k+f6W3NTeUr+f5Tx2sINnoliJZHXXride/DKLrJX36
	 PG7EI3kbmNNcN1EvaBYibDksz5v/fdR7Hf5KLBoBAUAtm1ZtoaxMGm29ro/u8WhdPXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=icwkCxFw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D838C606A324;
	Wed, 16 Dec 2026 00:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=icwkCxFw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E56C1F00936;
	Wed, 16 Dec 2026 00:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381311;
	bh=yI9u8vbgzaZJ2ctwIXzabQyuM85Ws3kpdbz5lH/PTUE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=icwkCxFwvVC21GkL7oE9fdZmgoFwVohXTKEC/5YKoIonmQcIjZcIPZpZLs8JYKFmN
	 wVN8xFHhXOfw78Py/xhaLVy9jpqSTRQ83++mOCga3LzxqZa1Ot1j24znf+twKFfFaI
	 fmKUR3HDoGB1VcWKCc1ezAMVVqUHYVOrYxQqoHVU=
Date: Tue, 15 Dec 2026 16:35:11 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,muchun.song@linux.dev,mhocko@kernel.org,
	harry@kernel.org,hannes@cmpxchg.org,zhuhui@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261210083855.482119-1-hui.zhu@linux.dev>
References: <20261210083855.482119-1-hui.zhu@linux.dev>
Subject: [merged mm-stable] revert-mm-memcg-skip-the-rcu-lock-when-the-memcg-is-not-dying.patch removed from -mm tree
Message-Id: <20261216003511.8E56C1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Revert "mm: memcg: skip the RCU lock when the memcg is not dying"
has been removed from the -mm tree.  Its filename was
     revert-mm-memcg-skip-the-rcu-lock-when-the-memcg-is-not-dying.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hui Zhu <zhuhui@kylinos.cn>
Subject: Revert "mm: memcg: skip the RCU lock when the memcg is not dying"
Date: Thu, 10 Dec 2026 16:38:55 +0800

This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.

Commit 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is
not dying") assumed that the RCU read lock is only needed for the walk
from a dying memcg up to a non-dying ancestor, and skipped the RCU read
lock when the memcg is not dying.

The commit overlooked that the RCU read lock is required to guarantee
that non-hierarchical stats are reparented and do not get lost. As a
result, it broke the ordering between stat updates and reparenting.

The sequence of memcg offlining is as follows:

  1. Set CSS_DYING
  2. Wait for RCU grace period
  3. Do reparenting via mem_cgroup_css_offline()

Paired with rcu_read_lock()/rcu_read_unlock() in the stat update path,
this guarantees that either:

  1) the updater sees CSS_DYING flag and redirects it to the first
     non-dying ancestor, or

  2) the update is applied to a memcg that may be dying, but if the
     memcg dies in the meantime, RCU guarantees that the update
     completes before reparenting, so it is reparented correctly.

Without RCU, reparenting can complete between the dying check and the
stat update, and the update is then lost in the dying memcg because its
stats have already been moved to the parent.

Revert the commit to ensure non-hierarchical stats do not get lost.

[harry@kernel.org: redo changelog]
Link: https://patch.msgid.link/20261210083855.482119-1-hui.zhu@linux.dev
Fixes: 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is not dying")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Muchun Song <muchun.song@linux.dev>
Closes: https://sashiko.dev/#/bug/linux-af13cf54-9e88-4cbe-98b0-9232cb232a7a
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: <stable@vger.kernel.org>

 mm/memcontrol.c |   14 --------------
 1 file changed, 14 deletions(-)

--- a/mm/memcontrol.c~revert-mm-memcg-skip-the-rcu-lock-when-the-memcg-is-not-dying
+++ a/mm/memcontrol.c
@@ -915,17 +915,6 @@ static long memcg_state_val_in_pages(int
 static inline struct mem_cgroup *
 get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
 {
-	/*
-	 * Fast path: the caller holds a reference to @memcg, so reading
-	 * its CSS_DYING flag without the RCU lock is safe.  The RCU lock
-	 * is only needed to walk up to a non-dying ancestor, which
-	 * happens only while a memcg is actually being offlined.
-	 */
-	if (!memcg_is_dying(memcg)) {
-		*rcu_locked = false;
-		return memcg;
-	}
-
 	rcu_read_lock();
 	*rcu_locked = true;
 
@@ -937,9 +926,6 @@ get_non_dying_memcg_start(struct mem_cgr
 
 static inline void get_non_dying_memcg_end(bool rcu_locked)
 {
-	if (!rcu_locked)
-		return;
-
 	rcu_read_unlock();
 }
 
_

Patches currently in -mm which might be from zhuhui@kylinos.cn are


