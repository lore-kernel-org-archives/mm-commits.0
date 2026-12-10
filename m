Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946235;
	b=poCAmlCibZeHvrG7ttLNRaN1SLmYobW6vritE5UasAgjhmNjJK39v0xiNWuu8Dx72IOp
	 jj8PW5bObuJlTgQIwXU0Slh3lfC7XGQWk6pFe08UvDT9MvfwH2QYdtVER2AHWX95xMLnq
	 D8xjmz77mNye1pZy9McZXC3JZt0/7XkiNOVEtC1uF2/x18QgtoiIQll64ukQvS2ExGVUq
	 t/83LFR5BzLOSuMuOU5eFNlncUVLgE3G9MudQNOk2wgndn6Mg7oT+SN8LV6cd5Y2GkOvM
	 Hzf5Pp2nCJ1Owb6Dwq+EPFpLair76U+7KIUWGw2A1daHc+5alerGzrPUEZxLSLCGZuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946235;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=+qPcJmR+BeziGRYeq+MxyNwfo5s6lk06pmoOSp3kWU4=;
	b=QDY9Zfiwv7m3qjP6gESyieeAm0CLu0YWaL1a6l8QrJS27uXEq6tT+MZKNtedeMg20Gjy
	 keVGqePUjwoUMjv/Khb/ut2pku4WU4VKoU2whmixbBICl9COZxQeMe3GYmvFm6bcJM+Fj
	 1q1Cp7pUU/h/BzWr16AyWGDaiWadv7J/zYOMur/5UZebY8kT5Ly5Ui0hCldHPi4akg+it
	 p/XSa7T830rgZyNy/5xpNJf3kc08ZEiRdzEDuaS1gJ9WUmefG5LK3FqDSpHnhaovq/Q7a
	 d0poe0PsI7+VmkENZ4AvtERKl/sknx1nwVEvC3jodpkq4fIF3/Ok8rEtSZlpTbV83og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZelDPuve;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0046A606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZelDPuve
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD83F1F00936;
	Thu, 10 Dec 2026 23:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946234;
	bh=+qPcJmR+BeziGRYeq+MxyNwfo5s6lk06pmoOSp3kWU4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ZelDPuve9/acly4MfTsCnpLaWNAo0utDrSiGDN4KKGHNQc5IPurP41bfZolk3Dp+b
	 f00GLEbXaq1hNzFBe9qu793xhgG9mwp+Z4CycysMvGzuAsT90hqM6tEy/pbmcISQqu
	 Jl01S+1p9aMepm1rI7EYQPOMN2wTRdPK+LuGMUg8=
Date: Thu, 10 Dec 2026 15:43:54 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,rnsastry@linux.ibm.com,
	linux@weissschuh.net,dwmw@amazon.co.uk,sashal@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261105125701.1605281-3-sashal@kernel.org>
References: <20261105125701.1605281-3-sashal@kernel.org>
Subject: [merged mm-nonmm-stable] selftests-kexec-select-tests-using-the-target-compiler.patch removed from -mm tree
Message-Id: <20261210234354.BD83F1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/kexec: select tests using the target compiler
has been removed from the -mm tree.  Its filename was
     selftests-kexec-select-tests-using-the-target-compiler.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sasha Levin <sashal@kernel.org>
Subject: selftests/kexec: select tests using the target compiler
Date: Thu, 05 Nov 2026 07:57:00 -0500

The kexec Makefile recognizes PowerPC only through the ppc64le spelling of
ARCH, so the canonical ARCH=powerpc used for cross builds omits the tests.
The x86 jump test is selected with IS_64_BIT from scripts/Makefile.arch,
which describes the build host rather than the compiler being used.  On
other architectures the Makefile includes no lib.mk rules at all, so
installation and runlist generation fail with missing targets.

Select x86 and PowerPC from the target ARCH when it is given and from the
host's SUBARCH otherwise, without assigning ARCH, so that lib.mk keeps
choosing the compiler's native clang target.  Ask the selected compiler,
including USERCFLAGS, whether it targets a 64-bit x86 ABI and whether it
targets little-endian 64-bit PowerPC.  lib.mk expands the generated
program list before it appends USERCFLAGS to CFLAGS, so the flags are
passed explicitly to keep both probes consistent.  If the compiler cannot
be run, select the jump test so that the build fails instead of silently
dropping it.  Include lib.mk unconditionally so that unsupported targets
build, install and emit an empty runlist.

Link: https://patch.msgid.link/20261105125701.1605281-3-sashal@kernel.org
Fixes: 65e38e32a959 ("selftests/kexec: Enable secureboot tests for PowerPC")
Fixes: 7615b94b6371 ("selftests/kexec: Add x86_64 selftest for kexec-jump and exception handling")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: David Woodhouse <dwmw@amazon.co.uk>
Cc: R Nageswara Sastry <rnsastry@linux.ibm.com>
Cc: Thomas Weißschuh <linux@weissschuh.net>

 tools/testing/selftests/kexec/Makefile |   30 ++++++++++++-----------
 1 file changed, 16 insertions(+), 14 deletions(-)

--- a/tools/testing/selftests/kexec/Makefile~selftests-kexec-select-tests-using-the-target-compiler
+++ a/tools/testing/selftests/kexec/Makefile
@@ -1,20 +1,22 @@
 # SPDX-License-Identifier: GPL-2.0-only
 # Makefile for kexec tests
 
-ARCH ?= $(shell uname -m 2>/dev/null || echo not)
-ARCH_PROCESSED := $(shell echo $(ARCH) | sed -e s/i.86/x86/ -e s/x86_64/x86/)
-
-ifeq ($(ARCH_PROCESSED),$(filter $(ARCH_PROCESSED),x86 ppc64le))
-TEST_PROGS := test_kexec_load.sh test_kexec_file_load.sh
-TEST_FILES := kexec_common_lib.sh
-
-include ../../../scripts/Makefile.arch
-
-ifeq ($(IS_64_BIT)$(ARCH_PROCESSED),1x86)
-TEST_PROGS += test_kexec_jump.sh
-TEST_GEN_PROGS := test_kexec_jump
+top_srcdir = ../../../..
+include $(top_srcdir)/scripts/subarch.include
+ARCH_PROCESSED := $(shell echo $(or $(ARCH),$(SUBARCH)) | sed -e s/i.86/x86/ -e s/x86_64/x86/)
+
+PROBE_CC = $(filter-out -fuse-ld=%,$(CC)) $(CFLAGS) $(USERCFLAGS) -E -P -x c -
+CC_IS_64BIT = $(shell echo __SIZEOF_LONG__ | $(PROBE_CC) || echo 8)
+PPC64LE = $(shell printf '\043if defined(__powerpc64__) && __BYTE_ORDER__ == \
+	__ORDER_LITTLE_ENDIAN__\n1\n\043endif\n' | $(PROBE_CC))
+
+ifeq ($(ARCH_PROCESSED),x86)
+TEST_PROGS = test_kexec_load.sh test_kexec_file_load.sh \
+	$(if $(filter 8,$(CC_IS_64BIT)),test_kexec_jump.sh)
+TEST_GEN_PROGS = $(if $(filter 8,$(CC_IS_64BIT)),test_kexec_jump)
+else ifneq (,$(filter powerpc ppc64le,$(ARCH_PROCESSED)))
+TEST_PROGS = $(if $(filter 1,$(PPC64LE)),test_kexec_load.sh test_kexec_file_load.sh)
 endif
+TEST_FILES = $(if $(TEST_PROGS),kexec_common_lib.sh)
 
 include ../lib.mk
-
-endif
_

Patches currently in -mm which might be from sashal@kernel.org are


