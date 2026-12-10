Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942376;
	b=ndfxsELUCQic9QeoKCTsQUh7jEE+GIn4VQ1mrA8c8oJPzwb9+QUm+pO7/Nwfqtnpr1ON
	 pWGQiqCislxYSQFNqe26LNlciIl0CxTKvw8V6rtF+03mMfNyaQrHEIOsYJ5iixN6pUcbu
	 LmVI+CwDvfjQsEol935flJc2VTMhfhQ8u7FpW6dW+gca6UQ5AWBPAo9W2ntQ+34I0+dda
	 4W+z/ICKXh/7MdfBC1jShZscaFXQrP3YADaQdCbvRCEC8Q/VM+O70ARwqVx/BhXmxANgU
	 QKX2f/Tq0eQjHfIvzHEyUY9OBOuN1WHndWQvbflZb565EmKe16PQYH8wvdJWp6GGyjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942376;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=pXo1GAYV8gzxDpTFx9Dy3P7XBknbaNDsEdpivq3/Ub8=;
	b=cKQeP0pdicV1jE4m5UFvo4JrttkHhJ53i2b8ahP7djQjDNkVR5UUeEsYnLwbgQOAHbs/
	 cuS0EfVt79yaTHuY0sWrXtc+G9h0eyD/E8ZKGmVyhdrt3GmbJAKoy8p+5Mq0UNsAZeHaC
	 bqmcKAPZtDPVhGlaIQaLkZ+EBvYRBmPvXAkjsHu+z1RkJ3rlh/sD03/EKWitxo2gTy+9F
	 aQOVLXmibR9OrzlOfY4EJkTpXNGlP3WCt0AALPOFMX0Fjs244qRGRC55bDK2e/mlumEH5
	 I3/4TsUf6ZNm2b25joyjQ9zE5aR9hH3QSBz+FQG9VWmIr5DkFGrUB/5N3wcy0LCRIcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PNqlEwzq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7E7606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=PNqlEwzq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12FF61F00936;
	Thu, 10 Dec 2026 22:39:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942376;
	bh=pXo1GAYV8gzxDpTFx9Dy3P7XBknbaNDsEdpivq3/Ub8=;
	h=Date:To:From:Subject;
	b=PNqlEwzqq7GmA2bzquLDvwCnC+2WD//mgwwtXrj2RmcBegi/2oTc/IUsWy2hFOg/B
	 i17CmR/ea0AClBdus/St7eHFi/vUVUZNNXKUq3sKsnZieEzEx5WoKdga2PzpHWzCHO
	 w5Wd8MNoiUsLY3kPurL/6kCtRB7pWoS9IurfSLZE=
Date: Thu, 10 Dec 2026 14:39:35 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,ljs@kernel.org,
	david@kernel.org,chenxionggui@lanxincomputing.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-stable] selftests-mm-handle-implicit-read-permissions-in-madv_populate.patch removed from -mm tree
Message-Id: <20261210223936.12FF61F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/mm: handle implicit read permissions in madv_populate
has been removed from the -mm tree.  Its filename was
     selftests-mm-handle-implicit-read-permissions-in-madv_populate.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: selftests/mm: handle implicit read permissions in madv_populate
Date: Tue, 17 Nov 2026 07:06:06 +0000

The madv_populate selftest assumes that mmap(PROT_WRITE) creates a VMA
without VM_READ and expects MADV_POPULATE_READ to fail with EINVAL.

On RISC-V, commit 6c7559f22b6f ("riscv/mm: ensure PROT_WRITE leads to
VM_READ | VM_WRITE") makes the kernel set VM_READ for mappings requested
with PROT_WRITE.  MADV_POPULATE_READ checks this VMA permission, so it
succeeds and the test fails incorrectly.

Adjust the expected result for RISC-V using an architecture-specific
conditional, while preserving the existing behavior on other
architectures.

On RISC-V with Linux 7.2.0, the original test fails 1 out of 16 tests,
while the updated test passes all 16 tests.

Link: https://lore.kernel.org/20261117070606.3752-1-evers_chen@163.com
Link: https://lore.kernel.org/20261112031811.56500-1-evers_chen@163.com
Fixes: 6c7559f22b6f ("riscv/mm: ensure PROT_WRITE leads to VM_READ | VM_WRITE")
Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>

 tools/testing/selftests/mm/madv_populate.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/tools/testing/selftests/mm/madv_populate.c~selftests-mm-handle-implicit-read-permissions-in-madv_populate
+++ a/tools/testing/selftests/mm/madv_populate.c
@@ -81,8 +81,13 @@ static void test_prot_write(void)
 		ksft_exit_fail_msg("mmap failed\n");
 
 	ret = madvise(addr, SIZE, MADV_POPULATE_READ);
+#ifdef __riscv
+	ksft_test_result(ret == 0,
+			 "MADV_POPULATE_READ with PROT_WRITE\n");
+#else
 	ksft_test_result(ret == -1 && errno == EINVAL,
 			 "MADV_POPULATE_READ with PROT_WRITE\n");
+#endif
 
 	ret = madvise(addr, SIZE, MADV_POPULATE_WRITE);
 	ksft_test_result(!ret, "MADV_POPULATE_WRITE with PROT_WRITE\n");
_

Patches currently in -mm which might be from chenxionggui@lanxincomputing.com are

kcov-defer-pc-canonicalization-until-tracing-is-enabled.patch

