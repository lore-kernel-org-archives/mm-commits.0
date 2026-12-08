Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711421;
	b=IracgOKiDIeHTW6FrBULpF9hjA2ysrsJ16/pCSsEz84Ccj6u3sVggHv0DOGe7qjV20rX
	 FbH3hmZFNG9LpmhcA6sMTXMuiPDQQeAcM659T/BISHPE0zm4mKBdE7WeQl8FhocQoMWfE
	 JeVziuQedNbrdgGUcZflq3mhlRqWJlo7Je8S3kkGPzLNQZcnJ23JagR/xosFFLh2TnFar
	 QM8ns/pORKAmNRbnSiL2gRFAHPklEhSTp1gJVdlidsCxwiOLzQUVfCLE6x5bI57QotrlO
	 cSA4esgXxmyjhxcoEtuu8KEkqxkCcT1C/0KG9OmBfQJgSJsYJSuQVkE/wE7I0jOuQ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711421;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=em/D0F0u7AY+t9HXWdFwp968S8qKDkTeYB6fcrE4R24=;
	b=4sFbrMMMBOAXQOAl19dVmuMEtPfxIitW6nXbD5364cXGb5rfw7eLI1H6Pz5324plNQDY
	 A4Eq60de6NFqcEHltm+FdKyBcAZR16Tpu2jHpbAnX8pLRnhC32QkfzwjaaO8XT1tGksqM
	 51TsROZ0SN5rh7o5WHDZW8lglbbbRtc79uwDMGg2tiaWbyZHzVpNubXE2SVSKEZeWfe+I
	 sJJnMFzxoAde4zLNd3UXKS3SxYVUwSjjZ3Yh0P5AHpWmGxNLAHvcCmfLOq+PnAhxjiHVg
	 pQI6/RXTJYm6NvuGqk0pqMafzMO80hMuHwnIqI6Z92+y1tMEsI0T4L0Q9trntTbz12A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BLRi99RQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C72606A32F
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 06:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=BLRi99RQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EF7D1F00A04;
	Tue,  8 Dec 2026 06:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796711420;
	bh=em/D0F0u7AY+t9HXWdFwp968S8qKDkTeYB6fcrE4R24=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=BLRi99RQH6dBkZGNZSwMMSJ1OfMt7oJltC8OIYZbaNX0zHp4C898XJUZdlRNP3nzz
	 62AMIEQ5YMkxhc826r94RbnARGBuidm7jfawx6RTK0774z2nx/8Ez54fMCwxxadTL0
	 0HLrrw2T1BLEBndksDRs+Fvu/KbaprT+8ZZgNAhY=
Date: Mon, 07 Dec 2026 22:30:20 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,shuah@kernel.org,
	rppt@kernel.org,mhocko@suse.com,liam@infradead.org,david@kernel.org,
	warren.xiong@ugreen.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <28A603EA0DDD56D6+20261208061340.3146-1-warren.xiong@ugreen.com>
References: <28A603EA0DDD56D6+20261208061340.3146-1-warren.xiong@ugreen.com>
Subject: + selftests-mm-check-mprotect-return-values-in-soft-dirty-test.patch added to mm-new branch
Message-Id: <20261208063020.8EF7D1F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests/mm: check mprotect return values in soft-dirty test
has been added to the -mm mm-new branch.  Its filename is
     selftests-mm-check-mprotect-return-values-in-soft-dirty-test.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-mm-check-mprotect-return-values-in-soft-dirty-test.patch

This patch will later appear in the mm-new branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Note, mm-new is a provisional staging ground for work-in-progress
patches, and acceptance into mm-new is a notification for others take
notice and to finish up reviews.  Please do not hesitate to respond to
review feedback and post updated versions to replace or incrementally
fixup patches in mm-new.

The mm-new branch of mm.git is not included in linux-next

If a few days of testing in mm-new is successful, the patch will me moved
into mm.git's mm-unstable branch, which is included in linux-next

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

selftests-mm-check-mprotect-return-values-in-soft-dirty-test.patch

