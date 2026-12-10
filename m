Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946242;
	b=z6GfuBv5wOlUmJQHLN30JRPI3Z4IVLHAdCm1Nt8MHYicEHUONWguiEcXRHtpJSOWDeaw
	 cFNfPpZtUzHLSLtdiP44ZeltgpnMZ0hWvP7Eq1FJzG4q1gfXq81VmjOpaiETssc70plf2
	 EaErmw2U2zA3/6j9nQpp6PD/qxbhx4j+HZ2VvLYFJleqCKWxL8vrSDLFMCmB6dIF7lLC+
	 vl64pJwZkfksRnl25KSsbWyGx5bybzhaRgUciuvWrChvUTyFytFP2mr8tTY84d05DsDgI
	 VUOVoOr+R8WahxDu+0c5CcZKGJNZD1H+LtI6aVqWWwQu7y3PD0vnwxOVVBFeV1YvYzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946242;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=vPcF3ew/DbjyjY1P2aXpQY+7FzUVq7x48JLksY/PmTk=;
	b=m9eo0vaTxXlJJY5jyAiVY46UIgxHZWEXoyYeLJqaeGGKXxzSecB9gBNJ2qn1H0lse16v
	 PvEorlXHdyFNcNpj3oYa+ll+0RYxlnn9KO+A/OkkIcTRusV2PtVyweQr5I6E+97gGCauo
	 SFfEfy6U1tS3Lt2P7qMt/86104yBWSugE3VEcE5dM9uAjQLaKAmbtIG6GeCaAmMOUS+1O
	 VeLzA+x9IHRJMiWb7fakpLGsOkQJ5r7tvQvRprKG3b9S9vYSzaGDd2k8TgK5PdY/cpwaG
	 94U1KEI1CfkcGRHMhSSeOcTpSQH2Q0dq7r2oFVSR2trO5tYprHpM/Hu/ePMXzxVfD/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CQmriAH1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC87606A338
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CQmriAH1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA2261F00A06;
	Thu, 10 Dec 2026 23:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946242;
	bh=vPcF3ew/DbjyjY1P2aXpQY+7FzUVq7x48JLksY/PmTk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=CQmriAH1zxGJ2c+6dDuwQMYOnQTNsGjiAfv5K3LxKq51gFSZHmdwPx2uCPdUJtgm3
	 jD3n3bQCqG4x0DLPjKQvwAMiUphbXRC2UHrMhC97sHkOksdQxfgm0Ovmu73DLQRS5i
	 WaoDDI1Hl/WYq88aykdaKQQv3dcsfyhkCE73/WvE=
Date: Thu, 10 Dec 2026 15:44:01 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,joe@perches.com,
	apw@canonical.com,akpm@linux-foundation.org,adobriyan@gmail.com,
	fuqingshuang@kylinos.cn
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261120062933.3169112-1-fuqingshuang@kylinos.cn>
References: <20261120062933.3169112-1-fuqingshuang@kylinos.cn>
Subject: [merged mm-nonmm-stable] selftests-proc-skip-fd-003-kthread-if-run-as-non-root.patch removed from -mm tree
Message-Id: <20261210234401.EA2261F00A06@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/proc: skip fd-003-kthread if run as non-root
has been removed from the -mm tree.  Its filename was
     selftests-proc-skip-fd-003-kthread-if-run-as-non-root.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Qingshuang Fu <fuqingshuang@kylinos.cn>
Subject: selftests/proc: skip fd-003-kthread if run as non-root
Date: Fri, 20 Nov 2026 14:29:33 +0800

/proc/$KERNEL_THREAD/fd can only be opened with ptrace access, so
openat() on the "fd" directory of a kernel thread returns EACCES
when the test is run as non-root.  kernel_thread_fd() conflates this
with "process is userspace process", the scan over /proc runs to
completion without finding a usable descriptor and the test exits
with 1 (KSFT_FAIL) instead of 4 (KSFT_SKIP):

  $ ./fd-003-kthread; echo $?
  1

Distinguish the two cases and skip the test like the rest of
selftests/proc does when privileges are missing, so that unprivileged
runs report "skip" instead of a false failure.

Link: https://patch.msgid.link/20261120062933.3169112-1-fuqingshuang@kylinos.cn
Fixes: b2f5de0334f0 ("tools/testing/selftests/proc: test /proc/*/fd a bit (+ PF_KTHREAD is ABI!)")
Signed-off-by: Qingshuang Fu <fuqingshuang@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Joe Perches <joe@perches.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Alexey Dobriyan <adobriyan@gmail.com>

 tools/testing/selftests/proc/fd-003-kthread.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/tools/testing/selftests/proc/fd-003-kthread.c~selftests-proc-skip-fd-003-kthread-if-run-as-non-root
+++ a/tools/testing/selftests/proc/fd-003-kthread.c
@@ -36,6 +36,7 @@
  *
  * Return /proc/$PID/fd descriptor if process is kernel thread.
  * Return -1 if a process is userspace process.
+ * Return -EACCES if run as non-root.
  */
 static int kernel_thread_fd(unsigned int pid)
 {
@@ -88,6 +89,8 @@ static int kernel_thread_fd(unsigned int
 	fd = -1;
 	if (flags & PF_KHTREAD) {
 		fd = openat(dir_fd, "fd", O_RDONLY|O_DIRECTORY);
+		if (fd == -1 && errno == EACCES)
+			fd = -EACCES;
 	}
 	close(dir_fd);
 	return fd;
@@ -168,6 +171,8 @@ int main(void)
 		pid++;
 	}
 	/* EACCES if run as non-root. */
+	if (fd == -EACCES)
+		return 4;
 	if (pid >= 1024)
 		return 1;
 
_

Patches currently in -mm which might be from fuqingshuang@kylinos.cn are


