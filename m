Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946260;
	b=QV4xfUu5pqOmb6msskBfvOQDnGjvxG3TkBXtkjfV3JrtUSgzuJRCbZRFJ3KdVySj9oKv
	 lJsv3RxdB+hA+yiy0rVmtO66LnYqAXuo0bxQjUz3RIOmuhF0kzjIX0F/M6Qom4ZQLOc8P
	 Kg7T6CN9idN69jV5JBkeq+w5lZOhg83aphjf0/QC03uvOzRONpKHeFP87fpnnnED2vc2D
	 Rx+xTQine2NWPCoKQweJ6EnuGPmpMipDzd1ViPuN4/IAnEejqAullStjxMZlXyKrk4ZmE
	 PsSIOJzna6BPNEZl+wmCJvPaccwT9J0hnFJiT4iHa2rYSFaH6eEa2NMm9Cv+wYLhn8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946260;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=5TD+pybUMutVa9DbKMEj8Lk/U/bkx2NbEb0HZRCFxxs=;
	b=DbHM79S3rt/MNcRofY+7uYmPvXJl7ibk4e2Kp5d02eeROdYkBwlx0QtYTZmzxnqa4wrB
	 8DFLXcGXAFXvz7aQXMJD894jUNEEde0pVrTdpazXtClnaGu0bvFeSfwqtNvUtbD+A51Wm
	 s1t9iF3i0M7nUV3j2eDX91miMCO6dcPji3Mx/D8O6CO6B0va+pjeksNpXWa3hMSLONXuH
	 RWfNXwktPn8d6SYVVHOl2dDhyOj1aJ5kD2Uihs9ZSBqpOMBV4SZvt4k0Jbr6I6aa/wQUB
	 Pj0SLVPgfCdefAVzZmkgm7hD7xv1wANVy4demlbajiW+W/yX4wcuWaTZI15DXKFf5nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=N4CgRpqz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059E5606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=N4CgRpqz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3D851F00A04;
	Thu, 10 Dec 2026 23:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946259;
	bh=5TD+pybUMutVa9DbKMEj8Lk/U/bkx2NbEb0HZRCFxxs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=N4CgRpqzs21N63ZGieNYqZCSK7L68lKLpocmm8eApdWAeQEHMKzdrOnjn01xq9Csc
	 zampxezj8U0+6jUsP4VKFq7NRoo+NWcQSHuTgy5Zj1w7iEsEE7PtXowT2m3R4vhyao
	 5wiz9mavycGW4IuOajI8E4Z7Usidgyf/OCJtYI+w=
Date: Thu, 10 Dec 2026 15:44:19 -0800
To: mm-commits@vger.kernel.org,j4g8y7@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261130-nmi-backtrace-fix-typos-v1-1-1ef84a82593d@gmail.com>
References: <20261130-nmi-backtrace-fix-typos-v1-1-1ef84a82593d@gmail.com>
Subject: [merged mm-nonmm-stable] lib-nmi_backtrace-fix-two-typos-in-log-messages.patch removed from -mm tree
Message-Id: <20261210234419.C3D851F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/nmi_backtrace: fix two typos in log messages
has been removed from the -mm tree.  Its filename was
     lib-nmi_backtrace-fix-two-typos-in-log-messages.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Gabor Juhos <j4g8y7@gmail.com>
Subject: lib/nmi_backtrace: fix two typos in log messages
Date: Mon, 30 Nov 2026 20:47:22 +0100

Both messages in the nmi_trigger_cpumask_backtrace() are contains typos. 
In the first message, the colon is misplaced, it should be printed before
the bitmask.  In the second message, 'CPUS' should be written as 'CPUs'.

Fix both.

Link: https://patch.msgid.link/20261130-nmi-backtrace-fix-typos-v1-1-1ef84a82593d@gmail.com
Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 lib/nmi_backtrace.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/lib/nmi_backtrace.c~lib-nmi_backtrace-fix-two-typos-in-log-messages
+++ a/lib/nmi_backtrace.c
@@ -66,7 +66,7 @@ void nmi_trigger_cpumask_backtrace(const
 		nmi_cpu_backtrace(NULL);
 
 	if (!cpumask_empty(to_cpumask(backtrace_mask))) {
-		pr_info("Sending NMI from CPU %d to CPUs %*pbl:\n",
+		pr_info("Sending NMI from CPU %d to CPUs: %*pbl\n",
 			this_cpu, nr_cpumask_bits, to_cpumask(backtrace_mask));
 		nmi_backtrace_stall_snap(to_cpumask(backtrace_mask));
 		raise(to_cpumask(backtrace_mask));
@@ -81,7 +81,7 @@ void nmi_trigger_cpumask_backtrace(const
 	}
 
 	if (!cpumask_empty(to_cpumask(backtrace_mask))) {
-		pr_warn("After " __stringify(NMI_BT_TIMEOUT_SEC) " seconds, these CPUS still haven't responded to the NMI: %*pbl\n",
+		pr_warn("After " __stringify(NMI_BT_TIMEOUT_SEC) " seconds, these CPUs still haven't responded to the NMI: %*pbl\n",
 			cpumask_pr_args(to_cpumask(backtrace_mask)));
 
 		nmi_backtrace_stall_check(to_cpumask(backtrace_mask));
_

Patches currently in -mm which might be from j4g8y7@gmail.com are


