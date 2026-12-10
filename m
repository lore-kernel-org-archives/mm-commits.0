Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942401;
	b=HqzdVYdq8V0naRmgSDs3nbeWnfjGGS0J2BZmQMuYcEAtkBnnDWSEjrZkMXDb7Sk8Syk7
	 eFHMxmufsAbulFWbIi5Darss/76md4+3I2C3GMZRsoHKElZUdqeBNoovDDY99FGo8gijg
	 qY51t/VkZ1SU+i8DmxHwNKGeuQtdgLeQsvPngKXvcFueohGhwgMOtd8FEPC0rIGrpEg1m
	 OtJRFcyavtREGJUpTs1De/vYdmdlk3U/5Qn0G4z4x/qtosx7zXhdu5wgGyBmMk+uhlRSv
	 VEPe8Gv80wGxdsZIH+grX+l3uPeWwTvyyk24oiNqqOAm8MXymmx1yZRoc1xydeRPLXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942401;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=dCtxDDQyx3H0A/5/ffKUZvJ5ZNH6hIgC1WMqtxmLO10=;
	b=CUF+TBmsI4A8tPvC8JafmgDK0Lix0QQaJmJ4JlZ5PjAQJaSGWPwlP/v/It83vmN2Xc9X
	 EnNlz6Gyk0q96kWsynf2/V7ML//zRt8yqYSAu+XV+dWaFHni5H/2fCegiEWXPVq6uuwCd
	 4WdMKJtd2Z3tuoR9GSVQEU304OSePNRRO1q/vYqwJ6uzxPEUlIK6hl/3DHVzFLmE9wgCr
	 /L3xmH2ZdjtB2k+YhqYyiU4HxWpyVsQBVhMn7sWUp0gfymIsnyFuR0w/SJhHNPEBrp4pU
	 ENFbxmPWDznVkEoO3cWvl9HOi41UEKCwPkOHOz6XsCoAr3h8snTIUQMJPvt7RB6vFtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=m2MDUR9L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F77606A325
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=m2MDUR9L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCEBE1F00A06;
	Thu, 10 Dec 2026 22:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942400;
	bh=dCtxDDQyx3H0A/5/ffKUZvJ5ZNH6hIgC1WMqtxmLO10=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=m2MDUR9L4/oBC5qffkO42s+CjqgGvBBnq7GTPyWuUexMKrMo3l7AlaVDPmCc7vo6r
	 OQkVmPRKxt8728lqbQeSdsfZpXshqvPRnoGSepGjA7Y11LaCUbYGN7SiTIfIlnDLPS
	 3/Fe2tZN3duSqmP34RKvzi5w8NBj0eSYdpNgeNm8=
Date: Thu, 10 Dec 2026 14:40:00 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,shuah@kernel.org,
	reddybalavignesh9979@gmail.com,liam@infradead.org,kmehltretter@gmail.com,
	joe@perches.com,apw@canonical.com,fuqingshuang@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261120022710.1585112-1-fuqingshuang@kylinos.cn>
References: <20261120022710.1585112-1-fuqingshuang@kylinos.cn>
Subject: [merged mm-stable] selftests-proc-include-linux-mmanh-for-mremap_dontunmap.patch removed from -mm tree
Message-Id: <20261210224000.CCEBE1F00A06@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/proc: include linux/mman.h for MREMAP_DONTUNMAP
has been removed from the -mm tree.  Its filename was
     selftests-proc-include-linux-mmanh-for-mremap_dontunmap.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Qingshuang Fu <fuqingshuang@kylinos.cn>
Subject: selftests/proc: include linux/mman.h for MREMAP_DONTUNMAP
Date: Fri, 20 Nov 2026 10:27:10 +0800

glibc versions before 2.32 do not define MREMAP_DONTUNMAP in <sys/mman.h>,
so proc-maps-race fails to build against them (e.g.  glibc 2.31):

  $ make -C tools/testing/selftests TARGETS=proc
  ...
  proc-maps-race.c:691:58: error: 'MREMAP_DONTUNMAP' undeclared
    (first use in this function)

Include <linux/mman.h> to get the flag from the kernel UAPI headers
instead of depending on the libc version.  The proc Makefile already adds
those headers to the include path via $(TOOLS_INCLUDES).

Link: https://patch.msgid.link/20261120022710.1585112-1-fuqingshuang@kylinos.cn
Fixes: 6a45336b9b6f ("selftests/proc: extend /proc/pid/maps tearing test to include vma remapping")
Signed-off-by: Qingshuang Fu <fuqingshuang@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Joe Perches <joe@perches.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Bala-Vignesh-Reddy <reddybalavignesh9979@gmail.com>

 tools/testing/selftests/proc/proc-maps-race.c |    1 +
 1 file changed, 1 insertion(+)

--- a/tools/testing/selftests/proc/proc-maps-race.c~selftests-proc-include-linux-mmanh-for-mremap_dontunmap
+++ a/tools/testing/selftests/proc/proc-maps-race.c
@@ -33,6 +33,7 @@
 #include <string.h>
 #include <unistd.h>
 #include <linux/fs.h>
+#include <linux/mman.h>
 #include <sys/ioctl.h>
 #include <sys/mman.h>
 #include <sys/stat.h>
_

Patches currently in -mm which might be from fuqingshuang@kylinos.cn are

selftests-proc-skip-fd-003-kthread-if-run-as-non-root.patch

