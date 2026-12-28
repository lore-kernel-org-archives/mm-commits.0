Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443629;
	b=idSQWcESwBYyvDezfb+rLVLT2IQdAqYQeS8b7YGewIVZ4miBdK8vZx7/vck7RVb0rvEj
	 Vbd4/1EcDdY0GET+SV5nXV/rMjazrXv3OrIXLcqodNhjjxAASsbyS7VI1N8EoOPt32osb
	 PzBzXq9JhB0F955nGssVLNkI4vdZtLA9CGuQ3Ag1sXkGF7NIJQMNAuH9wUoDDy+KdH6a/
	 QrZF9uOT7vkwy13IafvYEHpxiFOQJU0HrQ1Op5ztsEk2xdNALuCeVXCQbDtZmdIYHOsoV
	 pn9ZWp2Xa9TE/WtxgOAAxBaNxaRuZj84kzj2KFsxTK4sLbYyWtGNDg8QPyhawfWE8tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443629;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Ts/O1+KK1eN1mBU0Z3ms9YQu/nTQwGuoxNidnlvF+9k=;
	b=w9PfgDoDHQD4s6UdSx+QT0OaKesB8syVLygUw9g4SHcm4pZwapPIs/qVLPo5YSzkXw21
	 huYc6pe9ej3NaWA/2/II8kz+rQlvaZt1/I8u/SclBFKkrHB8fQE88HviTRyZwscmY2t+j
	 707Cn+7TrzzR7253EA6gwOWZNckoQ/AZMtBawB1zu95XLp2m/vUU4ePgrKT1bMdm9L2wk
	 dZvtQkMMb8zhWHJk6v4VT1cbBldP9jSWklNgh8fh8duMbgjabBsVEU/l+Ogr9MFt71UKz
	 vaNEkIwGrBj4DNDVvDRE1aSMjVjVYHnYQi5FxP1zeR/B6o7v7Vy3C/l2bPb+KaJm9+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=p+m92jgO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2750D606A31F
	for <mm-commits@vger.kernel.org>; Mon, 28 Dec 2026 07:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=p+m92jgO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93E791F000D9;
	Mon, 28 Dec 2026 07:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798443628;
	bh=Ts/O1+KK1eN1mBU0Z3ms9YQu/nTQwGuoxNidnlvF+9k=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=p+m92jgOBOJbYokSRPo+3JoDWAVFg+CFOw0rOxHY4BwC0MQxEjkB5jOpiZOVna+0U
	 UBJaACc3AIVe4Xq/wvExKEQ8W/t0KHNDZSy4cHzhg5kqL4HpMcfY7Oo+cpD/L1nEji
	 JU9FcTtYj47wVPkNvA2R3z4N1ojkKcmH7OCMAB7U=
Date: Sun, 27 Dec 2026 23:40:28 -0800
To: mm-commits@vger.kernel.org,thehajime@gmail.com,surenb@google.com,
	sj@kernel.org,shuah@kernel.org,peterz@infradead.org,hao.ge@linux.dev,
	brauner@kernel.org,aniketgattani@google.com,abhishekbapat@google.com,
	zenghui.yu@linux.dev,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261108072735.36842-1-zenghui.yu@linux.dev>
References: <20261108072735.36842-1-zenghui.yu@linux.dev>
Subject: + selftests-add-missing-generated-files-to-gitignore.patch added to mm-nonmm-unstable branch
Message-Id: <20261228074028.93E791F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests: add missing generated files to .gitignore
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     selftests-add-missing-generated-files-to-gitignore.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-add-missing-generated-files-to-gitignore.patch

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
From: Zenghui Yu <zenghui.yu@linux.dev>
Subject: selftests: add missing generated files to .gitignore
Date: Sun, 08 Nov 2026 15:27:35 +0800

Add .gitignore entries for test binaries that are generated during a build
but leave git status dirty, and add the missing .gitignore files for the
alloc_tag and nommu directories.

Link: https://patch.msgid.link/20261108072735.36842-1-zenghui.yu@linux.dev
Signed-off-by: Zenghui Yu <zenghui.yu@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Hao Ge <hao.ge@linux.dev>
Cc: Abhishek Bapat <abhishekbapat@google.com>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Aniket Gattani <aniketgattani@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Hajime Tazaki <thehajime@gmail.com>

 tools/testing/selftests/alloc_tag/.gitignore  |    2 ++
 tools/testing/selftests/coredump/.gitignore   |    2 ++
 tools/testing/selftests/exec/.gitignore       |    4 ++++
 tools/testing/selftests/membarrier/.gitignore |    1 +
 tools/testing/selftests/nommu/.gitignore      |    3 +++
 5 files changed, 12 insertions(+)

diff --git a/tools/testing/selftests/alloc_tag/.gitignore a/tools/testing/selftests/alloc_tag/.gitignore
new file mode 100644
--- /dev/null
+++ a/tools/testing/selftests/alloc_tag/.gitignore
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+allocinfo_ioctl_test
--- a/tools/testing/selftests/coredump/.gitignore~selftests-add-missing-generated-files-to-gitignore
+++ a/tools/testing/selftests/coredump/.gitignore
@@ -4,3 +4,5 @@ coredump_socket_test
 coredump_socket_protocol_test
 coredump_signal_test
 coredump_worker_test
+coredump_notify_signal_helper
+coredump_notify_signal_test
--- a/tools/testing/selftests/exec/.gitignore~selftests-add-missing-generated-files-to-gitignore
+++ a/tools/testing/selftests/exec/.gitignore
@@ -30,5 +30,9 @@ binfmt_transparent_interp
 binfmt_misc_loader
 binfmt_loader_payload
 binfmt_loader_payload_static
+binfmt_bind_interp
+binfmt_misc_delim
+binfmt_misc_disabled
+binfmt_misc_selfpin
 *.bpf.o
 vmlinux.h
--- a/tools/testing/selftests/membarrier/.gitignore~selftests-add-missing-generated-files-to-gitignore
+++ a/tools/testing/selftests/membarrier/.gitignore
@@ -1,3 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
 membarrier_test_multi_thread
 membarrier_test_single_thread
+membarrier_rseq_stress
diff --git a/tools/testing/selftests/nommu/.gitignore a/tools/testing/selftests/nommu/.gitignore
new file mode 100644
--- /dev/null
+++ a/tools/testing/selftests/nommu/.gitignore
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0-only
+nommu_mmap_test
+nommu_mremap_test
_

Patches currently in -mm which might be from zenghui.yu@linux.dev are

selftests-add-missing-generated-files-to-gitignore.patch

