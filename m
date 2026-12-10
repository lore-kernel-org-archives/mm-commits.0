Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942366;
	b=a0Wn/MGb7LJpC7A3xFo1CyNluChxEyKKp3oez/ANpPEypQNsGBk/vbJvK/UeyaYTT1Oi
	 H3084y75fNCpQyvAhcOGipPShlXMl9A9UAxM9DhPmoNdANfWV1omQ7QXp8eyElV5+Qw1l
	 uY3xUEifGfJACVaI9GN23uloeKTuXK7awoOcVXEVpxYAxOMHRiSMO3EnLqJbFP0Z6g/NB
	 ZLwH0eWny/acZNpdjLUUduCqetO+4mkb8fPtcgUslgWTZHbx/tZ5wSj1yvxkm9LIIuHHD
	 UH+9ZVpaOYehE/a3qj+MskDVS0RdWVrpSp7PAf5zff9jNghnYXtKYiCP7DVALM22+Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942366;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=weHGfB26191Kex3280IJKWvrM2Go+QSmWJXX3hPWEsI=;
	b=BIR5tntpxQ+sRqdxnQ98QJCx0kSC+pEWZyfOoZKwu8Q3IZs0v4Q1TMCYvztxm2vOxA3g
	 STPhp/QoJlWp+RbvTm9FoAiPheQZIDSNlHXkYk5Qw/a+ZXp8A5v3c53uA6hfw8tYHbeQW
	 9cgH/roLCqxntz1tOxH5Wra4QmGWrYO21s644gXjZKOqa6HuLq0gyRrfsZqI+eEN3a5tb
	 2zWU2RiZOltr4tI7Mu7Q7lyRb3DThWq63d4hKzUGpmB5yn/b2Auq9nXMpBCoCFJkeZxmh
	 M5WQ8fO7v/IMGTaTM5vKV1Wyc69ty4RdXUSQ7ATXUxqTfKrIzINK7/gZk0YztsEcEwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Trj9ecWP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DDA606A327
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Trj9ecWP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D492A1F0092B;
	Thu, 10 Dec 2026 22:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942365;
	bh=weHGfB26191Kex3280IJKWvrM2Go+QSmWJXX3hPWEsI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Trj9ecWPXEitLCeLgCvhVXr37o1QBwa7jmbjE3h3lNSP5PoASXTrfxXZIQfCnsEX9
	 RwyUF2jGavEoDBmWWYuM4obkGI/INK4YkIVZr4+RUWdayS815lAgATdWZ2apuik+Jn
	 aJEgdX7Tagdw9S6ofdTTMvGMHhkghyoswYGpqxU4=
Date: Thu, 10 Dec 2026 14:39:25 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	shuah@kernel.org,rppt@kernel.org,mhocko@suse.com,ljs@kernel.org,
	liam@infradead.org,david@kernel.org,lihongfu@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261116-for-pkey-exit-v1-1-ca4c76b32ff7@kylinos.cn>
References: <20261116-for-pkey-exit-v1-1-ca4c76b32ff7@kylinos.cn>
Subject: [merged mm-stable] selftests-mm-protection_keys-use-_exit-in-aarch64-ptrace-tracee.patch removed from -mm tree
Message-Id: <20261210223925.D492A1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: protection_keys: use _exit() in aarch64 ptrace tracee
has been removed from the -mm tree.  Its filename was
     selftests-mm-protection_keys-use-_exit-in-aarch64-ptrace-tracee.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hongfu Li <lihongfu@kylinos.cn>
Subject: selftests/mm: protection_keys: use _exit() in aarch64 ptrace tracee
Date: Mon, 16 Nov 2026 16:56:11 +0800

Commit 25356081894d ("selftests/mm: protection_keys: use library code
for HugeTLB setup") replaced the exit() calls in the x86 version of
test_ptrace_modifies_pkru() with _exit(), but missed the aarch64
version, which still calls exit() from the tracee.

When the test runs as root, hugepage_save_settings() registers
hugepage_restore_settings_atexit() with atexit(). The tracee inherits
the atexit list across fork(), so its exit() runs
hugepage_restore_settings_atexit() in the child. That handler calls
hugetlb_restore_settings(), which writes nr_hugepages back to the saved
original value while the test is still running. If the saved original
value is 0 (or otherwise leaves fewer than the two free huge pages
needed by the next allocation), subsequent iterations fail in
malloc_pkey_hugetlb() when mmap(MAP_HUGETLB) returns MAP_FAILED.

Use _exit() in the aarch64 tracee as well, matching x86.

This was found by code inspection with AI assistance. No POE-capable
arm64 hardware was available, so test_ptrace_modifies_pkru() was not
runtime-tested; the change has only been compile-tested with an arm64
cross-compiler.

Link: https://patch.msgid.link/20261116-for-pkey-exit-v1-1-ca4c76b32ff7@kylinos.cn
Fixes: 25356081894d ("selftests/mm: protection_keys: use library code for HugeTLB setup")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/mm/protection_keys.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/tools/testing/selftests/mm/protection_keys.c~selftests-mm-protection_keys-use-_exit-in-aarch64-ptrace-tracee
+++ a/tools/testing/selftests/mm/protection_keys.c
@@ -1530,11 +1530,11 @@ static void test_ptrace_modifies_pkru(in
 		 * checking
 		 */
 		if (__read_pkey_reg() != new_pkey)
-			exit(1);
+			_exit(1);
 
 		raise(SIGSTOP);
 
-		exit(0);
+		_exit(0);
 	}
 
 	pkey_assert(child == waitpid(child, &status, 0));
_

Patches currently in -mm which might be from lihongfu@kylinos.cn are

hugetlbfs-dont-update-i_size-and-ctime-when-fallocate-is-interrupted.patch
hugetlbfs-report-mf_delayed-from-hugetlbfs_error_remove_folio.patch
mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

