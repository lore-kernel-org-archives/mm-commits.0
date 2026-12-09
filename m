Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836938;
	b=HFgIN7+Tbcp0ANzJ/omS7ygFZfJPqU6riDoSL/rfozKJNNecRIH/YKwllY7Nms9fmgwF
	 H2FmkUtTQwQ7u3GUZFRmBYSJxRTZLDgr7fMd5GCfsp2MUhDXW0VkT8/p2CmGJZJZiznRb
	 QMnAwAqpuKr/KRjka5WPAcHmLxMiIZhW8F596O4uE3j4LQMdT4Huc/cECgezdoDAk+4Cm
	 DLqoLTB9xcuozRmv/HSMPZuacjWXjJFTzQsael0v2jAJdLo51PAfPDe6vBbCRcHCgxZcO
	 V6QM2SAUpLKcVr/NpwKzIyn75sFzBkwLihgYjX0qoAGJqpPs3Zy9TjJgRVi0qrFH8Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836938;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Rtc3Puc+P03avMOcy3Q/m+gj/O4hngn6F504isRBqyk=;
	b=SiH/qYQ54qjDwEaatq839M3cHMn5hOcw2EkkzHAlAryusGLCHjW4QjeziDEx5ESPAALz
	 GgYboBa9baqlYGEZ88UsRwAp5V3iIls5HnKydQua93C9pp68FHrL2Z1VIvdc7vU+L/eke
	 gQhcajEMXcUqjooAMxQMS1QSM+X8u+Bvvj6NAqeaTUGdzx9gijweBcEuR90R9S2fFsbwH
	 n6NYsHlJ0yFg+1FrpM4i9DmK3Z7wY8ZYDcksUMvX6IAday+AU3klY3H2+rBSuqX41z/UF
	 lelf4NWdNUlO9jQMRngSFwF6ugUoU/OwA2bljkvZYwh3J+xHuvxey76gQVLRqJ598Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DqxrkUxK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADBA606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=DqxrkUxK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F160F1F00A04;
	Wed,  9 Dec 2026 17:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836938;
	bh=Rtc3Puc+P03avMOcy3Q/m+gj/O4hngn6F504isRBqyk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=DqxrkUxKhBTQjPTUYmbhL2zoAB3nmXKjys8zufr6WcKW+g6FuoGH1SGc1QjppRqXu
	 GTZ0KLkAbaCa+/c8xzZaky57eDDNGeyYrnChJWmhBv52oNvPf+pwUy2hGVVXv7OVqv
	 KTW39RrTbmvri91M3jWKvMQfanJV0QWElMe28mZk=
Date: Wed, 09 Dec 2026 09:22:17 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,tzimmermann@suse.de,
	tursulin@ursulin.net,skhan@linuxfoundation.org,simona@ffwll.ch,
	ryan_chen@aspeedtech.com,rodrigo.vivi@intel.com,rdunlap@infradead.org,
	pavel@kernel.org,ojeda@kernel.org,mripard@kernel.org,
	maarten.lankhorst@linux.intel.com,lee@kernel.org,kees@kernel.org,
	joonas.lahtinen@linux.intel.com,joe@perches.com,joel@jms.id.au,
	jani.nikula@linux.intel.com,corbet@lwn.net,christian.koenig@amd.com,
	billy_tsai@aspeedtech.com,andy@kernel.org,andrew@codeconstruct.com.au,
	andi.shyti@kernel.org,alexander.deucher@amd.com,airlied@gmail.com,
	d@ilvokhin.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <bc2cd702455e58feb777cdb230e3ba4f7e1db60f.1793027261.git.d@ilvokhin.com>
References: <bc2cd702455e58feb777cdb230e3ba4f7e1db60f.1793027261.git.d@ilvokhin.com>
Subject: [merged mm-nonmm-stable] checkpatch-suggest-nonnull-attribute-conversion.patch removed from -mm tree
Message-Id: <20261209172217.F160F1F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: checkpatch: suggest nonnull attribute conversion
has been removed from the -mm tree.  Its filename was
     checkpatch-suggest-nonnull-attribute-conversion.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Dmitry Ilvokhin <d@ilvokhin.com>
Subject: checkpatch: suggest nonnull attribute conversion
Date: Wed, 28 Oct 2026 08:19:49 +0000

The kernel provides the __nonnull_args() macro as the preferred form for
marking pointer arguments as non-NULL. Add a check suggesting the macro
over the raw __attribute__((nonnull)) spelling, consistent with the
existing attribute conversion suggestions.

Examples:

  WARNING: Prefer __nonnull_args(1, 2) over __attribute__((nonnull(1, 2)))
  #11: FILE: drivers/soc/aspeed/aspeed-lpc-snoop.c:230:
  +__attribute__((nonnull(1, 2)))

  WARNING: Prefer __nonnull_args() over __attribute__((nonnull))
  #11: FILE: drivers/soc/aspeed/aspeed-lpc-snoop.c:283:
  +__attribute__((nonnull))

Link: https://patch.msgid.link/bc2cd702455e58feb777cdb230e3ba4f7e1db60f.1793027261.git.d@ilvokhin.com
Signed-off-by: Dmitry Ilvokhin <d@ilvokhin.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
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
Cc: Joe Perches <joe@perches.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Miguel Ojeda <ojeda@kernel.org>
Cc: Andi Shyti <andi.shyti@kernel.org>

 scripts/checkpatch.pl |    3 +++
 1 file changed, 3 insertions(+)

--- a/scripts/checkpatch.pl~checkpatch-suggest-nonnull-attribute-conversion
+++ a/scripts/checkpatch.pl
@@ -6884,6 +6884,7 @@ sub process {
 				"no_caller_saved_registers"	=> "__no_caller_saved_registers",
 				"noclone"			=> "__noclone",
 				"noinline"			=> "noinline",
+				"nonnull"			=> "__nonnull_args",
 				"nonstring"			=> "__nonstring",
 				"noreturn"			=> "__noreturn",
 				"packed"			=> "__packed",
@@ -6904,6 +6905,8 @@ sub process {
 					if ($curr_attr eq "format" && $params) {
 						$params =~ /^\s*\(\s*(\w+)\s*,\s*(.*)/;
 						$new = "__$1\($2";
+					} elsif ($curr_attr eq "nonnull" && $params eq "") {
+						$new = "$new()";
 					} else {
 						$new = "$new$params";
 					}
_

Patches currently in -mm which might be from d@ilvokhin.com are


