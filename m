Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381440;
	b=EoSl4D8sX4LImSn8qMF0PHuek/az+te/SrtmMut6P0Inr9XIORTuCFBc5DPqWMBD+CiK
	 uBkybZq+F2YvmAUGFYO0LGIHkixGLr7I+L46wbrGbnp6YdDKHywsArrxB7dI3aylMAvch
	 SqpcIJ2pE5hQU7nJkxRzlkWvgZlMrFHOga2isQNxksM7cmOkL8YLSTgZniJC92Etgw4MY
	 KFKzc+aq7HdOUR7manPj+5KhtuTHFXukEx+4LpB0ugqjtcjgCW5uJGM4VZR6VnKnDZ1PB
	 m+sRVwve2TPFkzaKsrHkXnrSeG2ofl8pkrOz3jIHnjSEpkPW9HhufCpXJm9JuL+CNgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381440;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Mo+S1zupFROrudtszQzqFQMjVpJaiSLEbUY3mvFefbU=;
	b=U01mctwdDbT+lizl/XrufzHFTopVZPZrnR34GVjGeGvhh4nt2kH8blAPTmsw83o9gk9/
	 l9ryjs6sdcqCjG1h292cwsW11SichytuOIWUpJcBjfXAy6fXStH530orJBxEk7k4MYOoO
	 oKoe4kX3adxyXGTDGr8+4ILpDq1/Gj2o5B6u4e9dIxsItPi4usVPDBuTNpH81xAkIpdyU
	 rqrPKNV5HRZzxDXBpxtapjPQX5pU/j7Kfsya5FSjKenT8Y6qLL1xFZRXH4gpNjFokfPk4
	 UkqGZUbh6n2wH8c4qsj0jXJhC3AT6igDkc3iTt3sO8Jo1Y5aKpz8oe1VWo4ngVljQkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bZ9EXWN6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952EE606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bZ9EXWN6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D5A01F00936;
	Wed, 16 Dec 2026 00:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381440;
	bh=Mo+S1zupFROrudtszQzqFQMjVpJaiSLEbUY3mvFefbU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=bZ9EXWN6Xmo0KnxG3GMp7MkQmuBy6UhJUy2ASxOIyHQ9Puh3P4Mo0D/cy0HnoV9+U
	 vVUFJag6S5JlGe+nO+p4kytGG60Y5R7/VZN1ww+Q8wKp4uuv2lTXJprfpQG704SN02
	 G3NqUKBAn8QYeDlGJIECdk/zDqiveWaGrgOdAS5w=
Date: Tue, 15 Dec 2026 16:37:19 -0800
To: mm-commits@vger.kernel.org,yuzhao@google.com,yuanchu@google.com,
	weixugc@google.com,shakeel.butt@linux.dev,ridong.chen@linux.dev,
	qi.zheng@linux.dev,mhocko@kernel.org,kasong@tencent.com,hannes@cmpxchg.org,
	david@kernel.org,baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,
	baohua@kernel.org,axelrasmussen@google.com,mason@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129143759.96221-4-baohua@kernel.org>
References: <20261129143759.96221-4-baohua@kernel.org>
Subject: [merged mm-stable] mm-mglru-report-root-reclaim-to-memorypressure_level.patch removed from -mm tree
Message-Id: <20261216003720.5D5A01F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: report root reclaim to memory.pressure_level
has been removed from the -mm tree.  Its filename was
     mm-mglru-report-root-reclaim-to-memorypressure_level.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chris Mason <mason@kernel.org>
Subject: mm/mglru: report root reclaim to memory.pressure_level
Date: Sun, 29 Nov 2026 22:37:59 +0800

With MGLRU enabled, memory.pressure_level listeners on the cgroup v1 root
can miss global reclaim: kswapd sends them no events, and direct reclaim
only "critical" ones.

On v1 the eventfds are only fed by vmpressure() calls with tree=true. 
shrink_node() makes that call after walking the memcgs, but it hands root
reclaim to lru_gen_shrink_node() and returns first.  The MGLRU walk only
calls vmpressure() from shrink_one(), with tree=false, which has no
consumer on v1.  That leaves vmpressure_prio() in direct reclaim.

The fix used here is to make the same subtree report at the end of the
MGLRU walk of a node.

Listeners for "medium" and "critical" can miss events they got before,
since a vmpressure_prio() report is now averaged with the pages that the
walk freed in the same window.

Link: https://patch.msgid.link/20261129143759.96221-4-baohua@kernel.org
Fixes: e4dde56cd208 ("mm: multi-gen LRU: per-node lru_gen_folio lists")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Kairui Song <kasong@tencent.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Ridong Chen <ridong.chen@linux.dev>
Cc: Yu Zhao <yuzhao@google.com>

 mm/vmscan.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/mm/vmscan.c~mm-mglru-report-root-reclaim-to-memorypressure_level
+++ a/mm/vmscan.c
@@ -5501,6 +5501,7 @@ static void lru_gen_shrink_lruvec(struct
 static void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *sc)
 {
 	struct blk_plug plug;
+	unsigned long scanned = sc->nr_scanned;
 	unsigned long reclaimed = sc->nr_reclaimed;
 
 	VM_WARN_ON_ONCE(!root_reclaim(sc));
@@ -5535,6 +5536,11 @@ static void lru_gen_shrink_node(struct p
 	clear_mm_walk();
 
 	blk_finish_plug(&plug);
+
+	/* Record the subtree's reclaim efficiency */
+	if (!sc->proactive)
+		vmpressure(sc->gfp_mask, sc->order, sc->target_mem_cgroup, true,
+			   sc->nr_scanned - scanned, sc->nr_reclaimed - reclaimed);
 done:
 	if (sc->nr_reclaimed > reclaimed)
 		kswapd_try_clear_hopeless(pgdat, sc->order, sc->reclaim_idx);
_

Patches currently in -mm which might be from mason@kernel.org are

mm-mglru-fix-a-potential-memory-leak-in-reset_bloom_filter.patch
mm-mlock-dont-mlock-zone_device-folios.patch
mm-madvise-stop-madv_guard_install-on-a-fatal-signal.patch

