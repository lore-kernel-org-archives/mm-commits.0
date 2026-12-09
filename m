Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795105;
	b=21tHAT+09eiyBZLCdpTmYuKynfmeC+U8OTpX0JxYf7lvjPzF+z7hfijFe0ERuoEqHktX
	 869jUT+FAXe0VaGQxV8OaL94IGM67XGRpsL7gLN+SlBZx9DA22veqSJmiMbozICFPcMy8
	 nVwq+XAnO0xDF4HkiDrD97PUsYJVNHoXGjpoCutnym/awkU+XgEMpN/pjXwTiltxJQxcN
	 mAWTOvlHNjF60HmwWFrf2ZgNpPiYW0bYwV5U/Gd4etHrrFiW4jdAWQzBzy683L85gkVUL
	 TNBXdYWOdZ2yX7l/M9uFbcjj8bb+yI9yh/bXPolkWeBEpmwiNbh8VY4UdIKyEbx2FwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795105;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=PF5dCJyr0Xu8szThRp5MWB39wCqblgG7G8biyF6gkGU=;
	b=aUJbRRV41721oM7t/VMlN+HLlMFekW/qi87ev4NJ3bHv5EsRaUIWr3HS4NuV9ESWjY4x
	 0JBOLzS3yegG8jEa+g5PDwyWRhWl2T8ccnsMDh0O1SdZiLP4lP7E4Co3w9tjdCfOmU1OB
	 O8gqmSwp6WJi5OH92OMwi8Zt1umm4oA66Hu7b4AWJ1l4yolvbNadpLY+dEnhnc1F3dPJB
	 SkF/bJaJUL33iv/qxmm8yd/rNM/Mfqkn2101ajxp3orKRHSG8nLdQJGGrWmJ0SHQr2EhX
	 RDfDgE28BgSdu/oJltzh85iRDZESnYBb1l0gd7gLRfGqdIrQuBiFeCvwXb3pn5J+u8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="J/w6e+3q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDBF606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=J/w6e+3q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9835D1F0092B;
	Wed,  9 Dec 2026 05:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795105;
	bh=PF5dCJyr0Xu8szThRp5MWB39wCqblgG7G8biyF6gkGU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=J/w6e+3qk+QmkI0TH5Y1kWBMBx0O3f5ULNGMs8+XvE3jgBgYQfH4oU2mt4VRmeyNx
	 +/8ReFSWD2XQ6eb6C9qHzuc6ITgfCv5UARF30uXD6vvJrah8tHc4B+6YjEV5ozA7/M
	 H/7scn1UZit2lNzQZQltLhGnNyxaTDkr1RGFnbqY=
Date: Tue, 08 Dec 2026 21:45:05 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,shuah@kernel.org,
	hao.ge@linux.dev,sashal@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103155454.534649-1-sashal@kernel.org>
References: <20261103155454.534649-1-sashal@kernel.org>
Subject: [merged mm-stable] kselftest-alloc_tag-use-the-ll64-types-on-powerpc64.patch removed from -mm tree
Message-Id: <20261209054505.9835D1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: kselftest: alloc_tag: use the ll64 types on powerpc64
has been removed from the -mm tree.  Its filename was
     kselftest-alloc_tag-use-the-ll64-types-on-powerpc64.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sasha Levin <sashal@kernel.org>
Subject: kselftest: alloc_tag: use the ll64 types on powerpc64
Date: Tue, 03 Nov 2026 10:54:54 -0500

On powerpc64 __u64 is an unsigned long unless __SANE_USERSPACE_TYPES__ is
defined, so printing and scanning the __u64 fields with %llu warns:

  allocinfo_ioctl_test.c:93:73: warning: format '%llu' expects argument of type 'long long unsigned int', but argument 2 has type '__u64' {aka 'long unsigned int'} [-Wformat=]

Define __SANE_USERSPACE_TYPES__, as other selftests do.

Link: https://patch.msgid.link/20261103155454.534649-1-sashal@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Suren Baghdasaryan <surenb@google.com>
Acked-by: Hao Ge <hao.ge@linux.dev>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/alloc_tag/allocinfo_ioctl_test.c |    1 +
 1 file changed, 1 insertion(+)

--- a/tools/testing/selftests/alloc_tag/allocinfo_ioctl_test.c~kselftest-alloc_tag-use-the-ll64-types-on-powerpc64
+++ a/tools/testing/selftests/alloc_tag/allocinfo_ioctl_test.c
@@ -1,4 +1,5 @@
 // SPDX-License-Identifier: GPL-2.0-only
+#define __SANE_USERSPACE_TYPES__
 
 /* kselftest for allocinfo ioctl
  * allocinfo ioctl retrieves allocinfo data through ioctl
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

