Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793385;
	b=E8NdqbNhQFxY+KErwekvjmW9pd9AD2BuPrfKGDoWHFBQhB8amMI796ZDoFF75fNFiPb4
	 jCzv4NSUEHtTgTIqRQLmXzacrUo0b2cTUzy6ffTRl2JC2f7oZYI6zAAX5AP40j14GMc4N
	 hmqYOKcRF7Xe4nP8/9PLEJu+2L7SR0bArTzYYhggEecnNt4l6rWXvoXwZlwcH1om4vZUs
	 eLc74QQX9h+64hHP3BuVOtxC5dLxlrb/Fu5DbfNosomLmP119HHxGbOe0oKugzcp+Idcj
	 NHJ6JfxU53AScG9AXFZP6A2Yfl2b51xKF+aVgQtvXy1ccaTCiZ9RsnnWYpVAdZ5+5CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793385;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mAtNaMltsqvbXtWqsGs1KZbWB5V/M2dE3CBEo5ONskQ=;
	b=yjHMRIYBpc4gPV/AH7B0Q2abJMZSztGwiVy1x27XNT21HhZP4fpPmuB3hhqlKUYcdLcB
	 xOiyLYjLQ+B1B9PUAGCbTBWWFxC6T63ixUv48QsQaytjPEvtXl9Pg5KXDRq+rn7Zlq7WF
	 0UdpxaKqqztzNVctl9+PdhhHU1BvNB4hfX13Xr2DhkhD8UgAAq4Hu4wcFVrNbub9KsWXB
	 N7A5mGEYKEYGN5UI0hYSxqlc9zVZ1IBDFbXarNypk4SnbCDnU0dnetaPeYaNegndCoNlf
	 OPjS+EUgQjJnKX5By4xlPdeDn3VS75m+L3Tt7EQhqMnB1IQgZfsGvJxlZA8zMPce9bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UxN9DkPW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAB2606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UxN9DkPW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A09E1F00936;
	Wed,  9 Dec 2026 05:16:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796793385;
	bh=mAtNaMltsqvbXtWqsGs1KZbWB5V/M2dE3CBEo5ONskQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=UxN9DkPWfQYjHLVKIDaUyCfa9CXq+l1v5BPGoXDb8GR9gS/yn8VFvZkcAU1yL0ksP
	 1UuUnVZi0YS2iuAhFTPsolrSCJbs6W64ho/j+UQWjsSwKRna/l3hcw2wsln27/Zyxq
	 2h0rFBNzBJsN/RRNnT9b4idwNU27BDA8M7DSWqT0=
Date: Tue, 08 Dec 2026 21:16:24 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	surenb@google.com,sj@kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,muchun.song@linux.dev,mhocko@kernel.org,
	hannes@cmpxchg.org,dev.jain@arm.com,brendan.jackman@linux.dev,
	harry@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>
Subject: [merged mm-hotfixes-stable] maintainers-add-myself-as-reviewer-for-the-page-allocator.patch removed from -mm tree
Message-Id: <20261209051625.5A09E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: MAINTAINERS: add Harry as reviewer for the page allocator
has been removed from the -mm tree.  Its filename was
     maintainers-add-myself-as-reviewer-for-the-page-allocator.patch

This patch was dropped because it was merged into the mm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Harry Yoo (Meta)" <harry@kernel.org>
Subject: MAINTAINERS: add Harry as reviewer for the page allocator
Date: Tue, 01 Dec 2026 16:04:18 +0000

Patch series "page_alloc,memcg: add myself as reviewer".

Looks like I have decent amount of interest (both personally, and at
work) and some grasp of the page allocator and the cgroup memory
controller.

Let me add myself as a reviewer to help reduce the burden of reviewing
them. I'm pretty sure I can't review everything as my capacity could
easily be saturated but guess I should to keep trying ;-)


This patch (of 2):

Add Harry to MEMORY MANAGEMENT - PAGE ALLOCATOR.

Link: https://lore.kernel.org/20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org
Link: https://patch.msgid.link/20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: SJ Park <sj@kernel.org>
Acked-by: Zi Yan <ziy@nvidia.com>
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Acked-by: Johannes Weiner <hannes@cmpxchg.org>
Acked-by: Dev Jain <dev.jain@arm.com>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Brendan Jackman <brendan.jackman@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>

 MAINTAINERS |    1 +
 1 file changed, 1 insertion(+)

--- a/MAINTAINERS~maintainers-add-myself-as-reviewer-for-the-page-allocator
+++ a/MAINTAINERS
@@ -17765,6 +17765,7 @@ R:	Suren Baghdasaryan <surenb@google.com
 R:	Michal Hocko <mhocko@suse.com>
 R:	Brendan Jackman <brendan.jackman@linux.dev>
 R:	Zi Yan <ziy@nvidia.com>
+R:	Harry Yoo <harry@kernel.org>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/page_alloc.git page_alloc/for-next
_

Patches currently in -mm which might be from harry@kernel.org are

mm-memcg-always-move-nr_pages-on-reparenting-for-all-zones.patch

