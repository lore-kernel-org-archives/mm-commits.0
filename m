Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946209;
	b=a1J1S1kPQH01kiuX8+CpomC4no1SPBuudNZTVgD0jwcf+JGIJGhQKesIHAFYdLM6Wu6y
	 xOlDIjnu5OY47rbTyekxoiBB2Rm9jkm6DTXx57/amQ8Zn6YKV29vpkql2QEi9ArGOhUht
	 KQ69ITkUHVZWffjG3Qoiv8Fimjkby9SButj6Dxz2H4HjG44qGIutlux+6uappfxEVrm10
	 zOKosY43NNNIXghVdp6a2QxY3u7/W6T7+Wj42isdo8ad/ilhzHM+K+1l4e1jsny1DvL4w
	 nLzRQ+GZohyJ3BRES0hynZpSUpwJr/299P3RujBCbDZpIMMiNGSja8jBidfRT94htmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946209;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=fHObLagI0/ZDG/dtD445jjHThO/7/9Pszyst2mJmBtQ=;
	b=fJhNWAcfHfBn8R1t7BoXcP9lSkFRht+Oz3m+jeTy+9xMKK8pcV8vpf2BauZUkk6jkyVn
	 PGgc+cbmXcgwqRfZkPZl0t+e7ZBHdjH02wv/PAD5YsYoEMBIoD2fCtxtIRl/nPtsgCp12
	 ujx0/TNkpLsXVe2J9GUg4hMuFHFpOamSIZQtH7WhWdlqGiyB6ERmBwY+kof98K9WITcCS
	 dqvyjMoGBAns6OOUXQ7h4QRDrhReEwwE9ERt5Nv6lEH0D+eGCQ6d3qd6XShFrFRqGVuwd
	 4CyjAYwOgh9WM8xozWR92XQJurRQtq7EitCjl9A4SwWVOMxwBQLntPlbQjU1LfVlL1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="uphy/5fr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0156606A327
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uphy/5fr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAA0F1F0092B;
	Thu, 10 Dec 2026 23:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946208;
	bh=fHObLagI0/ZDG/dtD445jjHThO/7/9Pszyst2mJmBtQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uphy/5frYZ1O2C6dZv+x8xnzUXaXRFEK9iLZx93fwOoUels7pyYsOdrBkaS3l1/f6
	 heV3HJ7LCuu+JeHZN6xeB328x+yF4GDWjpdDvBmdamN27gJ8c9dRABPJvjONCb675a
	 OUQtLwwZhuKJ/em1aeJdYhqvUUPElDhU610BO+ms=
Date: Thu, 10 Dec 2026 15:43:28 -0800
To: mm-commits@vger.kernel.org,thecharlesjenkins@gmail.com,shuah@kernel.org,
	oleg@redhat.com,legion@kernel.org,ldv@strace.io,evgsyr@gmail.com,
	bradley.morgan@linux.dev,renzo@cs.unibo.it,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261116134050.505355-2-renzo@cs.unibo.it>
References: <20261116134050.505355-2-renzo@cs.unibo.it>
Subject: [merged mm-nonmm-stable] ptrace-reject-out-of-range-error-values-in-ptrace_set_syscall_info.patch removed from -mm tree
Message-Id: <20261210234328.AAA0F1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ptrace: reject out of range error values in PTRACE_SET_SYSCALL_INFO
has been removed from the -mm tree.  Its filename was
     ptrace-reject-out-of-range-error-values-in-ptrace_set_syscall_info.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Renzo Davoli <renzo@cs.unibo.it>
Subject: ptrace: reject out of range error values in PTRACE_SET_SYSCALL_INFO
Date: Mon, 16 Nov 2026 14:40:45 +0100

Patch series "ptrace: reject out of range error values in
PTRACE_SET_SYSCALL_INFO", v4.

With is_error set, PTRACE_SET_SYSCALL_INFO passes info.exit.rval to
syscall_set_return_value() as an "int" error without checking it: a
positive value, or on 64-bit one outside the "int" range, turns the
error into a success or is truncated.

Patch 1 rejects with -ERANGE any error value outside [-MAX_ERRNO, -1].
Patch 2 adds a test case for this to the set_syscall_info selftest.

This series is independent of the PTRACE_SET_SYSCALL_INFO seccomp skip
and SET_IP series: they apply on top of each other in either order.


This patch (of 2):

With is_error set, PTRACE_SET_SYSCALL_INFO passes info.exit.rval to
syscall_set_return_value() as an "int" error without checking it: a
positive value, or on 64-bit one outside the "int" range, turns the error
into a success or is truncated.

Reject with -ERANGE any error value outside [-MAX_ERRNO, -1].

Link: https://lore.kernel.org/20261116134050.505355-1-renzo@cs.unibo.it
Link: https://patch.msgid.link/20261116134050.505355-2-renzo@cs.unibo.it
Fixes: 26bb32768fe6 ("ptrace: introduce PTRACE_SET_SYSCALL_INFO request")
Signed-off-by: Renzo Davoli <renzo@cs.unibo.it>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Dmitry V. Levin <ldv@strace.io>
Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
Reviewed-by: Oleg Nesterov <oleg@redhat.com>
Cc: Alexey Gladkov <legion@kernel.org>
Cc: Eugene Syromyatnikov <evgsyr@gmail.com>
Cc: Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>

 kernel/ptrace.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/kernel/ptrace.c~ptrace-reject-out-of-range-error-values-in-ptrace_set_syscall_info
+++ a/kernel/ptrace.c
@@ -1111,6 +1111,10 @@ ptrace_set_syscall_info_exit(struct task
 	if (rval != info->exit.rval)
 		return -ERANGE;
 
+	/* An error must be a negative errno value. */
+	if (info->exit.is_error && !IS_ERR_VALUE(rval))
+		return -ERANGE;
+
 	if (info->exit.is_error)
 		syscall_set_return_value(child, regs, rval, 0);
 	else
_

Patches currently in -mm which might be from renzo@cs.unibo.it are


