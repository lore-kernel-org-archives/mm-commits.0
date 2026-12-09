Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836986;
	b=D7+6Vxf79kvTjPZIBDJcAh9JRQSQV5FQpxl28427NnT9IPc68BCHz2FtfIGuixMxacMb
	 5fd+KfvLONhU/G7IFnDOFpHRfMTnUoYMN4ro4fqABFXJovu+lSnO+EjOwxq/nC7J88be8
	 +m/Pabb5mDmYaQLqqGsaHwewXarSMUFd7FSFP4Z1UBceGt1uicd623eK7RoEVTwAuL/i1
	 G9SgDxJy7W41kBfjpv/FVqZ1E3qQ7cy53Yz45VgzS3+CrzEoA5H2AABgDHXW1VvqhC0SS
	 kxBEcC13u4WaTmMaWCLr8p22iLOXceScEWlm/enqw2giXBuWcnURNvYhAESJfLdurcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836986;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=qnv1ikS0uP8/t1dnWI09DYPnlkLSuifF+PgdXCjupKA=;
	b=RZyGlHOMcn6tunxsk+HEHYeQTzqRZ/ICXCOBEO4zvGEEoDcKyly5ExMn9ryvF8+gf6ZG
	 PguGTF/fC9Z25zZsiwLO/aAw7ZzOJJ4+xmuWtXvAYqc73JkBX+OV6haSA6A5lyE3mcsgA
	 PE3WfZqp3AcCVIh8H3ZcI6snc5brV0eQ30A5IwnVfusMnwsjayXFMaqr2/72s0Km1lavh
	 KnSEnT8H2+84KkSEiIYEmP0RUS4PsKmmWyuQNoRfYG9jfr4Otw0TcZujNjrUd3UQz2PVF
	 IiOqsyERQisf3waGqYBzaPYCB3+auK6Ioy0ySmBxPtuEUagYzZ1Lawo1G2xNq2PCAtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VoPSd4bb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 802F7606A335
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VoPSd4bb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C64B1F0092B;
	Wed,  9 Dec 2026 17:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836986;
	bh=qnv1ikS0uP8/t1dnWI09DYPnlkLSuifF+PgdXCjupKA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=VoPSd4bbGf+RYFclUJpWP3suHMNUwK4NB8qrLBSAGfqv0DN3aCxBNE/iMKcFWNjZ1
	 LlCteymROQn8/hK3cjQ79pU9EzMG3aBwhiGU9TKzr7U4GpSvthlWQS3xoyqndlHSwb
	 efnquyhE59/XuljjaIxYMdHjabTi/wVt5/u+JSGg=
Date: Wed, 09 Dec 2026 09:23:05 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,lukas.bulwahn@gmail.com,
	joe@perches.com,dwaipayanray1@gmail.com,apw@canonical.com,
	kolyshkin@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261022224426.2756960-5-kolyshkin@gmail.com>
References: <20261022224426.2756960-5-kolyshkin@gmail.com>
Subject: [merged mm-nonmm-stable] checkpatch-dont-suggest-kstrtotype-in-userspace-code.patch removed from -mm tree
Message-Id: <20261209172306.4C64B1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: checkpatch: don't suggest kstrto<type> in userspace code
has been removed from the -mm tree.  Its filename was
     checkpatch-dont-suggest-kstrtotype-in-userspace-code.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kir Kolyshkin <kolyshkin@gmail.com>
Subject: checkpatch: don't suggest kstrto<type> in userspace code
Date: Thu, 22 Oct 2026 15:44:23 -0700

The SSCANF_TO_KSTRTO check suggests using kstrto<type> instead of a
single-variable sscanf(). These helpers are kernel-only and are not
available to userspace code under tools/, so the suggestion can not be
followed there.

Use is_userspace() to skip the check for such files.

Link: https://patch.msgid.link/20261022224426.2756960-5-kolyshkin@gmail.com
Signed-off-by: Kir Kolyshkin <kolyshkin@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Joe Perches <joe@perches.com>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Dwaipayan Ray <dwaipayanray1@gmail.com>
Cc: Lukas Bulwahn <lukas.bulwahn@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>

 scripts/checkpatch.pl |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/scripts/checkpatch.pl~checkpatch-dont-suggest-kstrtotype-in-userspace-code
+++ a/scripts/checkpatch.pl
@@ -7224,8 +7224,8 @@ sub process {
 			     "unchecked sscanf return value\n" . "$here\n$stat_real\n");
 		}
 
-# check for simple sscanf that should be kstrto<foo>
-		if ($perl_version_ok &&
+# check for simple sscanf that should be kstrto<foo> (not available in userspace)
+		if ($perl_version_ok && !is_userspace($realfile) &&
 		    defined $stat &&
 		    $line =~ /\bsscanf\b/) {
 			my $lc = $stat =~ tr@\n@@;
_

Patches currently in -mm which might be from kolyshkin@gmail.com are


