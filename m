Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836933;
	b=swIV1F8R7v10SYNSiWysIwZJbzh68EuOjpbTtdjusC5/E7TAsZSI9gEbBJM2mdtjyjVh
	 g17A/Mk4I57aFwhqskXhv8bS/w56pc2t1IGGSAlFnnzcEuU+/L9z/AEnbhxuhjL0gnijL
	 vth/D2XHkuPWJ6tvQMJ3FEosSWiqu3C/JumW555XauUq6N0dleiC5XwnIFfCA30IdQHbM
	 w/TFufcmuSrbqQeOkTadVFs9/fq3ytO2E5sB5GMrWIHoAZhMDZ6ArdypGJZKwhAoGRz03
	 fmZOb4MqrPoZ8ZD98Jw3815YhO6xculYbVP3evk3b3tyVY9lWbF6duUjV1yfuctxQXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836933;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=e655pPptIzAre5QYIep1QCiY/Uzn3mC8xxceIofrrK0=;
	b=oYEg1DdVxYJIDqEUiYUMXgPoWDDf+mBW5ADoeDPJpnedyn4r0BTWiyllXdGTLiKvZxKs
	 gfNEnkZ6/QmtIlGHhOHxlXmQXG5KAV9xsynZveg3DJWcNlcsZ1P/p6R9OJk0/SYe5HKRV
	 GScsKU3egAfJcZGOoeozLyyjFZ3GHcz19EWm/LXEysKv4M1hD1hZ92dT5XqrpXkqvu2pZ
	 Sz2KebUjniiYzItOmlPavy4VAw2e6g3/qdutxYZAPvGOIkjMFZjruEKmI8GNp3/ADCZE8
	 Ti4jX15SKXwA5jYoH619xv2wVZ4rkX1UJph7gxiHqMSX0LL/HSTqId9bVjym3vi3qag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HMd7ql4G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEE2606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HMd7ql4G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9EB71F0092B;
	Wed,  9 Dec 2026 17:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836932;
	bh=e655pPptIzAre5QYIep1QCiY/Uzn3mC8xxceIofrrK0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=HMd7ql4Gj+x3/W7S0CV3S4eoG9m2aOsfnL9IBy2Ndos4GD+zzt/WhuXne9Z7Gr5bo
	 bTgrWnBHimPDLz2+vk+HH6zpLXIt64KzhfdYeaTCTkopdvVJinJzzvRkm5tO6fbGPe
	 Ferq80qK+bVhpbQoYXwRae0r2AdH1W97nY4dYsMg=
Date: Wed, 09 Dec 2026 09:22:12 -0800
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
In-Reply-To: <d57489b8bec240794a7a8aaac6e1e3e0d78ea331.1793027261.git.d@ilvokhin.com>
References: <d57489b8bec240794a7a8aaac6e1e3e0d78ea331.1793027261.git.d@ilvokhin.com>
Subject: [merged mm-nonmm-stable] drm-amdgpu-switch-to-__nonnull_args-macro.patch removed from -mm tree
Message-Id: <20261209172212.A9EB71F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: drm/amdgpu: switch to __nonnull_args() macro
has been removed from the -mm tree.  Its filename was
     drm-amdgpu-switch-to-__nonnull_args-macro.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Dmitry Ilvokhin <d@ilvokhin.com>
Subject: drm/amdgpu: switch to __nonnull_args() macro
Date: Wed, 28 Oct 2026 08:19:45 +0000

Commit 22302af28d3f ("cleanup: Annotate guard constructors with
nonnull") added the macro __nonnull_args() to wrap raw compiler
attribute.

Replace __attribute__((nonnull)) with __nonnull_args() to standardize
nonnull attribute usage across the tree and keep the attribute's quirks
in one place rather than open-coded at every call site.

Link: https://patch.msgid.link/d57489b8bec240794a7a8aaac6e1e3e0d78ea331.1793027261.git.d@ilvokhin.com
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
Cc: Joe Perches <joe@perches.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Andi Shyti <andi.shyti@kernel.org>

 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c~drm-amdgpu-switch-to-__nonnull_args-macro
+++ a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -307,7 +307,7 @@ static int amdgpu_ttm_map_buffer(struct
  * move and different for a BO to BO copy.
  *
  */
-__attribute__((nonnull))
+__nonnull_args()
 static int amdgpu_ttm_copy_mem_to_mem(struct amdgpu_device *adev,
 				      struct amdgpu_ttm_buffer_entity *entity,
 				      const struct amdgpu_copy_mem *src,
_

Patches currently in -mm which might be from d@ilvokhin.com are


