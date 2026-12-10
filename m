Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946236;
	b=YqhfauB8m9HeFSPPmg29LVgT5LxYNGl6VCP9C2mNthY/ZVxmCyPHerteUEk76/dZQI0g
	 a2/DxRsZPJY1DcCrT3VD3CsC9ouqR1PK0fPHY/22AWpvuXV0iGyFyYfR8nzXrZVDlKrLy
	 lCmMiE/o9kuuKOCkDOnHuYEB7ahCHnZs+Vr2yd0+NxYCzM0b1dYIfI8LH0tF0UDzYzarN
	 JD7HbSuZ/1+U3g8Ah6dPBUI7O7pmGxPbjoZhWW1YJxzqGib5FNzQ/haUqatBJcHjGT5RL
	 t2fp7ofVhWKSALHVHWv5sBm5AWVnupE6JPQQHvfqF4hCkb/DC5QU6zphL687VHqljXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946236;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=sFo8Om2iwWMOabmsvO3PYuW0Jlltw9UIRTGW4Wtc2DM=;
	b=0YUtWhAYQCojlyIfsI4IqEQeqL1dBKQzJFvkAwZkIIxUmppc1MtaZ6TrK+lGxLPD26hP
	 2igWlECg2oXlH8/4SVMdLj8mDPxE6kbAtjA8Vxs9PVUrNQkbgKe3Phd1aYparJJxD/ClO
	 HwLy2OSPChiPVmfRC/DuVDa3GLwHw3rS9lsZc9F2DSy97DeDa2sGeyUbbNM3rKmzETK3m
	 JW+Mu9ErmM6UWMkZPSjfRTpMdWqmczM7PmdJRbVY0jQSnB2AE06m6y05X6ZN+9kJgUN3k
	 +JC1TAxwXdo4KM8VavFJpqUlCVcDMztQ7sMtNFL1u9kC1/2wkIFpUzGPomWfvBUveQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="JFU/A96O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3216B606A327;
	Thu, 10 Dec 2026 23:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=JFU/A96O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF1E11F0092B;
	Thu, 10 Dec 2026 23:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946236;
	bh=sFo8Om2iwWMOabmsvO3PYuW0Jlltw9UIRTGW4Wtc2DM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=JFU/A96OtZyz++7LOrWx5EELDgQtuYECEDmDjpjxfXNgED3skR8s4rYYybIvUvWQj
	 aNtjFmx2iCEXrHuajaxQ5sC/mQv24oIXm5c573zRFm7M88tcWWAHqy5qcOrX4J2bVi
	 fp5TWC4Z8e1aGMfBp/pfrgs1QdJRmgecTUhwrKv8=
Date: Thu, 10 Dec 2026 15:43:55 -0800
To: mm-commits@vger.kernel.org,wakel@google.com,w@1wt.eu,
	stable@vger.kernel.org,shuah@kernel.org,linux@weissschuh.net,
	sashal@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261105125701.1605281-4-sashal@kernel.org>
References: <20261105125701.1605281-4-sashal@kernel.org>
Subject: [merged mm-nonmm-stable] selftests-size-use-nolibc-startup-and-syscall-wrappers.patch removed from -mm tree
Message-Id: <20261210234355.EF1E11F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/size: use nolibc startup and syscall wrappers
has been removed from the -mm tree.  Its filename was
     selftests-size-use-nolibc-startup-and-syscall-wrappers.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sasha Levin <sashal@kernel.org>
Subject: selftests/size: use nolibc startup and syscall wrappers
Date: Thu, 05 Nov 2026 07:57:01 -0500

get_size provides its own _start and is linked statically against the C
library with -nostartfiles.  That combination assumes startup and TLS
details that vary between architectures and C library versions: errno
lives in thread-local storage that is never set up, and the static link
expects symbols from the skipped startup files.  CI builds have failed
with undefined _init/_fini on ARM with clang and an undefined _DYNAMIC on
LoongArch.

Build the test with the in-tree nolibc instead.  nolibc provides the
startup code, so the test returns from main(), and it provides the write()
and syscall() wrappers without the TLS errno problem.  A failing sysinfo()
is now reported as a TAP failure instead of crashing the test.  Keep the
static link and the existing TAP output.

Since the test no longer uses the system C library headers, the kernel
UAPI headers have to be installed before it is built.  Add the headers
target as an order-only prerequisite, as nolibc-test does, so that a
standalone build installs them.  Link libgcc only when the selected
compiler is GCC, which needs it for division helpers on ARM, and detect
that from the compiler rather than from LLVM so that CC=clang builds do
not try to link a libgcc that clang does not provide.

nolibc does not support arc, csky, microblaze, nios2 or xtensa, so the
test can no longer be built for those architectures.  This conversion also
makes the separate i386 vDSO workaround proposed for get_size unnecessary.

Link: https://patch.msgid.link/20261105125701.1605281-4-sashal@kernel.org
Link: https://lore.kernel.org/r/20260929043637.1917707-1-wakel@google.com
Fixes: 3ce51050fadd ("selftest: size: Add size test for Linux kernel")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Thomas Weißschuh <linux@weissschuh.net>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Willy Tarreau <w@1wt.eu>
Cc: Wake Liu <wakel@google.com>
Cc: <stable@vger.kernel.org> # 6.18.x

 tools/testing/selftests/size/Makefile   |    9 +++++-
 tools/testing/selftests/size/get_size.c |   33 ++++++----------------
 2 files changed, 17 insertions(+), 25 deletions(-)

--- a/tools/testing/selftests/size/get_size.c~selftests-size-use-nolibc-startup-and-syscall-wrappers
+++ a/tools/testing/selftests/size/get_size.c
@@ -11,26 +11,12 @@
  * own execution.  It also attempts to have as few dependencies
  * on kernel features as possible.
  *
- * It should be statically linked, with startup libs avoided.  It uses
- * no library calls except the syscall() function for the following 3
- * syscalls:
- *   sysinfo(), write(), and _exit()
- *
- * For output, it avoids printf (which in some C libraries
- * has large external dependencies) by  implementing it's own
- * number output and print routines, and using __builtin_strlen()
- *
- * The test may crash if any of the above syscalls fails because in some
- * libc implementations (e.g. the GNU C Library) errno is saved in
- * thread-local storage, which does not get initialized due to avoiding
- * startup libs.
+ * It is statically linked with nolibc startup and syscall wrappers.
+ * For output, it avoids printf by implementing its own print routines.
  */
 
-#include <sys/sysinfo.h>
-#include <unistd.h>
-#include <sys/syscall.h>
-
-#define STDOUT_FILENO 1
+#include <nolibc.h>
+#include <linux/sysinfo.h>
 
 static int print(const char *s)
 {
@@ -39,7 +25,7 @@ static int print(const char *s)
 	while (s[len] != '\0')
 		len++;
 
-	return syscall(SYS_write, STDOUT_FILENO, s, len);
+	return write(STDOUT_FILENO, s, len);
 }
 
 static inline char *num_to_str(unsigned long num, char *buf, int len)
@@ -80,8 +66,7 @@ static int print_k_value(const char *s,
 	return ccode;
 }
 
-/* this program has no main(), as startup libraries are not used */
-void _start(void)
+int main(void)
 {
 	int ccode;
 	struct sysinfo info;
@@ -91,12 +76,12 @@ void _start(void)
 	print("TAP version 13\n");
 	print("# Testing system size.\n");
 
-	ccode = syscall(SYS_sysinfo, &info);
+	ccode = syscall(__NR_sysinfo, &info);
 	if (ccode < 0) {
 		print("not ok 1");
 		print(test_name);
 		print(" ---\n reason: \"could not get sysinfo\"\n ...\n");
-		syscall(SYS_exit, ccode);
+		return 1;
 	}
 	print("ok 1");
 	print(test_name);
@@ -112,5 +97,5 @@ void _start(void)
 	print(" ...\n");
 	print("1..1\n");
 
-	syscall(SYS_exit, 0);
+	return 0;
 }
--- a/tools/testing/selftests/size/Makefile~selftests-size-use-nolibc-startup-and-syscall-wrappers
+++ a/tools/testing/selftests/size/Makefile
@@ -1,6 +1,13 @@
 # SPDX-License-Identifier: GPL-2.0-only
-CFLAGS := -static -ffreestanding -nostartfiles -s
+CFLAGS = -Os -static -nostdlib -nostdinc -ffreestanding -fno-stack-protector -s
+CFLAGS += -isystem $(top_srcdir)/tools/include/nolibc $(KHDR_INCLUDES)
 
 TEST_GEN_PROGS := get_size
 
 include ../lib.mk
+
+CC_IS_GCC := $(shell printf '\043if defined(__GNUC__) && !defined(__clang__)\nGCC\n\043endif\n' | \
+	$(CC) $(CFLAGS) -E -P -x c - 2>/dev/null)
+LDLIBS += $(if $(filter GCC,$(CC_IS_GCC)),-lgcc)
+
+$(OUTPUT)/get_size: | headers
_

Patches currently in -mm which might be from sashal@kernel.org are


