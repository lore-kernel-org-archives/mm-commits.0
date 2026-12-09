Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793387;
	b=qUeioognOXn9VnVzNz/rBdMXFSsJbTrDgvXKs1dnTWGmt9iWzYSrICNpfuIMtLrYvnAD
	 8N+h2vEc/NgLqg2LsWSD/IY1zum5CKlCHj/0ejtaPxH9jySSfa0rGeaWHAxLcEJWa6WYu
	 MdmAiVmnpLC/vVNqxLwDYgG8HQ7S8T31S3gnF19SEUlMqkS6KPcPDYWi+VEV9i7Fl3cO+
	 jv8p0cKJGIaD6y1wT7y0AXkno9xjtRWe/Wm1k4Ief/Ltd6tC/+BTRh0vTX3+AeMQP+QuR
	 tlgc80ylJqk6gcUHVS85L+KLpl1Tm64GbjLr/K8ZR9T6et0/2mFn28WW/BHJhE5lXZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793387;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=qkqW91Q3sdtZnRFZ45rUg/FWWogCtfBI2+QfcAr6Qig=;
	b=uwaHJTyNTMjbDjho50F0R1bkXZAe/hbXN0zYqs/Y4PotJsFcyHiXj52mcTFBVFScOgo6
	 bPXrTHAbP2+nF38htAmQuiYWQwwOV9Ni0OSQryT1U5AWcaOEUSXOWOHlwpzK6YErlgas0
	 xVF1hAfFEqZ6Lbt6m7fi+1WuNvAxpHbYPluDp5BwZ7xKOHIDohBExhvLzC/IFSzDo2I7I
	 Sech/5fLZyDd+Iw/xvSemkq+NuWDUqnhWX+jGgcAjexn8Npv2yDqaZRlX1CwXxFmuWclY
	 6GrJA35pqMX2TGBIS5CJHrbLD8sbpq3EMCOUkgIGYa14Cop7kur0oFEx8emiFc41bww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xCfHNbUu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11019606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xCfHNbUu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC33D1F0092B;
	Wed,  9 Dec 2026 05:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796793386;
	bh=qkqW91Q3sdtZnRFZ45rUg/FWWogCtfBI2+QfcAr6Qig=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=xCfHNbUukbdlhMDrtpkvjxcJpWoa5M46up3AVy0O9KiHCkHZnXyi6VMHZjLMx3r2L
	 jlIQW1I9I+2J7GHLD4mB8CF4xhuG5WCEDZ6ksp4xr2sUrIq2anr2CHG2Iz3NQ+x+W9
	 fNw7pBL3iWGoDc8YhrP0xaHK+9OkJfx3JVikyBCs=
Date: Tue, 08 Dec 2026 21:16:26 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	surenb@google.com,sj@kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,muchun.song@linux.dev,mhocko@suse.com,
	mhocko@kernel.org,hannes@cmpxchg.org,brendan.jackman@linux.dev,
	harry@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
Subject: [merged mm-hotfixes-stable] maintainers-add-myself-as-reviewer-for-memcg.patch removed from -mm tree
Message-Id: <20261209051626.AC33D1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: MAINTAINERS: add Harry as reviewer for memcg
has been removed from the -mm tree.  Its filename was
     maintainers-add-myself-as-reviewer-for-memcg.patch

This patch was dropped because it was merged into the mm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Harry Yoo (Meta)" <harry@kernel.org>
Subject: MAINTAINERS: add Harry as reviewer for memcg
Date: Tue, 01 Dec 2026 16:04:19 +0000

Add Harry to CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)

Link: https://patch.msgid.link/20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Acked-by: SJ Park <sj@kernel.org>
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Acked-by: Michal Hocko <mhocko@suse.com>
Acked-by: Johannes Weiner <hannes@cmpxchg.org>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Brendan Jackman <brendan.jackman@linux.dev>
Cc: Zi Yan <ziy@nvidia.com>

 MAINTAINERS |    1 +
 1 file changed, 1 insertion(+)

--- a/MAINTAINERS~maintainers-add-myself-as-reviewer-for-memcg
+++ a/MAINTAINERS
@@ -6867,6 +6867,7 @@ M:	Michal Hocko <mhocko@kernel.org>
 M:	Roman Gushchin <roman.gushchin@linux.dev>
 M:	Shakeel Butt <shakeel.butt@linux.dev>
 R:	Muchun Song <muchun.song@linux.dev>
+R:	Harry Yoo <harry@kernel.org>
 L:	cgroups@vger.kernel.org
 L:	linux-mm@kvack.org
 S:	Maintained
_

Patches currently in -mm which might be from harry@kernel.org are

mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones.patch

