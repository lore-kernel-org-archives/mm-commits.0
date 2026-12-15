Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313617;
	b=TP5eO9krmIDC3s/ARD25WyiDdJ94G18Bflo9gxws8ED3KUzZBadpL0sY/rcyYt1b8TPY
	 xZcbtj8MqGSj+Y26F5Vs1Q8G0TavAhWZaZprpND9olmhHIQxPgn5CwqKMuCMpekOM3jJv
	 +p36lX+ga7OK313fpCZwYy5vK3XxfRIZhr3iOmcTb+6aZ8H2LR42NrX1k5/rvY7JRHxwN
	 aXnXHBwrjAMEKWiqAoxFySNaqhQliW6tMAVO71MSRiyNlJMFMKshvb/Iz1qjlIVYcHu3A
	 J18euyAY72j1RDIHSveMWuwuKMWYfx1N/chPbS64O4UdsYfrVgpitk3VA72uXOSjbdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313617;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=6M5rkq+p8i33C3NZtZSV5DBoJTK4WgaPpZzrlRTI67U=;
	b=HWPk1FwmEUjWegZNwVIkbUBxNr9SiBvTITQ/e3G8781vevIobirfXV38is2rVqt1+6Ge
	 Gpi5TN5TvLmlBHJoDHs4cTaG3hUvaREgiqvJ0zN/Os3dQzy6Sks6eUTpz/3tC9eEuZwTR
	 J7yGsrR90u3ZAAMEEZYuPcDMSomNT2rWSUkwaUuYhUvepKFeEtIFsxYewiNDTOJ3685Kf
	 4ZibUKLdr2E7QXUnpN1o5q3AbzFIyGh+BG1bIYjEQ1JdwhIMJ/yVv/56qsCvrcofnOKZf
	 w/GfYZkygJXXX9ZwFKuB+c5fghs01ejTjDD7AQjEzzcn0cjGQCluJDMrtJniU7f7TOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Skod7qYE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 033AB606A31F
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 05:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Skod7qYE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C098E1F00936;
	Tue, 15 Dec 2026 05:46:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313616;
	bh=6M5rkq+p8i33C3NZtZSV5DBoJTK4WgaPpZzrlRTI67U=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Skod7qYEZVoPbwnK1WyZkFO/Oy8+Oe4Ji3xGZl+C7q2Bbhf+0kxmYBcuVnVn2u5Bp
	 KbptHNvEav/AlFcgkJDyRAbJzU2b6MxhcK0ZhRbaEjt2DL2L7B1Y9/MpKj30ep+G19
	 ikjYw66yRfXmR2wPh0O82iOw022iW8eeg7QUQMe0=
Date: Mon, 14 Dec 2026 21:46:56 -0800
To: mm-commits@vger.kernel.org,zenghui.yu@linux.dev,yujiacheng3@huawei.com,
	shashank.mahadasyam@sony.com,samitolvanen@google.com,petr.pavlu@suse.com,
	da.gomez@samsung.com,atomlin@atomlin.com,wangxiaolei01@kaihong.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261210014522.332727-1-xiaoleiwangxiaolei@gmail.com>
References: <20261210014522.332727-1-xiaoleiwangxiaolei@gmail.com>
Subject: [merged mm-nonmm-stable] params-reject-command-line-values-for-parameters-without-a-setter.patch removed from -mm tree
Message-Id: <20261215054656.C098E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: params: reject command-line values for parameters without a setter
has been removed from the -mm tree.  Its filename was
     params-reject-command-line-values-for-parameters-without-a-setter.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


