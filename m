Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381637;
	b=f8pM+4cfWWNX27kPmWUYC/wpg88TR4txM3sjTmSTM31ZCvF4c1pCuqVdkf8ixixxn6nZ
	 7KyCme/goELnVKAdBSn0HFBifd1h4oeJMl9sYrvagf89w0kT5BaBEm7eViFuyVqIblfF5
	 FoL8uIZELGprMLOGQp3FWJb3PZHcABLnVCS8bAO7zdYcUe5uymnCkg6IjCxnsL6j8Na6N
	 kvmOm3ztHMFTIivENk4O4rhXnHWzpO/QuFYFMIOujrrNlVHT1fyMr+Xgr7wdw7Q2yRS2A
	 kC/fRQUwEqm5dz1ulRSpY35ctGZCev4uI/D1acQDHHDyBRrfLdNCeYFbDyuQ+YW+7WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381637;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=7Y2CdcKSbdVItlTq0mG89v1a4gHi/OeyvgSA7J4AbKQ=;
	b=lSF3vOqlEDdIExGx+1+/KSMYEIqoV/Q6HF6BYepLbxflXL0kqHoIhaZXUpCAgwHiMsBD
	 pr+jTefYjtPAjOKfqQDymGDSM1q0uji0KSxEgcTnWgxix2oY9Pp0WqmdWLbzPccMXpf3D
	 xSewi6t9TN3pK4lmxmtn67YoYxO+zoD5D0H8imsUx4YAIZCIpmV9+yr/+WuA4nqJDZWR8
	 ERMoimgCGi3lLh95xesQLjpA3HHTVkuCBf1Ab29iTiWnL/DFd70Q+r5oEN39GG3ntExMj
	 miWw4lAkBmewa7Qp5QmacvFkCDH/7gbQIkxLI60RMPS82drqlRJdKLCC3L81Ik11M1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="Fh/4t+A7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2571606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Fh/4t+A7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58C8A1F01567;
	Wed, 16 Dec 2026 00:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381637;
	bh=7Y2CdcKSbdVItlTq0mG89v1a4gHi/OeyvgSA7J4AbKQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Fh/4t+A7L2TmH8WcnYZRkZJqtZLhhB5FOcHcvW8RmN65xKW9/+xbD5mRdvzmDd7/1
	 2TTBoZvOT/Mr2Ev/jtJoFyrr18mLn4+0FpFjWqW2Bizf+H5AGkzePAtxEOgeU1Y3DU
	 yg9dkX43nyZMVVqumnTZF1f5wAaJjvbLkpczdNts=
Date: Tue, 15 Dec 2026 16:40:36 -0800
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
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-4-01225afefe67@kernel.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-4-01225afefe67@kernel.org>
Subject: [merged mm-stable] maintainers-remove-inactive-migration-reviewers.patch removed from -mm tree
Message-Id: <20261216004037.58C8A1F01567@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: MAINTAINERS: remove inactive migration reviewers
has been removed from the -mm tree.  Its filename was
     maintainers-remove-inactive-migration-reviewers.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: MAINTAINERS: remove inactive migration reviewers
Date: Mon, 14 Dec 2026 10:13:12 +0000

Over the past 12 months 282 series touched the migration entry, drawing
1,328 replies.

Byungchul Park - no replies.
Joshua Hahn - 5 replies.

Remove both as reviewers.

Link: https://patch.msgid.link/20261214-cleanup-inactive-mm-maintainers-v2-4-01225afefe67@kernel.org
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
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
Cc: Barry Song <baohua@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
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

--- a/MAINTAINERS~maintainers-remove-inactive-migration-reviewers
+++ a/MAINTAINERS
@@ -17656,8 +17656,6 @@ MEMORY MANAGEMENT - MIGRATION
 M:	David Hildenbrand <david@kernel.org>
 R:	Zi Yan <ziy@nvidia.com>
 R:	Matthew Brost <matthew.brost@intel.com>
-R:	Joshua Hahn <joshua.hahnjy@gmail.com>
-R:	Byungchul Park <byungchul@sk.com>
 R:	Gregory Price <gourry@gourry.net>
 R:	Ying Huang <ying.huang@linux.alibaba.com>
 R:	Alistair Popple <apopple@nvidia.com>
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-mlock-cap-mlock_count-at-1-for-batched-mlocks.patch
mm-madvise-dont-hold-zapped-pages-over-a-uffd-wait.patch
mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch

