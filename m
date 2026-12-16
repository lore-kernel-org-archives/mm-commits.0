Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381417;
	b=v+1eDkb7SQMv85Au6SYxE3amInqCKrLFuOZ0pbypCnODJOWQ3pG31w5FqqTpoUw91/0/
	 f+wGpZq370awGSEE2CH874G3PMd+jsbUua0MfCL5TWD844GIX6GnnZhopzdYcGQDpx5ps
	 m+UuwcPTcTutRqn/HAYlELZAuNumONwXhVfY8XOU3klkX9HQ/FmuN7t/G+ZWH/G8S22uW
	 IDfrI/T3NnfAzrLqgs1UP9HtAJ081TAXkYWW3rIWeXhhL3Wi2ca6Tj+ECQbmUqYwh4hfB
	 qi9jeHnUe8iuPW2suCf5NIltYmfdIjg6rSKyqSOJ2HN6vznV1HNCMLLKq5fis/FLc7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381417;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=1oPXp9N5zCnxpq0+DMtdiqFIDgAn6FUg9sNvtmTGNlI=;
	b=MMrg3ei/ba/DDa5NrJ2VPQ/V+hYZ4zuiAUrCbaVjwD7BnpPF5I6FkJ5TqqgDk6JuxfA3
	 FzinHFJdt3Rc9hinDko/lkVt5f+/6P6Y3/+IAu684qO2bcZNzPF+d1KaqkeCSOUGFToht
	 HdxRypHUnB6ozhRqjqRn0HQbOZi1MEjcIl1AL6A04eUyJGYJ+2NnsUloTYdtbdeKRFZ06
	 zvZ/8QooBrJL5tjOqbOGlblr/OysDMqxBSuDN6Gy4+AYCASUDv8Ty7sMVP2bLsv/IUAIC
	 DzJyAm81hQtz6ID946ihuVNI5NWke/a39CqkVXPrz+MubBWKORIoOFlQlt/EeBe+nbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tvExKO8O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B7F606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tvExKO8O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82D141F01562;
	Wed, 16 Dec 2026 00:36:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381417;
	bh=1oPXp9N5zCnxpq0+DMtdiqFIDgAn6FUg9sNvtmTGNlI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=tvExKO8O4eQ1dDh18kI2NcJIpVMYPO9EfMJX11QZh4EYSmEXM1bNqG9grBKn2fhSa
	 fCJdMAyQ1BOvw8p/x3n/GG9TBJUY40tARqBxpjbLCa2lBUcK9eaxMnb26vuQAm33BX
	 HQZ3l3B/GQkT0Ebh0SuO8DXxa2oMLZZzXieVu0jQ=
Date: Tue, 15 Dec 2026 16:36:57 -0800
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
In-Reply-To: <20261124-late-2026-vma-flags-v2-5-bf3fade93064@kernel.org>
References: <20261124-late-2026-vma-flags-v2-5-bf3fade93064@kernel.org>
Subject: [merged mm-stable] fs-coredump-convert-vma_dump_size-to-use-vma_flags_t.patch removed from -mm tree
Message-Id: <20261216003657.82D141F01562@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: fs/coredump: convert vma_dump_size() to use vma_flags_t
has been removed from the -mm tree.  Its filename was
     fs-coredump-convert-vma_dump_size-to-use-vma_flags_t.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: fs/coredump: convert vma_dump_size() to use vma_flags_t
Date: Tue, 24 Nov 2026 17:07:57 +0000

Replace use of the legacy vm_flags_t flags with vma_flags_t values when
determining how much of a VMA to dump.

The flags copied into struct core_vma_metadata remain legacy flags as they
are consumed by the binfmt handlers.

No functional change intended.

Link: https://patch.msgid.link/20261124-late-2026-vma-flags-v2-5-bf3fade93064@kernel.org
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Christian Brauner <brauner@kernel.org>
Reviewed-by: Barry Song <baohua@kernel.org>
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

 fs/coredump.c |   16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

--- a/fs/coredump.c~fs-coredump-convert-vma_dump_size-to-use-vma_flags_t
+++ a/fs/coredump.c
@@ -1837,15 +1837,15 @@ static unsigned long vma_dump_size(struc
 	if (always_dump_vma(vma))
 		goto whole;
 
-	if (vma->vm_flags & VM_DONTDUMP)
+	if (vma_test(vma, VMA_DONTDUMP_BIT))
 		return 0;
 
 	/* support for DAX */
 	if (vma_is_dax(vma)) {
-		if ((vma->vm_flags & VM_SHARED) &&
+		if (vma_test(vma, VMA_SHARED_BIT) &&
 		    COREDUMP_MEMORY_TYPE_INCLUDE(memory_types, DAX_SHARED))
 			goto whole;
-		if (!(vma->vm_flags & VM_SHARED) &&
+		if (!vma_test(vma, VMA_SHARED_BIT) &&
 		    COREDUMP_MEMORY_TYPE_INCLUDE(memory_types, DAX_PRIVATE))
 			goto whole;
 		return 0;
@@ -1853,21 +1853,21 @@ static unsigned long vma_dump_size(struc
 
 	/* Hugetlb memory check */
 	if (vma_is_hugetlb(vma)) {
-		if ((vma->vm_flags & VM_SHARED) &&
+		if (vma_test(vma, VMA_SHARED_BIT) &&
 		    COREDUMP_MEMORY_TYPE_INCLUDE(memory_types, HUGETLB_SHARED))
 			goto whole;
-		if (!(vma->vm_flags & VM_SHARED) &&
+		if (!vma_test(vma, VMA_SHARED_BIT) &&
 		    COREDUMP_MEMORY_TYPE_INCLUDE(memory_types, HUGETLB_PRIVATE))
 			goto whole;
 		return 0;
 	}
 
 	/* Do not dump I/O mapped devices or special mappings */
-	if (vma->vm_flags & VM_IO)
+	if (vma_test(vma, VMA_IO_BIT))
 		return 0;
 
 	/* By default, dump shared memory if mapped from an anonymous file. */
-	if (vma->vm_flags & VM_SHARED) {
+	if (vma_test(vma, VMA_SHARED_BIT)) {
 		if (file_inode(vma->vm_file)->i_nlink == 0 ?
 			    COREDUMP_MEMORY_TYPE_INCLUDE(memory_types, ANON_SHARED) :
 			    COREDUMP_MEMORY_TYPE_INCLUDE(memory_types, FILE_SHARED))
@@ -1890,7 +1890,7 @@ static unsigned long vma_dump_size(struc
 	 * dump the first page to aid in determining what was mapped here.
 	 */
 	if (COREDUMP_MEMORY_TYPE_INCLUDE(memory_types, ELF_HEADERS) &&
-	    vma->vm_pgoff == 0 && (vma->vm_flags & VM_READ)) {
+	    vma->vm_pgoff == 0 && vma_test(vma, VMA_READ_BIT)) {
 		if ((READ_ONCE(file_inode(vma->vm_file)->i_mode) & 0111) != 0)
 			return PAGE_SIZE;
 
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-mlock-cap-mlock_count-at-1-for-batched-mlocks.patch
mm-madvise-dont-hold-zapped-pages-over-a-uffd-wait.patch
mm-mincore-use-correct-swap-entry-for-large-swapped-out-shmem-folios.patch

