Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946234;
	b=EmJVzQC2KSZfVQSFuKuFoDMPNuWiJ/jdcAGNabzsBe8hWBBRVa0baRtcH+d83+bDBJss
	 Zk+9/QtKee4FIB9wb5YVZoD6zn1DDtZBDx23ldehIxOlVmWALLEGJP9c2jjUn4S5Tt6fr
	 YLMGlj5KNRdmUNHJjcKWII7xpC6RpbfVjI1uQs00lGv7hqATZHHyqSjLzbbXzkzJsILQb
	 16t6isitQgSoZEEQbkEekLri7/f5d//O/O3w/CHyJ2fDnbOQ9RO+2VNzeNbr/eP1q98FP
	 D+iak0LSrhNPukciXT4gGrbvbPXfysmJOjTqIbZvWpRiHLhld6FVZjvts8qminDMdUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946234;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Zy9waZcrrk2HxJJ9DiKNgAg1EimGkqCGrSFgyIHF6Fg=;
	b=q3yY2qDnmLcpF/cUSdzdhpbue89txDJub9cGCszq+0VNvTvxfT8CeK2m4NtNAgc1a1eB
	 zbUjApfSf9tuXz0kXaIglK/kuRv6Pjbv4QGgdH0QuiEZxVEiFV51YhCV2aH9O+lR7PGcN
	 a4XSx9BpAA84tZlk+do3HY45GSR080LMwB1yalS5xMaqfXcudByPIRJh8X6EQLe37kkjo
	 k+IOsJmlTvuL4sZJfdCB54i/3AoOqmdWAJYpyyKzwCVEPT37o+4dtu7zXh64PT72taVG7
	 ev2M9OXJTSuTZ+sRkVj1Hb0HHrUctzi7AzL9Eb2BrujPRA9aqNWFSNLPl5ta23YNqAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bNW8W2E9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10341606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bNW8W2E9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A1C01F0092B;
	Thu, 10 Dec 2026 23:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946233;
	bh=Zy9waZcrrk2HxJJ9DiKNgAg1EimGkqCGrSFgyIHF6Fg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=bNW8W2E9AV8tgQ7FBUqoPNcmHs7/1NIHLFQODccQtKWvYBzkDoM4Tth+dHbvVaHAV
	 BrxekjNuUq0aGd/RKUBhsghNmTJadjaihwdyixB7DzSEyR0wJ0480O4fa6tG6yYb4S
	 3gc7824FDNCs/260vO2CvsDiwx+OuLJzI7HimBxY=
Date: Thu, 10 Dec 2026 15:43:53 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,linux@weissschuh.net,
	ivan.orlov0322@gmail.com,sashal@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261105125701.1605281-2-sashal@kernel.org>
References: <20261105125701.1605281-2-sashal@kernel.org>
Subject: [merged mm-nonmm-stable] selftests-prctl-skip-the-anonymous-vma-naming-test-when-unsupported.patch removed from -mm tree
Message-Id: <20261210234353.8A1C01F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/prctl: skip the anonymous VMA naming test when unsupported
has been removed from the -mm tree.  Its filename was
     selftests-prctl-skip-the-anonymous-vma-naming-test-when-unsupported.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sasha Levin <sashal@kernel.org>
Subject: selftests/prctl: skip the anonymous VMA naming test when unsupported
Date: Thu, 05 Nov 2026 07:56:59 -0500

Patch series "selftests: target selection fixes for cross and LLVM builds".

A few suites select their tests from the build host instead of the
target, or depend on the host C library in ways that break cross
builds:

 - set-anon-vma-name-test fails instead of skipping on kernels built
   without CONFIG_ANON_VMA_NAME.

 - kexec only recognizes the ppc64le spelling of PowerPC and decides
   about the x86-64 jump test from the build host.

 - size links a custom _start against the static C library, which
   fails on ARM with clang and on LoongArch; it now uses nolibc.

The patches are independent of each other and apply on
mm-nonmm-unstable.


This patch (of 3):

PR_SET_VMA_ANON_NAME is only implemented when CONFIG_ANON_VMA_NAME is
enabled. Without it, set_anon_vma_name() returns -EINVAL for every
request, so set-anon-vma-name-test reports a failure on kernels that
simply do not provide the feature:

  # renaming: Expected rename_vma(...) (-22) >= 0
  not ok 1 vma.renaming

Probe the interface in the fixture setup by clearing the name of the
anonymous mapping, which succeeds whenever the feature is available,
and skip the test when the kernel rejects the request with EINVAL.

Link: https://lore.kernel.org/20261105125701.1605281-1-sashal@kernel.org
Link: https://patch.msgid.link/20261105125701.1605281-2-sashal@kernel.org
Fixes: 5290586186d2 ("selftests: prctl: Add new prctl test for PR_SET_VMA action")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Ivan Orlov <ivan.orlov0322@gmail.com>
Cc: Thomas Weißschuh <linux@weissschuh.net>

 tools/testing/selftests/prctl/set-anon-vma-name-test.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/tools/testing/selftests/prctl/set-anon-vma-name-test.c~selftests-prctl-skip-the-anonymous-vma-naming-test-when-unsupported
+++ a/tools/testing/selftests/prctl/set-anon-vma-name-test.c
@@ -93,6 +93,9 @@ FIXTURE_SETUP(vma) {
 					MAP_PRIVATE, self->fd_not_anon, 0);
 	ASSERT_NE(self->ptr_not_anon, MAP_FAILED);
 	close(self->fd_not_anon);
+
+	if (rename_vma((unsigned long)self->ptr_anon, AREA_SIZE, NULL) == -EINVAL)
+		SKIP(return, "PR_SET_VMA_ANON_NAME is not supported");
 }
 
 FIXTURE_TEARDOWN(vma) {
_

Patches currently in -mm which might be from sashal@kernel.org are


