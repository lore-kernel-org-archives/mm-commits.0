Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836930;
	b=uLh9dCu/uc6WXUNUwiFWOoYl4j8s8p6QpxP+xM7MMlv7WDQFqnZqRy66m1bM2GDLVdwB
	 vtOA9V5Pbmpl6i17OHpdjBrqyJFWjaV9dssW4xOVeaa4my0LcpZ5C+2QRbq4kHtoDKrej
	 55khHPm9gQUCspFkbhWswUO8osOZsevhRK0xZSvDsNmnC0KSaVgs5xRjBSWif9QNreF7r
	 cCWOCF4BmXok+D2+ThQt4z8Zjx+EUsz0wMos9YG+1NYeZ9NXztTddUShmonOy+bh9gPKD
	 BhPd8s0vamCBFDGvoIE+dRHCk7EyCzjsyqR8R4N8EFUvOZMnX1ZYWdsunkqiGdtQ7ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836930;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=9BAFzfyn8ukTFwy5OtcUU7YmhlCYSZY+vJ8fC/W+clQ=;
	b=eCadH7sLPGAcdqlsNJ15VbBPVNIyvaMz+cDy3TFHEkw8qND60MSgroGBRuD+9uTGS/qW
	 WC+8cA98fupm++zJfCWD/xTfU+uiix/XtOYsrM9K8eE1We3pDlBBEoBo2WBd7M1XYfHkH
	 v0lrVjnI7OJlWyeRDbjRee0ju5A2RLSZux3TPxnmJAsaV3PYixsigRJ/d7TuhnVULGydB
	 SbzQJoAwrNTEXWTMr1i9Q+YuNflgVVFK+QTxCXf+U+3sm8WCxo9uGKTZG+LbY2AAij8lw
	 TT5CYf0JAooACT7cch7Z8CzofS4qW4ybmZwSOJJpzeXN0ZP7lgHJpOIwjB2UvvJp7nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Y3thT0KH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFAE606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Y3thT0KH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B93B1F0092B;
	Wed,  9 Dec 2026 17:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836930;
	bh=9BAFzfyn8ukTFwy5OtcUU7YmhlCYSZY+vJ8fC/W+clQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Y3thT0KHKsMmMRfxI9BIjeHKkOFFVWfiT4lHUMFVlFYpYrIcwHj1ft68/lgYfydqe
	 d2r6+8mFI2VYnFI4BrPEt92OjlVX7ATX6sYiATCLcUnK2QunEfGbWOQcUAXv9P2IwQ
	 GbBX+EM0pgVS2OgCwQYMcxFzhdt6DlS4Ur+5SU0A=
Date: Wed, 09 Dec 2026 09:22:09 -0800
To: mm-commits@vger.kernel.org,willy@infradead.org,tzimmermann@suse.de,
	tursulin@ursulin.net,skhan@linuxfoundation.org,simona@ffwll.ch,
	ryan_chen@aspeedtech.com,rodrigo.vivi@intel.com,rdunlap@infradead.org,
	pavel@kernel.org,ojeda@kernel.org,mripard@kernel.org,
	maarten.lankhorst@linux.intel.com,lee@kernel.org,kees@kernel.org,
	joonas.lahtinen@linux.intel.com,joe@perches.com,joel@jms.id.au,
	jani.nikula@intel.com,corbet@lwn.net,christian.koenig@amd.com,
	billy_tsai@aspeedtech.com,apw@canonical.com,andy.shevchenko@gmail.com,
	andy@kernel.org,andrew@codeconstruct.com.au,andi.shyti@kernel.org,
	alexander.deucher@amd.com,airlied@gmail.com,d@ilvokhin.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <580fdfbe2eb6694438cbd8f5337bd2f1edac564b.1793027261.git.d@ilvokhin.com>
References: <580fdfbe2eb6694438cbd8f5337bd2f1edac564b.1793027261.git.d@ilvokhin.com>
Subject: [merged mm-nonmm-stable] lib-list_sort-switch-to-__nonnull_args-macro.patch removed from -mm tree
Message-Id: <20261209172210.0B93B1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: lib/list_sort: switch to __nonnull_args() macro
has been removed from the -mm tree.  Its filename was
     lib-list_sort-switch-to-__nonnull_args-macro.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Dmitry Ilvokhin <d@ilvokhin.com>
Subject: lib/list_sort: switch to __nonnull_args() macro
Date: Wed, 28 Oct 2026 08:19:42 +0000

Commit 22302af28d3f ("cleanup: Annotate guard constructors with
nonnull") added the macro __nonnull_args() to wrap raw compiler
attribute.

Replace __attribute__((nonnull)) with __nonnull_args() to
standardize nonnull attribute usage across the tree and keep the
attribute's quirks in one place rather than open-coded at every call
site.

Add spaces after the commas in the __nonnull_args() argument list to
follow the usual coding style (according to checkpatch).

Link: https://patch.msgid.link/580fdfbe2eb6694438cbd8f5337bd2f1edac564b.1793027261.git.d@ilvokhin.com
Signed-off-by: Dmitry Ilvokhin <d@ilvokhin.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Reviewed-by: Andy Shevchenko <andy@kernel.org>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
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
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Andi Shyti <andi.shyti@kernel.org>

 include/linux/list_sort.h |    4 ++--
 lib/list_sort.c           |    6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

--- a/include/linux/list_sort.h~lib-list_sort-switch-to-__nonnull_args-macro
+++ a/include/linux/list_sort.h
@@ -6,9 +6,9 @@
 
 struct list_head;
 
-typedef int __attribute__((nonnull(2,3))) (*list_cmp_func_t)(void *,
+typedef int __nonnull_args(2, 3) (*list_cmp_func_t)(void *,
 		const struct list_head *, const struct list_head *);
 
-__attribute__((nonnull(2,3)))
+__nonnull_args(2, 3)
 void list_sort(void *priv, struct list_head *head, list_cmp_func_t cmp);
 #endif
--- a/lib/list_sort.c~lib-list_sort-switch-to-__nonnull_args-macro
+++ a/lib/list_sort.c
@@ -9,7 +9,7 @@
  * to chaining of merge() calls: null-terminated, no reserved or
  * sentinel head node, "prev" links not maintained.
  */
-__attribute__((nonnull(2,3,4)))
+__nonnull_args(2, 3, 4)
 static struct list_head *merge(void *priv, list_cmp_func_t cmp,
 				struct list_head *a, struct list_head *b)
 {
@@ -45,7 +45,7 @@ static struct list_head *merge(void *pri
  * prev-link restoration pass, or maintaining the prev links
  * throughout.
  */
-__attribute__((nonnull(2,3,4,5)))
+__nonnull_args(2, 3, 4, 5)
 static void merge_final(void *priv, list_cmp_func_t cmp, struct list_head *head,
 			struct list_head *a, struct list_head *b)
 {
@@ -175,7 +175,7 @@ static void merge_final(void *priv, list
  * of size 2^k varies from 2^(k-1) (cases 3 and 5 when x == 0) to
  * 2^(k+1) - 1 (second merge of case 5 when x == 2^(k-1) - 1).
  */
-__attribute__((nonnull(2,3)))
+__nonnull_args(2, 3)
 void list_sort(void *priv, struct list_head *head, list_cmp_func_t cmp)
 {
 	struct list_head *list = head->next, *pending = NULL;
_

Patches currently in -mm which might be from d@ilvokhin.com are


