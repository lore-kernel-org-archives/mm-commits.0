Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065626;
	b=MREt9CJSjJ0oVj9NAPagJUJ7Y5x8fhgdABUqpaqyufn/63nsUV/E8M2rwFpcaM0MhMk5
	 ON0yqZ+WpjBcylyUkTYt2luBPbYRn6VR7NXNWrhJVFdDQceWZ9CQ6/BjyQ0nmcBfoVggs
	 MnpcfKrNGewKSNzwhKlGs/292OsnVcMCOiJ4UPkjmkALNKzyRAxQK+Z1MAkCAZT559W4x
	 490s1maVY7/R95/JkXg5hihebEhFUQ3l4h51ppV0PnYNuvkyoB80g/6fYidsYyWb18Zvk
	 1AP/ifPaa0OIqCDop9LzXWO28wunQvAbQFlFvx7hmTXEE/vGXzRlBBG7cZQWaPd8WBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065626;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=h9s7+75xj7sAhWHdA+uPQO8SAA33uZMoafs/tisWaPQ=;
	b=BCYIUS98Ky55uoee8mA8Nel4MiVijrrjZ4zZpNSrkI1+8CJ26KdKVMDS+SDjyW1L4z7z
	 xaSg0JHadqT0cHjjq5qoAZ+J11aFoTTwHWONrdllKkgMY5/4ed5mza8gNke9fMAWY4Sj7
	 UjPmFDIDzA1hhNNKk6kjDmiKtHVoqlWoCihFZcNXyCC4xuOF5em/crhaK0JDKDHUrrZMo
	 k+sDaSQqOBK7JgxLeCJViAy7OQXm01Fhd2HA8yNu9MXx5haQn/OJJeM2Tk+wpfsB9CCeN
	 y9L6fbLy0ki2ik0+wnrwEA3hOUL6a75feshUTCoUUDMruH8hdFGUHFoQNa7PLIAa9ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BYGq33fD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD1F606A327
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BYGq33fD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6C331F00936;
	Sat, 12 Dec 2026 08:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065625;
	bh=h9s7+75xj7sAhWHdA+uPQO8SAA33uZMoafs/tisWaPQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=BYGq33fDl8Th49t3mtsIZqaj6x/H5rqRP5eeSPh0ochCY8IcnAYfBg4svoLB2KkmO
	 lIy/lzzIKssVwofQd3J0Nl1I0GliOjMTuToiVZaI0m38WSPy53uRVrP4TYc8bm+9dF
	 MpwKYddeNEVN4rPeTDkXpohjehO0qc9PO4OkdBMY=
Date: Sat, 12 Dec 2026 00:53:45 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,shuah@kernel.org,
	rppt@kernel.org,mhocko@suse.com,liam@infradead.org,david@kernel.org,
	warren.xiong@ugreen.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <28A603EA0DDD56D6+20261208061340.3146-1-warren.xiong@ugreen.com>
References: <28A603EA0DDD56D6+20261208061340.3146-1-warren.xiong@ugreen.com>
Subject: [merged mm-stable] selftests-mm-check-mprotect-return-values-in-soft-dirty-test.patch removed from -mm tree
Message-Id: <20261212085345.B6C331F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: check mprotect return values in soft-dirty test
has been removed from the -mm tree.  Its filename was
     selftests-mm-check-mprotect-return-values-in-soft-dirty-test.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Warren Xiong <warren.xiong@ugreen.com>
Subject: selftests/mm: check mprotect return values in soft-dirty test
Date: Tue,  8 Dec 2026 14:13:40 +0800

test_mprotect() does not check the return values of mprotect() when
changing a mapping to read-only and back to read-write.

If the first mprotect() fails, the mapping remains writable and the
subsequent soft-dirty checks can still pass without exercising the
intended protection change.

Check both return values and abort the test if either call fails, matching
the existing error handling in test_merge().

Tested on x86-64 with Linux 7.0.0-44-generic.  All 19 tests pass. 
Temporarily passing an unaligned address to the first mprotect() call
makes the original test pass while the updated test exits with failure.

ChatGPT was used to identify the unchecked return values, draft the fix
and changelog, and design the fault injection test.  The submitter
reviewed, built and tested the patch.

Link: https://patch.msgid.link/28A603EA0DDD56D6%2B20261208061340.3146-1-warren.xiong@ugreen.com
Signed-off-by: Warren Xiong <warren.xiong@ugreen.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/mm/soft-dirty.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/tools/testing/selftests/mm/soft-dirty.c~selftests-mm-check-mprotect-return-values-in-soft-dirty-test
+++ a/tools/testing/selftests/mm/soft-dirty.c
@@ -167,11 +167,13 @@ static void test_mprotect(int pagemap_fd
 	ksft_test_result(pagemap_is_softdirty(pagemap_fd, map) == 0,
 			 "Test %s-%s soft-dirty clear after clear_refs\n",
 			 __func__, type[anon]);
-	mprotect(map, pagesize, PROT_READ);
+	if (mprotect(map, pagesize, PROT_READ))
+		ksft_exit_fail_msg("mprotect RO failed\n");
 	ksft_test_result(pagemap_is_softdirty(pagemap_fd, map) == 0,
 			 "Test %s-%s soft-dirty clear after marking RO\n",
 			 __func__, type[anon]);
-	mprotect(map, pagesize, PROT_READ|PROT_WRITE);
+	if (mprotect(map, pagesize, PROT_READ|PROT_WRITE))
+		ksft_exit_fail_msg("mprotect RW failed\n");
 	ksft_test_result(pagemap_is_softdirty(pagemap_fd, map) == 0,
 			 "Test %s-%s soft-dirty clear after marking RW\n",
 			 __func__, type[anon]);
_

Patches currently in -mm which might be from warren.xiong@ugreen.com are

selftests-mm-check-errno-for-map_fixed_noreplace-collisions.patch

