Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836935;
	b=yfQk0cMbRirbaP1oXDNS+GQQ9myG6FqW1LIaL5dSirdDU7pHbRtqK5A8HwUnbTnowd4l
	 oBTumzMEHRzw8rccRtJeAxH7f6GRkWfoZ8i0U2P2ayZhChTc0f1iHYKkwJZRRtXT0Fvq0
	 umVJuNDZ+pbyG+khX+G9putUvy94qzS8yUT+zs8TOJo4lQelXw2FWOPm32bDA4HLswa/W
	 1AStikeRaP9V0b44z0KJIfYscDg7j1Q586nSc9gDQNtAUuUHk+hv4oA7u5k1cw+NzuRIf
	 FZTIWFUIpFxok6YcUKehuINkTRw2/2YknbZV8AEg3jPD2Wa5eECtKPyXQ/1aBo314JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836935;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=052U0g4iQUydaY69iJa/r6vhDQMdZ24Ld6Cz3sA4vH4=;
	b=E0ejJ8gyGxnJctWI6IbfXJq/x72WxydJl4r7mx9LDrXZRgDtvf4YLpN3sgXQy1C0NjpV
	 vqvdgPGE2n2P5qgePYAnxbJ3tLNKcW6CbhZfJPoA6cnO64G9obvayMeS5vaOR4WoAHCsO
	 PAK8PP1UBNB2EG8jSFvl7k7obxXONzI5KXsKoL9q+frdU8JVhIIWZubHRgXhij/KjQALY
	 lLDiEOfj3Vr2ZqGwwja/j/VnU8ug0O7MTZ0nHqcgFshTkskelmYXAmoFjOBsMGQdHS8T0
	 B5IetFA1S8MR5auZHxKHgRhdma5PqE50JlvnqyVkry4Yiw9X1O/SWyVGRF1tGyujmKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cCTM6Nlr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C999A606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cCTM6Nlr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7461F0092B;
	Wed,  9 Dec 2026 17:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836935;
	bh=052U0g4iQUydaY69iJa/r6vhDQMdZ24Ld6Cz3sA4vH4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=cCTM6NlrKn6hnkHjhORh6yL0nj1bYe1H5bqNdqrswCLD9OsC97cNwb5+zfLTGpt0E
	 RzIkjPEHzrJ3meJB4bvlg/afkEFIG7QMMC37pDScAnNSjNXd6RuKrv2Ab6dEvqYreO
	 BErPM4QSWDtJtCfTvQkw3dl9XfacnLo8xGOXwPV4=
Date: Wed, 09 Dec 2026 09:22:14 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,tzimmermann@suse.de,
	tursulin@ursulin.net,skhan@linuxfoundation.org,simona@ffwll.ch,
	ryan_chen@aspeedtech.com,rodrigo.vivi@intel.com,rdunlap@infradead.org,
	pavel@kernel.org,ojeda@kernel.org,mripard@kernel.org,
	maarten.lankhorst@linux.intel.com,lee@kernel.org,kees@kernel.org,
	joonas.lahtinen@linux.intel.com,joe@perches.com,joel@jms.id.au,
	jani.nikula@linux.intel.com,corbet@lwn.net,christian.koenig@amd.com,
	billy_tsai@aspeedtech.com,apw@canonical.com,andy.shevchenko@gmail.com,
	andy@kernel.org,andrew@codeconstruct.com.au,andi.shyti@kernel.org,
	alexander.deucher@amd.com,airlied@gmail.com,d@ilvokhin.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <ed2b0b67c306bb458ba389f16dc92904203a104b.1793027261.git.d@ilvokhin.com>
References: <ed2b0b67c306bb458ba389f16dc92904203a104b.1793027261.git.d@ilvokhin.com>
Subject: [merged mm-nonmm-stable] leds-pwm-switch-to-__nonnull_args-macro.patch removed from -mm tree
Message-Id: <20261209172215.5F7461F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: leds: pwm: switch to __nonnull_args() macro
has been removed from the -mm tree.  Its filename was
     leds-pwm-switch-to-__nonnull_args-macro.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Dmitry Ilvokhin <d@ilvokhin.com>
Subject: leds: pwm: switch to __nonnull_args() macro
Date: Wed, 28 Oct 2026 08:19:47 +0000

Commit 22302af28d3f ("cleanup: Annotate guard constructors with
nonnull") added the macro __nonnull_args() to wrap raw compiler
attribute.

Replace __attribute__((nonnull)) with __nonnull_args() to standardize
nonnull attribute usage across the tree and keep the attribute's quirks
in one place rather than open-coded at every call site.

Link: https://patch.msgid.link/ed2b0b67c306bb458ba389f16dc92904203a104b.1793027261.git.d@ilvokhin.com
Signed-off-by: Dmitry Ilvokhin <d@ilvokhin.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Reviewed-by: Andy Shevchenko <andy@kernel.org>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: Jani Nikula <jani.nikula@linux.intel.com>
Cc: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Tvrtko Ursulin <tursulin@ursulin.net>
Cc: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>
Cc: Joel Stanley <joel@jms.id.au>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Billy Tsai <billy_tsai@aspeedtech.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Kees Cook <kees@kernel.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Joe Perches <joe@perches.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Andi Shyti <andi.shyti@kernel.org>

 drivers/leds/leds-pwm.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/leds/leds-pwm.c~leds-pwm-switch-to-__nonnull_args-macro
+++ a/drivers/leds/leds-pwm.c
@@ -80,7 +80,7 @@ static int led_pwm_default_brightness_ge
 	return default_brightness;
 }
 
-__attribute__((nonnull))
+__nonnull_args()
 static int led_pwm_add(struct device *dev, struct led_pwm_priv *priv,
 		       struct led_pwm *led, struct fwnode_handle *fwnode)
 {
_

Patches currently in -mm which might be from d@ilvokhin.com are


