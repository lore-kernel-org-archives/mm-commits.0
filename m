Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836982;
	b=IBLnDW/lOkEAKiR8aRuPOhXyASZ+6rSLu6sud6m/4tz6bJTgQYrh2eucdQHDmTeKPmfi
	 CKUfRuFofALW9ZBCPHbCWgyCIulj3Au5ChpYiPsN43qSpDtFpTM6NjelmY76BXLsWVE/U
	 v2hqNdax2o4dgHMRz6oKvE1yptdx4IpUNrVs4mD3z1TR7U8xJrXbcbKhv950x08NTXq8s
	 xxbLSy0x7uc5MQdtuUIrRNTQW4ZNxmU9DiV6dEbCjCqMCjq96WPTajk5H99CPzkyuRbiu
	 S3TtrzOh2ArxfFXOBAW//u+p+RU7sxhA1FO8vBBw8UUjB0Eu13Xc+sQR45v2Sab02Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836982;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ZuH+bfP2XoZgOPv3NQH5WNn+AwnLTMwOjcAryMuDH1A=;
	b=pOfOACkLekAa6ym6mNqGO0MvbzDUi4SfJsWSMK04ZhqRVV/yazSnS3WHeXwxllMrsFFg
	 j8ZAudTs666MrtPJ2mOBTEa5+mobhs+lahagiaEQXvz4yl5YLgiWc1PQyvr2Ma3qmW2R6
	 +mwJyfbTFwib1LKMXMFHvW2SygqLaCunlmDE6jep+GyZjVzRBwhusEtZ8QPDL9Yv2yP3K
	 N5BI3EjYzExOmY/U2PjFNiqaMjcVUpPBK1SnCkCYyWr1egEyZfhbb6qquezgfkNV5e8yT
	 JW1VgdKNMAucwObry8QvZrNb4xpGAqYBU117bQJRp7Wqda8uk0Cq+IMFEdHmIAl5XLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="XFl6oxr/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2095606A330
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=XFl6oxr/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 710721F00A04;
	Wed,  9 Dec 2026 17:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836982;
	bh=ZuH+bfP2XoZgOPv3NQH5WNn+AwnLTMwOjcAryMuDH1A=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=XFl6oxr/PSVut7mPUowjr72mA6HxDp9L6cteeRC/muuIDSzoV9dGidgqjlpO/TYAS
	 Atlq3Nue4HXqZUlHXxtUcZeiwLg1AgIN+xxzd4+QuXn/XGima4NSOCztPU+0yclhcg
	 B5bcXu2iZEX9wmpzZneprUSaDM3GO1gIWXV6tBzk=
Date: Wed, 09 Dec 2026 09:23:01 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,lukas.bulwahn@gmail.com,
	joe@perches.com,dwaipayanray1@gmail.com,apw@canonical.com,
	kolyshkin@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261022224426.2756960-2-kolyshkin@gmail.com>
References: <20261022224426.2756960-2-kolyshkin@gmail.com>
Subject: [merged mm-nonmm-stable] checkpatch-is_userspace-exclude-kernel-code-under-tools.patch removed from -mm tree
Message-Id: <20261209172302.710721F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: checkpatch: is_userspace: exclude kernel code under tools/
has been removed from the -mm tree.  Its filename was
     checkpatch-is_userspace-exclude-kernel-code-under-tools.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kir Kolyshkin <kolyshkin@gmail.com>
Subject: checkpatch: is_userspace: exclude kernel code under tools/
Date: Thu, 22 Oct 2026 15:44:20 -0700

Patch series "checkpatch: skip more kernel-only checks for userspace code".

Commit 99b70ece33d8 ("checkpatch: suppress strscpy warnings for
userspace tools") added is_userspace() to skip checks which only make
sense for the kernel. This series extends that to a few more checks
which produce false positives for userspace code under tools/:

 - ENOSYS: the "ENOSYS means invalid syscall nr" rule is about the
   kernel ABI; in userspace, errno == ENOSYS is the standard way to
   detect a missing syscall (e.g. to skip a selftest on older kernels);
 - AVOID_BUG: "Do not crash the kernel" does not apply to userspace,
   where BUG()/BUG_ON() are assert-like shims;
 - SSCANF_TO_KSTRTO: kstrto<type> is not available in userspace.

Running "checkpatch.pl -f" (with --strict for AVOID_BUG, which is
a CHECK in file mode) on the files under tools/ that use ENOSYS, BUG()
or sscanf() gives 699 such warnings before this series (ENOSYS: 188,
AVOID_BUG: 491, SSCANF_TO_KSTRTO: 20), and none after.

Since tools/ also contains some kernel code (test modules, Kbuild-built
mocks, rvgen templates), patch 1 makes is_userspace() return false for
those locations, so they are still subject to all the kernel checks
(this also applies to the existing strcpy/strlcpy/strncpy checks).


This patch (of 4):

is_userspace() treats everything under tools/ as userspace code, and is
used to skip checks that only make sense for the kernel. However, tools/
also contains some kernel code: test modules, Kbuild-built mocks, and
templates and golden outputs of the runtime verification monitor
generator. Such code should be subject to the same checks as the rest
of the kernel.

Explicitly exclude the known locations of kernel code under tools/.

Link: https://lore.kernel.org/20261022224426.2756960-1-kolyshkin@gmail.com
Link: https://patch.msgid.link/20261022224426.2756960-2-kolyshkin@gmail.com
Signed-off-by: Kir Kolyshkin <kolyshkin@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Joe Perches <joe@perches.com>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Dwaipayan Ray <dwaipayanray1@gmail.com>
Cc: Lukas Bulwahn <lukas.bulwahn@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>

 scripts/checkpatch.pl |    5 +++++
 1 file changed, 5 insertions(+)

--- a/scripts/checkpatch.pl~checkpatch-is_userspace-exclude-kernel-code-under-tools
+++ a/scripts/checkpatch.pl
@@ -2670,6 +2670,11 @@ sub exclude_global_initialisers {
 sub is_userspace {
     my ($realfile) = @_;
 
+    # Kernel code under tools/: test modules, mocks, code generator templates.
+    return 0 if ($realfile =~ m@^tools/testing/(?:cxl|nvdimm|crypto)/@ ||
+             $realfile =~ m@^tools/testing/selftests/(?:bpf/test_kmods|livepatch/test_modules|mm/page_frag|net/bench/page_pool)/@ ||
+             $realfile =~ m@^tools/(?:power/cpupower/debug/kernel|virtio/vhost_test|verification/rvgen)/@);
+
     return $userspace if (defined $userspace);
 
     return ($realfile =~ m@^tools/@ ||
_

Patches currently in -mm which might be from kolyshkin@gmail.com are


