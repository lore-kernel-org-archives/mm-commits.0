Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248458;
	b=njrtf7QPl8b9PxKlgP7oE/SuQB71Esul1CSKC6G34Ybkmt6Uh2K+SL1TUrbyT2vSOMoa
	 wLb1+c/kzPUPEYxT+WH7z6k/ymcRBZfWLasgszWGrXcg+yxZejM0tU8pg7yHP1QDkFNkF
	 TQXs6Dz21N0p9u3ZnOD68EbiB2cuCnXB3qsNOVwkRZ+Cu7+AhrKttHjf0c4FgpE2z/H+R
	 ZNKzpr29PYJpzu2yjH4SGdxRu1/adHqDnffuBbC8KU8iYcuzyfavlpxGWdg3kxpiZFXBk
	 bi8bb6gS33eG6Vfqjq54f4FIxhlEAZec5kTFzo8dQSyBhp04x91SnU4NqIFd/NHkNnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248458;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=+jx8DXPWE0BPVoqNI+QWqS2sB97w7EC9TMtBnM/CZko=;
	b=EQX9Sph4NVq7GNs2DVDpMkGqFgB9QpBcjeGDOhgYw53Fbq96lfw7G5To/4yss841rg1T
	 +xPsY1NNz9ywvLE3n1M5lgtJzLEKBm/zhU9bVol3+WH8t7J0gnDhWh57SsDknzZDoJ8j8
	 8qMrIMhIu8oF46o0/pS/0U9QcMcIOxKWGXVJxG48qkBLC+nQCCz7lk94q5fEz2Uso+dAH
	 1Z/BGUXEto+CbQnYH/VuchhiwhSqe3lG+catzVqx7a0+0vtGrmDFYAxqom1V7WakrE+ET
	 kxhz4X8TABv7c9rpzl28DLG3QuPTo8+zw7N5IxeR+m8MoWXXTpkeFMVuFWg3Y1z49rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MGrgXfga;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD669606A322
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 21:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MGrgXfga
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7088A1F00893;
	Wed,  2 Dec 2026 21:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796248458;
	bh=+jx8DXPWE0BPVoqNI+QWqS2sB97w7EC9TMtBnM/CZko=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=MGrgXfga9Owooc/Q/fPdqYrSzE8rLV19Wr70bzrDXzqpV4ApP8lFYKStlhimO4f5R
	 45tJcogk4Tg78T9UXNKXJ7SojfLlNXPzWWUpL0LlR30puJuJFRYRyGj1hAq7fNWOPw
	 XqXtcCLaNthu+uFOsMmUgcah8OmkGi7oHl+CEHz8=
Date: Wed, 02 Dec 2026 13:54:18 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,vbabka@kernel.org,
	surenb@google.com,sj@kernel.org,shakeel.butt@linux.dev,
	roman.gushchin@linux.dev,muchun.song@linux.dev,mhocko@kernel.org,
	hannes@cmpxchg.org,brendan.jackman@linux.dev,harry@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
Subject: + maintainers-add-myself-as-reviewer-for-memcg.patch added to mm-hotfixes-unstable branch
Message-Id: <20261202215418.7088A1F00893@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: MAINTAINERS: add Harry as reviewer for memcg
has been added to the -mm mm-hotfixes-unstable branch.  Its filename is
     maintainers-add-myself-as-reviewer-for-memcg.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/maintainers-add-myself-as-reviewer-for-memcg.patch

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
Subject: MAINTAINERS: add Harry as reviewer for memcg
Date: Tue, 01 Dec 2026 16:04:19 +0000

Add Harry to CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)

Link: https://patch.msgid.link/20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Acked-by: SJ Park <sj@kernel.org>
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Brendan Jackman <brendan.jackman@linux.dev>
Cc: Zi Yan <ziy@nvidia.com>

 MAINTAINERS |    1 +
 1 file changed, 1 insertion(+)

--- a/MAINTAINERS~maintainers-add-myself-as-reviewer-for-memcg
+++ a/MAINTAINERS
@@ -6866,6 +6866,7 @@ M:	Michal Hocko <mhocko@kernel.org>
 M:	Roman Gushchin <roman.gushchin@linux.dev>
 M:	Shakeel Butt <shakeel.butt@linux.dev>
 R:	Muchun Song <muchun.song@linux.dev>
+R:	Harry Yoo <harry@kernel.org>
 L:	cgroups@vger.kernel.org
 L:	linux-mm@kvack.org
 S:	Maintained
_

Patches currently in -mm which might be from harry@kernel.org are

maintainers-add-myself-as-reviewer-for-the-page-allocator.patch
maintainers-add-myself-as-reviewer-for-memcg.patch

