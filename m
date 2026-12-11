Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020271;
	b=zXZI2QSGTERhIQ9gIaOHCnNXSDqVNxGvpiE5Dw9tbBjcj8/r+g5O0CZ3/5PgERhBA+M8
	 dYUxv0+F9C5CBGbWVhjx4f5ZXXK4uof1sAkaWMahy8NGafGsS8eONzsRfphVvpW53W4ZO
	 A3u5/RTmkcnjM3IAaR6fofoTkdDBTqibU5dxZ6LAqhMbXLvAUTPO3etjAY2MAeIpmCTWB
	 PIScUA5VjdgIqwZnohvkM/Ms3nBb+FmRplqXuv5Her0+CTq7XiR0OENaYU9BqWGGOdlWT
	 h2HMqNX69OWR8UYwEpZFWFzpSOLHpMAM7pe+0utfLRMzLNr7mDiVkXVPQZRhOM7b9Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020271;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=gaC7qpmTBroha4NF3Q0Nm9KkHHZ1eaGIouWjHGQ6AbM=;
	b=qt3FxAczfi+USsIMLoNqwcOEXHNk8TAvKwa8BPthX66UawhZqxmGT8DpCAV+KsmsIMwr
	 AADeEXQDJCJa0z8FaCmh1OhexpFbt/zJR4kWFedEYmkcdFIjtW+J3hWWsaHBy/9NWj5eL
	 C1V/jWqlvao0oyBZhf//NpRvJyAmvNIH7T6XIbgDVfXwV1rTKyOV+dxgUo5pd9hbCdmcm
	 Jsf8VY2vMIVvmhqeTvyCzirPQlELXo9trugUrgIsF74wF7+50Vx5PRij9OcKdNMlfgOiP
	 iPGFgDgxNn7pya+XWn/MwElHbCVaLRmpm3xlXJSPrdp5brmCoZKoh2/6EqX2ULHbL0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sULQvHBb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB897606A6B3
	for <mm-commits@vger.kernel.org>; Fri, 11 Dec 2026 20:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sULQvHBb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51E841F0157D;
	Fri, 11 Dec 2026 20:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797020270;
	bh=gaC7qpmTBroha4NF3Q0Nm9KkHHZ1eaGIouWjHGQ6AbM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=sULQvHBbImaUdkv/JOtJP+fybFaEBi6z/pRShVdg56bRhbmvVoMC5+nH7g8MkQRfO
	 eJH52l5fdMrTo8xSn/kx50YFD3jyf7wcWN6Qx1dMjjXZltE9flSNy0Yh2+LXuZHO5Y
	 P1XoNRv7Fqexa8IC5ChdgObYI7fBxib6XOQn5M5Y=
Date: Fri, 11 Dec 2026 12:17:49 -0800
To: mm-commits@vger.kernel.org,senozhatsky@chromium.org,rostedt@goodmis.org,
	pmladek@suse.com,phahn-oss@avm.de,john.ogness@linutronix.de,
	jbaron@akamai.com,Jason@zx2c4.com,jim.cromie@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261125-pr-fmt-v1-1-3ff6832f5a50@gmail.com>
References: <20261125-pr-fmt-v1-1-3ff6832f5a50@gmail.com>
Subject: + printkh-fix-overzealous-pr_fmt-in-pr_debug_ratelimited.patch added to mm-unstable branch
Message-Id: <20261211201750.51E841F0157D@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: printk.h: fix overzealous pr_fmt in pr_debug_ratelimited
has been added to the -mm mm-unstable branch.  Its filename is
     printkh-fix-overzealous-pr_fmt-in-pr_debug_ratelimited.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/printkh-fix-overzealous-pr_fmt-in-pr_debug_ratelimited.patch

This patch will later appear in the mm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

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

printkh-fix-overzealous-pr_fmt-in-pr_debug_ratelimited.patch

