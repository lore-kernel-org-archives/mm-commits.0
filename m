Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882918;
	b=Texv1+/kQ/0s2F1NUB9GA6BV4NVGcmK+s3i2d9KcnOAch3DqF660+wcvNBMz39O+agr3
	 ohhcWmC645DomL91pohIkmiqNZdYoG2I6vDo5wiXxg9oTd0KHGthk5cbA9MU00e6srVSp
	 LTVW/07OMsiiDTk5zB+i8/qdYOjGcAjJr0osuZDOxqmkYW6FfZTpN18FMmYWiPtY0dydg
	 0hMiz6xPM8MtOZ+Kqi+wFq5Lq0wQ0pSM8MVbC3MkRP9+EXVQQoKDi01gAE150RtlCR6v9
	 5Ko9vQSq2wDkwhQj0E26dm+RpZZRl900mAxsLtqoUMin67o8j81Pqa/Zr7TGjcX/cZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882918;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=YC7bBqGWF20YYC7m5d+ocOB1hLacSVB1aIQq5i6neNQ=;
	b=FscWSMcbpFZxpAfvlr5gCPFEWfgQ10nnoqg60jUkAwn0BfuNqoi7zdwxqV939V5hHoeR
	 Dkk78pZ1i+hZ5aKoZQ+renZh5mKx7HYnZVJfQcdPm2dYs+Xl7ZoMP6YFOgFQxMwv40Gj1
	 XJitWMoZwCSAD6UeBXygE/IvX2aVn0RRq13EbrSFtss3TozCyPExgJpkKIm+q354cmeJA
	 ry0cb8h58ZNK8Whg0YBc4MwvLnkAE36qEbwtMWz/7a2Cng+DkaW1i2nFqXUK7uroqNQN2
	 NOYpFZA1pydGjvfPopNh04DyfvEUWQ/XxV9RTyqP8egt2Obfs54tsr453Aj36WVQDCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yj0jiqzh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BCA606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 06:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=yj0jiqzh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF66D1F00936;
	Thu, 10 Dec 2026 06:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796882918;
	bh=YC7bBqGWF20YYC7m5d+ocOB1hLacSVB1aIQq5i6neNQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=yj0jiqzhqo2mxn3BCZcy5DXzx+jMw3EEZlFb+3egZMzmld0QIhGJ1Ob0Rik44mgdu
	 dIDPBaYoLeezYy7wy3A4x/bkgwEjxoXI1+PjfJLUA9tVxXp/HwUmj1PCsMbzdAu30c
	 ofymkXbstt5IJV9YE3wb8sgs4mLC843xbgAj7UPM=
Date: Wed, 09 Dec 2026 22:08:37 -0800
To: mm-commits@vger.kernel.org,zenghui.yu@linux.dev,yujiacheng3@huawei.com,
	shashank.mahadasyam@sony.com,samitolvanen@google.com,petr.pavlu@suse.com,
	da.gomez@samsung.com,atomlin@atomlin.com,wangxiaolei01@kaihong.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261210014522.332727-1-xiaoleiwangxiaolei@gmail.com>
References: <20261210014522.332727-1-xiaoleiwangxiaolei@gmail.com>
Subject: + params-reject-command-line-values-for-parameters-without-a-setter.patch added to mm-nonmm-unstable branch
Message-Id: <20261210060837.DF66D1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: params: reject command-line values for parameters without a setter
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     params-reject-command-line-values-for-parameters-without-a-setter.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/params-reject-command-line-values-for-parameters-without-a-setter.patch

This patch will later appear in the mm-nonmm-unstable branch at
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
From: Xiaolei Wang <wangxiaolei01@kaihong.com>
Subject: params: reject command-line values for parameters without a setter
Date: Thu, 10 Dec 2026 09:45:22 +0800

parse_one() calls kp->ops->set() whenever a value is supplied on the
command line, assuming every kernel_param_ops has a setter.  The API
allows .set to be absent: a parameter registered read-only through
module_param_cb() with an ops that implements only .get is legal, and the
sysfs store path checks for it and returns -EPERM.  parse_one() does not,
so the same parameter is rejected cleanly on a sysfs write but
dereferences a NULL function pointer when it is given as "name=value"
instead.  Both the boot path and the module load path go through
parse_args(), so the missing check is reachable from either:

 Unable to handle kernel NULL pointer dereference at virtual address
   ESR = 0x0000000086000004
   EC = 0x21: IABT (current EL), IL = 32 bits
   FSC = 0x04: level 0 translation fault
 Internal error: Oops: 0000000086000004 [#1]  SMP
 Modules linked in: dmatest(+) [last unloaded: dmatest]
 CPU: 3 UID: 0 PID: 1769 Comm: insmod
   Tainted: G    B            N  7.4.0-rc6-...-dirty #18 PREEMPT_{RT,(full)}
 pc : 0x0
 lr : parse_args+0x454/0x5f0
 Call trace:
  0x0 (P)
  load_module+0x5078/0x5be0
  init_module_from_file+0x15c/0x180
  idempotent_init_module+0x2e0/0x578
  ...
  el0t_64_sync+0x198/0x1a0
 ---[ end trace 0000000000000000 ]---

Handle the case before the call: if the parameter has no setter, return
-EPERM as param_attr_store() does.  parse_args() then reports the
parameter as invalid and the value is ignored, and load_module() fails
cleanly instead of dereferencing NULL.

Link: https://patch.msgid.link/20261210014522.332727-1-xiaoleiwangxiaolei@gmail.com
Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Petr Pavlu <petr.pavlu@suse.com>
Cc: Sami Tolvanen <samitolvanen@google.com>
Cc: Aaron Tomlin <atomlin@atomlin.com>
Cc: Daniel Gomez <da.gomez@samsung.com>
Cc: Zenghui Yu <zenghui.yu@linux.dev>
Cc: Shashank Balaji <shashank.mahadasyam@sony.com>
Cc: Jiacheng Yu <yujiacheng3@huawei.com>

 kernel/params.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/kernel/params.c~params-reject-command-line-values-for-parameters-without-a-setter
+++ a/kernel/params.c
@@ -143,6 +143,8 @@ static int parse_one(char *param,
 			if (!val &&
 			    !(params[i].ops->flags & KERNEL_PARAM_OPS_FL_NOARG))
 				return -EINVAL;
+			if (!params[i].ops->set)
+				return -EPERM;
 			pr_debug("handling %s with value '%s'\n", param,
 				val ? val : "no-arg");
 			kernel_param_lock(params[i].mod);
_

Patches currently in -mm which might be from wangxiaolei01@kaihong.com are

params-reject-command-line-values-for-parameters-without-a-setter.patch

