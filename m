Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381436;
	b=LTGAzGIEUNytF6SkItVoOWasw4PTOycGk1U2cvRB3U64uAsq2tBcu+MIsswdUXZc34TL
	 YXvwgx+IRwtwY5I5rzG7p2SS67kLZXjJyJM0Gr0t69k1gyu+36uAsRkmOoQMN0KhnIjFx
	 1UMjaem+GXFhVsURqfZWC1VJWcZ2HtgZMlIUcSpFU1DZVvWvqMeGFpDg2txEdr4+kkKon
	 UVmyM1/YV4Nof3R83mmcFdQkhapxFwVECy0qVzIO+IVfum5qgGIAPTGJdiZCdyU0GJwFi
	 2F9vzLhEGSL68RW3liuHaNQRh76iP8/6moQsdSeISEo9remGV7EXWkTmHWiMpK8z0EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381436;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mb3H8H/bGRR2+EKZehI8yKl+3tUkXWkTXAZ5Jaxb3yg=;
	b=n/BwmJn5+QArujO8E7LkoKuanPzzBUi2DbBoBulRokE5beEtzSFPJPtOe9Q8ZmQnRItZ
	 TXA2Z+uZq//DKrVKhtJjN89YMu6rVPEn51BP0cDs0r9s8JBRbiTiNR7SuUIn4xPJV7L2V
	 eYv0hiE8ph8I9S9XVcs1XkTpsl4yEZsg2lS1NyyPHGTzSz5ntrMwQaHyJuVQ3uhnmoIkj
	 pt8EtAWmqhyR8jt6jKSW93t8kOEnZjgByAGrRvljgeufe3wMGPbk9hKUvD5U9ZXUx1oQj
	 sDcTIQ0OEm5kiLgpIRW+Za8aA43TafX2aYMSIEhX7tAqE5DhJbaclOk6IOshAw79xvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=04L4G7we;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0ABE606A31D;
	Wed, 16 Dec 2026 00:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=04L4G7we
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD58B1F00936;
	Wed, 16 Dec 2026 00:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381435;
	bh=mb3H8H/bGRR2+EKZehI8yKl+3tUkXWkTXAZ5Jaxb3yg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=04L4G7we0bd/uevTWpYTnC5XrHlC2h3n7dMuOyb4LUPYavO/qezEpVbOtLZVACHMm
	 ijYeWtJe2MM2Owx2u4hJkIFc8CweIuIeEtBPUGnsuXS71ZzKNlI9TBpSUcm0yangHP
	 bHdH5cZPVJEUcL4Evmt0DSovJNaGYbl4Un9ObHPk=
Date: Tue, 15 Dec 2026 16:37:15 -0800
To: mm-commits@vger.kernel.org,yuzhao@google.com,yuanchu@google.com,
	weixugc@google.com,stable@vger.kernel.org,shakeel.butt@linux.dev,
	ridong.chen@linux.dev,qi.zheng@linux.dev,mhocko@kernel.org,
	kasong@tencent.com,hannes@cmpxchg.org,david@kernel.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	mason@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129143759.96221-3-baohua@kernel.org>
References: <20261129143759.96221-3-baohua@kernel.org>
Subject: [merged mm-stable] mm-mglru-test-pg_lru-before-taking-a-folio-reference.patch removed from -mm tree
Message-Id: <20261216003715.BD58B1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: test PG_lru before taking a folio reference
has been removed from the -mm tree.  Its filename was
     mm-mglru-test-pg_lru-before-taking-a-folio-reference.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/mglru: test PG_lru before taking a folio reference
Date: Sun, 29 Nov 2026 22:37:58 +0800

With MGLRU, reclaim that races with compaction for a folio can deadlock on
the lruvec->lru_lock that it already holds.

isolate_folio() runs under the lru_lock.  It takes a reference, and drops
it again if another isolator has already cleared PG_lru.  That folio_put()
must not be the last one, since the free path takes the lru_lock if PG_lru
is set.  But compaction can release the lru_lock while the folio is still
on the list with PG_lru clear.  If the folio is truncated or unmapped
meanwhile, the two isolators hold the only references:

    isolate_migratepages_block()  evict_folios()
    ============================  ==============
    folio_get_nontail_page()
    folio_test_clear_lru()
    goto isolate_abort
    lruvec_unlock_irqrestore()
                                  lruvec_lock_irq()
                                  isolate_folio()
                                    folio_try_get()
                                    folio_test_clear_lru() fails
    folio_set_lru()
    folio_put()
                                    folio_put()
                                      __page_cache_release()
                                        folio_lruvec_lock_irqsave()

The fix used here is to leave a folio alone if PG_lru is already clear,
before a reference is taken, as isolate_lru_folios() does.  An isolator
that clears PG_lru after that test has to take the lru_lock before it
drops its own reference.

[kasong@tencent.com: Improved the comment]
Link: https://patch.msgid.link/20261129143759.96221-3-baohua@kernel.org
Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Ridong Chen <ridong.chen@linux.dev>
Cc: Yu Zhao <yuzhao@google.com>
Cc: <stable@vger.kernel.org>

 mm/vmscan.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/mm/vmscan.c~mm-mglru-test-pg_lru-before-taking-a-folio-reference
+++ a/mm/vmscan.c
@@ -4792,6 +4792,15 @@ static bool isolate_folio(struct lruvec
 {
 	bool success;
 
+	/*
+	 * If PG_lru is set, the folio_put() below can't be the last one and
+	 * free the folio: whoever clears the flag keeps its reference until
+	 * it sets the flag again or takes the folio off the list, and it has
+	 * to take the lru_lock we hold before it can do either.
+	 */
+	if (!folio_test_lru(folio))
+		return false;
+
 	/* raced with release_pages() */
 	if (!folio_try_get(folio))
 		return false;
_

Patches currently in -mm which might be from mason@kernel.org are

mm-mglru-fix-a-potential-memory-leak-in-reset_bloom_filter.patch
mm-mlock-dont-mlock-zone_device-folios.patch
mm-madvise-stop-madv_guard_install-on-a-fatal-signal.patch

