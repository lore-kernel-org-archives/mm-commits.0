Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836998;
	b=v9JMAizuodWu2jjVsZ2A+M5XuIMXmt/VXzgDcOhlGh7aPK1Fp8WyAr1PwwzsPLC1M+6b
	 ERGfDRJZ4SkCA0ePA2QawhtB0cPy82ccaW5axKdCIUtmLapd2rR8xojPywNjJX/9V0VDC
	 pkn13iRwWLwoiyyju+zE8hY52UQp/9ZiS5pFu7GYp6hwvockMFdTkjXmxkMgD0susahuw
	 2Y5joLe428wgLcTPHyypoDqPKw+OfL31PJAISarsaX0bCytvNhavq1ieK3F+SL/MmoZNd
	 2GiguE2941RRkFNo4G6Mx7CfT8qteK2j/iex1ot0vERSrv8jtF2Vysn9TYg8HrteCPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836998;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=QA78CB5F4xkLzjUu0a2+IiA/h9c9FrFWSbra2lIQ28s=;
	b=P6uWvyQxIs3M8UI6C4lyRbi2/MhWyFN+vvM/08axkKoUb/A2CbALbck+3EbEGS4EigB3
	 00+rs97OMsLz7BjH1N3Pi+q2LZNCADtYQfx7REDN5rWiPe/SvY3Ix1boUMqpsseLqX0nl
	 TOfWBuUQVydzgDjXJn9DYKZ2NS6kq60+yRlA+7uOVrhkgMx89+dRvvOZ0SLD5mDSrH9DT
	 TXxkxxnlGAXXdKefDNuxTOvS8IJh6WQ+iAZsQhgAHjo3XppsSldcNe3kRRBKIE2seOcWw
	 kvVJxYZWzw6JRwOo5OKA5JYNZR+f8VLujKRQQjwsY+HUxdpYE44F+prqFv/quW4Regg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sBUCo1Fl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1EF606A335
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sBUCo1Fl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECA3C1F00936;
	Wed,  9 Dec 2026 17:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836998;
	bh=QA78CB5F4xkLzjUu0a2+IiA/h9c9FrFWSbra2lIQ28s=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=sBUCo1Fl21TXPxf1mL0ZSJ41u2RR7x2IoBKoiRMhPVJi6uEjE159dwC7saZefdLO5
	 V5hlKojUMMESVTP2/n/YG6z1IU7PNB5pwTFvrJ/OInlZ8qPb8+deU+zxcbhSQOWd0l
	 nYS3IPbgLVZVrtjd4+vTVaeBw4mt7ud/gDMNQ2nU=
Date: Wed, 09 Dec 2026 09:23:17 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,aleksey.oladko@virtuozzo.com,
	sashal@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261104193639.333186-1-sashal@kernel.org>
References: <20261104193639.333186-1-sashal@kernel.org>
Subject: [merged mm-nonmm-stable] selftests-prctl-select-the-tests-by-arch-alone.patch removed from -mm tree
Message-Id: <20261209172317.ECA3C1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/prctl: select the tests by ARCH alone
has been removed from the -mm tree.  Its filename was
     selftests-prctl-select-the-tests-by-arch-alone.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sasha Levin <sashal@kernel.org>
Subject: selftests/prctl: select the tests by ARCH alone
Date: Wed,  4 Nov 2026 14:36:39 -0500

The prctl tests are only built for x86, and only when CROSS_COMPILE is not
set.  In every other case the Makefile defines no rules, so building or
installing the suite fails:

  make[1]: *** No targets.  Stop.

TuxMake sets CROSS_COMPILE for every build, native x86_64 ones included,
so CI systems that use it, such as KernelCI, see prctl fail on every
architecture and never build its tests.

Like breakpoints, ipc and x86, decide by ARCH alone whether the tests are
built, and give the Makefile empty targets on other architectures, as
sparc64 and drivers/s390x/uvdevice do, so that the suite builds and
installs nothing there.

Link: https://patch.msgid.link/20261104193639.333186-1-sashal@kernel.org
Fixes: 92dd8dd4d07f ("selftests: move prctl tests from Documentation/prctl")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Aleksei Oladko <aleksey.oladko@virtuozzo.com>

 tools/testing/selftests/prctl/Makefile |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/tools/testing/selftests/prctl/Makefile~selftests-prctl-select-the-tests-by-arch-alone
+++ a/tools/testing/selftests/prctl/Makefile
@@ -1,5 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0
-ifndef CROSS_COMPILE
 ARCH ?= $(shell uname -m 2>/dev/null || echo not)
 override ARCH := $(shell echo $(ARCH) | sed -e s/i.86/x86/ -e s/x86_64/x86/)
 
@@ -10,5 +9,8 @@ all: $(TEST_PROGS)
 
 include ../lib.mk
 
-endif
+else
+nothing:
+.PHONY: all clean run_tests install
+.SILENT:
 endif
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

