Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794961;
	b=oowZ3ww1/5WfYhgGqf+aRP6apM36abb7WnA/cCh3NpeFpgn8KvLWOCnqublABZJ3VLpf
	 J1Ii5/p4VMZL7kqXHqAs46XHEn8n+J36y/TCH/h9HqH4kRwktP7JytqGON+0PO9On8S4i
	 7HCMWeNxcnHPgo6bZSw9mWa525cnAEa98+9sfIALjr1UBAUIhX+PTmRKE85sr/A9kEQQc
	 5oPRJqLUcGsHt8SEg/sZaJCTT4qVk6bIritJ/nNlAUbfvkrqzT32oaGIfF0LlGqC+ucsF
	 lPp1v+oqBXxAdLTZEJz16bOARnGnM55OebXUWOUNBVA2wYVdvSCjaTZybBdcogAHC0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794961;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=6F9PONoyPJ9wnOrh5yPtih7fQCGk9WYbMDrAIXMH4l0=;
	b=1OzvLCZUd62EmdBjompLZ5rmw6IS5q1/B4yDOjm0jn2mBhVGM2hw8k86dHBFQ2c5yzBX
	 jbdecSnbYnmVIMg7QkEYZmQTW8z1fUdTWHEBsgrFyov/qHezFG9mN5ZuwTva7zDMNjCUz
	 jvrYosM3r0w4CgMFmIOJy2ddn584wHtNneb8jCngAQJFa6T/rlExkB80Yon1IknoqO2ih
	 FybDXVh2QzmrmXrUijWjvlk7WMMKgwEWACYnIbejLsapXhD6m2uaRvwu0PAiRIrexsaEa
	 sGxZCQC6MSSlODeiV3p/dRrJiYlqgM7l++DtjgshCn48LueQh+NkfesfI2j0pNmVxBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yJrqB+Yg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3317606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yJrqB+Yg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A647E1F0092B;
	Wed,  9 Dec 2026 05:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794961;
	bh=6F9PONoyPJ9wnOrh5yPtih7fQCGk9WYbMDrAIXMH4l0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=yJrqB+YgytH+3miPzF549//T8HtyU//PyxFKZlRJRq02eWD35O7dcXlfm6/8ty/Dg
	 hWSkO3T4i5CyU1M/F/rJgCO0QiJVk8Rcgrw+rSn1GxiW4QGCY6+c0T7a4LI6yPIQfU
	 JbIoUSNppp4LyxyILxqQWgl8G2fKYwE9YQxB/S44=
Date: Tue, 08 Dec 2026 21:42:41 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	shuah@kernel.org,sarthak.sharma@arm.com,rppt@kernel.org,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,david@kernel.org,gourry@gourry.net,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261019171206.3331374-4-gourry@gourry.net>
References: <20261019171206.3331374-4-gourry@gourry.net>
Subject: [merged mm-stable] selftests-mm-check-that-madv_cold-and-madv_pageout-reject-hugetlb.patch removed from -mm tree
Message-Id: <20261209054241.A647E1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: check that MADV_COLD and MADV_PAGEOUT reject hugetlb
has been removed from the -mm tree.  Its filename was
     selftests-mm-check-that-madv_cold-and-madv_pageout-reject-hugetlb.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Gregory Price (Meta)" <gourry@gourry.net>
Subject: selftests/mm: check that MADV_COLD and MADV_PAGEOUT reject hugetlb
Date: Mon, 19 Oct 2026 13:12:02 -0400

Neither hint may be applied to hugetlb memory, so madvise(2) must fail
with EINVAL for a hugetlb VMA. Locked VMAs are already checked here and
PFNMAP VMAs by the pfnmap test.

Check the hugetlb case for both hints. run_vmtests.sh does not reserve
hugetlb pages, so when run as root main() reserves the one page the test
needs, and restores the pool on exit. Otherwise the test skips if no
page is free.

Link: https://patch.msgid.link/20261019171206.3331374-4-gourry@gourry.net
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Sarthak Sharma <sarthak.sharma@arm.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/mm/madv_cold_pageout.c |   26 +++++++++++++++
 1 file changed, 26 insertions(+)

--- a/tools/testing/selftests/mm/madv_cold_pageout.c~selftests-mm-check-that-madv_cold-and-madv_pageout-reject-hugetlb
+++ a/tools/testing/selftests/mm/madv_cold_pageout.c
@@ -141,6 +141,29 @@ TEST_F(madv_cold_pageout, locked_vma_is_
 	ASSERT_EQ(munmap(mapping, page_size), 0);
 }
 
+/* Neither hint may be applied to hugetlb memory. */
+TEST_F(madv_cold_pageout, hugetlb_vma_is_rejected)
+{
+	size_t size = default_huge_page_size();
+	char *mapping;
+
+	if (!size)
+		SKIP(return, "hugetlb is not supported");
+	mapping = mmap(NULL, size, PROT_READ | PROT_WRITE,
+		       MAP_PRIVATE | MAP_ANONYMOUS | MAP_HUGETLB, -1, 0);
+	if (mapping == MAP_FAILED)
+		SKIP(return, "no hugetlb pages are available");
+	mapping[0] = 1;
+
+	ASSERT_EQ(madvise(mapping, size, MADV_COLD), -1);
+	ASSERT_EQ(errno, EINVAL);
+	ASSERT_EQ(madvise(mapping, size, MADV_PAGEOUT), -1);
+	ASSERT_EQ(errno, EINVAL);
+	ASSERT_EQ(mapping[0], 1);
+
+	ASSERT_EQ(munmap(mapping, size), 0);
+}
+
 /* A zero-length range is accepted. */
 TEST_F(madv_cold_pageout, zero_length_is_accepted)
 {
@@ -276,6 +299,9 @@ int main(int argc, char **argv)
 	page_size = getpagesize();
 	/* The harness forks each test, which inherits this. */
 	pin_to_current_cpu();
+	/* Only root can reserve the page that hugetlb_vma_is_rejected maps. */
+	if (!geteuid())
+		hugetlb_setup_default(1);
 
 	pagemap_fd = open("/proc/self/pagemap", O_RDONLY);
 	if (pagemap_fd < 0)
_

Patches currently in -mm which might be from gourry@gourry.net are

mm-hmm-reject-shadow-stack-mappings.patch

