Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836927;
	b=ccwzpE2IHW+SljvHx42RangVrzwbkv8y7UQdCZzNEv4qyidWaJEHfuVCkXOTMbkKefEV
	 OYgbOBusg3nHPjhr4jac77x4WM2TqeDe2qNzb/aG75cSBZjczGtmlZNstCB9hIojDTlbH
	 8oNgmLZGfM8GHMkUquSYK9BfkrkWcKfDnIhyE9kVyMjSVlNo/dNatDbFiu+b8PrMCQtEk
	 U2wcKub82WD19fTCYi6bw6gmAIVmfbyD6jKzxCsa8Jhh/u3am/HX4vWq3gjoOI8Pkb3/o
	 IWQt4NeWtnoaIa9pc+HfmIBQ75ajye6CZMyjF1SU3oL3u/J0dK0NG/RyC6M7fIQwWhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836927;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=32QIgZzb4M1kKmZQti+A1xvhIXLXRvfeloioZpv62TA=;
	b=pcApjumkb6Kf/4IP3n9IOPLweEx1rHwCXVi4q2edUQKftRh2t41ZDdDn0W0CSIHBV558
	 pK3VeG3gn19HpK1iMaTKY2Rls+3j1LwqemaOesxWxqUWs2qlaglO7X2G5xonQQnErgZga
	 DcnwmkU57S/zfMc4l3WewkdqXayYs2HU0iVhiy17xTmWQ6zfk53OXolkSqLc0G+W4sVNy
	 RnTwJ/NhKftJlA7lffka0Al3huDp9xRmOtP4wY9N0XDOeOyc9LHfFLRpynqy0rBCnBM85
	 BW9Pb0go95TM3LlztlcuWG/14E0IS9veM/B1nVkJa87a7uaFWR/FufPg1VSUDEWDzSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XfZ2RMV1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3B9606A330
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XfZ2RMV1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74B4E1F00936;
	Wed,  9 Dec 2026 17:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836927;
	bh=32QIgZzb4M1kKmZQti+A1xvhIXLXRvfeloioZpv62TA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=XfZ2RMV1Mf0CdZaqrt/cPq919n5WNsr4UqXdEv41fwFL58cXiR64VKIUJr03yAFvp
	 pPjdKRx6I/Ca1+/AUxkmawW8tq5EOhZnNLFyh0k3o6bsV2aBS6YnunVHz1q4J19Bxk
	 SoE3WXBuReyKIYg8/UR45PV2kuVSjTLqVjq3jWuw=
Date: Wed, 09 Dec 2026 09:22:07 -0800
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
In-Reply-To: <fd33c32bb1f1cf80721887b6e9bfa49749e03d20.1793027261.git.d@ilvokhin.com>
References: <fd33c32bb1f1cf80721887b6e9bfa49749e03d20.1793027261.git.d@ilvokhin.com>
Subject: [merged mm-nonmm-stable] docs-xforms_lists-support-__nonnull_args.patch removed from -mm tree
Message-Id: <20261209172207.74B4E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: docs: xforms_lists: support __nonnull_args()
has been removed from the -mm tree.  Its filename was
     docs-xforms_lists-support-__nonnull_args.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Dmitry Ilvokhin <d@ilvokhin.com>
Subject: docs: xforms_lists: support __nonnull_args()
Date: Wed, 28 Oct 2026 08:19:40 +0000

Patch series "treewide: switch to __nonnull_args() macro", v1.

Commit 22302af28d3f ("cleanup: Annotate guard constructors with
nonnull") added the __nonnull_args() macro to wrap the raw compiler
attribute, keeping the attribute's quirks in one place rather than
open-coded at every call site.

This series replaces the remaining open-coded __attribute__((nonnull))
users with __nonnull_args() to standardize nonnull attribute usage
across the tree.

Each patch can be applied separately by the respective maintainers. The
only dependency is kernel-doc: the string and lib/list_sort patches need
patch 1 ("docs: xforms_lists: support __nonnull_args()") in the same
release, otherwise strends() and list_sort() drop out of the generated
documentation.

Latest Sparse release could not properly parse __nonnull_args() without
arguments. Fix was proposed [1] and merged, but until updated version of
Sparse will reach wide masses it might trip on __nonnull_args() without
arguments.

There are few more instances of __attribute__((nonnull)) usages left in
the tools subdirectory, they are perf related copied files and can
(should?) be updated separately after this patchset lands.


This patch (of 10):

Avoid kernel-doc warnings by supporting __nonnull_args()
as a function transform.

This is a preparatory change for the treewide migration from
__attribute__((nonnull)) to __nonnull_args() macro.

Link: https://lore.kernel.org/cover.1793027261.git.d@ilvokhin.com
Link: https://patch.msgid.link/fd33c32bb1f1cf80721887b6e9bfa49749e03d20.1793027261.git.d@ilvokhin.com
Link: https://lore.kernel.org/all/20261019175633.415493-19-bvanassche@acm.org/ [1]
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

 tools/lib/python/kdoc/xforms_lists.py |    1 +
 1 file changed, 1 insertion(+)

--- a/tools/lib/python/kdoc/xforms_lists.py~docs-xforms_lists-support-__nonnull_args
+++ a/tools/lib/python/kdoc/xforms_lists.py
@@ -109,6 +109,7 @@ class CTransforms:
         (CMatch("__attribute__"), ""),
         (CMatch("STATIC_IFN_KUNIT"), ""),
         (CMatch("INLINE_IFN_KUNIT"), ""),
+        (CMatch("__nonnull_args"), ""),
 
         #
         # HACK: this is similar to process_export() hack. It is meant to
_

Patches currently in -mm which might be from d@ilvokhin.com are


