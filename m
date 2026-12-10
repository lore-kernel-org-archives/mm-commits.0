Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946211;
	b=krIIG2OAuVIz5LG+Y4jSWtVtmAd1GTHE+Mc6VoQ1VZakWwPcRpP7MBiKfluWTQpEQrtB
	 v43DHwiAfFsEvdNO2x4B5VTzhEk0JDpXmIwoCrz00MiSGmSPmmGoo3MkdgQe0ARrPcLKs
	 CubuAxw2t0OwYj1m0slR+o+syvi8EAjdAdkHRHJhb8iaAdFZsH3BxTt8CvnM3hEcfZqxg
	 Z26wM8y/RhME6Itih9T+HZtldQtQ4jTtaMcTpg+fUIzdi0VTSSwyEWkeSA2ZicKvIxgs7
	 DQpcjkng1Cm16ALJCAVNzaQPt6/iUxWN/JBjry5pF14fnJGITd4q57lKqRw6jwkoVrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946211;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=J0EI1j5PvT20daGzaK1SNbgBRPPr4kvVk3dyyMXZ+Nk=;
	b=RyKpRGT/qOZam/551Id6B1cAfSkmULPVx9jwB0m6U1iyZap8k19G2UlUnlIRGxCgoxyY
	 xoK68PwOtJ4zks54BVEie8+1/JAHlOVPLJjSvZzeBeYk+9ARS63DujRp1gECRdyv3+nNp
	 sm+BHiwNBjSdMtFvk1kghLIou6qmy5nbOcmj20u/+nIKRBgKkiAxIv9bGAeZJ37dPk9Cm
	 nqVqBPzbEePG4oss3RrgoKg5rH5HWNKO6odYW/6ZdDosz2TH+EHL5zApT7KaHnVIMOTeF
	 mKl9Oy/ZNWBp+4CaJH1B0dNhR+tkAi8Y+xwrZ4qRq4dzubK98WNpjmafm5+pfSzA3QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=W9WrOnki;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4018C606A327
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=W9WrOnki
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09DD91F0092B;
	Thu, 10 Dec 2026 23:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946211;
	bh=J0EI1j5PvT20daGzaK1SNbgBRPPr4kvVk3dyyMXZ+Nk=;
	h=Date:To:From:Subject;
	b=W9WrOnkief/5UxLOq0yAhoMsXv9k+/K1/lxBYR8rJjsJVfFxn+Fk5o5j6lWZaI2RM
	 0aE5fkGWuZLNFnED1cYLuLjx02PW4S4iQZPqsZBeYQrwutgybzKOVLfrrAk8Rdydz9
	 tmqNBBRaonsUF1bH3dbsWN6b3P79vrP+2h6VyGAw=
Date: Thu, 10 Dec 2026 15:43:30 -0800
To: mm-commits@vger.kernel.org,thecharlesjenkins@gmail.com,shuah@kernel.org,
	renzo@cs.unibo.it,oleg@redhat.com,legion@kernel.org,ldv@strace.io,
	evgsyr@gmail.com,bradley.morgan@linux.dev,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged mm-nonmm-stable] selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch removed from -mm tree
Message-Id: <20261210234331.09DD91F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/ptrace: test the lowest valid syscall error
has been removed from the -mm tree.  Its filename was
     selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: selftests/ptrace: test the lowest valid syscall error
Date: Mon, 16 Nov 2026 22:27:14 +0000

PTRACE_SET_SYSCALL_INFO must reject values below -MAX_ERRNO while
accepting -MAX_ERRNO itself. Name the bound locally for this userspace
selftest, and add a successful exit-stop case at that boundary. Retain
the existing -EISDIR case. The tracee checks the resulting errno.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
Reviewed-by: Renzo Davoli <renzo@cs.unibo.it>
Tested-by: Renzo Davoli <renzo@cs.unibo.it>
Cc: Alexey Gladkov <legion@kernel.org>
Cc: Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: Dmitry V . Levin <ldv@strace.io>
Cc: Eugene Syromyatnikov <evgsyr@gmail.com>
Cc: Oleg Nesterov <oleg@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/ptrace/set_syscall_info.c |   25 +++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

--- a/tools/testing/selftests/ptrace/set_syscall_info.c~selftests-ptrace-check-that-ptrace_set_syscall_info-rejects-invalid-error-values-fix
+++ a/tools/testing/selftests/ptrace/set_syscall_info.c
@@ -15,6 +15,8 @@
 #include <linux/types.h>
 #include <linux/ptrace.h>
 
+#define MAX_ERRNO 4095
+
 #if defined(_MIPS_SIM) && _MIPS_SIM == _MIPS_SIM_NABI32
 /*
  * MIPS N32 is the only architecture where __kernel_ulong_t
@@ -131,7 +133,7 @@ static const long long bad_error_rval[]
 	0,
 	1,
 	ESRCH,
-	-4095 - 1,	/* -MAX_ERRNO - 1 */
+	-MAX_ERRNO - 1,
 	-2147483647LL - 1,
 #if __SIZEOF_LONG__ > 4
 	0x100000000LL,
@@ -325,6 +327,27 @@ TEST(set_syscall_info)
 			}
 		},
 
+		/* change scno, change non-error rval to -MAX_ERRNO */
+		{
+			{
+				{
+					__NR_chdir,
+					{
+						dummy[0], dummy[1], dummy[2],
+						dummy[3], dummy[4], dummy[5]
+					}
+				}, {
+					__NR_getppid,
+					{
+						dummy[0], dummy[1], dummy[2],
+						dummy[3], dummy[4], dummy[5]
+					}
+				}
+			}, {
+				{ 0, tracer_pid }, { 1, -MAX_ERRNO }
+			}
+		},
+
 		/* change scno and all args, change non-error rval */
 		{
 			{
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

selftests-mm-mlock2-tests-skip-overflow-tests-in-32-on-64-compat-mode.patch
lib-test_hmm-serialize-chunk-removal-with-migration.patch
mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix-fix.patch
alloc_tag-introduce-ioctls-to-toggle-allocation-tracepoints-fix.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target.patch
mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target-fix.patch
mm-hmm-refuse-secretmem-vmas-in-hmm_range_fault-fix.patch
powerpc-mm-radix-map-only-the-requested-vmemmap-range-with-base-pages.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

