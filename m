Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836991;
	b=ggYGKDdcuAWbOtCHqnG1W5Vw9XmbajEguqzi3TU0Zli2gREIxXZjkYWokaEOvz4T/5QT
	 29S3Mi6kbbnMbhD99NMSagRIqi6KDWcVG3GHHJE9ZHpfUlJvPYJnRhyeqCGf0Fvp8D26n
	 wDkkWQdXisUKybRH4Ju1AhT7HempCupzaH5OPZk6PPAR1haTYBYZ9yM6iDWyqn9zj0maT
	 9e8jZ6NlYi1ujcY75SlMj2GfBivnDOwb3qvPAlIdnkE5dIqJJQJAerZAnipb8BKYpCxta
	 k4CSVXQs6g2iaddR3UnBRFGs37RtMkhH4W1xlbuTsRDJ3OAidpAZTcypsjcDlAJfuAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836991;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=B77G+7zSpUb8CZ04byzkGH/GN0x69hHGEgQB3glBDug=;
	b=Y5W/OB6+aa/Ftf3nGhNvhuW2YesbV2bLZHDfcO1ZBrr4kTtVVi40p5BwmNsYskStCmps
	 Ex4kPfsQd1hOQ5u9xjPkFcK6usVh0AFAWaG4h/m+86jgDsgU52N+vOTiwEDNTqdY1IeJ8
	 awlC7xWxk3A9tu6FZ5if69CwT4L2rJOsaJDd82DPzkoXLuGj0SiDYPWhTbobpgFOQSJYk
	 ZSHxIPsI9BKaRBABi4UtQlfGB+MKynP1IueeJXLejg3Vp6ycrQZRlaIPbj1Zb+TLqg5SB
	 REVeQJYGvDRQMBk/xGl9zKpcw5j4HOT+CCzwf2DumUA4jjX4WGFZNfS9c+N/Dco2tVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=B+j5Rlqx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6130606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=B+j5Rlqx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7115D1F0092B;
	Wed,  9 Dec 2026 17:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836991;
	bh=B77G+7zSpUb8CZ04byzkGH/GN0x69hHGEgQB3glBDug=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=B+j5RlqxXGhEjS4BeibJWPFc/kTuARg8E5HcXnlrwJNHD7diVAbtyiOkElbrGTXs/
	 6xuxET5A0ndQenz8AqWTeLQu86zzmbN2CZXlerDAD2ltYBKik/Mk4zxYgcXl/wejil
	 fYNS3Q+wejIwWOb+z4imZjVNBVAij6GtokmaJJIg=
Date: Wed, 09 Dec 2026 09:23:11 -0800
To: mm-commits@vger.kernel.org,rdunlap@infradead.org,
	akpm@linux-foundation.org,gubin@cmss.chinamobile.com
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261104064839.1790-1-gubin@cmss.chinamobile.com>
References: <20261104064839.1790-1-gubin@cmss.chinamobile.com>
Subject: [merged mm-nonmm-stable] tools-laptop-dslm-fix-inverted-open-error-check.patch removed from -mm tree
Message-Id: <20261209172311.7115D1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: tools/laptop/dslm: fix inverted open() error check
has been removed from the -mm tree.  Its filename was
     tools-laptop-dslm-fix-inverted-open-error-check.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Gu Bin <gubin@cmss.chinamobile.com>
Subject: tools/laptop/dslm: fix inverted open() error check
Date: Wed,  4 Nov 2026 14:48:37 +0800

open() returns -1 on failure and a non-negative fd on success, but the
check

	if (!(fd = open(disk, O_RDONLY|O_NONBLOCK)))

treats only fd == 0 as an error, which is wrong in both directions:

  - on a real failure (fd == -1) the condition is false, so the
    program continues with fd = -1: measure() runs check_powermode()
    on the invalid fd, ioctl() fails with EBADF, and the tool reports
    the drive state as "unknown" instead of printing the intended
    "Can't open" message.
  - when open() succeeds and returns fd 0 (e.g. stdin was closed, so
    the lowest free descriptor is 0), the condition is true and the
    tool wrongly prints "Can't open" and exits.

Test with fd < 0 instead, which handles both cases correctly.

Link: https://patch.msgid.link/20261104064839.1790-1-gubin@cmss.chinamobile.com
Fixes: d49129accc21 ("Documentation/laptop/: split txt and source files")
Signed-off-by: Gu Bin <gubin@cmss.chinamobile.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>

 tools/laptop/dslm/dslm.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/tools/laptop/dslm/dslm.c~tools-laptop-dslm-fix-inverted-open-error-check
+++ a/tools/laptop/dslm/dslm.c
@@ -144,7 +144,8 @@ int main(int argc, char **argv)
     } else
 	usage();
 
-    if (!(fd = open(disk, O_RDONLY|O_NONBLOCK))) {
+    fd = open(disk, O_RDONLY|O_NONBLOCK);
+    if (fd < 0) {
 	printf("Can't open %s, because: %s\n", disk, strerror(errno));
 	exit(-1);
     }
_

Patches currently in -mm which might be from gubin@cmss.chinamobile.com are


