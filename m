Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798159642;
	b=3T2trAcALtGtU1XeMoLS29De721P4lROV04wr8F8eNa1fFmFnzsQsRhwF63QTdEEDS5H
	 aNoMwXPUTy3hmPbypvlGLkZYq6KiK+NH1pvIqLHMbinq81nwFpaSis4ovu5TI81b3T9oc
	 YjOEVYeHdvLNTlETNv/PncDJcOCVW48DYmRgdP4qx88ld2100LP5pg6S+Ekn02RvI4wy7
	 +wRjgDfJO9Ew4qUhEepj+oE1T3Ev1DmpYMZz4NMoDSjVf6hVGF0aZ+yJ+JEId1kdkoVbG
	 efs4woBRSo/CZpgc42Qh41KsUp7iFBHAPUj8dmZL70M+AddOuYIe1GTPOWJDSUkkMiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798159642;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=tvscSiCE0Si4+gmP1xcOm1/CGagCIDPJizIGXI6oIbg=;
	b=SYT0dmT3c8zpDTqk2vGftUItk7Fw3ZFKyr1cM2V67UnKkwWB7bzgWT/6wwORMqWORnrj
	 slQiEeUbdBnZaPBOiWtNxcSto0a9umUdvoMEXTi7IbD9DNta7CjEMWeP7loWDbtBnrMZi
	 7u8IaD7FbPG1DP/PX7+hNhA+s8GlUlK8CPIJ3ZbN4siNgfPkdvwE2wqUg+pl55LK/Gtp+
	 qAHBQY1khk7Q3bGgihZG6VFj6J3ndd2nikpP7I5/E7ddrZ6wJyrXnQhMkULNmdrVmfXPg
	 hi2as0ypoti/h/eRT0RdNqbGM5PJgrBOhNkCnDEYsof/Sy42g/muHxRbx1MzPdycYOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wVe8wGKh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7736606A31A
	for <mm-commits@vger.kernel.org>; Fri, 25 Dec 2026 00:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wVe8wGKh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A8971F000D9;
	Fri, 25 Dec 2026 00:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798159642;
	bh=tvscSiCE0Si4+gmP1xcOm1/CGagCIDPJizIGXI6oIbg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=wVe8wGKhJJfN/708DieQnZsPYeuhXbIum/QEFlMpORrXbOU1G+jyjG/EysO/qBEro
	 zOYWp4q+ydRCU+3P3NQz4dXkvPDZnsu5iRoun78X5NtxI+AoRqjzyuvBPl+JHUXG3K
	 xfnsumwuq7tdd4R1pEDfHY4a9nIP5SKzOq8PbORc=
Date: Thu, 24 Dec 2026 16:47:21 -0800
To: mm-commits@vger.kernel.org,jeff.johnson@oss.qualcomm.com,
	ram.dwivedi@oss.qualcomm.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261223140358.2717676-1-ram.dwivedi@oss.qualcomm.com>
References: <20261223140358.2717676-1-ram.dwivedi@oss.qualcomm.com>
Subject: + mailmap-add-entry-for-ram-kumar-dwivedi.patch added to mm-nonmm-hotfixes-unstable branch
Message-Id: <20261225004722.2A8971F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mailmap: add entry for Ram Kumar Dwivedi
has been added to the -mm mm-nonmm-hotfixes-unstable branch.  Its filename is
     mailmap-add-entry-for-ram-kumar-dwivedi.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mailmap-add-entry-for-ram-kumar-dwivedi.patch

This patch will later appear in the mm-nonmm-hotfixes-unstable branch at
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
From: Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Subject: mailmap: add entry for Ram Kumar Dwivedi
Date: Wed, 23 Dec 2026 19:33:58 +0530

Map the old quicinc.com email address to the current oss.qualcomm.com
address.

Link: https://patch.msgid.link/20261223140358.2717676-1-ram.dwivedi@oss.qualcomm.com
Signed-off-by: Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>

 .mailmap |    1 +
 1 file changed, 1 insertion(+)

--- a/.mailmap~mailmap-add-entry-for-ram-kumar-dwivedi
+++ a/.mailmap
@@ -913,6 +913,7 @@ Ralf Wildenhues <Ralf.Wildenhues@gmx.de>
 Ram Chandra Jangir <quic_rjangir@quicinc.com> <rjangir@codeaurora.org>
 Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com> <quic_ramess@quicinc.com>
 Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com> <ramess@codeaurora.org>
+Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com> <quic_rdwivedi@quicinc.com>
 Randy Dunlap <rdunlap@infradead.org> <rdunlap@xenotime.net>
 Randy Dunlap <rdunlap@infradead.org> <randy.dunlap@oracle.com>
 Randy Dunlap <rdunlap@infradead.org> <rddunlap@osdl.org>
_

Patches currently in -mm which might be from ram.dwivedi@oss.qualcomm.com are

mailmap-add-entry-for-ram-kumar-dwivedi.patch

