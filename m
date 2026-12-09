Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836981;
	b=eeKV/nlQ7E3nNYdE9o/H8msSKiBwbA/DWgn3NJUag1nJEp0LcMNEMDRzd31m3XMRSh7R
	 TXPmET6nkt8BY4dA88OmMBqd8YEaG4UHLu9PV7sDP+tdLNkDdpmZS1FvmQz/s/R+f4DVC
	 PH8xj1nYc/s6Q+x3Jk4B1ns4Oy52+VuAQHkYMLWv4++O5aquNZzAFmT0dmZ8FP6I9ufMq
	 sF/GbDr4HKQs1V7c9FSJp4QTqSaRaXVgeKcnXvJ21yT/Q3PyOLsCscvBngGr74EGPsBbF
	 iU0Fx2Btl0DfdF6Yah8rSbrUKPtQ9Rnen+dJspbnNcgstk1ImZsit6j0g8Wroavb5kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836981;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=5K1trESlUFpR3lSkRmaOADUOnKsgRJbia/oPYluzxFw=;
	b=B/DAma9xFeIE5a1HFtAV+D+IW02nevxUWroPov5WNvG4WiVQWp69Zg2v7FGDHFfdpY3V
	 41ZRoS+t5EcHakzsy9CK5VEGCO+jQb2HTOpd/PgwucRtWmIfyMbkTiGyxw0LN1iToSgSB
	 mnNYNK3FrWz1nHbfY0vIq+Ud3d/oYgpmWtDfsewN+OJvkf/4KzOIUYPwhg4kIHdVKXRwG
	 Gj9SeSlZG9PZuIzboXYL+mbiL/4eVXcFWId3FaguoG6JUYC7zBPnFm+MTAN8gSt5MfRiy
	 ujL3bchVeq1wZkiZYLig3qBChqNJGBrSuy424SavHgCpE/z4amrUME1706+U71sDNyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dtwDT5Zs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9197C606A334
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dtwDT5Zs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D61D1F0092B;
	Wed,  9 Dec 2026 17:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836981;
	bh=5K1trESlUFpR3lSkRmaOADUOnKsgRJbia/oPYluzxFw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=dtwDT5ZseEH7zQHKLA89bgkWSRLiLKNBOzLdt/cs3UK5zoSy6aqRnfBJGyHmaL/CO
	 JFMmX0P9hcWU5obb9iXK2bId95THDQ6vty7gNVz0UgOGeX5ciONDhTX8VyHbmpDlEK
	 vMttPTw0QNYSHbmdr7rmWiX7pH5KE1dOg5hJ0688=
Date: Wed, 09 Dec 2026 09:23:00 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,adobriyan@gmail.com,
	drifabdelmalekmohamedsaid@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261023183434.9109-1-drifabdelmalekmohamedsaid@gmail.com>
References: <20261023183434.9109-1-drifabdelmalekmohamedsaid@gmail.com>
Subject: [merged mm-nonmm-stable] selftests-proc-proc-empty-vm-wait-for-childs-sigsegv-instead-of-sleep1.patch removed from -mm tree
Message-Id: <20261209172301.1D61D1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/proc: proc-empty-vm: wait for child's SIGSEGV instead of sleep(1)
has been removed from the -mm tree.  Its filename was
     selftests-proc-proc-empty-vm-wait-for-childs-sigsegv-instead-of-sleep1.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
Subject: selftests/proc: proc-empty-vm: wait for child's SIGSEGV instead of sleep(1)
Date: Fri, 23 Oct 2026 19:34:33 +0100

The test had a TODO asking for a reliable way to know when the child's
munmap() has finished, and used sleep(1) in the meantime.

Unmapping the whole address space leaves the child with no code to run, so
it segfaults.  Since it is traced, the SIGSEGV stop is reported to the
parent through waitpid(), which is exactly the signal the TODO wanted. 
Wait for it there and drop the sleep and the TODO.

The stop is now consumed up front, so SIGKILL the child before the final
reap.

Link: https://patch.msgid.link/20261023183434.9109-1-drifabdelmalekmohamedsaid@gmail.com
Fixes: 5bc73bb3451b ("proc: test how it holds up with mapping'less process")
Signed-off-by: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Alexey Dobriyan <adobriyan@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/proc/proc-empty-vm.c |   24 +++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

--- a/tools/testing/selftests/proc/proc-empty-vm.c~selftests-proc-proc-empty-vm-wait-for-childs-sigsegv-instead-of-sleep1
+++ a/tools/testing/selftests/proc/proc-empty-vm.c
@@ -41,6 +41,7 @@
 #include <sys/types.h>
 #include <sys/wait.h>
 #include <unistd.h>
+#include <signal.h>
 
 #ifdef __amd64__
 #define TEST_VSYSCALL
@@ -500,13 +501,18 @@ int main(void)
 #endif
 		return EXIT_FAILURE;
 	} else {
-		/*
-		 * TODO find reliable way to signal parent that munmap(2) completed.
-		 * Child can't do it directly because it effectively doesn't exist
-		 * anymore. Looking at child's VM files isn't 100% reliable either:
-		 * due to a bug they may not become empty or empty-like.
-		 */
-		sleep(1);
+		int wstatus;
+		pid_t p;
+
+		for (;;) {
+			p = waitpid(pid, &wstatus, 0);
+			if (p == -1 && errno == EINTR)
+				continue;
+			break;
+		}
+		assert(p == pid);
+		assert(WIFSTOPPED(wstatus));
+		assert(WSTOPSIG(wstatus) == SIGSEGV);
 
 		if (rv == EXIT_SUCCESS) {
 			rv = test_proc_pid_maps(pid);
@@ -525,10 +531,8 @@ int main(void)
 		}
 
 		/* Cut the rope. */
-		int wstatus;
+		kill(pid, SIGKILL);
 		waitpid(pid, &wstatus, 0);
-		assert(WIFSTOPPED(wstatus));
-		assert(WSTOPSIG(wstatus) == SIGSEGV);
 	}
 
 	return rv;
_

Patches currently in -mm which might be from drifabdelmalekmohamedsaid@gmail.com are


