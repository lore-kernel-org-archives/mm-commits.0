Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794920;
	b=QOCo1tbMWKv9Zj0k3GmNb/qvPMm7EvN418nA/AxssERTdRPnYvaJuabdvOYlZU055f1B
	 0zGDdUb5wUDlPV33MR77zSYm8SzEIzK4I8hzHBn0ud0clQ2A05FQBQy1RYoQG83OAh/c4
	 zc2PyFPAAYlSyUrX0sWGySXxMtrxjmOsaZ7qg2hovjc1q9Y0erO4c2+Tp1joIL4o7ap2G
	 PWfYW8EAD0w7quBVpLwb67R0hzWAm7zDdRKEVz/QuHTxCrp51jWIJh9nIw9sh+14qlfOM
	 VSp7rODTpPDyLhJ6cTwjQw1omiaH0XhHs1aWcWtvwvNjUnkIqowWVG+Yz1g5IA0/XuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794920;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4Wp7EBXt9sArO/iP2sC/N56spJ1QEoF1QDbmsGR9MoE=;
	b=neXxPaGUzOHLcz5a/wdPVO6EwTs/sBU+vhsaMPdk/6LJJJWgL4P4v1ZW6MmTUyU6q3Mu
	 f/I0mOf+oOLySRDsvcfCD7Hc/nVgpXfnwsdXGrfqs+9FZR1ylaso4tBJZ1DbKvbcNuI0r
	 M8SygvIbuoYEdaTFXJx3ePedh0GWuqVlrS87mKcRSrSJOFg8C460V80tGw0cIZtiU7ShN
	 +LgH1QUZTPSCUrt7lsIauy6ZhjRQDyTRDNFv38K/gJ4e/SS3Zdrj62G4NX7YI9ozXQ6Jb
	 kb1T83hBoorMOeDF3MQ6mHSHa1la9q92FwtgD606ihSdxzA/rAvDMjDsL3iANm0c70g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=T7a368du;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76192606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=T7a368du
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0144F1F0092B;
	Wed,  9 Dec 2026 05:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794920;
	bh=4Wp7EBXt9sArO/iP2sC/N56spJ1QEoF1QDbmsGR9MoE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=T7a368duvpuP+5Yuis6zy2x+d3q0o9jqAwO3JWVCWmDm/ulUwQZgJSQjnhJ+ctT1h
	 aJ3yfPvumXOMlO8YNr+8GCBxZS2ZudD60aT+0yqeTwuUJljUsm1+cKdTQCyQKonP8s
	 nyeDzmIvBQgRBfCTO9nw8yQHjV4VASlNS0qk4/Vs=
Date: Tue, 08 Dec 2026 21:41:59 -0800
To: mm-commits@vger.kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,muchun.song@linux.dev,mhocko@kernel.org,
	hannes@cmpxchg.org,kuniyu@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261029194452.3189365-3-kuniyu@google.com>
References: <20261029194452.3189365-3-kuniyu@google.com>
Subject: [merged mm-stable] memcg-reduce-nesting-in-consume_stock-and-refill_stock.patch removed from -mm tree
Message-Id: <20261209054200.0144F1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: memcg: reduce nesting in consume_stock() and refill_stock()
has been removed from the -mm tree.  Its filename was
     memcg-reduce-nesting-in-consume_stock-and-refill_stock.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kuniyuki Iwashima <kuniyu@google.com>
Subject: memcg: reduce nesting in consume_stock() and refill_stock()
Date: Thu, 29 Oct 2026 19:44:13 +0000

A later patch adds more code to the most nested block in
consume_stock() and refill_stock().

Let's reduce the nesting to make the later change cleaner.

Link: https://patch.msgid.link/20261029194452.3189365-3-kuniyu@google.com
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>

 mm/memcontrol.c |   64 ++++++++++++++++++++++++----------------------
 1 file changed, 34 insertions(+), 30 deletions(-)

--- a/mm/memcontrol.c~memcg-reduce-nesting-in-consume_stock-and-refill_stock
+++ a/mm/memcontrol.c
@@ -2174,15 +2174,17 @@ static bool consume_stock(struct mem_cgr
 			continue;
 
 		stock_pages = stock->nr_pages[i];
-		if (stock_pages >= nr_pages) {
-			stock_pages -= nr_pages;
-			WRITE_ONCE(stock->nr_pages[i], stock_pages);
-			if (!stock_pages) {
-				WRITE_ONCE(stock->cached[i], NULL);
-				css_put(&memcg->css);
-			}
-			ret = true;
+		if (stock_pages < nr_pages)
+			break;
+
+		stock_pages -= nr_pages;
+		WRITE_ONCE(stock->nr_pages[i], stock_pages);
+		if (!stock_pages) {
+			WRITE_ONCE(stock->cached[i], NULL);
+			css_put(&memcg->css);
 		}
+
+		ret = true;
 		break;
 	}
 
@@ -2264,7 +2266,6 @@ static void refill_stock(struct mem_cgro
 	struct memcg_stock_pcp *stock;
 	struct mem_cgroup *cached;
 	unsigned int stock_pages;
-	bool success = false;
 	int empty_slot = -1;
 	int i;
 
@@ -2293,32 +2294,35 @@ static void refill_stock(struct mem_cgro
 		cached = stock->cached[i];
 		if (!cached && empty_slot == -1)
 			empty_slot = i;
-		if (memcg == stock->cached[i]) {
-			stock_pages = stock->nr_pages[i] + nr_pages;
-			if (stock_pages > MEMCG_STOCK_HIGH) {
-				memcg_uncharge(memcg,
-					       stock_pages - MEMCG_STOCK_LOW);
-				stock_pages = MEMCG_STOCK_LOW;
-			}
-			WRITE_ONCE(stock->nr_pages[i], stock_pages);
-			success = true;
-			break;
+
+		if (memcg != cached)
+			continue;
+
+		stock_pages = stock->nr_pages[i] + nr_pages;
+		if (stock_pages > MEMCG_STOCK_HIGH) {
+			memcg_uncharge(memcg,
+				       stock_pages - MEMCG_STOCK_LOW);
+			stock_pages = MEMCG_STOCK_LOW;
 		}
+
+		WRITE_ONCE(stock->nr_pages[i], stock_pages);
+
+		local_unlock(&memcg_stock.lock);
+		return;
 	}
 
-	if (!success) {
-		i = empty_slot;
-		if (i == -1) {
-			i = stock->drain_idx++;
-			if (stock->drain_idx == NR_MEMCG_STOCK)
-				stock->drain_idx = 0;
-			drain_stock(stock, i);
-		}
-		css_get(&memcg->css);
-		WRITE_ONCE(stock->cached[i], memcg);
-		WRITE_ONCE(stock->nr_pages[i], nr_pages);
+	i = empty_slot;
+	if (i == -1) {
+		i = stock->drain_idx++;
+		if (stock->drain_idx == NR_MEMCG_STOCK)
+			stock->drain_idx = 0;
+		drain_stock(stock, i);
 	}
 
+	css_get(&memcg->css);
+	WRITE_ONCE(stock->cached[i], memcg);
+	WRITE_ONCE(stock->nr_pages[i], nr_pages);
+
 	local_unlock(&memcg_stock.lock);
 }
 
_

Patches currently in -mm which might be from kuniyu@google.com are


