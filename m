Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836968;
	b=nl5f17LWxl/f+F0pG5uNaxeGOmPaerU5Og3U9ZZJa8l2n7CS1NRUcOeiaAcILkjqJkjU
	 ox82dIoQwBTOWDBT6UXV4FiqIRecHXBZT1jqGf+uvhjvyK6VPtzNoTSkrQTvvmhsaRV81
	 fCP+SP3LbCfMHo0QZ6EOQ+kPd7aH2cbSNVqctwqLXqlGFbZNYuhhFNAxkG8UJg0bUlpm2
	 ZtXJkQq3jeOodATOpNqkhqy9QJtHXpr3fbhCBirHBZVR2QCK88qudO9GYTAbu+v/wd+xr
	 X7e9hEyTQA+ot9cuxzEyR+WQAN+EQ6/jiQuJMlUE8eQSFxuK8Nynj4g2bdAnNY6Xv7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836968;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Wxlz3L2yRlSHbwK46DoNo3HakBEInfn9xr+IGShLlgs=;
	b=41zmIoyEAkMW7O0sA/bs/4p+s25EWMG8bTut05zBDhV1jiapUjqzpxloUtHg9CHyF4TK
	 hrWxI4I78xeUIKtnbW7LQkKY1Rv3s9AhWJ2G1LkviS8BbdkUdqfxxSlbj7cxzjESBUZir
	 JvYm1CrSbPVORC2hZKmqA5WUasil7wFe2AEWsaftR4hhk36ob+8lA6hEPmD/WMjwWy8ef
	 6bXYFpz3YyayONoDOAqwI4pNnkNng9nR659EbAGR26GCbvrI8O4r8cBNYzP0035z8kh5j
	 g51KH8FpOrwZ+aUtLJvKIBBRzu7pr8ZkFZnMQNmrG+ToK96X8qAuuR219SFVT+PQKpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ENoAJyHj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C411606A32F;
	Wed,  9 Dec 2026 17:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ENoAJyHj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15FC41F0092B;
	Wed,  9 Dec 2026 17:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836968;
	bh=Wxlz3L2yRlSHbwK46DoNo3HakBEInfn9xr+IGShLlgs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ENoAJyHjiS4Mq5HkHbpeGdZQ26L2XHQN0HKI5sEH7dAAcXSMrQWqJrOMkqhxy4m7C
	 wWojwffQ7va88MfQ6Sp+CxgRrtc8/F4r+ocTDakiOoT9TslYCUzfRd7p5Qg7txU5Wo
	 qjgF9EHL4ZZFmJJq3MVu05NElDk0OOr348VhPEvo=
Date: Wed, 09 Dec 2026 09:22:47 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,
	shyamsaini@linux.microsoft.com,samitolvanen@google.com,petr.pavlu@suse.com,
	kees@kernel.org,gregkh@linuxfoundation.org,xujiakai24@mails.ucas.ac.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20260918100712.3124994-1-xujiakai24@mails.ucas.ac.cn>
References: <20260918100712.3124994-1-xujiakai24@mails.ucas.ac.cn>
Subject: [merged mm-nonmm-stable] params-serialize-lookup_or_create_module_kobject.patch removed from -mm tree
Message-Id: <20261209172248.15FC41F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: params: serialize lookup_or_create_module_kobject()
has been removed from the -mm tree.  Its filename was
     params-serialize-lookup_or_create_module_kobject.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Jiakai Xu <xujiakai24@mails.ucas.ac.cn>
Subject: params: serialize lookup_or_create_module_kobject()
Date: Fri, 18 Sep 2026 10:07:12 +0000

lookup_or_create_module_kobject() first looks up the module kobject with
kset_find_obj() and, if not found, creates a new one with
kobject_init_and_add().  The function is called at runtime from
module_add_driver() since commit f95bbfe18512 ("drivers: base: handle
module_kobject creation"), which means two concurrent driver
registrations for the same built-in module name can both miss the
lookup and race to create the same kobject.

The loser of the race gets -EEXIST from kobject_init_and_add() and its
kobject is removed from module_kset by kobject_add_internal() before
the failure is reported.  The error path then calls kobject_put(),
which invokes module_kobj_release(), but that only completes
->kobj_completion and never frees the dynamically allocated
module_kobject, leaking it (96 bytes) along with the object having been
detached from the kset.

This is triggerable by unprivileged users, e.g. by concurrently issuing
the USB_RAW_IOCTL_RUN ioctl of the raw-gadget driver, which registers the
"raw_gadget" driver on the gadget bus:

  sysfs: cannot create duplicate filename '/module/raw_gadget'
  ...
  Adding module 'raw_gadget' to sysfs failed (-17), the system may be
  unstable.
  ...
  unreferenced object 0xffff8880188dacc0 (size 96):
    backtrace:
      lookup_or_create_module_kobject+0x47/0x100
      module_add_driver+0x73/0x1b0
      bus_add_driver+0x1d9/0x340
      driver_register+0xde/0x170

Fix it by serializing the lookup and the creation with a mutex, so that
the second caller finds the kobject created by the first one instead of
racing with it.

The patch fixes the module_kobject leak in this specific race condition,
but not in cases when kobject_init_and_add() (or sysfs_create_file())
fails for another reason.  

Link: https://patch.msgid.link/20260918100712.3124994-1-xujiakai24@mails.ucas.ac.cn
Fixes: f95bbfe18512 ("drivers: base: handle module_kobject creation")
Fixes: 7c76c813cfc4 ("kernel: globalize lookup_or_create_module_kobject()")
Signed-off-by: Jiakai Xu <xujiakai24@mails.ucas.ac.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Petr Pavlu <petr.pavlu@suse.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Shyam Saini <shyamsaini@linux.microsoft.com>
Cc: Sami Tolvanen <samitolvanen@google.com>
Cc: Kees Cook <kees@kernel.org>
Cc: <stable@vger.kernel.org>

 kernel/params.c |   14 ++++++++++++++
 1 file changed, 14 insertions(+)

--- a/kernel/params.c~params-serialize-lookup_or_create_module_kobject
+++ a/kernel/params.c
@@ -3,6 +3,7 @@
  * Helpers for initial module or kernel cmdline parsing
  * Copyright (C) 2001 Rusty Russell.
  */
+#include <linux/cleanup.h>
 #include <linux/ctype.h>
 #include <linux/device.h>
 #include <linux/err.h>
@@ -20,6 +21,12 @@
 /* Protects all built-in parameters, modules use their own param_lock */
 static DEFINE_MUTEX(param_lock);
 
+/*
+ * Serializes module kobject lookup and creation in
+ * lookup_or_create_module_kobject()
+ */
+static DEFINE_MUTEX(mod_kobject_mutex);
+
 /* Use the module's mutex, or if built-in use the built-in mutex */
 #ifdef CONFIG_MODULES
 #define KPARAM_MUTEX(mod)	((mod) ? &(mod)->param_lock : &param_lock)
@@ -754,6 +761,13 @@ lookup_or_create_module_kobject(const ch
 	struct kobject *kobj;
 	int err;
 
+	/*
+	 * The lookup and the creation must be done atomically, otherwise
+	 * concurrent callers may race to create the same kobject, and the
+	 * loser of the race gets -EEXIST from kobject_init_and_add().
+	 */
+	guard(mutex)(&mod_kobject_mutex);
+
 	kobj = kset_find_obj(module_kset, name);
 	if (kobj)
 		return to_module_kobject(kobj);
_

Patches currently in -mm which might be from xujiakai24@mails.ucas.ac.cn are


