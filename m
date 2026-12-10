Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942407;
	b=CYSrafjBxGpiySucGBecUKOeDZqpFUSG5M9r2mn4S3BEOgH0mcNnnxpCAObBN/uLbUac
	 In2BJjVeNAGgbII7zEI7M+1n9jizbPw7hIxEE2MyJa/3FjRpPqAwK/16W+EfXkcS3PoZT
	 D0CkU5xL/6GvTV4AMadaLzWxiXvqB6/xYAWTG4PCfVmJED924BNJTrTkl4ARnmcomb4WF
	 bEhIB/WR7gtYHgg5dws5SOjSOTb/egh7Bl53Fg2XuRJXZFI+zMhJxrQV6pg6CBlJWNTj6
	 7eMhIY7HrMcoB9wXpSzjCel5S5YZMCzC+8fsgXyjyLT1crA7PAikof1FwC4pKAgQH3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942407;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=MwAPAwWrfhsjFYyBTFP2XnWA3wm9c1KOCivhd+y/3NY=;
	b=M8MVBhVBYOD3xB3BRpOn55kRSCyztIIfTMmoGaQDPO+HN/UlGhVzFUSs+JuKMErcbEVJ
	 0/LJALWsQOIyNR9pyDYidvghxv7RexueIlCuo9V6T89vCOd8TH7Y445AD4EhZOkAt63AM
	 J2BWay91KiKrmb2ORT17KNX5Im7eZJTKbUKDlI2B3MmiBsAeSVY5qW0O4H+RltwWD0VQr
	 Rxgq43wy1e4yQigPKzPeDSeRfeoogdv801gr+UL2mARLuctR+wYaE4TFuGDOk5rFukp+Z
	 BQKSrXsSm5SzJkk/+TcxgmEloydKY8k95wK+g6iaqsxdFs40GV3350pBxBPo1Rv8VGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Kj505OlX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95DF606A327
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Kj505OlX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91DB31F00A04;
	Thu, 10 Dec 2026 22:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942407;
	bh=MwAPAwWrfhsjFYyBTFP2XnWA3wm9c1KOCivhd+y/3NY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=Kj505OlX5ye4SO1JkisuEXViLq/hQABSTjKW/eMu8LLhw8nhVz9eziF8NCS95reXu
	 UnDZYkhfqWKbkxETITs66/7bK+RrEnC/I4OEgcizWbuKNZmYvx7BsSEzNi59NonLqK
	 LFujH7721vRB72OAW47E7rFUVZrcfJLnWkXmQWEE=
Date: Thu, 10 Dec 2026 14:40:07 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,hughd@google.com,
	david@kernel.org,baolin.wang@linux.alibaba.com,
	zhangchujun@cmss.chinamobile.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261113071306.1673-1-zhangchujun@cmss.chinamobile.com>
References: <20261113071306.1673-1-zhangchujun@cmss.chinamobile.com>
Subject: [merged mm-stable] selftests-memfd-close-fd-in-sysctl-helpers.patch removed from -mm tree
Message-Id: <20261210224007.91DB31F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/memfd: close fd in sysctl helpers
has been removed from the -mm tree.  Its filename was
     selftests-memfd-close-fd-in-sysctl-helpers.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Zhang Chujun <zhangchujun@cmss.chinamobile.com>
Subject: selftests/memfd: close fd in sysctl helpers
Date: Fri, 13 Nov 2026 15:13:06 +0800

The three sysctl helpers sysctl_assert_write(), sysctl_fail_write()
and sysctl_assert_equal() open /proc/sys/vm/memfd_noexec but never
close the descriptor, leaking one fd on every call.  The noexec tests
call these helpers in a loop, so the test can run out of file
descriptors on a system with a low limit.

Close the fd before returning from each helper.

Link: https://patch.msgid.link/20261113071306.1673-1-zhangchujun@cmss.chinamobile.com
Fixes: 6469b66e3f5a ("selftests: improve vm.memfd_noexec sysctl tests")
Signed-off-by: Zhang Chujun <zhangchujun@cmss.chinamobile.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Hugh Dickins <hughd@google.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/memfd/memfd_test.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/tools/testing/selftests/memfd/memfd_test.c~selftests-memfd-close-fd-in-sysctl-helpers
+++ a/tools/testing/selftests/memfd/memfd_test.c
@@ -126,6 +126,8 @@ static void sysctl_assert_write(const ch
 		printf("write sysctl %s failed: %m\n", val);
 		abort();
 	}
+
+	close(fd);
 }
 
 static void sysctl_fail_write(const char *val)
@@ -142,6 +144,8 @@ static void sysctl_fail_write(const char
 				val);
 		abort();
 	}
+
+	close(fd);
 }
 
 static void sysctl_assert_equal(const char *val)
@@ -159,6 +163,8 @@ static void sysctl_assert_equal(const ch
 		abort();
 	}
 
+	close(fd);
+
 	/* Strip trailing whitespace. */
 	p = buf;
 	while (!isspace(*p))
_

Patches currently in -mm which might be from zhangchujun@cmss.chinamobile.com are


