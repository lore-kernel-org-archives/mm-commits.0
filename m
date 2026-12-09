Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836985;
	b=qWi+h4K5WhIR+Jt8tGeYkwJb9GKbjUHOEPlaTY6E+GSTyFlRpH1LRcHLsPqWc2qr847W
	 ALcZp53PDdUxCgXDb43+FgNxT04XvMu37zoZtSYRqUWuwhSgqwQyD3/17sAxGOskw05Gc
	 1hfbNsZergkQQoH/AJJPa1TyRVeHmLayMjEr8hOul/OKl3DykFLY7jDTKLlkdsMKBhmFG
	 QDAZtxdO7NVfdJHOMz8VBBc5K35hXCRGxX4QdRn4agSMUrTiG2qsalInzzOWjs2TdJg+X
	 Gfr/EPNgBLcegDE8XwLEZwUVhybBbJx8DWM5eDDa73W14BucwPLMc/nLs8eXjY96aqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836985;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=flf0gUFh0mYdOj3/H+68vaTUP6Kra3ioAEGQm3zesEI=;
	b=zD9Q29yg+5XdUn8vOJ+rxBiEKlrymomsXUzc0H307gQO3SHiwninIsqdoa4hQIZjzAm3
	 JdHUztmYkwWocOlUKR2z20wjt09JrWJRdOteE6Kd0pSgIvBPMW0YfIhQBPsJm8a+TnulR
	 bYTRfkw6TaeqF9reiHNKaIzisT05vYSetU79MGT4VqREDecbgv6oPW/PByG65tYqrG0UV
	 /VBUbrpU5usJhPtLuU4FKG2Fsp1QLwBL2iBwnJXBeRSjneHTDsl7AqLhJb8BidYwCVHIs
	 l+yztLqD7rDMa9Kas4qJ6uhbcYDETDOgBxXLWblhFixHlAT1jdG9Beg/tkpCDF//4/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HzxojxIO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C133606A330
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=HzxojxIO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 073731F0092B;
	Wed,  9 Dec 2026 17:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836985;
	bh=flf0gUFh0mYdOj3/H+68vaTUP6Kra3ioAEGQm3zesEI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=HzxojxIOuUEdG9/KJ09j+lF245ksdko2Rd98gUj3iwm4jZe8DYXknKyDFKlpili+X
	 tpqz7pQ4NIi24fuR3Ek0Ei54oVtyfNf/LftDXevuZcWzNvYua7GBOZLle9/M/BOgdV
	 8RtWV8zynmIHy0Y4NcZ6TViP3ThWLlXm42UfT/yc=
Date: Wed, 09 Dec 2026 09:23:04 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,lukas.bulwahn@gmail.com,
	joe@perches.com,dwaipayanray1@gmail.com,apw@canonical.com,
	kolyshkin@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261022224426.2756960-4-kolyshkin@gmail.com>
References: <20261022224426.2756960-4-kolyshkin@gmail.com>
Subject: [merged mm-nonmm-stable] checkpatch-dont-warn-about-bug-in-userspace-code.patch removed from -mm tree
Message-Id: <20261209172305.073731F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: checkpatch: don't warn about BUG() in userspace code
has been removed from the -mm tree.  Its filename was
     checkpatch-dont-warn-about-bug-in-userspace-code.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kir Kolyshkin <kolyshkin@gmail.com>
Subject: checkpatch: don't warn about BUG() in userspace code
Date: Thu, 22 Oct 2026 15:44:22 -0700

The AVOID_BUG check says "Do not crash the kernel unless it is absolutely
unavoidable". This makes no sense for userspace code under tools/, where
BUG() and BUG_ON() are assert-like helpers provided by the kernel API
shims (e.g. in tools/testing/radix-tree), and crashing a test program on
an unexpected condition is fine.

Use is_userspace() to skip the check for such files.

Link: https://patch.msgid.link/20261022224426.2756960-4-kolyshkin@gmail.com
Signed-off-by: Kir Kolyshkin <kolyshkin@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Joe Perches <joe@perches.com>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Dwaipayan Ray <dwaipayanray1@gmail.com>
Cc: Lukas Bulwahn <lukas.bulwahn@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>

 scripts/checkpatch.pl |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/scripts/checkpatch.pl~checkpatch-dont-warn-about-bug-in-userspace-code
+++ a/scripts/checkpatch.pl
@@ -4922,8 +4922,9 @@ sub process {
 			}
 		}
 
-# do not use BUG() or variants
-		if ($line =~ /\b(?!AA_|BUILD_|IDA_|KVM_|RWLOCK_|snd_|SPIN_)(?:[a-zA-Z_]*_)?BUG(?:_ON)?(?:_[A-Z_]+)?\s*\(/) {
+# do not use BUG() or variants (does not apply to userspace)
+		if (!is_userspace($realfile) &&
+		    $line =~ /\b(?!AA_|BUILD_|IDA_|KVM_|RWLOCK_|snd_|SPIN_)(?:[a-zA-Z_]*_)?BUG(?:_ON)?(?:_[A-Z_]+)?\s*\(/) {
 			my $msg_level = \&WARN;
 			$msg_level = \&CHK if ($file);
 			&{$msg_level}("AVOID_BUG",
_

Patches currently in -mm which might be from kolyshkin@gmail.com are


