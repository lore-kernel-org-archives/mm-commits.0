Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946210;
	b=I5Ysz/JD/qLwo1Y46RHi3ctBiuxD53Wb71yiyKVkKt2kPcK3tFN5JpYCYjJ6ikpcmX/2
	 9QCvABkGAJasOC0o1ucnf2dm2GJTg2bs6Yugm+gW5ZG3vJGyt8RwXmC15t5/lDJnCdbsG
	 Fj3KPQz2zWdUIrc6Ax4fe5F8tRY7LxXjXT5q4SAWhPY33GcoskRrlNjcZeOrGlbIkBgZh
	 Dpqt5/OdmEqabkWpMTtFQP5aTcLwWUtj1GOCLlPSrVJabiN7KGHriD06QfRYwRFgWu4l/
	 rLFst3iQYV9Bya/yxw6o7j85YakDD8LfFCGI8Pdss7dkCRC31fmCqrbR1CZVAM/reCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946210;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=+CZb+7o8vpUIqPNTw9nB9/RpzxG+r0Ps6cngmaTxdaY=;
	b=5YCuU2tDFr+31xpP2LU97wlUYRmlni0CApI224SzZrdYc5rXq1llllDzI38moF0yUWYW
	 F9UlAbfvTgSfFj1+L49gFsXnIqvfIWmThuNnq2Bc0CwwPLCkeXIIIiD1b7798e6YYGM3G
	 s3alknFLydMaGJn4QrU6ordXnVIN9gV3rTRImFiXA3OwfKSPKT0PYg/nWVOhC0p30iTas
	 f3yW2UBarI6Zp2lX+miRX8IL7XcZnx1nNG6IStkkAwZxX/8ZD92q7jaYCs4pYz7utZUOL
	 xZoXsOhaNzxHOXSywfBCGY23n/1DtLoIO47h8NNRnN/hK4RJOmmzY/U39b3Q17FVffA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aDooCYHQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A61606A329
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aDooCYHQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D553D1F00936;
	Thu, 10 Dec 2026 23:43:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946209;
	bh=+CZb+7o8vpUIqPNTw9nB9/RpzxG+r0Ps6cngmaTxdaY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=aDooCYHQfRkh+twuoT9u5ALzQiKpdKZnuBTKP1EDAhRPI/AsnSF4Izyu/7h0VJPY4
	 gpSwmCIixw02vxz1W4+DB1YbDbEzlBdcck4CfZriNwLGaMDsL5IPEGd3s4t99nNF1G
	 gIUZeAlWG423HrLLl3Vqt6tbWhsMA/tSdjvrZcfM=
Date: Thu, 10 Dec 2026 15:43:29 -0800
To: mm-commits@vger.kernel.org,thecharlesjenkins@gmail.com,shuah@kernel.org,
	oleg@redhat.com,legion@kernel.org,ldv@strace.io,evgsyr@gmail.com,
	bradley.morgan@linux.dev,renzo@cs.unibo.it,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261116134050.505355-3-renzo@cs.unibo.it>
References: <20261116134050.505355-3-renzo@cs.unibo.it>
Subject: [merged mm-nonmm-stable] selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values.patch removed from -mm tree
Message-Id: <20261210234329.D553D1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/ptrace: check that PTRACE_SET_SYSCALL_INFO rejects invalid error values
has been removed from the -mm tree.  Its filename was
     selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Renzo Davoli <renzo@cs.unibo.it>
Subject: selftests/ptrace: check that PTRACE_SET_SYSCALL_INFO rejects invalid error values
Date: Mon, 16 Nov 2026 14:40:46 +0100

At every exit stop of the set_syscall_info test, try to set with is_error
set a few values outside [-MAX_ERRNO, -1], check that
PTRACE_SET_SYSCALL_INFO fails with ERANGE and that the return value of the
system call is left untouched.

Link: https://patch.msgid.link/20261116134050.505355-3-renzo@cs.unibo.it
Signed-off-by: Renzo Davoli <renzo@cs.unibo.it>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Oleg Nesterov <oleg@redhat.com>
Cc: Dmitry V . Levin <ldv@strace.io>
Cc: Alexey Gladkov <legion@kernel.org>
Cc: Eugene Syromyatnikov <evgsyr@gmail.com>
Cc: Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/ptrace/set_syscall_info.c |   51 ++++++++++++
 1 file changed, 51 insertions(+)

--- a/tools/testing/selftests/ptrace/set_syscall_info.c~selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values
+++ a/tools/testing/selftests/ptrace/set_syscall_info.c
@@ -126,6 +126,54 @@ check_psi_exit(struct __test_metadata *_
 	}
 }
 
+/* Error values that PTRACE_SET_SYSCALL_INFO must reject with ERANGE. */
+static const long long bad_error_rval[] = {
+	0,
+	1,
+	ESRCH,
+	-4095 - 1,	/* -MAX_ERRNO - 1 */
+	-2147483647LL - 1,
+#if __SIZEOF_LONG__ > 4
+	0x100000000LL,
+	-0x100000000LL - ESRCH,
+#endif
+};
+
+static void
+check_psi_exit_bad_rval(struct __test_metadata *_metadata,
+			const struct ptrace_syscall_info *orig,
+			const struct si_exit *exp_exit)
+{
+	struct ptrace_syscall_info info;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(bad_error_rval); ++i) {
+		info = *orig;
+		info.exit.is_error = 1;
+		info.exit.rval = bad_error_rval[i];
+		ASSERT_EQ(-1, sys_ptrace(PTRACE_SET_SYSCALL_INFO,
+					 tracee_pid, sizeof(info),
+					 (uintptr_t) &info)) {
+			LOG_KILL_TRACEE("PTRACE_SET_SYSCALL_INFO: error rval %lld accepted",
+					bad_error_rval[i]);
+		}
+		ASSERT_EQ(ERANGE, errno) {
+			LOG_KILL_TRACEE("PTRACE_SET_SYSCALL_INFO: error rval %lld: %m",
+					bad_error_rval[i]);
+		}
+
+		/* the return value must be left untouched */
+		memset(&info, 0, sizeof(info));
+		info.op = 0xff;
+		ASSERT_LT(0, sys_ptrace(PTRACE_GET_SYSCALL_INFO, tracee_pid,
+					sizeof(info), (uintptr_t) &info)) {
+			LOG_KILL_TRACEE("PTRACE_GET_SYSCALL_INFO: %m");
+		}
+		check_psi_exit(_metadata, &info, exp_exit,
+			       "PTRACE_SET_SYSCALL_INFO with bad error rval");
+	}
+}
+
 TEST(set_syscall_info)
 {
 	const pid_t tracer_pid = getpid();
@@ -476,6 +524,9 @@ TEST(set_syscall_info)
 				check_psi_exit(_metadata, &info, exp_exit,
 						"PTRACE_GET_SYSCALL_INFO #1");
 
+				/* invalid error values must be rejected */
+				check_psi_exit_bad_rval(_metadata, &info, exp_exit);
+
 				/* apply the changes */
 				info.exit.is_error = set_exit->is_error;
 				info.exit.rval = set_exit->rval;
_

Patches currently in -mm which might be from renzo@cs.unibo.it are


