Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065577;
	b=RbF0CagHD0AautjV5+ylL0J0aSMpRHX2YxU8NYMaXE8dKSHfk4++Ehu1pk5p0JntModl
	 cnnEgswMgEYftYcJt2wraa6k8pjaJaOgwIRqsEYVHszoMxtXukipGaWSNqBxoKr0lscwf
	 qe7cPh91/iMIYCQOZUdJ348II/uDl19HO9b9Q8vOYXQMUdlItjzTtfC9kui+Cc3YJ4JQK
	 Ww8cnYKVcDvlxKHkhptqA7T5NJGdQAAndQX5HyonroDlHVAMItiwJh8/n9XXGZ0l2LQ7s
	 G0fBCzrsmFdIqopcNlwqieHXPaTPJ/ld00PgZQPr/Y3EYVNrboOz1zO2D2+FxFEMicw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065577;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=hgVVCR0z1q3SGEraiX2LnCxmcswPnWAPYaxTCpfwb1E=;
	b=nuEtsoABDCgGgArQLYbS6SJMVuxMgEAd71cunyyUGzfLOJNIPGymSl024uNzbpkTFSzQ
	 g7O/g79Xmy2e/6WJBFHI8lNnser9sy1P/GtpCHv7wx784cfGrmH5txpbkUkFlQyvXKqLH
	 wn0lnteqROR+QMV6dacuPLbUGDOyHgPM3wFKWjqGJRNaDRvIeSvnnEmd06iFqpkQRI/tY
	 UqyBAjh035sbM733XdgD2olYPNq8k+REDGn49ZlGtUqI0pRqJw/odFm0k+zID/miDk67a
	 KnD2Iuhw0xtHAiFwh0jSNBTU9Ft7BGGvNKUo9TICGepPqwMXxuO5KnjnY1hRhJoZauA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OIirDzAJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3092606A327
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OIirDzAJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 896121F00936;
	Sat, 12 Dec 2026 08:52:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065577;
	bh=hgVVCR0z1q3SGEraiX2LnCxmcswPnWAPYaxTCpfwb1E=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=OIirDzAJ4cSeox5TYb0H+SgHo2uvr2G1hPK/TItG4Ba7VWv5bChOAOf6IUaq6bY/L
	 R0eeHeysli+O/n6ugqzGZT6cW7i+gWUg2I1eQcX3g2vj7MtV5O9HoXx56TejFlHF2u
	 vFOvrkTots5B34WuLaSGOZ4gTBPANClYpDtNn8bc=
Date: Sat, 12 Dec 2026 00:52:57 -0800
To: mm-commits@vger.kernel.org,yuanchu@google.com,weixugc@google.com,
	shakeel.butt@linux.dev,qi.zheng@linux.dev,mhocko@kernel.org,
	kasong@tencent.com,hannes@cmpxchg.org,baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,axelrasmussen@google.com,
	hanchuanhua@xiaomi.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261202135055.5703-1-hanchuanhua@xiaomi.com>
References: <20261202135055.5703-1-hanchuanhua@xiaomi.com>
Subject: [merged mm-stable] mm-mglru-remove-the-unused-scan_control-argument-of-isolate_folio.patch removed from -mm tree
Message-Id: <20261212085257.896121F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/mglru: remove the unused scan_control argument of isolate_folio()
has been removed from the -mm tree.  Its filename was
     mm-mglru-remove-the-unused-scan_control-argument-of-isolate_folio.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Chuanhua Han <hanchuanhua@xiaomi.com>
Subject: mm/mglru: remove the unused scan_control argument of isolate_folio()
Date: Wed,  2 Dec 2026 21:50:55 +0800

Since commit acd22fbb9f47 ("mm/mglru: remove redundant swap constrained
check upon isolation") removed the sc->gfp_mask check, isolate_folio() no
longer uses its scan_control argument.  Remove it.

No functional change.

Link: https://patch.msgid.link/20261202135055.5703-1-hanchuanhua@xiaomi.com
Link: https://lore.kernel.org/20261203022545.505520-1-hanchuanhua802@gmail.com
Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Reviewed-by: Baoquan He <baoquan.he@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Wei Xu <weixugc@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>

 mm/vmscan.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/mm/vmscan.c~mm-mglru-remove-the-unused-scan_control-argument-of-isolate_folio
+++ a/mm/vmscan.c
@@ -4824,7 +4824,7 @@ static bool sort_folio(struct lruvec *lr
 	return false;
 }
 
-static bool isolate_folio(struct lruvec *lruvec, struct folio *folio, struct scan_control *sc)
+static bool isolate_folio(struct lruvec *lruvec, struct folio *folio)
 {
 	bool success;
 
@@ -4889,7 +4889,7 @@ static int scan_folios(unsigned long nr_
 
 			if (sort_folio(lruvec, folio, sc, tier))
 				sorted += delta;
-			else if (isolate_folio(lruvec, folio, sc)) {
+			else if (isolate_folio(lruvec, folio)) {
 				list_add(&folio->lru, list);
 				isolated += delta;
 			} else {
_

Patches currently in -mm which might be from hanchuanhua@xiaomi.com are

mm-mglru-fix-the-outdated-can_swap-field-of-the-aging-command.patch

