Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942348;
	b=epayFUDvQsqDQsOd5GKtENfI/xUuDNce8KPFy/y1Cq6cawBn8t6gYN3DtrbZrs+53ACo
	 0/z4TGnGwcpUbOfXeHQOM0uXNjBNbFItEtyDwc77xDNXRswQ9pPzWt7aTDjrAXz0idh45
	 +TzuasNpkAtipPtolDMq4dXwsgQUOqFGjju8M+e4RyqFoeVqofi7eyu31jCCSmmZk/jOz
	 Zjv6AHw4OvnCYfRVLe9cVZkwKPvcw5FhN+wUry5FGpWUj3BBATGE4Cs5pJDo0s33cjToF
	 yZhhS95AGIbQ1s86rfoFcBfCXz/Th5aIxHlhinPTf7oXfbvoryoxlKUZAYnN2lME0cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942348;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=7VKwVF/hEsn8U/7r+TtKPNBYQ/zQMxY4TppGtpwRPZc=;
	b=buxvi+9OgK62xNu6PVHnyO3Iq0PQPobU+X3/BRr7vTVndalJSGzrZA5cCevSCnAPWP5E
	 sgL3Qo1fzAuTk9Bs0gHag7ksXQWvRvZx8cJdI31QBRwOhcGhVpjjGLLdZjALceyHq1kKp
	 1etsz0dORTP7DLbQSE7aTvweOgoK6CmT43+fkUcXwXgr7CY+Pc4jtJJDABXaBvxdpH5MC
	 y4pZf2QcXQijNWehcz6tpGPoKEpnW79hFlei/Kq+3lfLdw+IfNUi2n9N/Hpi4HM8tW1NZ
	 aC0Ly9S9hZc4By+ZdHLHvUi2CpW9IcAV7wrP+HgFf7zkBZnUgUAc7ui19uLoluDtWCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bo58uBmR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6687606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bo58uBmR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DD171F00936;
	Thu, 10 Dec 2026 22:39:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942347;
	bh=7VKwVF/hEsn8U/7r+TtKPNBYQ/zQMxY4TppGtpwRPZc=;
	h=Date:To:From:Subject;
	b=bo58uBmRs3ffBMDGDKyMAIM67wZWT49D41nlS7DH9tdAzErvIaDUOPKlp05RHOK7v
	 6kQ1PbFxf3vIHsuH+SEhDiA+xYXCQFr3Wcq24noG18XhXOrj6fD77hb8/QOh9wN8rc
	 y+79qeopGFZJAzcGOAq2kXEDqAmj8uslgDOQrBcs=
Date: Thu, 10 Dec 2026 14:39:07 -0800
To: mm-commits@vger.kernel.org,zenghui.yu@linux.dev,vbabka@kernel.org,
	surenb@google.com,rppt@kernel.org,peterx@redhat.com,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,david@kernel.org,audra@redhat.com,
	jocolema@redhat.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] selftests-mm-allocate-nr_pages-based-on-pmd-size-for-uffd-pmd_move-tests.patch removed from -mm tree
Message-Id: <20261210223907.7DD171F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: allocate nr_pages based on pmd size for uffd pmd_move tests
has been removed from the -mm tree.  Its filename was
     selftests-mm-allocate-nr_pages-based-on-pmd-size-for-uffd-pmd_move-tests.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "John J. Coleman" <jocolema@redhat.com>
Subject: selftests/mm: allocate nr_pages based on pmd size for uffd pmd_move tests
Date: Thu, 12 Nov 2026 21:00:45 -0700

When executing the uffd-unit-test, the "move-pmd on anon" test will fail
on aarch64+64k with a segmentation fault because the initial allocated
memory region is too small.  This only happens with the move-pmd* tests
because the architecture base page size is still utilized even though the
memory region is specific to the size indicated by the pmd.

Patch 9f5c2aec3388 ("selftests/mm: fix uffd move-pmd test crash on 64K
base page systems") implements an initial fix to the segmentation fault by
skipping the test if the allocated memory region is not large enough for
the number of pages x page size requested.  Since this will skip over the
aarch64+64k pmd tests, this patch is intended to resolve the problem with
64k pages by pre-allocating the memory region with 2x the pmd page size
(for area_src and area_dst) for only the move_pmd tests by using the
uffd_test_case_ops pre_alloc hook.

[akpm@linux-foundation.org: retain move-pmd coverage and verify huge PMDs]
[akpm@linux-foundation.org: s/read_pmd_pagesize/pmd_size/]
Link: https://lore.kernel.org/20261113040045.1439391-1-jocolema@redhat.com
Link: https://lore.kernel.org/all/20261103202049.499206-1-jocolema@redhat.com
Fixes: a2bf6a9ca805 ("selftests/mm: add UFFDIO_MOVE ioctl test")
Signed-off-by: John J. Coleman <jocolema@redhat.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Zenghui Yu (Huawei) <zenghui.yu@linux.dev>
  Link: https://lore.kernel.org/38118330-5cd6-4f32-9098-a3d07cc7b3cf@linux.dev
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Peter Xu <peterx@redhat.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Audra Mitchell <audra@redhat.com>

 tools/testing/selftests/mm/uffd-unit-tests.c |   38 +++++++++++++++++
 1 file changed, 38 insertions(+)

--- a/tools/testing/selftests/mm/uffd-unit-tests.c~selftests-mm-allocate-nr_pages-based-on-pmd-size-for-uffd-pmd_move-tests
+++ a/tools/testing/selftests/mm/uffd-unit-tests.c
@@ -2124,8 +2124,28 @@ static void uffd_move_test(uffd_global_t
 	uffd_move_test_common(gopts, targs, gopts->page_size, uffd_move_handle_fault);
 }
 
+/*
+ * A PMD-sized UFFDIO_MOVE can also move PTEs. Make sure these tests
+ * start with a huge PMD, rather than passing through the PTE path.
+ */
+static bool uffd_move_pmd_ready(uffd_global_test_opts_t *gopts)
+{
+	unsigned long pmd_size = pmd_psize();
+	char *src = ALIGN_UP(gopts->area_src, pmd_size);
+
+	if (madvise(src, pmd_size, MADV_COLLAPSE) ||
+	    !check_huge_anon(src, pmd_size, 1, pmd_size)) {
+		uffd_test_skip("could not obtain a huge PMD for the source");
+		return false;
+	}
+
+	return true;
+}
+
 static void uffd_move_pmd_test(uffd_global_test_opts_t *gopts, uffd_test_args_t *targs)
 {
+	if (!uffd_move_pmd_ready(gopts))
+		return;
 	if (madvise(gopts->area_dst, gopts->nr_pages * gopts->page_size, MADV_HUGEPAGE))
 		err("madvise(MADV_HUGEPAGE) failure");
 	uffd_move_test_common(gopts, targs, pmd_psize(),
@@ -2225,6 +2245,8 @@ static void uffd_move_pmd_huge_zeropage_
 
 static void uffd_move_pmd_split_test(uffd_global_test_opts_t *gopts, uffd_test_args_t *targs)
 {
+	if (!uffd_move_pmd_ready(gopts))
+		return;
 	if (madvise(gopts->area_dst, gopts->nr_pages * gopts->page_size, MADV_NOHUGEPAGE))
 		err("madvise(MADV_NOHUGEPAGE) failure");
 	uffd_move_test_common(gopts, targs, pmd_psize(),
@@ -2484,6 +2506,21 @@ static void uffd_mmap_changing_test(uffd
 	uffd_test_pass();
 }
 
+static int set_pmd_pagesize_nr_pages(uffd_global_test_opts_t *gopts, const char **errmsg)
+{
+	uint64_t pmd_pagesize = pmd_psize();
+	if (!pmd_pagesize) {
+		if(errmsg)
+			*errmsg = "failed to retrieve pmd page size";
+		return -1;
+	}
+
+	gopts->nr_pages = MAX(UFFD_TEST_MEM_SIZE, 2 * pmd_pagesize) /
+			  gopts->page_size;
+
+	return 0;
+}
+
 static int prevent_hugepages(uffd_global_test_opts_t *gopts, const char **errmsg)
 {
 	/* This should be done before source area is populated */
@@ -2517,6 +2554,7 @@ struct uffd_test_case_ops uffd_move_test
 };
 
 struct uffd_test_case_ops uffd_move_test_pmd_case_ops = {
+	.pre_alloc = set_pmd_pagesize_nr_pages,
 	.post_alloc = request_hugepages,
 };
 
_

Patches currently in -mm which might be from jocolema@redhat.com are


