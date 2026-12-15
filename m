Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313629;
	b=D+/Ls8aouq/2LVgjKoCu18fCvE8Tn0Cov90opAuHGk2m69px4xk+CJ6OIywbdmwt56mJ
	 MI9A1MDONUu1YnSoMF1jraZMW6MVo+CEgJ7c1aBIZlYN9OWTKQN/D9c9/SqmCsKKy2j3Q
	 uKjDnLdoCI4BO6cn6oPm//QZVESjK4/bLr5Pa8IMR9eZOJHIkLUUGwSz4kUDKgJbOX96Y
	 NWPBaaLllSYxvsv7BfhiDkrLZJOIRyI5pbVKUMwSCWLMtzhLVaTzU7nm850JULQ1lbgwl
	 +iQKd0yosA6fDBDz/CQYKhmmfR2HpwIQctNnA6L28HUtzI0K+IWmbgjm5BdYcDvIcOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313629;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=tDWa5Wt6eXLlZTs/LcL1b6LZA0eLWfm7V9RU0keZa70=;
	b=gw6WiKPM7OVRrt1n+CjR2dbneICgBCiGpuX21FI4zdmzciLnXwByEu6AxOIWErgzpjl7
	 61uRIPLjymIw+dcxLhgf4CN+QuHL6sx1xuYChbxFuB9qK0T70IscnzDbUyNcleT7JU/Y4
	 Q/cETG+6/usXIzd6rWJ6Maet9UZoc+YmRylfJ8Yah0n8OaqSd1ItxsjK7fWMYTmlFXIId
	 pMJ2BEtiQqAaJ17oXytXRtkyDi2gQwDh/BD9n+k6tXWfGev1WS4mZy4xJeAlxU/UNO1Yn
	 jFDA5SsxW+sZ0NQxf88GmfGlMhPvtdVMZ8Fl2SIPMCWxbo/U8LQT6U+sndclHDS2seg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=h08qfvzd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F399606A327
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 05:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=h08qfvzd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 080621F00936;
	Tue, 15 Dec 2026 05:47:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313629;
	bh=tDWa5Wt6eXLlZTs/LcL1b6LZA0eLWfm7V9RU0keZa70=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=h08qfvzd2Itmv2VRj6VYb/fBCptHa0Ra329mQKLvpLitJNLrUINGDZeOJVUGCtvxh
	 JyWGT4nNcOB7pc0QyjET4EJn2p5lTZn/YuY2Zn+SViNkzGiKXO4V4p9gMo+niFqvSu
	 bmk87Sv69TVBhuHnjpoeaQJhQKUEvQGfhMA8Wzv0=
Date: Mon, 14 Dec 2026 21:47:08 -0800
To: mm-commits@vger.kernel.org,senozhatsky@chromium.org,rostedt@goodmis.org,
	pmladek@suse.com,phahn-oss@avm.de,john.ogness@linutronix.de,
	jbaron@akamai.com,Jason@zx2c4.com,jim.cromie@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261125-pr-fmt-v1-1-3ff6832f5a50@gmail.com>
References: <20261125-pr-fmt-v1-1-3ff6832f5a50@gmail.com>
Subject: [merged mm-nonmm-stable] printkh-fix-overzealous-pr_fmt-in-pr_debug_ratelimited.patch removed from -mm tree
Message-Id: <20261215054709.080621F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: printk.h: fix overzealous pr_fmt in pr_debug_ratelimited
has been removed from the -mm tree.  Its filename was
     printkh-fix-overzealous-pr_fmt-in-pr_debug_ratelimited.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Jim Cromie <jim.cromie@gmail.com>
Subject: printk.h: fix overzealous pr_fmt in pr_debug_ratelimited
Date: Wed, 25 Nov 2026 11:12:53 -0700

Historically, the CONFIG_DYNAMIC_DEBUG implementation of
pr_debug_ratelimited() passed raw fmt to both metadata and runtime:

  DEFINE_DYNAMIC_DEBUG_METADATA(descriptor, fmt);
  if (unlikely(...) && __ratelimit(&_rs))
     __dynamic_pr_debug(&descriptor, fmt, ##__VA_ARGS__);

While descriptor metadata was clean, emitted dmesg records lacked the
pr_fmt prefix present in the !CONFIG_DYNAMIC_DEBUG fallbacks.

In 2015, commit 515a9adce0f0 ("include/linux/printk.h: include pr_fmt in
pr_debug_ratelimited") fixed the missing prefix by wrapping fmt in
__dynamic_pr_debug() with pr_fmt().  However, it also wrapped fmt in the
metadata macro:

  DEFINE_DYNAMIC_DEBUG_METADATA(descriptor, pr_fmt(fmt));

This causes two problems:

  1. Build failure when pr_fmt() expands to multiple arguments, e.g.:
       #define pr_fmt(fmt) KBUILD_MODNAME ".%s " fmt, __func__
     Passing pr_fmt(fmt) into DEFINE_DYNAMIC_DEBUG_METADATA() expands
     across the comma in DEFINE_DYNAMIC_DEBUG_METADATA_CLS(), supplying
     4 arguments where it takes 3.

  2. Metadata pollution even for single-argument pr_fmt(): baking the
     prefix into .format breaks anchored queries such as:
       echo format "^foo" > /proc/dynamic_debug/control

Drop the pr_fmt() wrapper from DEFINE_DYNAMIC_DEBUG_METADATA() in
pr_debug_ratelimited(), restoring consistency with dynamic_pr_debug,
dev_dbg_ratelimited, and net_dbg_ratelimited.  Update
lib/test_dynamic_debug.c to exercise pr_fmt() with __func__ in
pr_debug_ratelimited().

Link: https://patch.msgid.link/20261125-pr-fmt-v1-1-3ff6832f5a50@gmail.com
Fixes: 515a9adce0f0 ("include/linux/printk.h: include pr_fmt in pr_debug_ratelimited")
Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Philipp Hahn <phahn-oss@avm.de>
Closes: https://lore.kernel.org/lkml/a5e3c89fe5f4126873d58dd3472e66c56550ff91.1773779753.git.phahn-oss@avm.de/
Reviewed-by: Petr Mladek <pmladek@suse.com>
Reviewed-by: John Ogness <john.ogness@linutronix.de>
Cc: Jason A. Donenfeld <Jason@zx2c4.com>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Jason Baron <jbaron@akamai.com>

 include/linux/printk.h   |    2 +-
 lib/test_dynamic_debug.c |    4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

--- a/include/linux/printk.h~printkh-fix-overzealous-pr_fmt-in-pr_debug_ratelimited
+++ a/include/linux/printk.h
@@ -742,7 +742,7 @@ do {									\
 	static DEFINE_RATELIMIT_STATE(_rs,				\
 				      DEFAULT_RATELIMIT_INTERVAL,	\
 				      DEFAULT_RATELIMIT_BURST);		\
-	DEFINE_DYNAMIC_DEBUG_METADATA(descriptor, pr_fmt(fmt));		\
+	DEFINE_DYNAMIC_DEBUG_METADATA(descriptor, fmt);			\
 	if (DYNAMIC_DEBUG_BRANCH(descriptor) &&				\
 	    __ratelimit(&_rs))						\
 		__dynamic_pr_debug(&descriptor, pr_fmt(fmt), ##__VA_ARGS__);	\
--- a/lib/test_dynamic_debug.c~printkh-fix-overzealous-pr_fmt-in-pr_debug_ratelimited
+++ a/lib/test_dynamic_debug.c
@@ -6,7 +6,7 @@
  *      Jim Cromie	<jim.cromie@gmail.com>
  */
 
-#define pr_fmt(fmt) "test_dd: " fmt
+#define pr_fmt(fmt) "test_dd: %s " fmt, __func__
 
 #include <linux/module.h>
 
@@ -155,7 +155,7 @@ static int __init test_dynamic_debug_ini
 
 static void __exit test_dynamic_debug_exit(void)
 {
-	pr_debug("exited\n");
+	pr_debug_ratelimited("exited\n");
 }
 
 module_init(test_dynamic_debug_init);
_

Patches currently in -mm which might be from jim.cromie@gmail.com are


