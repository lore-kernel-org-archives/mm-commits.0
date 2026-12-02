Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171200;
	b=bynv1Or+5bALDMZltv99yJ7txiHCkX5CH2G9y4n1hBtcTJPe/VkYuYCqwya5pmIRx4NX
	 eFTQ0xipIZIs4cX+JwkDRq3ZIoKEWzxbs+2TWlmD0TfKCF0N2YkbWuIiCw1AgH0gLH+mx
	 oM3TcHSjb/KbBvLkvXHGIjpXzKg7HW5Hqkwj4SiIQoWjnZ46WiEGh3uONAoJIXb1OlmTX
	 f4wOmioYH378OINnPdgEylGBjWVctYOmvP0l3FuJrrl91DXZtX5aNfXl1hqWOZcmHLPO5
	 AzcKTqRYeYL1u118E4X1Xoltv2/792KyGGygn0nKiNVNshHtRLFXnGnrrIrEYfjbeIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171200;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=kKEo9cQ4vZt9gG4aUaDyJ0gESeNgbwLUltpmkDSA2yI=;
	b=0mx4qt+fk4DVKKJJyZciSxLNMw+rrcOH7nPSobKmXpUwZnvhmkQnust6PLqi89bMjVEE
	 DRzja3mxQSjUTuDG10/B4wVXfIqDILqYErTq8kxgMUlSKUhn0nlqur/uPEY0eOI4jpwjQ
	 jEik+58mXJlU8qBurmhbqwgus7FFi0Iac0cSYskhnlRLHpfZ8Kf+K0YzTmV85luhDluKu
	 WyG+l9+v6Q8pBjxAkd7K7+cv5sc4GO7xzhbqrx90Hyk+cB847xceFSB3ZQjAJRX7ac8oz
	 KAWW2U6OePm5OrMtIb6mTnx77Jl+1aaiCNUuw7VguXoixTuj8Tjz70ne8W+k5ZBpE0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0UbC7GLD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C250606A31A
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 00:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0UbC7GLD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17E0B1F00899;
	Wed,  2 Dec 2026 00:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796171200;
	bh=kKEo9cQ4vZt9gG4aUaDyJ0gESeNgbwLUltpmkDSA2yI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0UbC7GLDeUT9fbF5mzlvNXIgwpPR/oqOLulcpPnofdQ6rKmcalEIQakn2q2qxE60J
	 +lo39QW+ozMHwJi16ZGRG4HWny3M1PV0UDGfV7THpyhh+7OpRRFQSDeRdPFyJwhuup
	 BavBL79hqJ9q4nySHid9XxZ9p4iKKry8qIHpGmec=
Date: Tue, 01 Dec 2026 16:26:39 -0800
To: mm-commits@vger.kernel.org,s.grosjean@peak-system.fr,mgr@kernel.org,
	kuba@kernel.org,jeff.johnson@oss.qualcomm.com,ehristev@kernel.org,
	cel@kernel.org,alice.kernel@fastmail.im,alex@sverdlin.org,
	lyude.paul@maintainer.cc,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201215148.535215-2-lyude.paul@maintainer.cc>
References: <20261201215148.535215-2-lyude.paul@maintainer.cc>
Subject: + mailmap-add-aliases-for-my-many-identities-over-the-ages.patch added to mm-nonmm-hotfixes-unstable branch
Message-Id: <20261202002640.17E0B1F00899@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: .mailmap: add aliases for my many identities over the ages
has been added to the -mm mm-nonmm-hotfixes-unstable branch.  Its filename is
     mailmap-add-aliases-for-my-many-identities-over-the-ages.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mailmap-add-aliases-for-my-many-identities-over-the-ages.patch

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
From: Lyude Paul <lyude.paul@maintainer.cc>
Subject: .mailmap: add aliases for my many identities over the ages
Date: Tue, 01 Dec 2026 16:51:40 -0500

Somehow in over a decade of working on the kernel, I never noticed there
was such thing as a .mailmap file!  Since this got pointed out to me after
updating my name in the MAINTAINERS file, let's update .mailmap with all
of the aliases/deadnames I've used over the ages.

Link: https://patch.msgid.link/20261201215148.535215-2-lyude.paul@maintainer.cc
Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Eugen Hristev <ehristev@kernel.org>
Cc: Stéphane Grosjean <s.grosjean@peak-system.fr>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Alice Mikityanska <alice.kernel@fastmail.im>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: Chuck Lever <cel@kernel.org>
Cc: Michael Grzeschik <mgr@kernel.org>
Cc: Alexander Sverdlin <alex@sverdlin.org>

 .mailmap |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/.mailmap~mailmap-add-aliases-for-my-many-identities-over-the-ages
+++ a/.mailmap
@@ -606,6 +606,12 @@ Luiz Capitulino <luiz.capitulino@linux.d
 Lukasz Luba <lukasz.luba@arm.com> <l.luba@partner.samsung.com>
 Luo Jie <jie.luo@oss.qualcomm.com> <luoj@codeaurora.org>
 Luo Jie <jie.luo@oss.qualcomm.com> <quic_luoj@quicinc.com>
+Lyude Paul <lyude.paul@maintainer.cc> Lyude <cpaul@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> <lyude@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> Lyude <lyude@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> Lyude Paul <thatslyude@gmail.com>
+Lyude Paul <lyude.paul@maintainer.cc> Stephen Chandler Paul <cpaul@redhat.com>
+Lyude Paul <lyude.paul@maintainer.cc> Stephen Chandler Paul <thatslyude@gmail.com>
 Maciej W. Rozycki <macro@mips.com> <macro@imgtec.com>
 Maciej W. Rozycki <macro@orcam.me.uk> <macro@linux-mips.org>
 Maharaja Kennadyrajan <quic_mkenna@quicinc.com> <mkenna@codeaurora.org>
_

Patches currently in -mm which might be from lyude.paul@maintainer.cc are

mailmap-fix-alphabetic-sorting-of-lance-yang.patch
mailmap-add-aliases-for-my-many-identities-over-the-ages.patch

