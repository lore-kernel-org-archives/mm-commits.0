Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836937;
	b=mHJsvPj4c/gTOIKOxuXMyebbrgywh04lev8UTg3EskEJtAhRFd20sPqLbwe7j/N4L9Nq
	 bj3xD9EntB9qr905qLGj6YeDV7QillX0OoSVD/dwC575dW5bzaBqdB/YqaLOW4s4XZnE8
	 NbG7OBpyuROrFmCBUHkv6mWv2WsLtibhH5qCWdXBLEbZzY5OQL8nYioGaLgyfDi3Jb9Jj
	 4dt/jkZpYMGiDghthwmoFEkLkExBs2Q8BWyOhKQdR+CMLPhNPdJ74hZW0mwIT+ovORghw
	 93ifZL7ur2ROnXvehvuLuV4Knfn/pHcf82EBIVWOolX4pg941O7KSxkxfDrl1iEmffQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836937;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=LxiXdO+5wHPkjUlieXB4qsZ3eT1quxp4tFdNy9cHkNo=;
	b=LjuWLCyXtJrfHLpdw7bli7LwK0F0E2AOlTZLK5f+twpws4IJ0QBo1N0LknlOlSTo3lI3
	 hS7XDKtwjMUvCpd58LQg6dJ56SBO7fvIYRPVBp6cq5jyJ6B3uxzaemiDcPscnQhKLWTlU
	 Mkv4ImSbPRxAx8QEmlHRDX/R+XrHU2GTbcN4CQ3zAQXNUcI3rEUrq7RSttiyMd3JLx0xh
	 PlWo2ky+Gl1+B921SPpcVqtlU5FGBv53VjsHh5W+W4AJBBPkdjp21zdA6pf6bQ0At35WF
	 nHpK3VV/Q1BTWm8pDJWyf8QHyD04HEnJU/pyxrNhF1iFQdHFJS/ufgXDsI8WWcMGSEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kA7vCyqz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1545D606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kA7vCyqz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A42371F0092B;
	Wed,  9 Dec 2026 17:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836936;
	bh=LxiXdO+5wHPkjUlieXB4qsZ3eT1quxp4tFdNy9cHkNo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=kA7vCyqzEkwjkC+I0rdSx2+o3ANV9iXXMZtyVMukP3GHq1nXLmn1Vax/GCtj6+Sur
	 2xlHQoOy4FLDKN962iE9DHd4fKLIHO7Et+8KlGTJoTAOY5bLazhANwvWuboQpkwSHs
	 7iiBTjQuQit+SzbAUTMx8GPWi+QAaJNVsKYKIsS8=
Date: Wed, 09 Dec 2026 09:22:16 -0800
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
In-Reply-To: <6b82201d601c23bf8545f8d581fd6632c36cd208.1793027261.git.d@ilvokhin.com>
References: <6b82201d601c23bf8545f8d581fd6632c36cd208.1793027261.git.d@ilvokhin.com>
Subject: [merged mm-nonmm-stable] soc-aspeed-lpc-snoop-switch-to-__nonnull_args-macro.patch removed from -mm tree
Message-Id: <20261209172216.A42371F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: soc: aspeed: lpc-snoop: switch to __nonnull_args() macro
has been removed from the -mm tree.  Its filename was
     soc-aspeed-lpc-snoop-switch-to-__nonnull_args-macro.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Dmitry Ilvokhin <d@ilvokhin.com>
Subject: soc: aspeed: lpc-snoop: switch to __nonnull_args() macro
Date: Wed, 28 Oct 2026 08:19:48 +0000

Commit 22302af28d3f ("cleanup: Annotate guard constructors with
nonnull") added the macro __nonnull_args() to wrap raw compiler
attribute.

Replace __attribute__((nonnull)) with __nonnull_args() to standardize
nonnull attribute usage across the tree and keep the attribute's quirks
in one place rather than open-coded at every call site.

Link: https://patch.msgid.link/6b82201d601c23bf8545f8d581fd6632c36cd208.1793027261.git.d@ilvokhin.com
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

 drivers/soc/aspeed/aspeed-lpc-snoop.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/soc/aspeed/aspeed-lpc-snoop.c~soc-aspeed-lpc-snoop-switch-to-__nonnull_args-macro
+++ a/drivers/soc/aspeed/aspeed-lpc-snoop.c
@@ -226,7 +226,7 @@ static int aspeed_lpc_snoop_config_irq(s
 	return 0;
 }
 
-__attribute__((nonnull))
+__nonnull_args()
 static int aspeed_lpc_enable_snoop(struct device *dev,
 				    struct aspeed_lpc_snoop *lpc_snoop,
 				    struct aspeed_lpc_snoop_channel *channel,
@@ -279,7 +279,7 @@ err_free_fifo:
 	return rc;
 }
 
-__attribute__((nonnull))
+__nonnull_args()
 static void aspeed_lpc_disable_snoop(struct aspeed_lpc_snoop *lpc_snoop,
 				     struct aspeed_lpc_snoop_channel *channel)
 {
_

Patches currently in -mm which might be from d@ilvokhin.com are


