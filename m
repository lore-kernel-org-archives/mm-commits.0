Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279759;
	b=Y+8fO9JVdJVPICSZWBm0b7G/GGQ89iCnLQiyC+Z3zMXCfe4vXgYO2Owf4R69cwEHVLad
	 A7ednWuhHM0vjGha4ASb6LdPusgFlYkFM6EL/+CFkgSimhRu51BRBejUCvLhhhx3WtiJO
	 zeBcdfFARaP96lvXzj7Oe6dyzTCUap7A7DfCWoEdzLDoDzzdOU/Tpn3Wu/zayvg1TwCwc
	 QgUA14Df7WSYfsk54ZcdPOjbyqLdwEixe/pNO6vu4oQuo9dHMgu6DCDN0Dwpn7PoIB3b1
	 rr2o1jNMbigWZ+iPyXnBKJhy0NwYwGsNX5sQyi8zMzPxiMioiIoAerm6DRcjMaiPrNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279759;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ygQjLlGJpGB30kB3qbPnlRUdrC85PkFL108GipVw6qg=;
	b=0yAHyE8xlqy7Zm9qTd9EUPRaClG/YGLX40tQgcBXC4yuEiNIgz7kAKLykpOv9tO8BL1p
	 E4kc73RSrlvo3fqStqnP+wZNYMjaBmd4p2D3v9GTZqbZnJWP+nA4q+c0lJhgebTKbCmhd
	 PgGLwEZtqB+aOi62MCdPLnny97Ldae1AtArmSUK4q25wzgzdRanuwQl5LoaAfA8H2z3SW
	 MaRqz1aOzVK5M7YUXWYZtyXrnprTLAp1Yi4y3txv3ioJ9B6LGtj3+TYTKyZO4dCihRs4d
	 fI4RPQfz1gccsDLOVnIBfRih98aaII9VX40HV0nUGi2mlaC2Rtrn+mJe+lanzlpYUhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OJdX03G2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF93606A322
	for <mm-commits@vger.kernel.org>; Thu,  3 Dec 2026 06:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OJdX03G2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 717961F000C1;
	Thu,  3 Dec 2026 06:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796279758;
	bh=ygQjLlGJpGB30kB3qbPnlRUdrC85PkFL108GipVw6qg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=OJdX03G2ATzbY5R9uSKE9n+cNlqg3YqOYIcpQ2kknKi+sgTe4+9kMQvF896jmqgg2
	 Z5dcEAn3ajJA3Tm2LECG4ZlJqe9OZfQTaOkJ4hBOT5h+hT+aF2NwxGTI5DlG2/QARn
	 ZVRD5JiEDhLCOEkfQmf30QxJn87yvjoSCeNOJ9Eg=
Date: Wed, 02 Dec 2026 22:35:58 -0800
To: mm-commits@vger.kernel.org,veerendranath.jakkam@oss.qualcomm.com,
	kavita.kavita@oss.qualcomm.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261203061721.2486193-1-kavita.kavita@oss.qualcomm.com>
References: <20261203061721.2486193-1-kavita.kavita@oss.qualcomm.com>
Subject: + mailmap-add-entry-for-kavita-kavita.patch added to mm-nonmm-hotfixes-unstable branch
Message-Id: <20261203063558.717961F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: .mailmap: add entry for Kavita Kavita
has been added to the -mm mm-nonmm-hotfixes-unstable branch.  Its filename is
     mailmap-add-entry-for-kavita-kavita.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mailmap-add-entry-for-kavita-kavita.patch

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
From: Kavita Kavita <kavita.kavita@oss.qualcomm.com>
Subject: .mailmap: add entry for Kavita Kavita
Date: Thu,  3 Dec 2026 11:47:21 +0530

Map past iterations of my e-mail address to the current one.

Link: https://patch.msgid.link/20261203061721.2486193-1-kavita.kavita@oss.qualcomm.com
Signed-off-by: Kavita Kavita <kavita.kavita@oss.qualcomm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: <veerendranath.jakkam@oss.qualcomm.com>

 .mailmap |    1 +
 1 file changed, 1 insertion(+)

--- a/.mailmap~mailmap-add-entry-for-kavita-kavita
+++ a/.mailmap
@@ -522,6 +522,7 @@ Kalle Valo <kvalo@kernel.org> <quic_kval
 Kalyan Thota <quic_kalyant@quicinc.com> <kalyan_t@codeaurora.org>
 Karthikeyan Periyasamy <quic_periyasa@quicinc.com> <periyasa@codeaurora.org>
 Kathiravan T <quic_kathirav@quicinc.com> <kathirav@codeaurora.org>
+Kavita Kavita <kavita.kavita@oss.qualcomm.com> <quic_kkavita@quicinc.com>
 Kay Sievers <kay.sievers@vrfy.org>
 Kees Cook <kees@kernel.org> <kees.cook@canonical.com>
 Kees Cook <kees@kernel.org> <keescook@chromium.org>
_

Patches currently in -mm which might be from kavita.kavita@oss.qualcomm.com are

mailmap-add-entry-for-kavita-kavita.patch

