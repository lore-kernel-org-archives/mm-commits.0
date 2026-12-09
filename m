Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836931;
	b=V0hpr4ZGSFx+llaM7e28ng/30ZGez4/Ue7ZF/EEGGP2TI4QP+iSyxtxooyCxsmGjWAwG
	 YJDZzNDLuo0jfQn2G2cOhRL09eYnxC+e6u9SxCEQN7HB9dIYI9wqTL1NYLNe3MKJriJv9
	 sGvCvwPgAMW4U/e14u3TWyJ900uAh54AA4m7fhFYFKYU6XnLa/+fdO+tqiwvCUPXTM/DL
	 jsMhjeJ8zIVVXtRiASMP6OqXaw3Y7c0FVMdGEF+3UktpM+hcVXV2cTBSH+FxCaer/VbCu
	 DZU/7VxcrnfMQPM0NzPDlelch6kng2cXWcKaUHYLbSMypyCa72btmZ6/K2xL1Gwy9Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836931;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=DFOWkNZXJGC1jWySeEij9gAFxLo96CI6xNb6tUdZFk4=;
	b=dEAvLFfd6rCGN2Lsvoxl/JX+whMsCf3gr1OEtSe5IZd5iJz4VuwGaECfFYHoU5tyrA2+
	 557bzOjUQt4yVR2S+rYoIamWB3FkTPsOCmTVXtY+VeAAt7NDJc3QaUJP089de/49Ebc7x
	 mm8L8pKy0sZ8snjF+kSoZZBMzwINNtTiCwde/qVJkuiBNW820t+rBt2BoRmJN48F1kJu8
	 tTK8CZfPGaQ4QUYwKiJY4ncQoKowkYLgl2po8TKDcNGgX+ZTTI2RllX6P2+DdC4DKBzvh
	 VnetrxPzd3Q8gEPdHQcKIm2OYP6gT5d/Fg93sJRoPV8p7YKkAJ55UhAkjJc8FhKeWHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="s/QL4sj0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEA6606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=s/QL4sj0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CC5D1F0092B;
	Wed,  9 Dec 2026 17:22:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836931;
	bh=DFOWkNZXJGC1jWySeEij9gAFxLo96CI6xNb6tUdZFk4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=s/QL4sj0XXuS2IfiYd7ZU4ByzvzFXv1gMH+vxEQyCMKIaXitt3t0PkmYPavfNbqa0
	 8XhoHPcRRIHVGZ7z0EFgZ9yt1pl2wUzRvLJCVOHu2XQqvqc9Tzu3h+pzP50On2TXON
	 +ykb1hf1pEA7BZPB6a2GghqPBJe6V0GHXGcdI+lQ=
Date: Wed, 09 Dec 2026 09:22:10 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,tzimmermann@suse.de,
	tursulin@ursulin.net,skhan@linuxfoundation.org,simona@ffwll.ch,
	ryan_chen@aspeedtech.com,rodrigo.vivi@intel.com,rdunlap@infradead.org,
	pavel@kernel.org,ojeda@kernel.org,mripard@kernel.org,
	maarten.lankhorst@linux.intel.com,lee@kernel.org,kees@kernel.org,
	joonas.lahtinen@linux.intel.com,joe@perches.com,joel@jms.id.au,
	jani.nikula@linux.intel.com,corbet@lwn.net,christian.koenig@amd.com,
	billy_tsai@aspeedtech.com,apw@canonical.com,andy@kernel.org,
	andrew@codeconstruct.com.au,andi.shyti@kernel.org,alexander.deucher@amd.com,
	airlied@gmail.com,d@ilvokhin.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <e2660c4c9f5e6f97be2ef7bd3752d259bce77d81.1793027261.git.d@ilvokhin.com>
References: <e2660c4c9f5e6f97be2ef7bd3752d259bce77d81.1793027261.git.d@ilvokhin.com>
Subject: [merged mm-nonmm-stable] xarray-switch-to-__nonnull_args-macro.patch removed from -mm tree
Message-Id: <20261209172211.5CC5D1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: xarray: switch to __nonnull_args() macro
has been removed from the -mm tree.  Its filename was
     xarray-switch-to-__nonnull_args-macro.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Dmitry Ilvokhin <d@ilvokhin.com>
Subject: xarray: switch to __nonnull_args() macro
Date: Wed, 28 Oct 2026 08:19:43 +0000

Commit 22302af28d3f ("cleanup: Annotate guard constructors with
nonnull") added the macro __nonnull_args() to wrap raw compiler
attribute.

Replace __attribute__((nonnull)) with __nonnull_args() to standardize
nonnull attribute usage across the tree and keep the attribute's quirks
in one place rather than open-coded at every call site.

tools/testing/shared/linux/xarray.h directly includes the kernel's
include/linux/xarray.h, which now uses __nonnull_args(). The macro is
not defined under tools/, breaking test builds.

Define __nonnull_args() in tools/include/linux/compiler.h.

Link: https://patch.msgid.link/e2660c4c9f5e6f97be2ef7bd3752d259bce77d81.1793027261.git.d@ilvokhin.com
Signed-off-by: Dmitry Ilvokhin <d@ilvokhin.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Miguel Ojeda <ojeda@kernel.org>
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
Cc: Andy Shevchenko <andy@kernel.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Joe Perches <joe@perches.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Andi Shyti <andi.shyti@kernel.org>

 include/linux/xarray.h         |    4 ++--
 tools/include/linux/compiler.h |    4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)

--- a/include/linux/xarray.h~xarray-switch-to-__nonnull_args-macro
+++ a/include/linux/xarray.h
@@ -361,9 +361,9 @@ bool xa_get_mark(struct xarray *, unsign
 void xa_set_mark(struct xarray *, unsigned long index, xa_mark_t);
 void xa_clear_mark(struct xarray *, unsigned long index, xa_mark_t);
 void *xa_find(struct xarray *xa, unsigned long *index,
-		unsigned long max, xa_mark_t) __attribute__((nonnull(2)));
+		unsigned long max, xa_mark_t) __nonnull_args(2);
 void *xa_find_after(struct xarray *xa, unsigned long *index,
-		unsigned long max, xa_mark_t) __attribute__((nonnull(2)));
+		unsigned long max, xa_mark_t) __nonnull_args(2);
 unsigned int xa_extract(struct xarray *, void **dst, unsigned long start,
 		unsigned long max, unsigned int n, xa_mark_t);
 void xa_destroy(struct xarray *);
--- a/tools/include/linux/compiler.h~xarray-switch-to-__nonnull_args-macro
+++ a/tools/include/linux/compiler.h
@@ -68,6 +68,10 @@
 #define __naked __attribute__((__naked__))
 #endif
 
+#ifndef __nonnull_args
+#define __nonnull_args(x...) __attribute__((__nonnull__(x)))
+#endif
+
 /* Are two types/vars the same type (ignoring qualifiers)? */
 #ifndef __same_type
 # define __same_type(a, b) __builtin_types_compatible_p(typeof(a), typeof(b))
_

Patches currently in -mm which might be from d@ilvokhin.com are


