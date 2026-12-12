Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065517;
	b=TT6NY+5+IcNUYIeCRl7Q3XgmwwL8lxyhtrffY6jYSjfzKRGhMKwB0XXoUiptTDFHJL0e
	 8mRbMhmOH8MnTRflOAAKNwfHm+em8/WGUXkMYzh1JSbsztq2WNhKwhwu/rwjwa1Nq6XO5
	 s5efAwGIFBqf5rb9OAY/gVmAa5DsYhI94Z61Ae13DjAWk7+pWMZvVfqPp9UkpA1MyxLKa
	 XrmBwAQPmxFQpl3nDye6mk2nFjxvTZAtNXuxLR63gGsxea8w7Eqs0oh6rDykuGvrpeAlm
	 gRpjEI+tpxEo3mPspn0LDhlryYryXtKPOQAswqseqqg60wj0myiytSVnQRk4nsAeOZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065517;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=tjECp4nePa8AUPfx9faV0hi8PU8kLVEpu0FoFnek/uI=;
	b=oAqpyT/4PewjzzZUKErICZZBe49JM9ORvKdh16aQhS7tGljJws65EmbIHiPNms5FV4/i
	 +HgoW0d/uLbIQgadAf7cqTu8PMp64exSD6ox5SLZRjtfE0yXY5v7Y+k1N57DQT9EmU7pB
	 ybaEJCVv1P7qhfd0GxhBHQsZV2uyhG6ayV6spz50kDYxG3JUWCcE5G+EP/7L3d1ARiSzQ
	 xT3TiqO+qglsnNQCxugxyMJuIDz1iJPn0fifBGZt+xv2ZNj3sQKpZz0f+M/0klHzdAPmU
	 EftgraQBCrk54E18l2fwY9egdik3BIn1iopng1magkfL7gh9motrL8s8ZhMMWaQk0Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OOJRk+kJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B9C606A339
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=OOJRk+kJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6E411F01566;
	Sat, 12 Dec 2026 08:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065516;
	bh=tjECp4nePa8AUPfx9faV0hi8PU8kLVEpu0FoFnek/uI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=OOJRk+kJvmz/4R0VOLbz4NJE2Joe1P4Rt2jjGrODs8Po+B4Vg70UpByeS0yH+ZMzW
	 dRQEYLJb76c0F1ACq2QgmXnRqs4flHym8x5eEKtlHG7R+YYryhSbLfyybVqv4itahC
	 asCjE8DVdsjF7KGSqMu8UqiTPPan0okirnzA+Hqk=
Date: Sat, 12 Dec 2026 00:51:56 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,lienze@kylinos.cn,
	sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129191416.92575-6-sj@kernel.org>
References: <20261129191416.92575-6-sj@kernel.org>
Subject: [merged mm-stable] selftests-damon-damos_apply_interval-remove-unused-variables.patch removed from -mm tree
Message-Id: <20261212085156.C6E411F01566@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/damon/damos_apply_interval: remove unused variables
has been removed from the -mm tree.  Its filename was
     selftests-damon-damos_apply_interval-remove-unused-variables.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: selftests/damon/damos_apply_interval: remove unused variables
Date: Sun, 29 Nov 2026 11:14:13 -0800

wss_collected and nr_quota_exceeds in damos_apply_interval.py are
assigned to but never used.  Remove.

The issue is found using flake8.

Link: https://patch.msgid.link/20261129191416.92575-6-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Enze Li <lienze@kylinos.cn>
  Link: https://lore.kernel.org/4d5c39b5-0927-4e43-88d0-674de10b0356@kylinos.cn
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/damon/damos_apply_interval.py |    2 --
 1 file changed, 2 deletions(-)

--- a/tools/testing/selftests/damon/damos_apply_interval.py~selftests-damon-damos_apply_interval-remove-unused-variables
+++ a/tools/testing/selftests/damon/damos_apply_interval.py
@@ -42,8 +42,6 @@ def main():
         print('kdamond start failed: %s' % err)
         exit(1)
 
-    wss_collected = []
-    nr_quota_exceeds = 0
     while proc.poll() == None:
         time.sleep(0.1)
         err = kdamonds.kdamonds[0].update_schemes_stats()
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

