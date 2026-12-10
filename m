Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946243;
	b=CDE1qJqs1ppjECnl1Zx8Bj+9z2VRuDEsrgJ7MAPcGip49YFDLvlnHow2Pa1kZI1C/QtG
	 Rhq5nLQAXkf3IPTnzjU9gU9Yat0e/KKm3je3qywSrUu7M2FSc+wG8DWQ8eXE8WH1K6VAh
	 8+YoED1+7bQlp+zppxnErfhqnvWuoQpMoHjhBAjONjYYEbtiBBm8fWjJT/9WMUcjW3zkW
	 lruI4g1Fvi+FDiOjsY+dKUBov2kr8Df5ytAwS8CPhW9y7W2HK1IDfuB/BV3p7bZW2A23+
	 IpE5IQU46u1OcDwNyAdgZSEC+P/RSiCp7Tp0SEnBX/9JMKZkY+kXklsnDKvEzmYn1eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946243;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=/Ot24sgbtw8u+LTY6NfHREzD7YikGTp423Z2K3VMYAs=;
	b=fmfkLz9iYUDk3QtlmnPIAZUou3YZ98UcK6AROzl/oiGl0ONZlaQ6FmwSJIv3qsUNGrtV
	 uoHm1wkTpUTJS1nv51kh+5X9QysFVEkx+KQDdhWIBugw7cXfOhjQiqIDMlA8plLdsWfd0
	 L7Xxv89MO2OC4Yc0TlfUTC8z714IW8uI21VOTyPk5FgkQTngm7WzUUSAsCm2QaP52s6pf
	 jr8Pg84JZj7hcHMg8DH7/gzTiIkDaBELuIvj77Nqwkc4SposrA5UZoKeEQlSvEPEt+/KP
	 Zf7TyXHMX6O7Q43QYH2eM7YTWRU+a5NPd5EMRxAS2S/NrhTZSXubzojByE9aeEm8LDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=K4B0m5Et;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C68606A680
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=K4B0m5Et
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 236261F0092B;
	Thu, 10 Dec 2026 23:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946243;
	bh=/Ot24sgbtw8u+LTY6NfHREzD7YikGTp423Z2K3VMYAs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=K4B0m5EtYLL64r8yRX5URFFpiwjyTQQtzEItm8anMkAnUwnu8L/KAJXcm0H7K9O2q
	 ylT6p1cXf+l48IpWG1zx5CH2Mo2gprnpChVZOdpWlr3vy9b8avVttW5AIS4Ipg/BMT
	 5M1zf0qDGvstdojz5HgwEOmWQ5oadkkcETvGlFg8=
Date: Thu, 10 Dec 2026 15:44:02 -0800
To: mm-commits@vger.kernel.org,glider@google.com,dvyukov@google.com,
	bradley.morgan@linux.dev,andreyknvl@gmail.com,
	chenxionggui@lanxincomputing.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261125033635.3990-1-evers_chen@163.com>
References: <20261125033635.3990-1-evers_chen@163.com>
Subject: [merged mm-nonmm-stable] kcov-defer-pc-canonicalization-until-tracing-is-enabled.patch removed from -mm tree
Message-Id: <20261210234403.236261F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: kcov: defer PC canonicalization until tracing is enabled
has been removed from the -mm tree.  Its filename was
     kcov-defer-pc-canonicalization-until-tracing-is-enabled.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: kcov: defer PC canonicalization until tracing is enabled
Date: Wed, 25 Nov 2026 03:36:35 +0000

When CONFIG_KCOV_INSTRUMENT_ALL and CONFIG_RANDOMIZE_BASE are enabled,
__sanitizer_cov_trace_pc() may be called during early boot before the
kernel's virtual memory mappings are fully initialized.

Currently, canonicalize_ip() is called before checking whether KCOV
tracing is enabled.  On RISC-V, canonicalize_ip() calls kaslr_offset(),
which accesses kernel mapping information that may not yet be accessible.

This causes an early boot load access fault even when KCOV tracing is
disabled.

Move canonicalize_ip() after check_kcov_mode() to avoid accessing the
KASLR offset when KCOV tracing is disabled.

The comparison tracing path already performs this check before
canonicalizing the instruction pointer.

The issue was reproduced on RISC-V with Linux 7.4-rc1 using
CONFIG_KCOV_INSTRUMENT_ALL=y and CONFIG_RANDOMIZE_BASE=y.

The fix was verified on QEMU and RISC-V hardware.  KCOV PC tracing
collected 124 entries, and comparison tracing collected 63 entries on the
RISC-V hardware.

Link: https://patch.msgid.link/20261125033635.3990-1-evers_chen@163.com
Fixes: ded97d2c2b2c ("kcov: support comparison operands collection")
Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
Reviewed-by: Alexander Potapenko <glider@google.com>
Cc: Andrey Konovalov <andreyknvl@gmail.com>
Cc: Dmitry Vyukov <dvyukov@google.com>

 kernel/kcov.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/kernel/kcov.c~kcov-defer-pc-canonicalization-until-tracing-is-enabled
+++ a/kernel/kcov.c
@@ -216,13 +216,14 @@ void notrace __sanitizer_cov_trace_pc(vo
 {
 	struct task_struct *t;
 	unsigned long *area;
-	unsigned long ip = canonicalize_ip(_RET_IP_);
+	unsigned long ip;
 	unsigned long pos;
 
 	t = current;
 	if (!check_kcov_mode(KCOV_MODE_TRACE_PC, t))
 		return;
 
+	ip = canonicalize_ip(_RET_IP_);
 	area = t->kcov_area;
 	/* The first 64-bit word is the number of subsequent PCs. */
 	pos = READ_ONCE(area[0]) + 1;
_

Patches currently in -mm which might be from chenxionggui@lanxincomputing.com are


