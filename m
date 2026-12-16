Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381423;
	b=07aqKluOQcEN7CbSCo/o0eMWoElRggcomK++fxGYb9O0YeXH0/ukB0DCrv8NvjtDN4MO
	 DD9eEqwj4GgTvVX841WzSqZW8N8znx9bEGPEpv8Lgw39Z3bWXhP/av8JB7wUAHt4LyHjB
	 QT7k4PnPROd24gXInfGSQCcOxAnJ0/k3gLXGtlIvuQsFx7ukBJHvR4lMu+09VkkvwGpVd
	 o/gOtzcIWfvvSuX9zlYC697ljthgfEBRHt+BPYwpdtedQU7XoZNkr7g22vKPiL1ntOMSa
	 M5NAv+bXFmM3gOneJpXwODrX3n6MjMT68sqSy/ApXZEGaJWQ+Ts1LC/dI7dPsrThEcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381423;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=MtyVQPz/gQpleT9Odw9MXDQYGPxMkkoNb4lKbiWL2Gk=;
	b=lkKz4CzPf7wjHL2cs+YRzJtVUVf5+EZzlHmyc7XYWbHk3SpWnOoFXk5DhOfC+hlW2PRl
	 8s1sGvybScRmMBaEK54cG50ANNhqy7epWZAcuLuC7RtYOwu2RG5OQbbFVH6L6D1LG7VHK
	 m6vg5JGAdqFgWcbbUf7j6aG2+Y1y+EEc9VDCl2uLZLn7sPvafeM0LJBloDXqA67t10l2A
	 8K4pKOOpi3Mi72x+CqgVicUWbHL9HNupA+DRwZyzhAef7zjb5KOI2wF60M/2Qt7JVpN2c
	 nhJPwyQle87IDVbk6J3mAdTY/wZ9RIKErnSk4wjwK/XlhGuKVpsW4a7frwG9cLRtu4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vQz8rHJm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CE8606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=vQz8rHJm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A78681F00936;
	Wed, 16 Dec 2026 00:37:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381422;
	bh=MtyVQPz/gQpleT9Odw9MXDQYGPxMkkoNb4lKbiWL2Gk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=vQz8rHJm7y5AS7bOvZkZhEHyUqYBth2argNROI5gBLNN9JNzw0zFfZ+LcIDbWIW90
	 i+/mh9CovTPgF/9dTt+xKlR2iHsjGIoXJQ5grjUq8/ciyMgFQia2w5tRjrOLGB4kYe
	 3B3V2azhNvIo58SmglE0U3x8HFkER5yTztaxvF1Y=
Date: Tue, 15 Dec 2026 16:37:02 -0800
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
In-Reply-To: <20261124-late-2026-vma-flags-v2-9-bf3fade93064@kernel.org>
References: <20261124-late-2026-vma-flags-v2-9-bf3fade93064@kernel.org>
Subject: [merged mm-stable] apparmor-convert-vma-flag-tests-to-use-vma_flags_t.patch removed from -mm tree
Message-Id: <20261216003702.A78681F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: apparmor: convert VMA flag tests to use vma_flags_t
has been removed from the -mm tree.  Its filename was
     apparmor-convert-vma-flag-tests-to-use-vma_flags_t.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: apparmor: convert VMA flag tests to use vma_flags_t
Date: Tue, 24 Nov 2026 17:08:01 +0000

Replace use of the legacy vm_flags_t flags with vma_flags_t values in the
AppArmor mprotect LSM hook.

No functional change intended.

Link: https://patch.msgid.link/20261124-late-2026-vma-flags-v2-9-bf3fade93064@kernel.org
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

 security/apparmor/lsm.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/security/apparmor/lsm.c~apparmor-convert-vma-flag-tests-to-use-vma_flags_t
+++ a/security/apparmor/lsm.c
@@ -591,7 +591,7 @@ static int apparmor_file_mprotect(struct
 				  unsigned long reqprot, unsigned long prot)
 {
 	return common_mmap(OP_FMPROT, vma->vm_file, prot,
-			   !(vma->vm_flags & VM_SHARED) ? MAP_PRIVATE : 0);
+			   !vma_test(vma, VMA_SHARED_BIT) ? MAP_PRIVATE : 0);
 }
 
 #ifdef CONFIG_IO_URING
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-mlock-cap-mlock_count-at-1-for-batched-mlocks.patch
mm-madvise-dont-hold-zapped-pages-over-a-uffd-wait.patch
mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch

