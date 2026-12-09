Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795072;
	b=sqSFyQgIdOJ158rZfZF+rTrQWJfr2DMGQ3Sd+pSbNdd9f8zYV0L7v7lrm4Id5r89Ft4B
	 byWNva210s6bfO7Y0u8SpI1MFMHcfiOzI8IbmHhCN0Dk79i9boZeJCTo3Toj65KUdoJWA
	 iHmk/QTOTQVjXnqlzQ4Aw5ROndYYvfR/wXuPJ3iMJfaqHuaW6uWbrJd1EKzhVAfxN8jzx
	 e+vC0q7bi+ifF+vWS6gO1qiVCUnj3xCxkqIFyenVw+6/rGKSp4vjIniPCXAsAUoOTsNBE
	 xNTDvqxEFrI6OOxE3Lz57kqkTBDDh+TM0vP2bbVp+e+QbC/BhjGmjhsBADjDXE7QchQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795072;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=PkuCI1Uy9u7u7/9pjEQmkwKchhiu0rMDEaMeA821Ogo=;
	b=tt80biNUIVi34iGUDEXKRU99igAyJflwFUaB2BJ4Xqms2g377ja15DwYFx7Ocj0dDywA
	 lrf0LtPiG844Kw6EOivfliYa+39mV7tlblABCtcCu7B4JpdfL68mgwubcuDIeRGXXFoPQ
	 kBxq+tlukFwYDecqPo7cy+WICgl4NTzKG2OWA1mIojtWJi8VOzMfiJ7NjpPHt4p9AAsOW
	 DqTo1yRObnOaDhKvfqEhPwbB6LK09RCyhHPVaAsxIHeChJDBjRx1cIStA3boAEyvdtYZn
	 GaRVanK+Io4IlGFj5YymmlMLAjRA5iEJVp4F4LXIhr3VfdHCvv09Ye4+jTKkporJvXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=i8PGCQyC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D7E606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=i8PGCQyC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 935641F0092B;
	Wed,  9 Dec 2026 05:44:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795072;
	bh=PkuCI1Uy9u7u7/9pjEQmkwKchhiu0rMDEaMeA821Ogo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=i8PGCQyC2LTGQiD1InX4xf2dST8ws8ssjFNXp62cbcgIYZX0LDTqsdfLXbpewctdX
	 LiYi1NU7nV/vNCxJPRLPJIXLQmCPCpc4SJUhgML+UadefhSc+fUzUHbz5iZf0O3t8v
	 hk8eCdn8fArppjCTkSrRevvEg551U0mQ4HK9RTBA=
Date: Tue, 08 Dec 2026 21:44:32 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	shuah@kernel.org,rppt@kernel.org,peterx@redhat.com,mhocko@suse.com,
	ljs@kernel.org,liam@infradead.org,david@kernel.org,sashal@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103150232.291827-1-sashal@kernel.org>
References: <20261103150232.291827-1-sashal@kernel.org>
Subject: [merged mm-stable] selftests-mm-uffd-wp-mremap-keep-the-thp-sizes-in-unsigned-long.patch removed from -mm tree
Message-Id: <20261209054432.935641F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: uffd-wp-mremap: keep the THP sizes in unsigned long
has been removed from the -mm tree.  Its filename was
     selftests-mm-uffd-wp-mremap-keep-the-thp-sizes-in-unsigned-long.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sasha Levin <sashal@kernel.org>
Subject: selftests/mm: uffd-wp-mremap: keep the THP sizes in unsigned long
Date: Tue, 03 Nov 2026 10:02:32 -0500

Commit 0020a1f5ca36 ("selftests/mm: hugepage_settings: use unsigned long
in detect_hugetlb_page_size") changed the sizes of the test cases to
unsigned long, but left thpsizes and detect_thp_sizes() with size_t.  On
32-bit architectures size_t is unsigned int, and gcc 14 rejects the test
cases that point at thpsizes:

  uffd-wp-mremap.c:299:26: error: initialization of 'long unsigned int *' from incompatible pointer type 'size_t *' {aka 'unsigned int *'} [-Wincompatible-pointer-types]

Use unsigned long for the THP sizes as well.

Link: https://patch.msgid.link/20261103150232.291827-1-sashal@kernel.org
Fixes: 0020a1f5ca36 ("selftests/mm: hugepage_settings: use unsigned long in detect_hugetlb_page_size")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/mm/uffd-wp-mremap.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/tools/testing/selftests/mm/uffd-wp-mremap.c~selftests-mm-uffd-wp-mremap-keep-the-thp-sizes-in-unsigned-long
+++ a/tools/testing/selftests/mm/uffd-wp-mremap.c
@@ -15,7 +15,7 @@ static int pagemap_fd;
 static int nr_pagesizes = 1;
 static unsigned long pagesize;
 static int nr_thpsizes;
-static size_t thpsizes[20];
+static unsigned long thpsizes[20];
 static int nr_hugetlbsizes;
 static unsigned long hugetlbsizes[10];
 
@@ -30,7 +30,7 @@ static void check_uffd_wp_feature_suppor
 		ksft_exit_skip("uffd-wp feature not supported\n");
 }
 
-static int detect_thp_sizes(size_t sizes[], int max)
+static int detect_thp_sizes(unsigned long sizes[], int max)
 {
 	int count = 0;
 	unsigned long orders;
_

Patches currently in -mm which might be from sashal@kernel.org are

selftests-proc-search-the-kernel-headers-before-the-tools-copies.patch
selftests-prctl-select-the-tests-by-arch-alone.patch
selftests-prctl-skip-the-anonymous-vma-naming-test-when-unsupported.patch
selftests-kexec-select-tests-using-the-target-compiler.patch
selftests-size-use-nolibc-startup-and-syscall-wrappers.patch
selftests-acct-make-the-busy-loop-sink-volatile.patch
kallsyms-embed-source-file-line-info-in-kernel-stack-traces.patch
kallsyms-extend-lineinfo-to-loadable-modules.patch
kallsyms-delta-compress-lineinfo-tables-for-27x-size-reduction.patch
kallsyms-add-kunit-tests-for-lineinfo-feature.patch

