Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156176;
	b=xZ8Sj4L/CR4RliFEVLlv2Q4TyOuMtgcqAplw7mEpYTAVB+K3jfagkHEar9hfrcqqCe76
	 uXrNL2fMAiQATPuW4354JhIYL7Y9OOCd39y0vSMN6J9pPy9m9TW/rpWu5qLrWesBysO3w
	 wATAW380giFCxUOBmgWWmhvbWeN8l6aD6mAxaP5czAMnH0CoeLAGmncdiaH3VyM++5Jb9
	 Gxtao/mpnUpR96jyDfIY6f1jJgA22hZ3Tm4TXqv52SMoCaLlaSxce/Z4ZlxojkcuAmxgM
	 w7FiRESno3sG7z6pn8laEIr+yueFFYC83lTOqLxv64DcT3lNteDq2N5yohU3FfdJGKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156176;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=7K+i3l4Nc22Brh9t6oiNSY1IOxJvc/GGQrtYUCEZSXY=;
	b=rszGFOzu46i/AEjanebcpJGt6hE1Hw1AmHl9SBgvPEl9ww7lRUtMmvGhf+IgmgK2OVPI
	 eKmxT7IsmhjmYqOdK4QbOzEFgziDIrsG7MmmKmKWb4QeD6RdDKKqobuEIVMgn8R9F2R7/
	 JtRNxsqMCHzJ2q1uQ9Zsok0KaOSnrqhO/+0/eI/gsqH4DOruKV+58zSbppYKM5wdvHnXn
	 ZscfhnN15K8TVTan1UMi3rbJ0TaZ7WWCEIhYNgsVIHz5FynzVyLH2PDwCx4AmH6/yY7I+
	 MUGKuHNBUw5CzLnDeQkP3ngQdwxhAiD/pJ4kq7LUmiBEJfo/Sw9ybKCLOPklhLBI+fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="wjag//2K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64043606A31A
	for <mm-commits@vger.kernel.org>; Tue,  1 Dec 2026 20:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wjag//2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17F001F000C1;
	Tue,  1 Dec 2026 20:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796156176;
	bh=7K+i3l4Nc22Brh9t6oiNSY1IOxJvc/GGQrtYUCEZSXY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=wjag//2KziaLWGS8BDypPgjkonBG2zw/FftNQd+L4ql3ZavB8wMhmEBhi7u3OcPit
	 dn+aSEKPSG73+//TsODu/2DHwpMMxLlk6cxZjEiUqQmhnv08zD5tkeX/PrY8SrkTNN
	 GN/foO+EIRvi5kTWTzZqddYUqA9xAzcHGgolOphA=
Date: Tue, 01 Dec 2026 12:16:15 -0800
To: mm-commits@vger.kernel.org,quic_afilipov@quicinc.com,afilipov@mm-sol.com,
	afilipov@codeaurora.org,atanas.filipov@oss.qualcomm.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201114340.1709916-1-atanas.filipov@oss.qualcomm.com>
References: <20261201114340.1709916-1-atanas.filipov@oss.qualcomm.com>
Subject: + mailmap-add-entries-for-atanas-filipov.patch added to mm-nonmm-hotfixes-unstable branch
Message-Id: <20261201201616.17F001F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mailmap: add entries for Atanas Filipov
has been added to the -mm mm-nonmm-hotfixes-unstable branch.  Its filename is
     mailmap-add-entries-for-atanas-filipov.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mailmap-add-entries-for-atanas-filipov.patch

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
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: mailmap: add entries for Atanas Filipov
Date: Tue,  1 Dec 2026 13:43:40 +0200

Map the old afilipov@codeaurora.org, afilipov@mm-sol.com and
quic_afilipov@quicinc.com addresses to the current
atanas.filipov@oss.qualcomm.com address, so that tools like
get_maintainer.pl use the current address.

Link: https://patch.msgid.link/20261201114340.1709916-1-atanas.filipov@oss.qualcomm.com
Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: <afilipov@codeaurora.org>
Cc: <afilipov@mm-sol.com>
Cc: Atanas Filipov <quic_afilipov@quicinc.com>

 .mailmap |    3 +++
 1 file changed, 3 insertions(+)

--- a/.mailmap~mailmap-add-entries-for-atanas-filipov
+++ a/.mailmap
@@ -132,6 +132,9 @@ Asahi Lina <lina+kernel@asahilina.net> <
 Ashok Raj Nagarajan <quic_arnagara@quicinc.com> <arnagara@codeaurora.org>
 Ashwin Chaugule <quic_ashwinc@quicinc.com> <ashwinc@codeaurora.org>
 Asutosh Das <quic_asutoshd@quicinc.com> <asutoshd@codeaurora.org>
+Atanas Filipov <atanas.filipov@oss.qualcomm.com> <afilipov@codeaurora.org>
+Atanas Filipov <atanas.filipov@oss.qualcomm.com> <afilipov@mm-sol.com>
+Atanas Filipov <atanas.filipov@oss.qualcomm.com> <quic_afilipov@quicinc.com>
 Atish Patra <atish.patra@linux.dev> <atishp@atishpatra.org>
 Atish Patra <atish.patra@linux.dev> <atish.patra@wdc.com>
 Avaneesh Kumar Dwivedi <quic_akdwived@quicinc.com> <akdwived@codeaurora.org>
_

Patches currently in -mm which might be from atanas.filipov@oss.qualcomm.com are

mailmap-add-entries-for-atanas-filipov.patch

