Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771826;
	b=5gv7hcyLsl4gNYfjU1Lz/X05idn/y+OzqYOavZGKhLBYKv1Jb5uRJwzLEAFR14DGxv5A
	 vf/KaJ4p16UdySf1yhwS3d705wM6tkedVV7TMNOy67Q926RZRXWm7buuSS+dKAcbiQAGM
	 3v41p5SMW4vbmA6Gz42lJsT4LoPg3l+fbFU72i8q04T8Ydxj8RyR2qoGHdBgOvDX+mKtr
	 AaH/wYbZML9xiM/YSYayYU0Yt+PHRpg12hcnrDeBCEHqq2950M4nUGi9M3NtfK/mKX5ui
	 m32rIQsKu0b1jE5Hm2N30NTnX989hvv1ZuVNVlZSt7q4WBpKWV1uQraT7EzOTtfnx/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771826;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=sZ1kD2b8ECi5gxtmJafW0qw0a2z+aHXdJ5sqysb5HVU=;
	b=2LJynQLGuYzbP0FsaRuTfkRJl00Ync8mCMXnOF/1SJT1K8r5IAwj3fvhIU4964qKFJ3q
	 Y2ozLMtxhI5FK6Id5WS+HE5BclpaWn85Sc5WCN4+oHx4WZ2NiUMYZydDnpeUeqhT5RRVW
	 g7AwRg+lTyO8tIpdffJCNOvR++z1fj0ck7AAdRtDFZdcFU2kE8vI+LXklpYFSe4hzoUN1
	 0rygWKqPhiRCXh0bvTN3FD6uvbYxyDmkgdhhTXTEfu+IXjc8ZFelaHZwsQfTL/wjfoJwQ
	 OLIC8iz6mwF7VO8jq1pZqqPIcs4RbK+z2iEPCZNV5m+4sdcen2mHYtUKUUIwwDpIKoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YD8fsj5S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32923606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 23:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=YD8fsj5S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B53081F0092B;
	Tue,  8 Dec 2026 23:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796771825;
	bh=sZ1kD2b8ECi5gxtmJafW0qw0a2z+aHXdJ5sqysb5HVU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=YD8fsj5SyouOn3e03BDf0bx78N3w9HSk0Nq9Ahq3dlzeQD8PIn/6VGDfLZI2U24AE
	 Pz/UZZFdjOwgwgWFl9+Z9ASwAcywATh7Zpr0XZGeQq7jpMIDaPVnWhJOoUWSHK0Ms8
	 yEQIm3P79wT/vhyc1dUo68NO0buqPYVwseOjXG1Q=
Date: Tue, 08 Dec 2026 15:17:05 -0800
To: mm-commits@vger.kernel.org,ppwaskie@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208220740.72118-1-ppwaskie@kernel.org>
References: <20261208220740.72118-1-ppwaskie@kernel.org>
Subject: + mailmap-add-entries-for-pj-waskiewicz.patch added to mm-nonmm-hotfixes-unstable branch
Message-Id: <20261208231705.B53081F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: mailmap: add entries for PJ Waskiewicz
has been added to the -mm mm-nonmm-hotfixes-unstable branch.  Its filename is
     mailmap-add-entries-for-pj-waskiewicz.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/mailmap-add-entries-for-pj-waskiewicz.patch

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
From: PJ Waskiewicz <ppwaskie@kernel.org>
Subject: mailmap: add entries for PJ Waskiewicz
Date: Tue,  8 Dec 2026 14:07:40 -0800

Map previous work and current work addresses to my kernel.org address,
which will be my main submission address going forward.

Link: https://patch.msgid.link/20261208220740.72118-1-ppwaskie@kernel.org
Signed-off-by: PJ Waskiewicz <ppwaskie@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 .mailmap |    3 +++
 1 file changed, 3 insertions(+)

--- a/.mailmap~mailmap-add-entries-for-pj-waskiewicz
+++ a/.mailmap
@@ -794,6 +794,9 @@ Peter Oruba <peter.oruba@amd.com>
 Peter Oruba <peter@oruba.de>
 Peter Rosin <peda@lysator.liu.se> <peda@axentia.se>
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev> <pierre-louis.bossart@linux.intel.com>
+PJ Waskiewicz <ppwaskie@kernel.org> <pwaskiewicz@jumptrading.com>
+PJ Waskiewicz <ppwaskie@kernel.org> <peter.p.waskiewicz.jr@intel.com>
+PJ Waskiewicz <ppwaskie@kernel.org> <pjwaskiewicz@gmail.com>
 Pratyush Anand <pratyush.anand@gmail.com> <pratyush.anand@st.com>
 Pratyush Yadav <pratyush@kernel.org> <ptyadav@amazon.de>
 Praveen BP <praveenbp@ti.com>
_

Patches currently in -mm which might be from ppwaskie@kernel.org are

mailmap-add-entries-for-pj-waskiewicz.patch

