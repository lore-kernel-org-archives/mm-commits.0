Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381575;
	b=xZMsdbHW9QgFFtPEXoe6xiZn9dSW0OGghVHPKNi5lHAC+yFDktZBGzjCrnKC0s7EjmyQ
	 8LjgveV4HtBeL+hmT8AqhSaCYVEF0nIYnHJ+ABCUoOEp1ybWeNa99B0KPCguHdD75Q+0i
	 IFsqx9cxNO66SuEgEyeXPHfGQ673kTLWSVs1YiAG5VFTIxKWJldESlcLEODDlH3VvwvBs
	 CQc0SAVh43cTKn5CiPjIik0T0GwdJieAFX0uCXgIWjfi+8vAKPEJFkarhE2o2Xsbu4eCM
	 74bpo68Ehb1ETl69XH+BCLBtv0zQKDqgRTYxVYgYjinG7F1bRwYlaINaFUrnqxDacCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381575;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=gnzO6GBCVAFQH9clyg69ngyfzbRf644b9T9JVPVRrqA=;
	b=3n6Ssxv6vB1drn+UtA2rwTpzcFy0C1J5m1eab06FOaF3DFD+HFhgRqpus++zdKwSziKK
	 ZF4DNJivlkDD13NgXMOXj9KhUSN5tQU7xO66KsuMEmg9iPGW+5AUhXEL89gO/+HnuD5Md
	 muAOQ4sQI09pFGitPZEEfHyHgoWIPsAH6JHW6dlK5njdqzWK5evOOnF/MYJMYN0Z2Oxmx
	 KVA/lckxNUldH6Zf3SxsEJk7Qm7uBrxU+QsS7ZFc0QQ3wL2rQven3g0FhijJsd/d6/7Wq
	 Lizsnw3Y6N6ouyDLyZU7XHmBtzBU6Ojq7luOXRJosK3/swIadKaliY82jH4pqWZ5KLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Jr6nY0VL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D452D606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Jr6nY0VL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FA1E1F01565;
	Wed, 16 Dec 2026 00:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381575;
	bh=gnzO6GBCVAFQH9clyg69ngyfzbRf644b9T9JVPVRrqA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Jr6nY0VLlClnd32X0jOCR5OFP78yP9WbHmwdAbCDyBV170lI65eScIwanaOcuaxjG
	 GKwwW/Ncbo+IcTHnsdWMbs64hDXVpj0uRTEf4KnTzPB1V7mLfOpKzNNV3P71NNN59j
	 gUvBOb8ZdT2rWwrexTrFmgoqfQrhRtpTCB5y1lpo=
Date: Tue, 15 Dec 2026 16:39:35 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,shuah@kernel.org,
	rppt@kernel.org,mhocko@suse.com,liam@infradead.org,david@kernel.org,
	warren.xiong@ugreen.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <AD4070258BC5165A+20261130053820.66354-1-warren.xiong@ugreen.com>
References: <AD4070258BC5165A+20261130053820.66354-1-warren.xiong@ugreen.com>
Subject: [merged mm-stable] selftests-mm-check-errno-for-map_fixed_noreplace-collisions.patch removed from -mm tree
Message-Id: <20261216003935.9FA1E1F01565@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: check errno for MAP_FIXED_NOREPLACE collisions
has been removed from the -mm tree.  Its filename was
     selftests-mm-check-errno-for-map_fixed_noreplace-collisions.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


