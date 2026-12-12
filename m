Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065518;
	b=tZs5aBGTDGLc7/Tjy3GnMl8SjQ28FyfZ4kf1YkFTmbyMGHNAg2ewJG53jt9sBw0osWmr
	 j7Gh5aadRftIUCKvDWhnRjl4WsegILWNo7CFEFNxjCYo/UbZObLtt4O2EubrXnm32L/s7
	 hKzqebyR3zyCCXuSW3hC/75jHI8EfuEOlLEb1g9WXtvF1hiOW4SWEj9deWXBFB9LzJP8q
	 iRXMRhMX03IG/nFZuhnXMRqBtXK5XFgsz0pGZFAMJ/h4/GtX/UuT2Sn3uw7mZOy0MZkBH
	 tBMPBGuCE2RgyyIHrnZFwQz+gJwZPlUS11K8m+a6WQtzziPtLeyI7ARyvhdQGUNawWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065518;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=94ud5VePIQqo5gvdEKozZWfpwJWyR7stHkNyGsjZ89E=;
	b=i/gldVkdg4LnhzMpTbNtmdLB7cbcGRuyuA0hgmTNtYgaOA0ZiNUTnDDT4H0aDARxwEDu
	 7okc5z0UvZTkkPiNUEWwRslRC6yHq08MqJOzVpYEY9wuGnolfP44wb9Ibm4VDWDO3Ftkr
	 WMRKy+dwTNS3TsQkhozNYrkxWbFmIK6Njhsh+AOvTMSXVLJQnDVQq2TQZ/EeJNrQHD3xW
	 tZmU/GQwYxzBYgdUPYq9lSa6C2OffkfEoICyqS80J0vBkKkk4fGWhvqiujnk7diYKUb3p
	 0y10y25sEhZDxz8VjYHa20TiD0W86V6YLLUMEezGV2jWP5+owLicr+XSz/gt7nYbW/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="mQg0s/X/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E89A606A32C
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mQg0s/X/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1745C1F01566;
	Sat, 12 Dec 2026 08:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065518;
	bh=94ud5VePIQqo5gvdEKozZWfpwJWyR7stHkNyGsjZ89E=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mQg0s/X/0yDkp6ILjxP8YVHtjoEMmYI6oShwVF+LXH0UYJdAHAvxDASwKtMpwnww9
	 9Fh5ZBmpxGjg1Ylw/l6hMviKLSOOvQxP88635IeLNlCu5UCBN3fixSDfVp5QQsNIVc
	 lOm0Xkce2d2Sez9zLgwSlp88AwOGW1RkZL/iqE9A=
Date: Sat, 12 Dec 2026 00:51:57 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,lienze@kylinos.cn,
	sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129191416.92575-7-sj@kernel.org>
References: <20261129191416.92575-7-sj@kernel.org>
Subject: [merged mm-stable] selftests-damon-remove-unused-imports-of-sys-and-time-modules.patch removed from -mm tree
Message-Id: <20261212085158.1745C1F01566@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/damon: remove unused imports of sys and time modules
has been removed from the -mm tree.  Its filename was
     selftests-damon-remove-unused-imports-of-sys-and-time-modules.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: selftests/damon: remove unused imports of sys and time modules
Date: Sun, 29 Nov 2026 11:14:14 -0800

sysfs_no_op_commit_break.py imports 'sys' module but never uses it.
sysfs_update_schemes_tried_regions_hang imports 'time' module but never
uses it.  Remove the unnecessary imports.

The issue is found using flake8.

Link: https://patch.msgid.link/20261129191416.92575-7-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Enze Li <lienze@kylinos.cn>
  Link: https://lore.kernel.org/05605ddc-1740-48af-b1df-6adf3a6d0b4f@kylinos.cn
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/damon/sysfs_no_op_commit_break.py                |    1 -
 tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_hang.py |    1 -
 2 files changed, 2 deletions(-)

--- a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py~selftests-damon-remove-unused-imports-of-sys-and-time-modules
+++ a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
@@ -4,7 +4,6 @@
 import json
 import os
 import subprocess
-import sys
 
 import _damon_sysfs
 
--- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_hang.py~selftests-damon-remove-unused-imports-of-sys-and-time-modules
+++ a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_hang.py
@@ -4,7 +4,6 @@
 import os
 import subprocess
 import sys
-import time
 
 sys.path.append(os.path.dirname(os.path.abspath(__file__)))
 import _damon_sysfs
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

