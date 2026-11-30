Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078401;
	b=nMloZzdfs5RCUYCemUxVgNtxYutYS+pz4wJ3n3mX8MGy2fDA0iVb2G6nBvopLLUhgj8y
	 oBQkiStXF6L41DDuTdpnUfohPwgtaEMGnLnUGtXIiDh0jn8pr4csVWJ1Wnb16VoE87L7c
	 uRGuQAofUzzYSKNYYJ52YHhwF5fvS3SJKLg01NYc2B75Skqs9WdiOx8bZqMXb+Ta4CwbR
	 TUOqV0ozb85LbZy24ZKKPR85sxZ3nQIQPAjVcmxypPwHbLk658V3oQklLPoinu3uYaa3v
	 oNdysJsj2H+Sw9ikYBBgV5Nmc0juchBQ0aUGyPDADCT5EaqRkdp+5xqs48x4mPZ9F7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078401;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=0vFYNqbGArHYvTdm4AL4lFkwSEdSMr7IjCK8K4lKb38=;
	b=AxMKOvbXAMdp/zXfOJhJZk8r2bo6C2SMNCEIWbNba0ElrGat/W+BsTZ+0cfNqRkhx+2n
	 nXA32qsyvKQ5S7yaXBy+S8V1qynHJCcu7+ObR5uVS2wE3X38JaRIEpusMf6H2qiyaAadT
	 zJ0NPM8G6lt/WX1MG+Vor2/Q/YjHWWw6Sv2ZYRKJuru0I0Hdjb70ZIFCDflzmaLpjE6wP
	 VjUNuFY+vWyc5ZrwBUPN1SpcO3mO1bzs/qTZphYE1E6Ry9fyYKjJYnuY8ROf8MloovkaM
	 F9YHqzVxjadRnJ+zqw3HXr8G83B3lA1N7wppNdXPccx6hRcf3AOO7uMCCjM7EuKTnqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=peKIPkPx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55792606A32F
	for <mm-commits@vger.kernel.org>; Mon, 30 Nov 2026 22:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=peKIPkPx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F18A61F00896;
	Mon, 30 Nov 2026 22:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796078401;
	bh=0vFYNqbGArHYvTdm4AL4lFkwSEdSMr7IjCK8K4lKb38=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=peKIPkPxZLa+P0OZiJtO3Ekl0htUCuZEgTaoLfYtAT4e0eyaJo6n7GV+cj4mcn1iv
	 HjwzavYtJc28ZmsKNrSJYc13X2bYKiQzJbEnyJFsvEx3bD/+8RHdvtkMQMLfiHMSga
	 ICe4NrzazQ3vvqULn3DPpVg0E19KY/gnQZFlkX9k=
Date: Mon, 30 Nov 2026 14:40:00 -0800
To: mm-commits@vger.kernel.org,j4g8y7@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261130-nmi-backtrace-fix-typos-v1-1-1ef84a82593d@gmail.com>
References: <20261130-nmi-backtrace-fix-typos-v1-1-1ef84a82593d@gmail.com>
Subject: + lib-nmi_backtrace-fix-two-typos-in-log-messages.patch added to mm-nonmm-unstable branch
Message-Id: <20261130224000.F18A61F00896@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: lib/nmi_backtrace: fix two typos in log messages
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     lib-nmi_backtrace-fix-two-typos-in-log-messages.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/lib-nmi_backtrace-fix-two-typos-in-log-messages.patch

This patch will later appear in the mm-nonmm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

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

lib-nmi_backtrace-fix-two-typos-in-log-messages.patch

