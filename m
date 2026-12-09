Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836984;
	b=Sngnt8fk/i48iZcRky6kxyocAokdn+LbFNKgcQz9lnLUSPi/ccFea0XLOWJ2xUP0Mjtk
	 UMwKh/I69EM3CMD2BD33BDJy55wRU4fMv6C3jN1JDU+0QmPeo0eRsqdyoZXwwf4PmwKWd
	 58aAivboL8SCv7NNrTKeLvqV8w8uPJ0WV42Qcsz57noEGhk9LPRTpumSkkDZ/k7QbkXXf
	 ak2vf2nzt4wcpTKLv/QG5JvgchVGijfin3w1i8L5jPM33mRutWN0gEj3JRUCNbcJrAM1s
	 goP2n4fYQvpmomT4Dx3+MG+KeD+Ux0/HWqD79rhkqM+4XDfPQFETwY+K8Xh5Itp9eKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836984;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=3t5LJeVGZDJ1J919lobB3/rlJ+Zn3fKuU7IJP4pGLz8=;
	b=4wf6NkSFk4Ssdrc65Pn//5V7SFc/PyiF9/8YY5qSYS45f6re5jsk7S6Nq+FizsnkwERT
	 1JSpqcL0+R0tBFnxNkUE3hX8WgguZew9Zfgo/r5q1OWR7blp2CWvY9vAyo20PUbvxxm0j
	 xBxkn8ikaLrnBM7PFszOBrWNaJUem6wWpLGrEwEJYAdWsjsgx2Mjbt1aVtht7lGxq68+4
	 4xfXEtw3N7mwnh9x7QZI8Ru/rp1khcvfIGOvaJ55v7nZLfkMzZqklbGW9MKHtpwZE3Xdy
	 I5l3lPIEllO0sQWI2lLptVbWA+06xyOVhczC9OV+tja49yU5rAcDojmahiDcdL9WlbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tKMlCppD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E93606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tKMlCppD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4E151F0092B;
	Wed,  9 Dec 2026 17:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836983;
	bh=3t5LJeVGZDJ1J919lobB3/rlJ+Zn3fKuU7IJP4pGLz8=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=tKMlCppDQ0OHDh9W4UxQjuvqIzTcQcXs5xuuGlGy/egA1aMABUSRrZ3ZW8SuOAbm7
	 qOxRJaNgunUxTHqDptjC3QLx5wzisD9kwn3qxVxCrhW6V+E5PgCakhAOnFKI4Dyhbg
	 4FzSXX1gugzHc+EQzzn17gR8+1LUp6TijTdHCqd4=
Date: Wed, 09 Dec 2026 09:23:03 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,lukas.bulwahn@gmail.com,
	joe@perches.com,dwaipayanray1@gmail.com,apw@canonical.com,
	kolyshkin@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261022224426.2756960-3-kolyshkin@gmail.com>
References: <20261022224426.2756960-3-kolyshkin@gmail.com>
Subject: [merged mm-nonmm-stable] checkpatch-dont-warn-about-enosys-in-userspace-code.patch removed from -mm tree
Message-Id: <20261209172303.B4E151F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: checkpatch: don't warn about ENOSYS in userspace code
has been removed from the -mm tree.  Its filename was
     checkpatch-dont-warn-about-enosys-in-userspace-code.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kir Kolyshkin <kolyshkin@gmail.com>
Subject: checkpatch: don't warn about ENOSYS in userspace code
Date: Thu, 22 Oct 2026 15:44:21 -0700

The ENOSYS check enforces a kernel ABI rule: the kernel must only return
-ENOSYS for an invalid syscall number. It makes no sense for userspace
code under tools/, where ENOSYS is a regular "Function not implemented"
error, and checking for errno == ENOSYS is the standard way to detect
that a syscall is not available (e.g. to skip a selftest on an older
kernel). There, the warning is always a false positive.

Use the existing is_userspace() helper to skip the check for such files.

Link: https://patch.msgid.link/20261022224426.2756960-3-kolyshkin@gmail.com
Signed-off-by: Kir Kolyshkin <kolyshkin@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Joe Perches <joe@perches.com>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Dwaipayan Ray <dwaipayanray1@gmail.com>
Cc: Lukas Bulwahn <lukas.bulwahn@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>

 scripts/checkpatch.pl |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/scripts/checkpatch.pl~checkpatch-dont-warn-about-enosys-in-userspace-code
+++ a/scripts/checkpatch.pl
@@ -4983,7 +4983,7 @@ sub process {
 # ENOSYS means "bad syscall nr" and nothing else.  This will have a small
 # number of false positives, but assembly files are not checked, so at
 # least the arch entry code will not trigger this warning.
-		if ($line =~ /\bENOSYS\b/) {
+		if ($line =~ /\bENOSYS\b/ && !is_userspace($realfile)) {
 			WARN("ENOSYS",
 			     "ENOSYS means 'invalid syscall nr' and nothing else\n" . $herecurr);
 		}
_

Patches currently in -mm which might be from kolyshkin@gmail.com are


