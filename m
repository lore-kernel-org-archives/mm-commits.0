Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381420;
	b=sjmeM9Q/APFE6k8kHm9KNep8+yxPvHn98sSyuBYVqiR3Ib17PLLeQp3ucwRKtOzOpw1o
	 zX/gCeQkoXa0RJVwEX/ji8wrnus9dmWSaU+IRrxY+sJL48WKgzbfJqRVVONB951+Qu3Zd
	 gKig8MKmli/nSS09wmjElGCOsXUHPMKew3A56JTvMxvmE1FILgyqKMOBMQ345PUbcaBnK
	 WxMmJTOm0Zu1DtxoIL8WjJD7iaFxMpWa3sasDONzV4CHpFNSdOO8F4k0DKs4xKzNMFz3T
	 9Mwx8mfRra6yg/GvdCji0uAHuLEBQzEoV4gGs0hS7ts5xZDzHl2AN+z8UFfz1Z6o/bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381420;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=hMNem6+3w8ulXIOI+Q3tVe25hRD2sFJDxTTcpAxzVT4=;
	b=AxfH1btEiC7dRpHV8j0pdL1WCoXUZ2YEr9JFsnvh9YHg7ci6HLlj316F90jNjtLvjuxl
	 X7UXj66uXmTfHj1zDZJuT9EZjvgT8CyShWvmDC5/MORHhy8UIT+4849dgN197SDWCrT+3
	 lfU0F+fOj6H1p+505qNHcssPl97KGTLXlYywVKxcukgif5sE7gAOxoGyQCITZ6L6RA28A
	 9E0QJCIL42CeLrQILO6wlK694/VRCI8T2jD93vNEIZqbsBq/s7q2grJqk6G7SDSMI74/6
	 z9ul5ucaU9+vkxTIGynqLKoYmq+vLzNdwrQfEAkXYcXb7A2tRyEYHpJAZaz8Mt1NJCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EUX5Y1WM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B41606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=EUX5Y1WM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C7601F00936;
	Wed, 16 Dec 2026 00:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381419;
	bh=hMNem6+3w8ulXIOI+Q3tVe25hRD2sFJDxTTcpAxzVT4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=EUX5Y1WM0vkohUct5EjJBAv5hGbS+k5+nnndLbOY+9lzaE6MokccDVwehFa28tDjt
	 KfncwvGoWVcODBDt6BwpxsrosZeXjhF4WPmGh7LbK+2LweBLURQfaswRAZD+K9mNs0
	 qZszoLQUhNbScTjdg8/QVU4uqYSgOokPcga6iiqk=
Date: Tue, 15 Dec 2026 16:36:58 -0800
To: mm-commits@vger.kernel.org,zohar@linux.ibm.com,ziy@nvidia.com,
	yuanchu@google.com,ying.huang@linux.alibaba.com,xu.xin@linux.dev,
	wufan@kernel.org,willy@infradead.org,weixugc@google.com,
	viro@zeniv.linux.org.uk,vbabka@kernel.org,usama.arif@linux.dev,
	surenb@google.com,stephen.smalley.work@gmail.com,sshegde@linux.ibm.com,
	sj@kernel.org,shakeel.butt@linux.dev,serge@hallyn.com,ryan.roberts@arm.com,
	rppt@kernel.org,roberto.sassu@huawei.com,ritesh.list@gmail.com,
	rientjes@google.com,riel@surriel.com,rakie.kim@sk.com,qi.zheng@linux.dev,
	pfalcato@suse.de,peterz@infradead.org,peterx@redhat.com,paul@paul-moore.com,
	omosnacek@gmail.com,oleg@redhat.com,npiggin@gmail.com,nico.pache@linux.dev,
	namhyung@kernel.org,mpe@ellerman.id.au,mingo@redhat.com,mhocko@suse.com,
	mhiramat@kernel.org,matthew.brost@intel.com,mark.rutland@arm.com,
	maddy@linux.ibm.com,liam@infradead.org,leon@kernel.org,lance.yang@linux.dev,
	kasong@tencent.com,kas@kernel.org,joshua.hahnjy@gmail.com,jolsa@kernel.org,
	john.johansen@canonical.com,jmorris@namei.org,jhubbard@nvidia.com,
	jgg@ziepe.ca,jannh@google.com,james.clark@linaro.org,jack@suse.cz,
	irogers@google.com,harry@kernel.org,gourry@gourry.net,
	georgia.garcia@canonical.com,eric.snowberg@oracle.com,
	dmitry.kasatkin@gmail.com,dev.jain@arm.com,david@kernel.org,
	chleroy@kernel.org,chengming.zhou@linux.dev,byungchul@sk.com,
	brauner@kernel.org,baoquan.he@linux.dev,baolin.wang@linux.alibaba.com,
	baohua@kernel.org,axelrasmussen@google.com,apopple@nvidia.com,
	alexander.shishkin@linux.intel.com,adrian.hunter@intel.com,acme@kernel.org,
	ljs@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124-late-2026-vma-flags-v2-6-bf3fade93064@kernel.org>
References: <20261124-late-2026-vma-flags-v2-6-bf3fade93064@kernel.org>
Subject: [merged mm-stable] uprobes-convert-vma-flag-tests-to-use-vma_flags_t.patch removed from -mm tree
Message-Id: <20261216003659.3C7601F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: uprobes: convert VMA flag tests to use vma_flags_t
has been removed from the -mm tree.  Its filename was
     uprobes-convert-vma-flag-tests-to-use-vma_flags_t.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: uprobes: convert VMA flag tests to use vma_flags_t
Date: Tue, 24 Nov 2026 17:07:58 +0000

Replace use of the legacy vm_flags_t flags with vma_flags_t values in the
uprobes VMA validity checks.

No functional change intended.

Link: https://patch.msgid.link/20261124-late-2026-vma-flags-v2-6-bf3fade93064@kernel.org
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: John Hubbard <jhubbard@nvidia.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Jan Kara <jack@suse.cz>
Cc: Rik van Riel <riel@surriel.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Gregory Price <gourry@gourry.net>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Xu Xin <xu.xin@linux.dev>
Cc: Chengming Zhou <chengming.zhou@linux.dev>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: Kairui Song <kasong@tencent.com>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: SJ Park <sj@kernel.org>
Cc: Rakie Kim <rakie.kim@sk.com>
Cc: David Rientjes <rientjes@google.com>
Cc: Al Viro <viro@zeniv.linux.org.uk>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Jiri Olsa <jolsa@kernel.org>
Cc: Ian Rogers <irogers@google.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>
Cc: James Clark <james.clark@linaro.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>
Cc: John Johansen <john.johansen@canonical.com>
Cc: Georgia Garcia <georgia.garcia@canonical.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: James Morris <jmorris@namei.org>
Cc: Serge E. Hallyn <serge@hallyn.com>
Cc: Mimi Zohar <zohar@linux.ibm.com>
Cc: Roberto Sassu <roberto.sassu@huawei.com>
Cc: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Cc: Eric Snowberg <eric.snowberg@oracle.com>
Cc: Fan Wu <wufan@kernel.org>
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: Ondrej Mosnáček <omosnacek@gmail.com>

 kernel/events/uprobes.c |   12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

--- a/kernel/events/uprobes.c~uprobes-convert-vma-flag-tests-to-use-vma_flags_t
+++ a/kernel/events/uprobes.c
@@ -134,12 +134,14 @@ static void uprobe_warn(struct task_stru
  */
 static bool valid_vma(struct vm_area_struct *vma, bool is_register)
 {
-	vm_flags_t flags = VM_HUGETLB | VM_MAYEXEC | VM_MAYSHARE;
+	vma_flags_t forbidden = mk_vma_flags(VMA_HUGETLB_BIT,
+					     VMA_MAYSHARE_BIT);
 
 	if (is_register)
-		flags |= VM_WRITE;
+		vma_flags_set(&forbidden, VMA_WRITE_BIT);
 
-	return vma->vm_file && (vma->vm_flags & flags) == VM_MAYEXEC;
+	return vma->vm_file && vma_test(vma, VMA_MAYEXEC_BIT) &&
+		!vma_test_any_mask(vma, forbidden);
 }
 
 static unsigned long offset_to_vaddr(struct vm_area_struct *vma, loff_t offset)
@@ -286,7 +288,7 @@ static bool valid_ref_ctr_vma(struct upr
 	return uprobe->ref_ctr_offset &&
 		vma->vm_file &&
 		file_inode(vma->vm_file) == uprobe->inode &&
-		(vma->vm_flags & (VM_WRITE|VM_SHARED)) == VM_WRITE &&
+		vma_test(vma, VMA_WRITE_BIT) && !vma_test(vma, VMA_SHARED_BIT) &&
 		vma->vm_start <= vaddr &&
 		vma->vm_end > vaddr;
 }
@@ -1607,7 +1609,7 @@ int uprobe_mmap(struct vm_area_struct *v
 		return 0;
 
 	if (vma->vm_file &&
-	    (vma->vm_flags & (VM_WRITE|VM_SHARED)) == VM_WRITE &&
+	    vma_test(vma, VMA_WRITE_BIT) && !vma_test(vma, VMA_SHARED_BIT) &&
 	    mm_flags_test(MMF_HAS_UPROBES, vma->vm_mm))
 		delayed_ref_ctr_inc(vma);
 
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-mlock-cap-mlock_count-at-1-for-batched-mlocks.patch
mm-madvise-dont-hold-zapped-pages-over-a-uffd-wait.patch
mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch

