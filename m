Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836929;
	b=LNVUwNHEzbP6IyL9dYoAx/IVtAE7C1+Dh0KxEXCaVlR2C8K9YNohQXtdfBqboiLhhVR+
	 mEeHW0U7hOsLaGabl/c08NCXEzJiWNZp3f06ZGtGbYAEvRSCjmE9TB3A8+/KHuNo5MnAq
	 EQdInbAw0zeOyS2zJJoY8fDFSsEqu5WBZQgCApQxGSzQJ39RVBkywyaoH/Jjc42nIaFwn
	 y4r16vNIcwmy3gOblPxCprVSS+vJkYyccGwcN2/onMpdLKfvvawlFNfvzAzbLiYAUz0xS
	 q1+WM8kA62XxIOmpYR/0rufYC8SQc2H7OOoEvhoi6UjHyGJH5yXls1zFB5UaAprMbIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836929;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=kW3rBNNbZOTGL8YJEu5hIFBd9i3lo1I3GBJvCtqAcDQ=;
	b=2nv3OL5cRxbZncw9FBMItZ3PpGzZdITwC8qRHppXdtn5fVXGsiJB2EEfIfuadAP6SZg+
	 kjcxBDjM4ThIflLAoWBFM+7/ozL0bWa5kwmLW5uQM0Fb8/eiDW7NcTM8OtCCp8kQMvu7g
	 DawswibPiJF38OuyZJGr9X2ztLIRVQgUcawJ54B+utiF/SylYag8LQfqByYPl+ZvVZBra
	 Iou52b4P8HhV+/qtTcAygFRBhOFmpTViLHkBDJGQBm7rAmN1DRHYDvqbYhGEfXc4dZhBP
	 vAyEeDPq0huA743UHkq6KXJuHQGOIB77SWjeOc1T6b8xcyaliPHuNfCJgFtb6dX9U6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NXNQPPvo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCE0606A330
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=NXNQPPvo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62DD1F0092B;
	Wed,  9 Dec 2026 17:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836928;
	bh=kW3rBNNbZOTGL8YJEu5hIFBd9i3lo1I3GBJvCtqAcDQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=NXNQPPvoLju3eW9QcyaE2Suij9TKtNALlxIMofR6qEi9NBA+rgRUPRXdd28O0Ngae
	 7ud6DstNeBy1ZUhlbf1n2cF8X9F4zFuyZqvENiSlvff+0HjOvwrKGR+Inso75Fdyor
	 fpbPJQntqmc2RgcRhqF8T6tz3DA9lMJzyGyawppk=
Date: Wed, 09 Dec 2026 09:22:08 -0800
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
In-Reply-To: <f0d7b2f0dce916f4cde3dd466a5b51a4b88fbdd8.1793027261.git.d@ilvokhin.com>
References: <f0d7b2f0dce916f4cde3dd466a5b51a4b88fbdd8.1793027261.git.d@ilvokhin.com>
Subject: [merged mm-nonmm-stable] string-switch-to-__nonnull_args-macro.patch removed from -mm tree
Message-Id: <20261209172208.B62DD1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: string: switch to __nonnull_args() macro
has been removed from the -mm tree.  Its filename was
     string-switch-to-__nonnull_args-macro.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Dmitry Ilvokhin <d@ilvokhin.com>
Subject: string: switch to __nonnull_args() macro
Date: Wed, 28 Oct 2026 08:19:41 +0000

Commit 22302af28d3f ("cleanup: Annotate guard constructors with
nonnull") added the macro __nonnull_args() to wrap raw compiler
attribute.

Replace __attribute__((nonnull)) with __nonnull_args() to
standardize nonnull attribute usage across the tree and keep the
attribute's quirks in one place rather than open-coded at every call
site.

Link: https://patch.msgid.link/f0d7b2f0dce916f4cde3dd466a5b51a4b88fbdd8.1793027261.git.d@ilvokhin.com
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

 include/linux/string.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/include/linux/string.h~string-switch-to-__nonnull_args-macro
+++ a/include/linux/string.h
@@ -587,7 +587,7 @@ static inline bool strstarts(const char
  * Returns:
  * True if @str ends with @suffix. False in all other cases.
  */
-static inline bool __attribute__((nonnull(1, 2)))
+static inline bool __nonnull_args(1, 2)
 strends(const char *str, const char *suffix)
 {
 	unsigned int str_len = strlen(str), suffix_len = strlen(suffix);
_

Patches currently in -mm which might be from d@ilvokhin.com are


