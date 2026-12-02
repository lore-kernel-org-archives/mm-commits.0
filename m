Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184374;
	b=UgnJrL1HknzwmO75koQY7gCaCqDF05TIzH7SpGuTnPTNWvePlVtVbw6Tz2CgiWO3bePu
	 VT4LzO2nV3HzdTt+G6qFZwHQBNOwGzoJQ7awYNgBGcFWvKM/n35XYw3Fd7BpLA0VtIk2a
	 hvHtK2nMPtJNieXVLzwYnLsqjphiCBCJdNGEdMhrL3uvyRATqxfKEPrY22XrhhHeSQi6S
	 oYIVdqTm2Iqp+gsHgCi9z74XqBPEEsx3X8Sd2veCB6Ug9LkSKEJM3l887JtmWwEDbqTtj
	 +ad8WFeTAG/jt+M+90gk1aPmYRTl61q+G5jjD6U9oq2gP1Kze+HPFOLZl8FZKyf11ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184374;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Mw93TfQVeN2jcY7RyYkOvYCMsH4DejJ+TjB3vGB2f7g=;
	b=ReCmIPak6JtjXWioUMqjWdAZYrocusJSqqW0tHZfdov6xiA8txX9kDFwtV3B+dQnrMqW
	 DWDgAeh/TrKDElUxQg/aLK8VZXow0KsrzGV4/L1G+vU9LYWuIv4rvmu5isiVZiV0fFsrC
	 s5KSAqeXfu+XHcsEAcJ0COYBXtTSirLc04Y0RfwjYtcgXsUFUm0wisfv28m6yc1Zjz8Si
	 DP/NyV55Peuk6U2Y/9vlqSINUc7w5uHyeJt55kfyGCcUViZkqvbHXNnmnViT0B3l8KHJw
	 bQr0xrNe4ySnppE9Nybn17B9Ky5ERqudLrhOE8rEZD94Z7EEvcwpf9VUL4NLiXi21OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VqMmNgze;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C61606A31A
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 04:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VqMmNgze
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4379B1F00893;
	Wed,  2 Dec 2026 04:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796184373;
	bh=Mw93TfQVeN2jcY7RyYkOvYCMsH4DejJ+TjB3vGB2f7g=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=VqMmNgzeT0M4CaxbCMt/faFuv7SMXxdKTHvfhLYHCB2NKlSqdeRX2Kxpd/HDYRSDQ
	 vaQAHc5/0ztaF5GGn1gVCVwpzW9mJEp0uw6QIoqLIN0GxwFl3rYJq0MmQ1RtxCJgzo
	 R8YIgU/HP6TYlkJ2g5h6n0cdysroHuM50Xoyoa8Q=
Date: Tue, 01 Dec 2026 20:06:12 -0800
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
In-Reply-To: <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
References: <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
Subject: [merged selinux/dev] selinux-convert-vma-flag-tests-to-use-vma_flags_t.patch removed from -mm tree
Message-Id: <20261202040613.4379B1F00893@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selinux: convert VMA flag tests to use vma_flags_t
has been removed from the -mm tree.  Its filename was
     selinux-convert-vma-flag-tests-to-use-vma_flags_t.patch

This patch was dropped because it was merged into selinux/dev

------------------------------------------------------
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: selinux: convert VMA flag tests to use vma_flags_t
Date: Tue, 24 Nov 2026 17:08:00 +0000

Replace use of the legacy vm_flags_t flags with vma_flags_t values in the
SELinux mmap backing file and mprotect LSM hooks.

No functional change intended.

Link: https://patch.msgid.link/20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Paul Moore <paul@paul-moore.com>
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
Cc: James Morris <jmorris@namei.org>
Cc: Serge E. Hallyn <serge@hallyn.com>
Cc: Mimi Zohar <zohar@linux.ibm.com>
Cc: Roberto Sassu <roberto.sassu@huawei.com>
Cc: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Cc: Eric Snowberg <eric.snowberg@oracle.com>
Cc: Fan Wu <wufan@kernel.org>
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: Ondrej Mosnáček <omosnacek@gmail.com>

 security/selinux/hooks.c |   14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

--- a/security/selinux/hooks.c~selinux-convert-vma-flag-tests-to-use-vma_flags_t
+++ a/security/selinux/hooks.c
@@ -4208,16 +4208,16 @@ static int selinux_mmap_backing_file(str
 {
 	unsigned long prot = 0;
 
-	/* translate vma->vm_flags perms into PROT perms */
-	if (vma->vm_flags & VM_READ)
+	/* translate VMA flag perms into PROT perms */
+	if (vma_test(vma, VMA_READ_BIT))
 		prot |= PROT_READ;
-	if (vma->vm_flags & VM_WRITE)
+	if (vma_test(vma, VMA_WRITE_BIT))
 		prot |= PROT_WRITE;
-	if (vma->vm_flags & VM_EXEC)
+	if (vma_test(vma, VMA_EXEC_BIT))
 		prot |= PROT_EXEC;
 
 	return selinux_mmap_file_common(backing_file, prot,
-					vma->vm_flags & VM_SHARED,
+					vma_test(vma, VMA_SHARED_BIT),
 					true);
 }
 
@@ -4231,13 +4231,13 @@ static int selinux_file_mprotect(struct
 	u32 av;
 	const struct file *file = vma->vm_file;
 	bool backing_file;
-	bool shared = vma->vm_flags & VM_SHARED;
+	bool shared = vma_test(vma, VMA_SHARED_BIT);
 
 	/* check if we need to trigger the "backing files are awful" mode */
 	backing_file = file && (file->f_mode & FMODE_BACKING);
 
 	if (default_noexec &&
-	    (prot & PROT_EXEC) && !(vma->vm_flags & VM_EXEC)) {
+	    (prot & PROT_EXEC) && !vma_test(vma, VMA_EXEC_BIT)) {
 		/*
 		 * We don't use the vma_is_initial_heap() helper as it has
 		 * a history of problems and is currently broken on systems
_

Patches currently in -mm which might be from ljs@kernel.org are

mm-vma-predicate-vma_assert_stabilised-on-config_debug_vm.patch
mm-only-assert-mmap-locks-if-config_debug_vm-or-lockdep-is-set.patch
mm-only-assert-vma-locks-if-config_debug_vm-is-set.patch
mm-convert-warn_on_onces-to-vm_warn_on_once-in-vma-lock-code.patch
mm-madvise-zap-markers-from-guard-regions.patch
mm-mmap-free-gathered-pages-before-mmf_oom_skip.patch
percpu-fix-contig-hints-that-are-too-low.patch
percpu-search-the-whole-reserved-chunk.patch
xen-privcmd-convert-mmap-hook-to-mmap_prepare.patch
kvm-ppc-book3s-convert-spapr-tce-mmap-hook-to-mmap_prepare.patch
mshv_vtl-convert-mmap-hooks-to-mmap_prepare.patch
x86-sgx-convert-vepc-mmap-hook-to-mmap_prepare.patch
udf-convert-mmap-hook-to-mmap_prepare.patch
selinuxfs-convert-mmap-hooks-to-mmap_prepare.patch
xen-convert-xenstore-interface-mmap-hooks-to-mmap_prepare.patch
soc-aspeed-convert-lpc-and-p2a-control-mmap-hooks-to-mmap_prepare.patch
soc-qcom-rmtfs_mem-convert-mmap-hook-to-mmap_prepare.patch
tee-convert-shm-mmap-hook-to-mmap_prepare.patch
misc-bcm-vk-convert-mmap-hook-to-mmap_prepare.patch
ptp-vmclock-convert-mmap-hook-to-mmap_prepare.patch
vhost-vdpa-convert-mmap-hook-to-mmap_prepare.patch
mm-vma-error-out-on-invalid-bounds-in-unmapped_area_topdown.patch
mm-vma-lock-vmas-before-taking-mm_all_locks_mutex.patch
mm-filemap-convert-fault-and-readahead-logic-to-use-vma_flags_t.patch
mm-madvise-convert-madvise_vma_behavior-to-use-vma_flags_t.patch
mm-convert-miscellaneous-vma-flag-tests-to-use-vma_flags_t.patch
fs-proc-task_mmu-convert-vma-flag-tests-to-use-vma_flags_t.patch
fs-coredump-convert-vma_dump_size-to-use-vma_flags_t.patch
uprobes-convert-vma-flag-tests-to-use-vma_flags_t.patch
perf-convert-vma-flag-tests-to-use-vma_flags_t.patch
apparmor-convert-vma-flag-tests-to-use-vma_flags_t.patch
ima-convert-vma-flag-tests-to-use-vma_flags_t.patch
ipe-convert-vma-flag-tests-to-use-vma_flags_t.patch
coda-never-point-a-files-f_mapping-at-a-containers-mapping.patch
fs-proc-task_mmu-write-protect-only-with-ptrace-attach.patch

