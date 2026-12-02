Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171198;
	b=eRjAncH5kZF52X3lCT3AVYcAj8t5sp6oljx9c2zHIjSZ6wuC3vJZjJzAlcKqheT08E0Y
	 wtShom7zPSEH47244gSUFOn3qev1YzdxDSmFF0EjzGhSjQbPDi+zFP91CU6kXZnLR4TOR
	 16FXzRyrbp5FqUbsBBa3IXX8y1nNVB2k7k/yBuR4OdWeMIE21UHDDXJO0G5B1Cs4c/za3
	 +OWL4nhCol9FfvPREk8bDjuGZRSOZMTD6fwc2wy900NBz5+1u7mOq1B03kLuhuw2wdTMc
	 zVGdY/98SXKK3ElcIPCBfgQCSb8skWjstrBPXz2oQMDI+Qg5f0a5kfVciRehS6rrcrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171198;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=a1nZZNiSiKURQUAz7S7HXafngCHrexZ8zL3frrqEGXo=;
	b=PR/hLA82NPdKRKAxJQu0mwMlQ4qYTnaanol0RUxwCJrbyOqbx/wJYRYOLZLF0skbZ0Ca
	 W3HW8TdTGyhR+A8NZgV3xHH4T7hlP/2nIKnatQ8a0Zc2Oc8eSW2vdmTLFb3rIOfOLQVUl
	 OR6L/qazZjb8a/HTo/MN2OpX0DzFtAbLw7Lx57NuWQcQl58gR3DclKk0oxw1tXxcGk6f2
	 C/VCWApj7dycxyQnpoOkthVMkYaw3gkCb5Bh4ELEASDWtsDAR3uHrBUivVj8Kp6PLyr7b
	 ffrrbLKMQu7sUBsU+WDNLtkIR5jVasahhTH5oDQXCllZNR6DgU0ocH/04G5LW/U+KtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cB42dDYf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CDF606A320
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 00:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cB42dDYf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB6051F0089C;
	Wed,  2 Dec 2026 00:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796171198;
	bh=a1nZZNiSiKURQUAz7S7HXafngCHrexZ8zL3frrqEGXo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=cB42dDYfw/FAxbjYHV7yTeR+JdCsUwohE4IK1GPwlzGcSePl33+nWMZimW2v748u6
	 wFkmHnhqWUjgRY2Q9mWxH+A6AIkwaQJ5wLMZpG9YwfxkazrxZqcGa5idVrBGhu90A6
	 HicUT3SDlvCaYmtzfBhWs5abUqX92/Ce06TF9Ac0=
Date: Tue, 01 Dec 2026 16:26:37 -0800
To: mm-commits@vger.kernel.org,mgr@kernel.org,kuba@kernel.org,
	jeff.johnson@oss.qualcomm.com,ehristev@kernel.org,cel@kernel.org,
	alice.kernel@fastmail.im,alex@sverdlin.org,lyude.paul@maintainer.cc,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201215148.535215-1-lyude.paul@maintainer.cc>
References: <20261201215148.535215-1-lyude.paul@maintainer.cc>
Subject: + mailmap-fix-alphabetic-sorting-of-lance-yang.patch added to mm-nonmm-hotfixes-unstable branch
Message-Id: <20261202002637.DB6051F0089C@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: .mailmap: fix alphabetic sorting of Lance Yang
has been added to the -mm mm-nonmm-hotfixes-unstable branch.  Its filename is
     mailmap-fix-alphabetic-sorting-of-lance-yang.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mailmap-fix-alphabetic-sorting-of-lance-yang.patch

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
Subject: .mailmap: fix alphabetic sorting of Lance Yang
Date: Tue, 01 Dec 2026 16:51:39 -0500

I went to go update .mailmap to add some aliases for my new email address,
and made the discovery that this name in particular doesn't actually seem
to be alphabetically sorted.  Since I'm modifying this file anyway, let's
fix it while I'm here.

Link: https://patch.msgid.link/20261201215148.535215-1-lyude.paul@maintainer.cc
Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Eugen Hristev <ehristev@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Alice Mikityanska <alice.kernel@fastmail.im>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: Chuck Lever <cel@kernel.org>
Cc: Michael Grzeschik <mgr@kernel.org>
Cc: Alexander Sverdlin <alex@sverdlin.org>

 .mailmap |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/.mailmap~mailmap-fix-alphabetic-sorting-of-lance-yang
+++ a/.mailmap
@@ -556,6 +556,8 @@ Kuniyuki Iwashima <kuniyu@google.com> <k
 Kuniyuki Iwashima <kuniyu@google.com> <kuniyu@amazon.co.jp>
 Kuniyuki Iwashima <kuniyu@google.com> <kuni1840@gmail.com>
 Kuogee Hsieh <quic_khsieh@quicinc.com> <khsieh@codeaurora.org>
+Lance Yang <lance.yang@linux.dev> <ioworker0@gmail.com>
+Lance Yang <lance.yang@linux.dev> <mingzhe.yang@ly.com>
 Lee Jones <lee@kernel.org> <joneslee@google.com>
 Lee Jones <lee@kernel.org> <lee.jones@canonical.com>
 Lee Jones <lee@kernel.org> <lee.jones@linaro.org>
@@ -604,8 +606,6 @@ Luiz Capitulino <luiz.capitulino@linux.d
 Lukasz Luba <lukasz.luba@arm.com> <l.luba@partner.samsung.com>
 Luo Jie <jie.luo@oss.qualcomm.com> <luoj@codeaurora.org>
 Luo Jie <jie.luo@oss.qualcomm.com> <quic_luoj@quicinc.com>
-Lance Yang <lance.yang@linux.dev> <ioworker0@gmail.com>
-Lance Yang <lance.yang@linux.dev> <mingzhe.yang@ly.com>
 Maciej W. Rozycki <macro@mips.com> <macro@imgtec.com>
 Maciej W. Rozycki <macro@orcam.me.uk> <macro@linux-mips.org>
 Maharaja Kennadyrajan <quic_mkenna@quicinc.com> <mkenna@codeaurora.org>
_

Patches currently in -mm which might be from lyude.paul@maintainer.cc are

mailmap-fix-alphabetic-sorting-of-lance-yang.patch
mailmap-add-aliases-for-my-many-identities-over-the-ages.patch

