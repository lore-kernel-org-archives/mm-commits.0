Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836994;
	b=n28YPW/R/HsGI8T3pCtM9bhGsUTZwWrBSUF/zIzf6u8GpTaWnVQWi1XY0uSya2fz6PmD
	 bk923nZbmh8wM7J/j5f/m8PR5zfS74aHBOPKfZJGmz6KSBhfCops0o0Pi60M4Ml08OmZb
	 /bXfqhmgn+XB/K6wQT76Vqqz8HE4Uhh6s0NA2ji8vmMA1C+iDYTxQjJwVl2Q95gA3PwgJ
	 55BzkcA09imO2rU9janwpv+geoBqdRB7TAB31RW6R7bV1Y7xdG8GtVd2ptoaoffA5tlBo
	 8g+TMPQpvwMHI6SWQXAQjlomgOyA3kNXHVPfBU2J2BrHeCLnuPmeZ8gapmwdq1mAYMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836994;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=zUeukrdQONRMbVPCC424v7mkmpyqHOfV08judsIf/Hw=;
	b=wzZd+tH2Gv1QJy3WSo4H7B+llsoDBhtkFhtMEyLEN04JcY0a/bS7oOSKATRn9JxErOcF
	 JQ27fteefAhpeIuKL8Z6AxVSDV05Dkgij1t7CGksBKvFzmJWk/5rakyJrgHONs2P42qpz
	 aHg67QgIUjSXERLd+a6LXzaspwubfOKmuNX1TFRi7jAHI6jhCOQkU41YTf4A4dptfPUJf
	 idw4FlPW7ZweavUivehw1+dmqDdBoqy/g/IKlSoPtRmfHEUH12tCDuYntiVb9EfzIEgyL
	 ryk6is345E7R9AOV6fy8ULpFTqZ8ql3crYhJZ8+L/ebt6PT0AWj2ToejjWmsE1mSi9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tzsB3xJa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C21E606A32F
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tzsB3xJa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1141A1F0092B;
	Wed,  9 Dec 2026 17:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836994;
	bh=zUeukrdQONRMbVPCC424v7mkmpyqHOfV08judsIf/Hw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=tzsB3xJaCXNNJpEzHdv9stEEVCGaVU1zSVOg91wfQegTtnR8hjX7N97jrPLgfZEjd
	 qrmbC4Wow/Ip0DQu5tVeBp1gqSwcPAEUdzrBuljkp9OmR3I5wzqT9nPVuCdqK4z/EG
	 iU1hVHQRTYyseNY2zLzdTITSu/XZYR+weXR1GC9M=
Date: Wed, 09 Dec 2026 09:23:13 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,shuah@kernel.org,
	andrii@kernel.org,sashal@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103142304.122564-1-sashal@kernel.org>
References: <20261103142304.122564-1-sashal@kernel.org>
Subject: [merged mm-nonmm-stable] selftests-proc-search-the-kernel-headers-before-the-tools-copies.patch removed from -mm tree
Message-Id: <20261209172314.1141A1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/proc: search the kernel headers before the tools copies
has been removed from the -mm tree.  Its filename was
     selftests-proc-search-the-kernel-headers-before-the-tools-copies.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sasha Levin <sashal@kernel.org>
Subject: selftests/proc: search the kernel headers before the tools copies
Date: Tue, 03 Nov 2026 09:23:04 -0500

The proc tests are the only selftests that add $(TOOLS_INCLUDES) without
$(KHDR_INCLUDES) in front of it.  The <linux/types.h> in
tools/include/uapi then replaces the real one, and unlike the real one it
does not include <asm/types.h>.  On powerpc and s390, <signal.h> pulls in
the kernel's asm/sigcontext.h, which needs __vector128 from asm/types.h,
so eight proc tests fail to build on powerpc and six on s390:

  /usr/lib/linux/uapi/s390/asm/sigcontext.h:73:9: error: unknown type name '__vector128'

Put $(KHDR_INCLUDES) before $(TOOLS_INCLUDES), as the other selftests that
use TOOLS_INCLUDES do, so that <linux/types.h> comes from the headers of
the kernel under test.

Link: https://patch.msgid.link/20261103142304.122564-1-sashal@kernel.org
Fixes: 81510a0eaa69 ("selftests/proc: add PROCMAP_QUERY ioctl tests")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Andrii Nakryiko <andrii@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>

 tools/testing/selftests/proc/Makefile |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/tools/testing/selftests/proc/Makefile~selftests-proc-search-the-kernel-headers-before-the-tools-copies
+++ a/tools/testing/selftests/proc/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 CFLAGS += -Wall -O2 -Wno-unused-function
-CFLAGS += $(TOOLS_INCLUDES)
+CFLAGS += $(KHDR_INCLUDES) $(TOOLS_INCLUDES)
 LDFLAGS += -pthread
 
 TEST_GEN_PROGS :=
_

Patches currently in -mm which might be from sashal@kernel.org are

selftests-prctl-skip-the-anonymous-vma-naming-test-when-unsupported.patch
selftests-kexec-select-tests-using-the-target-compiler.patch
selftests-size-use-nolibc-startup-and-syscall-wrappers.patch
selftests-acct-make-the-busy-loop-sink-volatile.patch
kallsyms-embed-source-file-line-info-in-kernel-stack-traces.patch
kallsyms-extend-lineinfo-to-loadable-modules.patch
kallsyms-delta-compress-lineinfo-tables-for-27x-size-reduction.patch
kallsyms-add-kunit-tests-for-lineinfo-feature.patch

