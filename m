Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183465;
	b=je0exhSNJeNf95R8hfL4TNgYtpkVGs1S+1LWBmbT2ksVFjM8JrjYpu7ha77sPk9PMner
	 lT2ApcuNYuyQrVQmtUpyqIgoyF+MT7FI7TH/lqyXRkoHSFcfpQtfSR/hXYOEO/JZRoZgH
	 cQVxTXMOrxjPbRQwN6DC8mUVh+0CSWEtagDIt+9Gg2EAoOtNpyg9qnSziSeYrVKzOXW/t
	 IHODqB5gijZW/BTD+cyLzVShKjbjsUm9ae8PNTJkdaJPlQ4NRtknW6uGNd6FAT9Wl4csE
	 mjWsM5ACgmAjtJF2dsU2yTV5UoKuQu0C/WaIDeoptYhADp9bV/MvohgTeYbz80+DzsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183465;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=+dgT5jA+bi6+/LIi/kAfQcA5t21HVY6j7igHE+qw6fY=;
	b=w41UTgn6t8JWXrLcKi8BdrEPj//FTfqWYHYnqSP10F6VoFT8JzRRb/4vC0DQnozYuhfL
	 xKNt4Gejl3GuJnvbUbpfcQNrl2cjCrvSxtWXuMXWvan3aOoGW0SKv+cctpRdZcLfaL54d
	 04G4HQJP0JkXw0nu9SCemWGdj4crP/PLmI87mhaiVJcd//dTDoA5qjMZiJG9h6q0Cw+4S
	 m/OMmnV7ODeycN3HkacssSk9ZTatqirO/YSRMQ0UsMmfp5JHR2lgRjZC9rDXcWdBUx9H5
	 Hkt9xiCCkXa4JyERqQ26fySQUxZCMZEFkaHoqTji4SyN3fzrxHnMGYByqD1GUAZWYug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="B/HuTGpT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192D9606A32C
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 03:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=B/HuTGpT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5A561F000C1;
	Wed,  2 Dec 2026 03:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796183465;
	bh=+dgT5jA+bi6+/LIi/kAfQcA5t21HVY6j7igHE+qw6fY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=B/HuTGpTHxxuSIl8TzJLOLmnFkzdlXto9CS0yKaj9v6Jar40rv2uqTEjblf3ZxdC/
	 MbJkVFrKunawMmuzAmjio8pn98wfSdzjQYj3O2qke+N1vwiKR7pcwtbBl5hrFHL2XP
	 pTGHo7fuRdOhtOk3dwpw92lyoboyHXPj6prZxSNk=
Date: Tue, 01 Dec 2026 19:51:04 -0800
To: mm-commits@vger.kernel.org,mgr@kernel.org,kuba@kernel.org,
	jeff.johnson@oss.qualcomm.com,ehristev@kernel.org,cel@kernel.org,
	alice.kernel@fastmail.im,alex@sverdlin.org,lyude.paul@maintainer.cc,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201215148.535215-1-lyude.paul@maintainer.cc>
References: <20261201215148.535215-1-lyude.paul@maintainer.cc>
Subject: [merged mm-nonmm-hotfixes-stable] mailmap-fix-alphabetic-sorting-of-lance-yang.patch removed from -mm tree
Message-Id: <20261202035104.D5A561F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: .mailmap: fix alphabetic sorting of Lance Yang
has been removed from the -mm tree.  Its filename was
     mailmap-fix-alphabetic-sorting-of-lance-yang.patch

This patch was dropped because it was merged into the mm-nonmm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


