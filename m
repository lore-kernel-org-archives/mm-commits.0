Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783080;
	b=qygzicX5ihu6fUDUreSb82fKISEXKElUcEu6UzTK76X4jOoDglisuaQRmOanfOxz78KO
	 3Tz9Z0O2dSREammsNL9K3OhTIB2S7FSQzW8BDHZ62FpkvIcWS1F7SZT7Q248ABmuOg4Sf
	 mWGyazY08DHSa/5VTt1aF7W9WTYUeHmPrtAhKZ+6Oa5Asl3/Pk1ndj1lPJWuCpTsOcwNo
	 Fvmw/I0tK96eQYeo4+MtYvbyj01BqNFHGAqpnFRnjsTGDxYmdBSWsVMfVANIcSZ3nRG8C
	 wYUxwc+GhlueWDFXAfEaILkKkKCj+nfK7kFSEV858bKvDGY/SBxMt7im6NdilQGov0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783080;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=l5zdBDTeX7O57D57bk8Xd8sSrH3jZnjVIR0fy6daB3A=;
	b=NdWyIk1SZ/jYSHPi0fxOCePM5S8tuNagkqWlv5wMoVEq1oJDBVVbc5bc923hWkJhwbof
	 JnWQEmk3+1vJ1UKmQGicTpuWqgyC1HjrGuNbndqhS2bRtyEsm2nd7nNU9IuZEQFn4IIvD
	 vBbvGxc2nZPlnBBksRijMsRbBrGxVLvsepz/cko63VoE5olPJ9wPHCsDE+MzKcBeQ6CUk
	 15u6xe/DqIgcTGPRgnMoQJPh4dCVmeH5rZbW62BHUhd7dpJeSKEJBhkp6G8MQ6mmntbDX
	 Cm2YLJBBjxaLMQZ2uFhpfhZPVWizcGSnpGrCnbisNNUnoNT3Q3VccoPthaoDSnPGplg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="b/DTNUPz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73AE9606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 02:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=b/DTNUPz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AB761F0092B;
	Wed,  9 Dec 2026 02:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796783080;
	bh=l5zdBDTeX7O57D57bk8Xd8sSrH3jZnjVIR0fy6daB3A=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=b/DTNUPzUIGg8v3DsbXVtDn/WQIEt0kQzq/XfjPdi6Mwh1CJd+8kHeskYwMguNIa/
	 yw/Xabmo2bEBeXrBsY18m3tQWAXNcuSyEL05m7AM0VDDj4qenIGZWPi7MNM+qv5NXN
	 IjIbSZHm/6V0tEyI9d9Xl8a46cP8ehNeIGc2YJh0=
Date: Tue, 08 Dec 2026 18:24:39 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,shuah@kernel.org,
	rppt@kernel.org,mhocko@suse.com,liam@infradead.org,david@kernel.org,
	warren.xiong@ugreen.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <AD4070258BC5165A+20261130053820.66354-1-warren.xiong@ugreen.com>
References: <AD4070258BC5165A+20261130053820.66354-1-warren.xiong@ugreen.com>
Subject: + selftests-mm-check-errno-for-map_fixed_noreplace-collisions.patch added to mm-unstable branch
Message-Id: <20261209022440.2AB761F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests/mm: check errno for MAP_FIXED_NOREPLACE collisions
has been added to the -mm mm-unstable branch.  Its filename is
     selftests-mm-check-errno-for-map_fixed_noreplace-collisions.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-mm-check-errno-for-map_fixed_noreplace-collisions.patch

This patch will later appear in the mm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: Warren Xiong <warren.xiong@ugreen.com>
Subject: selftests/mm: check errno for MAP_FIXED_NOREPLACE collisions
Date: Mon, 30 Nov 2026 13:38:20 +0800

The MAP_FIXED_NOREPLACE selftest checks whether overlapping mmap() calls
fail without verifying the expected EEXIST error.

Check errno in all four overlapping mapping cases to prevent false passes
when mmap() fails for unrelated reasons.

All nine tests pass on Linux 7.0.0-31-generic (x86_64).  Injecting ENOMEM
with strace into each of the four overlapping mmap() calls independently
results in exit status 0 before the change and 1 afterwards.

ChatGPT assisted with the analysis, code changes and test design.

Link: https://patch.msgid.link/AD4070258BC5165A%2B20261130053820.66354-1-warren.xiong@ugreen.com
Signed-off-by: Warren Xiong <warren.xiong@ugreen.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>

 tools/testing/selftests/mm/map_fixed_noreplace.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/tools/testing/selftests/mm/map_fixed_noreplace.c~selftests-mm-check-errno-for-map_fixed_noreplace-collisions
+++ a/tools/testing/selftests/mm/map_fixed_noreplace.c
@@ -95,6 +95,8 @@ int main(void)
 		dump_maps();
 		ksft_exit_fail_msg("Error:1: mmap() succeeded when it shouldn't have\n");
 	}
+	if (errno != EEXIST)
+		ksft_exit_fail_msg("Error:1: expected EEXIST, got %d\n", errno);
 	ksft_print_msg("mmap() @ 0x%lx-0x%lx p=%p result=%m\n", addr, addr + size, p);
 	ksft_test_result_pass("Second mmap() 5*PAGE_SIZE at base\n");
 
@@ -114,6 +116,8 @@ int main(void)
 		dump_maps();
 		ksft_exit_fail_msg("Error:2: mmap() succeeded when it shouldn't have\n");
 	}
+	if (errno != EEXIST)
+		ksft_exit_fail_msg("Error:2: expected EEXIST, got %d\n", errno);
 	ksft_print_msg("mmap() @ 0x%lx-0x%lx p=%p result=%m\n", addr, addr + size, p);
 	ksft_test_result_pass("mmap() 2*PAGE_SIZE at base+PAGE_SIZE\n");
 
@@ -132,6 +136,8 @@ int main(void)
 		dump_maps();
 		ksft_exit_fail_msg("Error:3: mmap() succeeded when it shouldn't have\n");
 	}
+	if (errno != EEXIST)
+		ksft_exit_fail_msg("Error:3: expected EEXIST, got %d\n", errno);
 	ksft_print_msg("mmap() @ 0x%lx-0x%lx p=%p result=%m\n", addr, addr + size, p);
 	ksft_test_result_pass("mmap() 2*PAGE_SIZE  at base+(3*PAGE_SIZE)\n");
 
@@ -150,6 +156,8 @@ int main(void)
 		dump_maps();
 		ksft_exit_fail_msg("Error:4: mmap() succeeded when it shouldn't have\n");
 	}
+	if (errno != EEXIST)
+		ksft_exit_fail_msg("Error:4: expected EEXIST, got %d\n", errno);
 	ksft_print_msg("mmap() @ 0x%lx-0x%lx p=%p result=%m\n", addr, addr + size, p);
 	ksft_test_result_pass("mmap() 2*PAGE_SIZE bytes at base\n");
 
_

Patches currently in -mm which might be from warren.xiong@ugreen.com are

selftests-mm-check-mprotect-return-values-in-soft-dirty-test.patch
selftests-mm-check-errno-for-map_fixed_noreplace-collisions.patch

