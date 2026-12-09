Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836934;
	b=4F58F67SdB2bbaUz6WJ2bvcr2CDP6sIBNpUi1F0hic1bSvUFR/8EtaiD1TmaFoH6tx+B
	 uvyQY1FSBiVrSHY+i7r2p5HwGBwC8z0YnnMFr/8hq1a6M+rU1jZYSw7JiHnsNKFj35bGT
	 mpv9yzevvLG8dqfm4AUx3i4wPwhMIthC1iNbTWFcpFhk3G8Vr1RYPIL2q0ASEvu6HM6dm
	 ki0nyEihuh3E8RyZI1yLu18t9+t4xnLLsTxFPQxD9BCdh6nTOis//X70eRh9aRIIorPhG
	 JP0BBHqPdSmBmKNkO/o4zKuUOVVsTnCq9kXsujhHNkPU0DR8e+DXYFbK+NuVjAgKUKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836934;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=u+/ENik65z3Oz5FZMbcUdgw/33C/trp6pWuXyED0ZEE=;
	b=PpijlJ+kcMTL4qw3BkEoAQbxpDwIh5e5SI1OQp40hqhOeDPnINFT2P75y6JtaWjf3/GK
	 9bxvUAQuMq81QYc+5l8pkBypqRadK2KFFAdRhT0iONtItrpIbt+6pgmpvtS1edYRDKVEw
	 o/dMQsmRJAbswYtc+BUCccjWKAGhcDG0I0dqnn/0+QlVjEC1MVPyV496Q7+fCPsetQr6S
	 fIB7qt7B2WyBrSGXkxsjvWSIT8YbW0uGxGouRs4TNZS/MKSRxlnTl6BDnelmMw3TaL1AO
	 iu0V+RFw3xTnBlj/3d5dNJyIpyB0v9tcEqF3xmOxgNuPYIDJ6jK9XeZaEUvd1n9FAPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=b3V2PuVS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB9A606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=b3V2PuVS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CEB41F00936;
	Wed,  9 Dec 2026 17:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836934;
	bh=u+/ENik65z3Oz5FZMbcUdgw/33C/trp6pWuXyED0ZEE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=b3V2PuVSrihYsq2qXkdqHF9l934Ma9yfI9hOEKczqYOW/3dZXoucw4oSTPKOHywTg
	 SJjfDeL0BxjuLgAqudXBSAAhPjJAUTI/wSO2OTY/PUWhLsurQNJ3iAZ2LBK3+7WCRc
	 C23a3wnqbvpZBHn0lKgXJO/W9uIoqiA05Ua+p/gc=
Date: Wed, 09 Dec 2026 09:22:13 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,tzimmermann@suse.de,
	tursulin@ursulin.net,skhan@linuxfoundation.org,simona@ffwll.ch,
	ryan_chen@aspeedtech.com,rodrigo.vivi@intel.com,rdunlap@infradead.org,
	pavel@kernel.org,ojeda@kernel.org,mripard@kernel.org,
	maarten.lankhorst@linux.intel.com,lee@kernel.org,kees@kernel.org,
	joonas.lahtinen@linux.intel.com,joe@perches.com,joel@jms.id.au,
	jani.nikula@linux.intel.com,corbet@lwn.net,christian.koenig@amd.com,
	billy_tsai@aspeedtech.com,andy@kernel.org,andrew@codeconstruct.com.au,
	andi.shyti@linux.intel.com,andi.shyti@kernel.org,alexander.deucher@amd.com,
	airlied@gmail.com,d@ilvokhin.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <5bfdc1491d297b5e98cf42322c790f06481c28c7.1793027261.git.d@ilvokhin.com>
References: <5bfdc1491d297b5e98cf42322c790f06481c28c7.1793027261.git.d@ilvokhin.com>
Subject: [merged mm-nonmm-stable] drm-gem-switch-to-__nonnull_args-macro.patch removed from -mm tree
Message-Id: <20261209172214.0CEB41F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: drm/gem: awitch to __nonnull_args() macro
has been removed from the -mm tree.  Its filename was
     drm-gem-switch-to-__nonnull_args-macro.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Dmitry Ilvokhin <d@ilvokhin.com>
Subject: drm/gem: awitch to __nonnull_args() macro
Date: Wed, 28 Oct 2026 08:19:46 +0000

Commit 22302af28d3f ("cleanup: Annotate guard constructors with
nonnull") added the macro __nonnull_args() to wrap raw compiler
attribute.

Replace __attribute__((nonnull)) with __nonnull_args() to standardize
nonnull attribute usage across the tree and keep the attribute's quirks
in one place rather than open-coded at every call site.

Link: https://patch.msgid.link/5bfdc1491d297b5e98cf42322c790f06481c28c7.1793027261.git.d@ilvokhin.com
Signed-off-by: Dmitry Ilvokhin <d@ilvokhin.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Reviewed-by: Andi Shyti <andi.shyti@linux.intel.com>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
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
Cc: Kees Cook <kees@kernel.org>
Cc: Andy Shevchenko <andy@kernel.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Joe Perches <joe@perches.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Andi Shyti <andi.shyti@kernel.org>

 include/drm/drm_gem.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/include/drm/drm_gem.h~drm-gem-switch-to-__nonnull_args-macro
+++ a/include/drm/drm_gem.h
@@ -566,7 +566,7 @@ static inline void drm_gem_object_get(st
 	kref_get(&obj->refcount);
 }
 
-__attribute__((nonnull))
+__nonnull_args()
 static inline void
 __drm_gem_object_put(struct drm_gem_object *obj)
 {
_

Patches currently in -mm which might be from d@ilvokhin.com are


