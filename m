Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381640;
	b=VJtaRVSB2IsJf6I6pT2iZnf1YMPBSiLFTxyaNmYUGfDoNybMeaDZE6i/H0wbLJ02H9iv
	 NnpVUzI5ZKTwl8yn28Z+LXFbK7mDoB9Hwe9VC3m4UITKtBXAIZhXQBHFYTM/NahpT5/W6
	 GV+UuTKno64dC8XFuCJTBtiRKMUYfgw8fp6+B3pFycPbRB+fpTW1INdsJ+qjo531ItjC0
	 76B0TvY9XMV5shURavpgJCAz3rCAsRpjn2Wl9ntKAe7gTpxro30LwaHuo3p7vmpCBscof
	 q/YV/xABZM6QDwWFFhUqYy2IrbAT5Kywu5+Lc3JqqZSmtDyhd4uD6Q6eOIOzHUmlQTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381640;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=BqKUxPQsP/71YIGruT7aBWFpyPM2+ZuNSYsthGmrYZE=;
	b=v/JxCNc2h0qEFUHAq6W/n9uTcAUHZjrCE6jw35fi0s/2NvPq72T6u64oapG9kFtfuOg6
	 zsZHIuBNlTDpaKE1ZXLab8FT6Ms890i831Kqf5l3tmgPmAtdKBMyKyjshz1c4hO6Bir+3
	 YXC5cxeWDLjIMpessERfWFLL3UtdIRds8sHeewNI2jFqqbHlYYtVrsb4SH8GxVR8ccUGR
	 Zxvuq8L7mR84Huqk/0K74UpCxq+TlhjsPn7v7Np+2nak7i3Sgg46OI5mpRK87ZLqXuzeq
	 VZ6va0RWT4OeeP5FYDKZYICzOOS3OySSKsuLiF8J31nAqliR5t9oo2SpHYq02BWPt6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0CAppesO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C96606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0CAppesO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61A8D1F01562;
	Wed, 16 Dec 2026 00:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381640;
	bh=BqKUxPQsP/71YIGruT7aBWFpyPM2+ZuNSYsthGmrYZE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0CAppesOx48WNwrHsX6Ew5cYN6ExOwyAb53153vA9oe2rDmDfexTWJaHD/RdtFItK
	 IO7Y/EGVbdcBxUocyFFh5NeZutdLpYMikA064Z/HaICA35rJukAflJnpj8lv1odoZM
	 8e+wr6kdo01VEfPa+PQ3vnctqda9Zr2DDzUqDzqQ=
Date: Tue, 15 Dec 2026 16:40:40 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,yuanchu@google.com,
	youngjun.park@lge.com,yosry@kernel.org,ying.huang@linux.alibaba.com,
	xu.xin@linux.dev,weixugc@google.com,vbabka@kernel.org,usama.arif@linux.dev,
	tj@kernel.org,surenb@google.com,shakeel.butt@linux.dev,ryan.roberts@arm.com,
	rppt@kernel.org,roman.gushchin@linux.dev,rientjes@google.com,
	riel@surriel.com,qi.zheng@linux.dev,pratyush@kernel.org,pfalcato@suse.de,
	peterx@redhat.com,pasha.tatashin@soleen.com,nphamcs@gmail.com,
	nico.pache@linux.dev,nao.horiguchi@gmail.com,muchun.song@linux.dev,
	mhocko@kernel.org,matthew.brost@intel.com,linmiaohe@huawei.com,
	liam@infradead.org,lance.yang@linux.dev,kasong@tencent.com,kas@kernel.org,
	joshua.hahnjy@gmail.com,jhubbard@nvidia.com,jgg@ziepe.ca,jannh@google.com,
	harry@kernel.org,hao.li@linux.dev,hannes@cmpxchg.org,graf@amazon.com,
	gourry@gourry.net,dev.jain@arm.com,dennis@kernel.org,david@kernel.org,
	cl@gentwo.org,chrisl@kernel.org,chengming.zhou@linux.dev,byungchul@sk.com,
	baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,baohua@kernel.org,
	axelrasmussen@google.com,apopple@nvidia.com,ljs@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-5-01225afefe67@kernel.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-5-01225afefe67@kernel.org>
Subject: [merged mm-stable] maintainers-remove-inactive-mglru-reviewers.patch removed from -mm tree
Message-Id: <20261216004040.61A8D1F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: MAINTAINERS: remove inactive MGLRU reviewers
has been removed from the -mm tree.  Its filename was
     maintainers-remove-inactive-mglru-reviewers.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: MAINTAINERS: remove inactive MGLRU reviewers
Date: Mon, 14 Dec 2026 10:13:13 +0000

Over the past 12 months 651 series touched the MGLRU entry, drawing 2,756
replies.

Wei Xu - no replies.
Yuanchu Xie - 6 replies.

Remove both as reviewers.

Link: https://patch.msgid.link/20261214-cleanup-inactive-mm-maintainers-v2-5-01225afefe67@kernel.org
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Acked-by: Barry Song <baohua@kernel.org>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: John Hubbard <jhubbard@nvidia.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: Xu Xin <xu.xin@linux.dev>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Kairui Song <kasong@tencent.com>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Gregory Price <gourry@gourry.net>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: David Rientjes <rientjes@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>
Cc: Hao Li <hao.li@linux.dev>
Cc: Christoph Lameter <cl@gentwo.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Dennis Zhou <dennis@kernel.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Yosry Ahmed <yosry@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Jann Horn <jannh@google.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>

 MAINTAINERS |    2 --
 1 file changed, 2 deletions(-)

--- a/MAINTAINERS~maintainers-remove-inactive-mglru-reviewers
+++ a/MAINTAINERS
@@ -17635,8 +17635,6 @@ R:	Barry Song <baohua@kernel.org>
 R:	Qi Zheng <qi.zheng@linux.dev>
 R:	Shakeel Butt <shakeel.butt@linux.dev>
 R:	Axel Rasmussen <axelrasmussen@google.com>
-R:	Yuanchu Xie <yuanchu@google.com>
-R:	Wei Xu <weixugc@google.com>
 R:	Baoquan He <baoquan.he@linux.dev>
 R:	Baolin Wang <baolin.wang@linux.alibaba.com>
 L:	linux-mm@kvack.org
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-mlock-cap-mlock_count-at-1-for-batched-mlocks.patch
mm-madvise-dont-hold-zapped-pages-over-a-uffd-wait.patch
mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch

