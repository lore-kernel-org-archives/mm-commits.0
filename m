Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946263;
	b=HloQr3Wf7Of7zcJ8idGyK0bg6mVyEPCp5YIbvn4ffTjkIKzihVaLIQRTzj9yygQZ08HI
	 p92f6gw99ukj0Yy1kigrhgeyBMj4fSCprZGqDG6TBta+IZfQZBAfetdkpEJf2DWx/icSW
	 Q8wtgnD5h4sOa75cPC80wPe5Nd4ybycJyl2SRx1N+p8oT78M4VdldR9eBmZ6dBLTqadzo
	 8Y4noH3VHaCPX6o3UwrHCgxGjVwQHBQlq78rNCHeMUhGhnsKsitvrstuJP41gqPSIqHif
	 lAYwoXS2uh/myCf8yLev/aLVr/vbkPWurlrzKE4Zuo/lOaUkbTQHAQ2mLpGdkoUyGtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946263;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mtTu84LRgOgs7KnDgB5NHNRM18nMOiCLI9YQ9QSp2gg=;
	b=nFVdJUc7QvOkM342tcVyW8RTAUwCgv5c07FIKJZ6qLjvP4LnDZKRGo2bLoqx8TPrPOZ1
	 jkU0Ezs4+FVAHHOB5fFqQTN7F7Ei//MxKGTFS3P9HjLSBJfVSx1AAjJXG5SaWlz5Z6YeP
	 i9bjvptvA0vTLnHMjsDaBHMYKUsaaolDsxU4/HrwmIpZ1X638lPtJU12QyqB+7n6zLJa1
	 uG98Gl4B1JzqbtNe3XeJAUmYr76qC9AiGLamwxiF4s+pgXWaqY+y246Fg5I5kCHOkDdYH
	 0xslauuNBe5IFWO4vpGxMBx5JHZxzGuyat7xZY/CDn4giZzoLQmP7ddhr1WcVkwvhWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=15f1NQDn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A29606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=15f1NQDn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53D671F0092B;
	Thu, 10 Dec 2026 23:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946263;
	bh=mtTu84LRgOgs7KnDgB5NHNRM18nMOiCLI9YQ9QSp2gg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=15f1NQDnhLtsNZLg80P/XCOOxLAiCwd99bHcmu2O9nnb2jGkTkBqxTJUR7HjX1YMR
	 1vQa/3UTCD/MXkBU9suu6ocvUMm/bq26AIngGUj0rHWWQwcaS3m/EIos46PNkCCfkr
	 TYOuJ1mSzgfHk09Lh9Wdibz8PI3xJ1eROu+b0EAg=
Date: Thu, 10 Dec 2026 15:44:22 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,nathan@kernel.org,
	cyyzero16@gmail.com,balbirs@nvidia.com,sashal@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201180855.740952-2-sashal@kernel.org>
References: <20261201180855.740952-2-sashal@kernel.org>
Subject: [merged mm-nonmm-stable] selftests-acct-make-the-busy-loop-sink-volatile.patch removed from -mm tree
Message-Id: <20261210234423.53D671F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/acct: make the busy loop sink volatile
has been removed from the -mm tree.  Its filename was
     selftests-acct-make-the-busy-loop-sink-volatile.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Sasha Levin <sashal@kernel.org>
Subject: selftests/acct: make the busy loop sink volatile
Date: Tue,  1 Dec 2026 13:08:50 -0500

burn_cpu_for_ns() stores the result of its busy loop in busy_sink, which
nothing reads. clang 23 warns about that:

  taskstats_fill_stats_tgid.c:31:22: warning: variable 'busy_sink' set but not used [-Wunused-but-set-global]

Make busy_sink volatile, so that the store has to happen.

Link: https://patch.msgid.link/20261201180855.740952-2-sashal@kernel.org
Fixes: 20e4b31f8e83 ("selftests/acct: add taskstats TGID retention test")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Yiyang Chen <cyyzero16@gmail.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Nathan Chancellor <nathan@kernel.org>

 tools/testing/selftests/acct/taskstats_fill_stats_tgid.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c~selftests-acct-make-the-busy-loop-sink-volatile
+++ a/tools/testing/selftests/acct/taskstats_fill_stats_tgid.c
@@ -28,7 +28,7 @@ struct worker_ctx {
 	bool release;
 };
 
-static unsigned long busy_sink;
+static volatile unsigned long busy_sink;
 
 static uint64_t timespec_diff_ns(const struct timespec *start,
 				 const struct timespec *end)
_

Patches currently in -mm which might be from sashal@kernel.org are


