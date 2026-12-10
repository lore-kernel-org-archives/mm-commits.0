Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946237;
	b=h2hGhr07zbIu00VVtXm2kerHyU46kSOT9tV90vP8lBviAlNnSBfG4+4uBvAOxnWetEXL
	 C0Kv0s8q9hS3Y++zEr2ELP0BpTvji4p+ZDpTj+1/LWlTQ9POVk1pBhDdeWJwuFTV0YR6l
	 GXblDISZo4Fiy+Y+90UJRk1LZbaoZDQkz8b+Bs00GRIdsLWYiTN8fCnNpeygw6nBD8eid
	 kdMI32X7LVfBmop1g+J0RgbrubKjL+7YM6/uG7cIaURfmHYRlG0qh2eImYLndsa733WRe
	 jahPwKkNNS4KqoQ3xxYL6qbf3nmQ+jhIX7JHKu5lYXp0w348/ktwa8UYUKm8+Ts6dWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946237;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=QlMTU7j14rzvso9RWQA3ZGm022bClrhLf6PfC2zkDWI=;
	b=5OjtNi12ytrbfgZzZiZ2WZxTLhGcLxNeBSgOEwvjTFHqpykBGn6VdmNmIk8tECkXCDf6
	 LZpdX/j37sMtjufAgN2RJM+V+Wg5HSbF/3LoDAjpxm1Wsp43o5cJb4DcM5/RaJyM3fKTA
	 GBIMu8IagYJliadfAqaTBD0H5m7OJj24UMQbu1+iURLTh2qQD1T0LqnyB1UeOje8SOIzF
	 75ZqL6/b9Sx7PZTgvV47ZaRDrebe1UuPtjwYLvyc9XfdBmfO262+TZ9++imKpf4e9dImm
	 6Npsi8Z1Ve7xX0BUKK/SMYarr0iPf2/XxAfASxejBwPaJnwoBSnZzDThPZhNUr+bHZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZRXwebVJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D5B606A32F
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZRXwebVJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 283841F0092B;
	Thu, 10 Dec 2026 23:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946237;
	bh=QlMTU7j14rzvso9RWQA3ZGm022bClrhLf6PfC2zkDWI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ZRXwebVJFm9GXfKGSXgm1uBziNvIirp7OVE90BGMWXK5AomflbpNbgDD1mYvB7iD2
	 vkTX6pYZkOlVM+ke6Q5jcWaJOYBFRwIzmH45TBslT/MYmUV5Vg3g3pOBP5GA6eyxNA
	 H0hOVkR2N62Dpq5YM2f4KfshJ8MQUv/XZ2YKPk40=
Date: Thu, 10 Dec 2026 15:43:56 -0800
To: mm-commits@vger.kernel.org,pmladek@suse.com,mcroce@microsoft.com,
	bradley.morgan@linux.dev,thnkslprpt@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124082914.564587-1-thnkslprpt@gmail.com>
References: <20261124082914.564587-1-thnkslprpt@gmail.com>
Subject: [merged mm-nonmm-stable] reboot-validate-reboot-cpu-against-the-possible-mask.patch removed from -mm tree
Message-Id: <20261210234357.283841F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: reboot: validate reboot CPU against the possible mask
has been removed from the -mm tree.  Its filename was
     reboot-validate-reboot-cpu-against-the-possible-mask.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Avi Weiss <thnkslprpt@gmail.com>
Subject: reboot: validate reboot CPU against the possible mask
Date: Tue, 24 Nov 2026 10:29:14 +0200

reboot_setup() and cpu_store() compare CPU IDs with num_possible_cpus(),
which is a count rather than an upper bound.  With a sparse possible mask,
this rejects valid CPUs and accepts impossible IDs.  reboot_setup() also
narrows the parsed CPU number to int before checking it, allowing large
values to be truncated.

Validate against nr_cpu_ids and cpu_possible() in both interfaces.  Use
simple_strtoull() and unsigned long long for the boot option, so the value
is not narrowed before validation on 32- or 64-bit kernels.  Preserve the
comma-separated reboot= syntax.

Link: https://patch.msgid.link/20261124082914.564587-1-thnkslprpt@gmail.com
Fixes: df5b0ab3e08a ("reboot: fix overflow parsing reboot cpu number")
Fixes: 2c622ed0eaa3 ("reboot: allow to specify reboot mode via sysfs")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Bradley Morgan <bradley.morgan@linux.dev>
Closes: https://lore.kernel.org/r/20260622154216.10064-1-include@grrlz.net
Suggested-by: Bradley Morgan <bradley.morgan@linux.dev>
Link: https://lore.kernel.org/r/D92156F5-5924-45CD-BCFE-AF385BDD15CF@mainlining.org
Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Matteo Croce <mcroce@microsoft.com>
Cc: Petr Mladek <pmladek@suse.com>

 kernel/reboot.c |   11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

--- a/kernel/reboot.c~reboot-validate-reboot-cpu-against-the-possible-mask
+++ a/kernel/reboot.c
@@ -1147,12 +1147,11 @@ static int __init reboot_setup(char *str
 			str += str[1] == 'm' && str[2] == 'p' ? 3 : 1;
 
 			if (isdigit(str[0])) {
-				int cpu = simple_strtoul(str, NULL, 0);
+				unsigned long long cpu = simple_strtoull(str, NULL, 0);
 
-				if (cpu >= num_possible_cpus()) {
-					pr_err("Ignoring the CPU number in reboot= option. "
-					"CPU %d exceeds possible cpu number %d\n",
-					cpu, num_possible_cpus());
+				if (cpu >= nr_cpu_ids || !cpu_possible(cpu)) {
+					pr_err("Ignoring invalid CPU %llu in reboot= option\n",
+					       cpu);
 					break;
 				}
 				reboot_cpu = cpu;
@@ -1354,7 +1353,7 @@ static ssize_t cpu_store(struct kobject
 	if (rc)
 		return rc;
 
-	if (cpunum >= num_possible_cpus())
+	if (cpunum >= nr_cpu_ids || !cpu_possible(cpunum))
 		return -ERANGE;
 
 	reboot_default = 0;
_

Patches currently in -mm which might be from thnkslprpt@gmail.com are


