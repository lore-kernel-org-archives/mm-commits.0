Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716722;
	b=J61OYRa9acUYu8LI1T4u87xsWheYd3BJDIEYm1djQHE61GnsP0Yj/J6Of/KodhuFWIMJ
	 96dwrAPtLXHUSeU1ch7JUYRlcVgb0XcQgVMsz3cirG9tL1mfSSQTrgjWVha7Vb4khxPEh
	 g9Jb833Cuzt56df5KZLy4KLae6WRyAFwv16JA9i7aZXx/GvOw1LAlh2whbmKlYm7mj18S
	 4/TtMHhjc//Yz7VfvNSJdrPudi+3zn00pQHelf8ouh4Rk4x59vqD1jOFa6SZ7fcZCg3+u
	 x6O/u5r0P2Mr6u46+JfQ+6EJ9GHP42mBBJDdiEmDI5PPa+rUwjyLCLDvNwX1dYGz/sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716722;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=O4L7B2UW61WbcuvulI0sC3zMyPattGIBjU5kBTtdFVI=;
	b=QihBfDYoY8mx4sQBz0dU1tbtM5OZ7r8UW+osv7w8iuMed745fadpGCoxad8wZU1k2s3Y
	 9PXDSu4U7kaGWKnMTztgB0fjRwoCP+y1Lf6nArsZAe/8By6EcDO0+86wvkV0ewDvhiqg1
	 iernvv4uSp/xsa1OaIEUQ4aAt5FHCLAnnRO9zCYmJcdPufbTjZT8lFMGPdJI7r6spz0tJ
	 O27Dspl+Dvqa2Sswcy4MFG4YjZvDKp31T49YepYAp9b0gEy/lene+8GxYqfYXc6JoD863
	 AT3e9+WKoqg5fsGHtE90B/nABxQaTt1fro+FoByaSCR/Pc9AKQcAzy3t1QSjhKJHXow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WPBk02af;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E21606A31D
	for <mm-commits@vger.kernel.org>; Tue,  8 Dec 2026 07:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=WPBk02af
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C0151F0092B;
	Tue,  8 Dec 2026 07:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796716722;
	bh=O4L7B2UW61WbcuvulI0sC3zMyPattGIBjU5kBTtdFVI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=WPBk02afo7/JDUOKb/aXhJ0zxYYV8j9aqFR9neoynJkcZ0vGHXQDQ2L1PoxOK8xA5
	 20HqiNkymSg5zzkITFrd2o8w1jlQhLM42KcHU4MRNwR6GMTdmnGwkaRiqVSs/5821H
	 Sis1OgJKQ+gSS7TE2WbUUFY/tTqcHcWZv9qW1ipA=
Date: Mon, 07 Dec 2026 23:58:41 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,ssengar@microsoft.com,
	srivatsa@csail.mit.edu,jork.loeser@microsoft.com,dennis@kernel.org,
	cl@gentwo.org,akpm@linux-foundation.org,ssengar@linux.microsoft.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261207191309.625624-1-ssengar@linux.microsoft.com>
References: <20261207191309.625624-1-ssengar@linux.microsoft.com>
Subject: + percpu_counter-compute-the-batch-value-only-once-at-boot.patch added to mm-nonmm-unstable branch
Message-Id: <20261208075842.4C0151F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: percpu_counter: compute the batch value only once at boot
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     percpu_counter-compute-the-batch-value-only-once-at-boot.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/percpu_counter-compute-the-batch-value-only-once-at-boot.patch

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
Cc: Dennis Zhou <dennis@kernel.org>
Cc: Tejun Heo <tj@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>
Cc: <ssengar@microsoft.com>
Cc: <jork.loeser@microsoft.com>
Cc: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>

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

percpu_counter-compute-the-batch-value-only-once-at-boot.patch

