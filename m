Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795033;
	b=Vq4IcUSeKIluVw6GrcEvCVdVu9UCZ1q8OFymHTbnSW3eLmVHki/T7t0eUKzEbxG/CPf1
	 SHspPmPD1rfcDKAMJwyAv7YJUfze7fREc9VgGq7Gtu5beoM4/mzBI4pNvjbkvfBtw4Av9
	 3If9XjQ6JLZBc5+pU2HyOUErZ3aPN+njiwf4mfaHoxVmTRQONodud9Mb5Fm11cCTYqwpn
	 Je2QPsBUcsgt/toSkK7IHMJ57a1bnuNNhSy958FVY8kGd1oO7mMsSa8ywI7s1lTl0HoWo
	 LRc6KkHDE8b8Q1lTgfUnPtuSw5IAN7pFcDuqiVymkBxQsksY9Li4klmKnplzCDEM1bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795033;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=9vVpFlnsVOPwB+k1gO50vaVXASdVmXXkso/sj3Nuiso=;
	b=taoJAZg0frXMFYvdbbj9BX9M6UGkjqTtaTdy1H3Hmrp5kGWQE6A4Of0x3Q1WCpsX4cBr
	 TNPdJdhvCWm6a1oDuXj+REzmOlwf+xdkzFsZN1y3dqPX+I9McuD32cN4ZWH9S83IY9sQC
	 6OE8h6tgFUbZX1pQh4TEQIjZcgUBADps6U+ayOYp03qcUKJRFwMDi5xP/F9ILZxSS3wGu
	 mREBrbBdx6RId1KujYq0GLf39E/4ienTiI57Lm+/PYygga8ajp1EmxFp1QiZxhPsNpRE0
	 RWEwz5KAYr1SRvWdv+aSyNv3xcnfKqGz0vYkGVQ+UpMJtBpDXamaxWXsGYtU15dMWeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0CTlsjsc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D5B606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0CTlsjsc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21A971F00936;
	Wed,  9 Dec 2026 05:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795033;
	bh=9vVpFlnsVOPwB+k1gO50vaVXASdVmXXkso/sj3Nuiso=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=0CTlsjscjmlvFUj+29YLWgbv5WZJVdAwavqWKL2o//r2aQBfUkYllzaSSCRnJ+cXD
	 5nLg4OnzrKZFWoLP779PkbHwaLu/pEXrGC2p2T5JGZGRuMQTP8e4nxfRjAL18hKEkU
	 W0QBAfqFiLgvNoBtC13XHyCSNf3HWKIwSO5yYztE=
Date: Tue, 08 Dec 2026 21:43:52 -0800
To: mm-commits@vger.kernel.org,surenb@google.com,shuah@kernel.org,
	akpm@linux-foundation.org,sashal@kernel.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261103163915.640990-1-sashal@kernel.org>
References: <20261103163915.640990-1-sashal@kernel.org>
Subject: [merged mm-stable] selftests-proc-cast-the-procmap_query-address-through-uintptr_t.patch removed from -mm tree
Message-Id: <20261209054353.21A971F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/proc: cast the PROCMAP_QUERY address through uintptr_t
has been removed from the -mm tree.  Its filename was
     selftests-proc-cast-the-procmap_query-address-through-uintptr_t.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sasha Levin <sashal@kernel.org>
Subject: selftests/proc: cast the PROCMAP_QUERY address through uintptr_t
Date: Tue,  3 Nov 2026 11:39:15 -0500

proc-maps-race puts a pointer into the 64-bit query_addr field of struct
procmap_query with a plain cast, which warns on 32-bit architectures:

  proc-maps-race.c:626:24: warning: cast from pointer to integer of different size [-Wpointer-to-int-cast]

Cast through uintptr_t.

Link: https://patch.msgid.link/20261103163915.640990-1-sashal@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Shuah Khan <shuah@kernel.org>

 tools/testing/selftests/proc/proc-maps-race.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/tools/testing/selftests/proc/proc-maps-race.c~selftests-proc-cast-the-procmap_query-address-through-uintptr_t
+++ a/tools/testing/selftests/proc/proc-maps-race.c
@@ -623,7 +623,7 @@ static bool query_addr_at(int maps_fd, v
 	memset(&q, 0, sizeof(q));
 	q.size = sizeof(q);
 	/* Find the VMA at the split address */
-	q.query_addr = (unsigned long long)addr;
+	q.query_addr = (unsigned long long)(uintptr_t)addr;
 	q.query_flags = 0;
 	if (ioctl(maps_fd, PROCMAP_QUERY, &q))
 		return false;
_

Patches currently in -mm which might be from sashal@kernel.org are

selftests-proc-search-the-kernel-headers-before-the-tools-copies.patch
selftests-prctl-select-the-tests-by-arch-alone.patch
selftests-prctl-skip-the-anonymous-vma-naming-test-when-unsupported.patch
selftests-kexec-select-tests-using-the-target-compiler.patch
selftests-size-use-nolibc-startup-and-syscall-wrappers.patch
selftests-acct-make-the-busy-loop-sink-volatile.patch
kallsyms-embed-source-file-line-info-in-kernel-stack-traces.patch
kallsyms-extend-lineinfo-to-loadable-modules.patch
kallsyms-delta-compress-lineinfo-tables-for-27x-size-reduction.patch
kallsyms-add-kunit-tests-for-lineinfo-feature.patch

