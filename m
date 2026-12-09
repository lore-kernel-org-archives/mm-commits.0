Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791549;
	b=uEwRAvHib7AmQn6R35+q3uev6+VzXz1MdqhMyNIbY2o+T337/EVottk9oWL5cnvgMxA5
	 546mq/iYmkO593vkQlwkumGsdhFVjii8suaOj9ei1Nu/58CTpfLI37nZxYlsrBuMC6N70
	 jpdAx9gUAgJq7hiETPiRpyGjTyp7ELso1gXTL4g0OKOIsss1YzxJJrRpQ4BIFEU4sF87n
	 ylnFWfMP0ShMHGC8Z+3sY4Akua9FwKJBmvdGIIJshpRWNgHRV+Gh/tsmNs2UG7x4+hBr4
	 6CsDuXScHLw05pDCh5zQCIDSRtUtsprQRz4/KWZogjwheHtp0/FyXkUQaAwr4ATIsCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791549;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=icFCqo8Nye2hHEQHL16P3AuLVzVCsXbNlC2FTn2V1fA=;
	b=u/Kqj8IEd4jZWVfKJhn59v1nbSUhkrjd78TAKmyTuxfIMe2rcA7RrZQZFD0wSAcCsFH4
	 QkCVYGMDOLWLcefHUQ3Aevipq0yYWqHW17j6dXbzxPy1vTpVdEvehct+l+AgIttPB9zz7
	 0KE0c7AgYWTuxxsLVJxhvj32tVgSCQ1zfHhTfZ+8dtmun5Yxqg+YwO3I0pe8n/3Wo5u5W
	 MEKvKoKQbPe9DVIqbU0bfu6PjeXdMKfjpYnJ6HwV78PK2LacWOmo19W7CdM2IOQJa/Nun
	 FNEaaK6SsHByRgyi5RZKwoNWm8jBCNYYtKzy413sqbCgzT/htbRCOxL+LHDgUDf70vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wIvhvli2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DE5606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 04:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wIvhvli2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBA931F00A07;
	Wed,  9 Dec 2026 04:45:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796791548;
	bh=icFCqo8Nye2hHEQHL16P3AuLVzVCsXbNlC2FTn2V1fA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=wIvhvli2mPVRdiok8J8JpU2wI23Od73/K7AQc7VrQYXt/NDSw4jH+oO7RqHBlyxGO
	 w0RzBAqb5H1zwLYm162MzJjVyiw5q+T4XSevnQF9R//qBCnHa+7CmxoV9q6Nun2MRS
	 vkTHrJcJOfuEtWjVuiwDjC+VP1FUGFLaF55lyyb0=
Date: Tue, 08 Dec 2026 20:45:48 -0800
To: mm-commits@vger.kernel.org,thehajime@gmail.com,shuah@kernel.org,
	rbm@suse.com,liuhangbin@kylinos.cn,dsahern@kernel.org,david@kernel.org,
	davem@davemloft.net,broonie@kernel.org,wangyan01@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209022949.45494-1-wangyan01@kylinos.cn>
References: <20261209022949.45494-1-wangyan01@kylinos.cn>
Subject: + selftests-kselftest-runnersh-return-early-when-netns-creation-fails.patch added to mm-nonmm-unstable branch
Message-Id: <20261209044548.CBA931F00A07@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests: kselftest/runner.sh: return early when netns creation fails
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     selftests-kselftest-runnersh-return-early-when-netns-creation-fails.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-kselftest-runnersh-return-early-when-netns-creation-fails.patch

This patch will later appear in the mm-nonmm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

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

selftests-kselftest-runnersh-return-early-when-netns-creation-fails.patch

