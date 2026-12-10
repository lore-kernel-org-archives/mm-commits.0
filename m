Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946297;
	b=Xz0DLXUJW/eP/XwAw48cJjJ7eCw0QFm5H2bqE//NjarkoL3skmQLGdSIo4QM5mbcc/M0
	 l5f4C5GQTXAQM4GCUn9RXNxsuGZoKgaveQp0zjt+4CTt+13v4ITJUxM1H10dcmeAAfqKH
	 LMQSCzf9DFcii2+tcn0OR6rbVnU0SucAaSaUigeKu9YUFG50X+pi/b2Q35xD5EcpaJua3
	 3x7hM1ET/cbMKJBGK/PfXlwhPlyR5OnigSQsnGvU/7ZhhMRHMSTYbTe5Bkcwghqz83X6E
	 mLPjRaAjMDqxd21n7fpbDE0rubVy5gKTMY27IhkhA3nS/jM676xvyMQ7AyT5FN5HMOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946297;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=U798i5YeutCXgwZfFcLYxrR4tAvRyhkrgtejHUGhGOc=;
	b=LUq/omGOSaIRMI2F80kvC516PJzBlk1msZiovug12z5WgOrBSW2lw1h90K5Z0UbML1uL
	 ngH/ctftzr6791aWC2VXt6mPWMQ6UkFNN3BLM5Ufwy57r7KY3ht28WFt/lc3JcQ1kAHcN
	 wE9guKWnoFiTcHGq+3PMOFt0jghYFePJKY+gv2hXfwi73qOowAt5/VC1TSJtlnn512chj
	 8hJbCX04S6nE7hWBweEvvsbQQSNeil2W4Zk+MVVPeIvIYp/kaZsfWeqn4jz+c84lfaugs
	 OYrJj8ntXUh2Cz97X6M8K4ggBpk3jzhv5nCX09mM6lLF+vJ2ldCwgC9sgZcuSn6Wezg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=eXpeAt+1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948E7606A329
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=eXpeAt+1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5B71F00936;
	Thu, 10 Dec 2026 23:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946297;
	bh=U798i5YeutCXgwZfFcLYxrR4tAvRyhkrgtejHUGhGOc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=eXpeAt+12h8uS4S4VpwJojuNTRsmUqimFWEfKvtpKIULhlvOIzh1x/o6i7r/zUjpj
	 U/z2TReCO6qCyhHCQpTMTw17MTPI1Tr6LjP8daBI/P7QbX4uNJF9Up9U/OeIeMetFC
	 ROdXlnWOLp6ppxqnv+JAQ4MUfr6tSoSr+eBuZ3wY=
Date: Thu, 10 Dec 2026 15:44:56 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,ssengar@microsoft.com,
	srivatsa@csail.mit.edu,jork.loeser@microsoft.com,dennis@kernel.org,
	cl@gentwo.org,akpm@linux-foundation.org,ssengar@linux.microsoft.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207191309.625624-1-ssengar@linux.microsoft.com>
References: <20261207191309.625624-1-ssengar@linux.microsoft.com>
Subject: [merged mm-nonmm-stable] percpu_counter-compute-the-batch-value-only-once-at-boot.patch removed from -mm tree
Message-Id: <20261210234457.5E5B71F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: percpu_counter: compute the batch value only once at boot
has been removed from the -mm tree.  Its filename was
     percpu_counter-compute-the-batch-value-only-once-at-boot.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: percpu_counter: compute the batch value only once at boot
Date: Mon, 07 Dec 2026 11:13:09 -0800

percpu_counter_startup() sets up a hotplug state whose startup callback
recomputes percpu_counter_batch from the number of online CPUs. Setting
up the state runs the callback in the hotplug thread of each online CPU
in turn. Every run stores the same value, but going through all the
CPUs one after the other takes about 40 ms in a VM with 640 vCPUs.

The callback doesn't depend on the CPU it's invoked for, so compute the
batch value once and set up the state without invoking the callback.
Hold the CPU hotplug lock across both, so that no CPU can come online
in between without the batch value being updated.

In the same VM, percpu_counter_startup() then takes less than 1 ms.

Link: https://patch.msgid.link/20261207191309.625624-1-ssengar@linux.microsoft.com
Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
Cc: Dennis Zhou <dennis@kernel.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>
Cc: <ssengar@microsoft.com>
Cc: <jork.loeser@microsoft.com>

 lib/percpu_counter.c |   12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

--- a/lib/percpu_counter.c~percpu_counter-compute-the-batch-value-only-once-at-boot
+++ a/lib/percpu_counter.c
@@ -401,8 +401,16 @@ static int __init percpu_counter_startup
 {
 	int ret;
 
-	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "lib/percpu_cnt:online",
-				compute_batch_value, NULL);
+	/*
+	 * compute_batch_value() doesn't depend on the CPU it's invoked for,
+	 * so call it once instead of on each online CPU.
+	 */
+	cpus_read_lock();
+	compute_batch_value(0);
+	ret = cpuhp_setup_state_nocalls_cpuslocked(CPUHP_AP_ONLINE_DYN,
+						   "lib/percpu_cnt:online",
+						   compute_batch_value, NULL);
+	cpus_read_unlock();
 	WARN_ON(ret < 0);
 	ret = cpuhp_setup_state_nocalls(CPUHP_PERCPU_CNT_DEAD,
 					"lib/percpu_cnt:dead", NULL,
_

Patches currently in -mm which might be from ssengar@linux.microsoft.com are


