Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793399;
	b=SGoRwKaKMzRIrSzoHafHiPZv+Apu/E6a/3Xr8lKmXFyFv/RCniIQJuhwlB8WCDSpsADR
	 Q8QWOY0IhQ7jXTkBqiiXX/ez+nBn/H3tFS+qDCZZ4fAWXHpXUTH+keZTMKvcm/Xq9OU/R
	 euYHITlwZK2X3R0Eo6ZQUXUzWL3DNHX6Lbp2IQaq2Zp+AzlUCAqVpfOtLN94jPF9Ify6j
	 h+ZSYWQFm0Xi3RCO4MmARRS6x8BwhZbYWDzfKxy2WCRJIkn5mYaYYgB1g5I2t2M72Ms6a
	 TRHVkQYVVnF4Gh2s5m2RyDJNZGZRF043B6Wgv+dm3+BvmNGU6VLGRFGq5flKPhPBAEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793399;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=SFriNuIZXmvIu4PGbflGiRW9rUzdLgsv3p21E3lLfVo=;
	b=JHeWaRqKNXxxxbguOMbLB6H/4Q8gX0JsmNZRGDmXQy4PrL10BDL1McYS3HXJD2bTZ+KN
	 Y2rgUyFUTzJTJuWt4Lj9A4qlPpwQehqVAJUyfze9L2WNAGEXO2T/hhsf3M/F/MoEuLvUg
	 Wcif4P/V+uwgiOOAdvtmrmNbT32V5yVTgSjIogP8xiTVZO082lztt24ZQfRqk+pnhJkPp
	 mDaZh7RnQ0Zh6xiDyPlEb1HUz8Avpv+holthFH1Kf03lsNrNheZFU3OZzzb+ovJaEppjs
	 1fGbaYdNhsdki7dIkJ1N1rfCMjDl5cgz/1uOmxraPLg4AcFZDbssB8KkUVcAHDtUCnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gTyYCYNb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B801606A335
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gTyYCYNb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E73561F00A06;
	Wed,  9 Dec 2026 05:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796793399;
	bh=SFriNuIZXmvIu4PGbflGiRW9rUzdLgsv3p21E3lLfVo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=gTyYCYNboicXjWueNoDz5B033nyGxAxKxvQcBveQABc/aZ+45mJX3nyQajr6fEsEm
	 /W0zWEBDi4WyrqbNzfEbIT4KMbtt+cCVGmH9YSA7hAzTFGTnnZflwznxE6p3HZm13w
	 f+k88cnqjnfWWv4YM3jESFaumSxiFRj38evY6FBw=
Date: Tue, 08 Dec 2026 21:16:38 -0800
To: mm-commits@vger.kernel.org,ppwaskie@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261208220740.72118-1-ppwaskie@kernel.org>
References: <20261208220740.72118-1-ppwaskie@kernel.org>
Subject: [merged mm-hotfixes-stable] mailmap-add-entries-for-pj-waskiewicz.patch removed from -mm tree
Message-Id: <20261209051638.E73561F00A06@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mailmap: add entries for PJ Waskiewicz
has been removed from the -mm tree.  Its filename was
     mailmap-add-entries-for-pj-waskiewicz.patch

This patch was dropped because it was merged into the mm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


