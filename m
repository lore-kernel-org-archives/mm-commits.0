Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381462;
	b=UsMXJgJ0RpXnrwo7pabiTEyj2CMtF+yzyiBpvTnfN4vz4IGKKCR6uXyQ3Rc1zSq/QM9v
	 9bWvcbNqmqN1kUBsuOkhyzWoUKps1xNajfAerqwHfBMMx6dSif4tQlOKymtg5AchtUP5U
	 +snH765TeETPl3L9r/37qSys71/rJS9oSI5uufLKuSXLO60JnW06oSWeA09tl8w7FcR3a
	 pgQMYeEyDrbQ2uIy6NEg4hVgzb/WYzlBZI5IKyqIOXIIXhIaLPgwCUHE9/qhOkUzMDGUp
	 yJmH1OvfNPpI4J8Gz2PD6ozMxi2K3GGoAF85zCfNpq5/mUQOKyP23deXz98AvIEUWgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381462;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=hIUu+/V8y7o6W0nkQ5Tqc+1VYzZ2EmK49mnOiAfzFRY=;
	b=CLV5hLqVk2ovK1rGkteeSm341SMXGYvgB9KckOklD2PfZVjJbpho3+UvFCk7SKElLuZS
	 gJo04H4qe3g0UkwPCcih3Uds2KsBnqmnMR670wAsUdyMRGFYq5q1haalPyOUqOaJhXd8q
	 /sqUZwZPBv3bg0F2K/miP5LUoeklYUxdjVhmAF57cPXaDUeQg9FVKZWy7zGuvpKJeaojS
	 8qzd5s7sLK62fWBjBeb/ZHGzSYGIvLqSrSMv0oxlzZLIjBYq9jsw1C7J8JTTi8ThE9g2e
	 hRese4ELZiB+9AFo96L5EPjUoSNR0Ag8YZyE8rny08VxEuWYwwHQgI11JbOnoPRe4Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=IKIE9GdH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F6FA606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=IKIE9GdH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C3BF1F00936;
	Wed, 16 Dec 2026 00:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381462;
	bh=hIUu+/V8y7o6W0nkQ5Tqc+1VYzZ2EmK49mnOiAfzFRY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=IKIE9GdHoCHZOYy+ozjCM5v6dvB6evG/jIT3fqshPPQpoTN7pXar02VX+okDp0aIQ
	 Xth5WAr6v0aCE4y4czZIZhBeaH7Ls/c8h6AsU788bjswE3mLHPJFDlX9o97v4KwShS
	 QJgJble0g1iexB6UNOXcRyn9kgGbWqYJG+Mw4+cI=
Date: Tue, 15 Dec 2026 16:37:41 -0800
To: mm-commits@vger.kernel.org,ziy@nvidia.com,ying.huang@linux.alibaba.com,
	vivek.kasireddy@intel.com,vbabka@kernel.org,surenb@google.com,
	skhan@linuxfoundation.org,shy828301@gmail.com,shakeel.butt@linux.dev,
	sashal@kernel.org,rppt@kernel.org,rostedt@goodmis.org,
	roman.gushchin@linux.dev,ritesh.list@gmail.com,rientjes@google.com,
	riel@surriel.com,rdunlap@infradead.org,rakie.kim@sk.com,pfalcato@suse.de,
	peterx@redhat.com,osalvador@kernel.org,nao.horiguchi@gmail.com,
	muchun.song@linux.dev,mhocko@suse.com,mgorman@suse.de,
	matthew.brost@intel.com,mason@kernel.org,ljs@kernel.org,lihongfu@kylinos.cn,
	lihongbo22@huawei.com,liam@infradead.org,lance.yang@linux.dev,
	kraxel@redhat.com,kas@kernel.org,jthoughton@google.com,
	joshua.hahnjy@gmail.com,joern@lazybastard.org,jinmengzhou22@gmail.com,
	jiaqiyan@google.com,jgg@ziepe.ca,jannh@google.com,hughd@google.com,
	harry@kernel.org,hannes@cmpxchg.org,guillaume@morinfr.org,gourry@gourry.net,
	dave@stgolabs.net,corbet@lwn.net,byungchul@sk.com,brauner@kernel.org,
	baolin.wang@linux.alibaba.com,baohua@kernel.org,azpijr@gmail.com,
	axelrasmussen@google.com,apw@canonical.com,apopple@nvidia.com,
	aneesh.kumar@kernel.org,almasrymina@google.com,ak@linux.intel.com,
	airlied@redhat.com,aarcange@redhat.com,david@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-10-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-10-c58829b0625c@kernel.org>
Subject: [merged mm-stable] mm-hugetlb_cma-reset-hugetlb_cma_size-if-the-arch-doesnt-support-it.patch removed from -mm tree
Message-Id: <20261216003742.1C3BF1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hugetlb_cma: reset hugetlb_cma_size if the arch doesn't support it
has been removed from the -mm tree.  Its filename was
     mm-hugetlb_cma-reset-hugetlb_cma_size-if-the-arch-doesnt-support-it.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "David Hildenbrand (Arm)" <david@kernel.org>
Subject: mm/hugetlb_cma: reset hugetlb_cma_size if the arch doesn't support it
Date: Tue, 08 Dec 2026 15:50:02 +0100

With hugetlb_cma=, hugetlb_cma_reserve() reserves CMA areas for gigantic
huge pages. If it ends up not reserving anything, it sets
hugetlb_cma_size to 0, as it is the signal to the rest of hugetlb that
the hugetlb CMA area exists.

However, if the architecture does not support hugetlb CMA,
hugetlb_cma_reserve() only warns and returns, but leaves
hugetlb_cma_size as set by the command line.

Consequently, we skip the boot-time allocation of gigantic huge pages,
which matters on architectures where gigantic huge pages are allocated at
boot, like powerpc with the hash MMU in an LPAR, where the firmware
provides 16G pages. Further, we disable demotion of small huge pages and
don't clear hugetlb_cma_only, so gigantic huge pages cannot be allocated
at all.

This only affects architectures with gigantic huge pages but without
hugetlb CMA support, such as sparc64, sh, or powerpc with the hash MMU in
an LPAR.

The fix is trivial, so let's just reset hugetlb_cma_size like we do on
the other paths that don't reserve anything.

This has low urgency, as it requires passing hugetlb_cma= on one of these
architectures. No need to CC stable.

Link: https://patch.msgid.link/20261208-hugetlb_fixes_2-v3-10-c58829b0625c@kernel.org
Fixes: dbda8feadfa4 ("mm/hugetlb: avoid hardcoding while checking if cma is enabled")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Cc: Hongfu Li <lihongfu@kylinos.cn>
Cc: Jinmeng Zhou <jinmengzhou22@gmail.com>
Cc: Mina Almasry <almasrymina@google.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Vivek Kasireddy <vivek.kasireddy@intel.com>
Cc: Mel Gorman <mgorman@suse.de>
Cc: Hugh Dickins <hughd@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Dave Airlie <airlied@redhat.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Jann Horn <jannh@google.com>
Cc: Guillaume Morin <guillaume@morinfr.org>
Cc: Yang Shi <shy828301@gmail.com>
Cc: James Houghton <jthoughton@google.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Harry Yoo <harry@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: Sasha Levin <sashal@kernel.org>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Hongbo Li <lihongbo22@huawei.com>
Cc: Gregory Price <gourry@gourry.net>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Rakie Kim <rakie.kim@sk.com>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Andi Kleen <ak@linux.intel.com>
Cc: David Rientjes <rientjes@google.com>
Cc: Joern Engel <joern@lazybastard.org>
Cc: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
Cc: Gerd Hoffmann <kraxel@redhat.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Chris Mason <mason@kernel.org>
Cc: Jiaqi Yan <jiaqiyan@google.com>

 mm/hugetlb_cma.c |    1 +
 1 file changed, 1 insertion(+)

--- a/mm/hugetlb_cma.c~mm-hugetlb_cma-reset-hugetlb_cma_size-if-the-arch-doesnt-support-it
+++ a/mm/hugetlb_cma.c
@@ -249,6 +249,7 @@ void __init hugetlb_cma_reserve(void)
 	order = arch_hugetlb_cma_order();
 	if (!order) {
 		pr_warn("hugetlb_cma: the option isn't supported by current arch\n");
+		hugetlb_cma_size = 0;
 		return;
 	}
 
_

Patches currently in -mm which might be from david@kernel.org are


