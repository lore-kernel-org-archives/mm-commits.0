Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248456;
	b=ALsaNZDc1bMmbRZ7YZwcIvXYEcH7ptY2skd7AAa3pEnzLW1tAyZyqVr/G/kppAw2eAYa
	 wulcdWSGzJoybLmIVE6jw9KjT8gU4yQtZN28jIQfFrVXPvRjkO1nA+n0ZfQgrnBgAOjqw
	 FBEf3Hrff3KROkJB4xM9/kyRcm/Ewy6X2VPrgFnym4pWnMMFIKdNRKx8YqXure5e28tHM
	 aUpzHsfg800xUF8L1vW0xkJI5yaNZHbhHm8x9kXE7UgEq/3Bnym9f3R11X8I5yhvgpYB5
	 GY77cumK3I662G2IdQ20vnl27g3YYSfG9atvJ2UxNDiyoIkQSNvP4iBGcvvUkQMCd5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248456;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=rvcxcrEXQAog8wIAno5xU7fbGzzdSA15iWpRZOE/y4U=;
	b=yoOpdwXi7BdPy/8ak1gPE9ykuMGAPcllKa6cQExVYZy5JEpT6sg4K922Cx48lCjqc88m
	 pbPl4AazCE7pafeC4ISQ/qg9b4DoK2KBikpV7NlpECIpMcxuOIulyGnMSJg3tVjUi/qAB
	 V2bYME7c5/QRCYpaqpOGbZGK19sIq6k5G1pT9M3DdKPJ+MuLzrdSOVCyBSNCi7SXsRlll
	 7L1EFr6gEjT1ySn9lVFr8mMQcRqxG9ZDtyKa1z9sP5VBXqgql1JVqtWcF5WNAJg2SNklt
	 dexOWSokFQLaLpNFkI1/t6TJoADFg/4u003jt5io1+mDM5iNzJqxG0HjTuo4dTeNj7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Sn3EfLcz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89AB606A322
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 21:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Sn3EfLcz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48AA11F000C1;
	Wed,  2 Dec 2026 21:54:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796248456;
	bh=rvcxcrEXQAog8wIAno5xU7fbGzzdSA15iWpRZOE/y4U=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Sn3EfLczuY/2bX/aNciWuekBsKYGB3Vd5BAcKmKTpfrpikxr9AAU/hnj8Gf0ZRVjY
	 eoBIK2R7kZwfN0TpDZu/ap13O27Ejx8oPEsqOO9ALvhQv/OyobLMHAqLmqFPxA/UOL
	 uikGulebW+tYKg18prAbRIG8PsJkvNOnDdta43ag=
Date: Wed, 02 Dec 2026 13:54:15 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	surenb@google.com,sj@kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,muchun.song@linux.dev,mhocko@kernel.org,
	hannes@cmpxchg.org,brendan.jackman@linux.dev,harry@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>
Subject: + maintainers-add-myself-as-reviewer-for-the-page-allocator.patch added to mm-hotfixes-unstable branch
Message-Id: <20261202215416.48AA11F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: MAINTAINERS: add Harry as reviewer for the page allocator
has been added to the -mm mm-hotfixes-unstable branch.  Its filename is
     maintainers-add-myself-as-reviewer-for-the-page-allocator.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/maintainers-add-myself-as-reviewer-for-the-page-allocator.patch

This patch will later appear in the mm-hotfixes-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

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
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Brendan Jackman <brendan.jackman@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>

 MAINTAINERS |    1 +
 1 file changed, 1 insertion(+)

--- a/MAINTAINERS~maintainers-add-myself-as-reviewer-for-the-page-allocator
+++ a/MAINTAINERS
@@ -17763,6 +17763,7 @@ R:	Suren Baghdasaryan <surenb@google.com
 R:	Michal Hocko <mhocko@suse.com>
 R:	Brendan Jackman <brendan.jackman@linux.dev>
 R:	Zi Yan <ziy@nvidia.com>
+R:	Harry Yoo <harry@kernel.org>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/page_alloc.git page_alloc/for-next
_

Patches currently in -mm which might be from harry@kernel.org are

maintainers-add-myself-as-reviewer-for-the-page-allocator.patch
maintainers-add-myself-as-reviewer-for-memcg.patch

