Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946311;
	b=hIgqDIzlZfIcB0YHEqahMIvf6MurFBrvS8BplVv0287/8iqne5uCqULSYdJnN8KHMASw
	 k4IXGDcdfEQu9DpTgiabIvSkBa0wHzI8OKePqNqbM4lsQrOMLOfs4B2j9U5DhSzKvOwr/
	 G8wslNmY0WubAswffdDhF570aqdyt/9KyHVd/+JJWvJvI6zCFe5ago6D21QaM54f4cp9U
	 BBXs8FWZat2hy8OA0Lg77vKT6Cy6gPnOX+vMQ4SuBEiX50NJ8fq9uBVRzBkkfZIIL7BMZ
	 SRqR3/xwBtvvh69jg9rYgvwjmtc+MLEcbdFUSy8xElAui6MtHqm7+NtKvdWeJzJGlfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946311;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=GxX/1STpb74rY5OiPJJB2jFO7duEoXU3GKvRfciKqKs=;
	b=iJTax5kqIqSadhcANsnizyI8HH4jVlKbqMhshP/zUxAF1n8wMByBd7dl0jGNiJyXU59R
	 maViQF+XtOFnwZbOxvliyZHTFjtH2589PUlKE3F2DiB2Dq39X2Uzgg8pYrlRP+bHv0zTO
	 AvYNXh5j7QLHxxHKFQlWTaTw/Vx5vxmKVsTwSU0HyfMqBqGrXeJVTLTdjzGlpz3DSWJId
	 gQygDHAU3PZ4Sbu0nlr3KLzG2LqXbx1T7lvKNz5U8QnMGVgs1b09tsAkINT3w4rGeyHyj
	 K1S2jsuTlC6K9KuMJ5POQG2/zkO6IZmawRX8F75Bxnv20QUcZ1UMOlGoeCMYLnfg1Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=V+8oT6Ud;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BC0606A329
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=V+8oT6Ud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D50F31F00A06;
	Thu, 10 Dec 2026 23:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946310;
	bh=GxX/1STpb74rY5OiPJJB2jFO7duEoXU3GKvRfciKqKs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=V+8oT6UdLov8WBeMiptX4uyFpn6XrksS8Y7ocKeDmIAhpttzBtjNzVgkeqOIhh24u
	 4jjoVAx01yTs7wOSbQxJs15lX4lyP4jRhJJXdJgDW452itFmuFePN3DeqhwEflGJ3r
	 syAIUGqWPINeOetzzgcGtz5/I44l/rPTkNYFuhL8=
Date: Thu, 10 Dec 2026 15:45:10 -0800
To: mm-commits@vger.kernel.org,thehajime@gmail.com,shuah@kernel.org,
	rbm@suse.com,liuhangbin@kylinos.cn,dsahern@kernel.org,david@kernel.org,
	davem@davemloft.net,broonie@kernel.org,wangyan01@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209022949.45494-1-wangyan01@kylinos.cn>
References: <20261209022949.45494-1-wangyan01@kylinos.cn>
Subject: [merged mm-nonmm-stable] selftests-kselftest-runnersh-return-early-when-netns-creation-fails.patch removed from -mm tree
Message-Id: <20261210234510.D50F31F00A06@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests: kselftest/runner.sh: return early when netns creation fails
has been removed from the -mm tree.  Its filename was
     selftests-kselftest-runnersh-return-early-when-netns-creation-fails.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Wang Yan <wangyan01@kylinos.cn>
Subject: selftests: kselftest/runner.sh: return early when netns creation fails
Date: Wed,  9 Dec 2026 10:29:49 +0800

run_in_netns() calls ktap_test_fail() when 'ip netns add' fails, but does
not return, so execution continues into in_netns() and the trailing
'return $rc' reports success.  run_many() then counts the failed test as
PASS, leaving a 'not ok' line in the output but a pass=1 fail=0 summary. 
Add 'return $KSFT_FAIL' right after the ktap_test_fail() call so the
failure propagates.

Link: https://patch.msgid.link/20261209022949.45494-1-wangyan01@kylinos.cn
Fixes: 9d0b4ad82d61 ("kselftest/runner.sh: add netns support")
Signed-off-by: Wang Yan <wangyan01@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Mark Brown <broonie@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Hajime Tazaki <thehajime@gmail.com>
Cc: Ricardo B . Marlière <rbm@suse.com>
Cc: David S. Miller <davem@davemloft.net>
Cc: David Ahern <dsahern@kernel.org>

 tools/testing/selftests/kselftest/runner.sh |    1 +
 1 file changed, 1 insertion(+)

--- a/tools/testing/selftests/kselftest/runner.sh~selftests-kselftest-runnersh-return-early-when-netns-creation-fails
+++ a/tools/testing/selftests/kselftest/runner.sh
@@ -183,6 +183,7 @@ run_in_netns()
 	if [ $? -ne 0 ]; then
 		ktap_print_msg "Warning: Create namespace failed for $BASENAME_TEST"
 		ktap_test_fail "selftests: $DIR: $BASENAME_TEST # Create NS failed"
+		return $KSFT_FAIL
 	fi
 	ip -n $netns link set lo up
 
_

Patches currently in -mm which might be from wangyan01@kylinos.cn are


