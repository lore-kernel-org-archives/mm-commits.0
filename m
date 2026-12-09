Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836980;
	b=NDvG4ZarZ39GSrYTgJC9qtV8J1TreMtjz9XqRybtKf4AeGPwfC2qHekn9JYeXcAVfUal
	 DqVpZxnQfgpNH8qJLpnjIAnt9eHR5/KBrlgi7jDDX7Z/9bamQYmkU6wvzianVe4KBVekm
	 D7qNKl0W3h0Dh5LLTdw4/BP5j/Envn8yD8xW0HTEcTxqy2zGbkHc7T/0QUktIoNJq4nUE
	 ZdUMm30d+BDtG/6UVgQ4w89FYPf9wcIG6r33WCSLlMD8G3DuLYlgZHM1HQpAxg6TiQX6d
	 dgTG7QRiqOdrEmjUKQifGOPZMnOFvohKGJEXgP4mRhmWUHDCPNhBq1MvuvQcY7NgPXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836980;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=ndEILUHArMLUfgtqvtrv4wrJMT9fG8DPhuSCxNlPSUk=;
	b=xb81/0rv880KUSEy5BQkllZtywDFrUYBOhZArIvWw9/OeffEz4GTTmcUU59v7+G9zKHH
	 oVkUqJmKy+oNnIjQgE5747UvbBHm++bUpxxHE8PC1SRTRSOoUw9rIHvwyItv4jBpu4WLH
	 NzxtnU9QUQ1JHBDWYv5GjYUScBHOyz1lUH3c/LRIjeQYRsLrhDI0cBP+TEdLTOBCYDvhV
	 G/cjQcSle2j1EG6YNqq59AHfwSlf8skkIe4px87lpRciO72MnICqDSUmp/nLepebqvJPp
	 SCCYLABYp+n9KxhA5A8Uo9nIxZUxEhPTovq3WMRelVKeZE+Sn2GVrrQbsc6YP8QP3Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZRWqQFWQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BAD1606A31D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=ZRWqQFWQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9E9E1F0092B;
	Wed,  9 Dec 2026 17:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836979;
	bh=ndEILUHArMLUfgtqvtrv4wrJMT9fG8DPhuSCxNlPSUk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=ZRWqQFWQDkSR01nPwXNxtKJDWFcjBJjZ6au2y2/41tVi+Q0vUSx0nyxuYKZ3tgxhi
	 4XKBLT6QDHf+w8gRE5q6h25RSBFKwhQQbJgdxJoDfsfR0He/cdTh6H7VmeTaa4pa4c
	 2ru9PbXGU/9CBLqaK0fEwyccIOlrGrMRNX/jFi3U=
Date: Wed, 09 Dec 2026 09:22:59 -0800
To: mm-commits@vger.kernel.org,balbirs@nvidia.com,brads@mainlining.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261101005743.3022780-4-brads@mainlining.org>
References: <20261101005743.3022780-4-brads@mainlining.org>
Subject: [merged mm-nonmm-stable] taskstats-use-div_u64-for-the-elapsed-time-in-tgid_stats_add_task.patch removed from -mm tree
Message-Id: <20261209172259.C9E9E1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: taskstats: use div_u64() for the elapsed time in tgid_stats_add_task()
has been removed from the -mm tree.  Its filename was
     taskstats-use-div_u64-for-the-elapsed-time-in-tgid_stats_add_task.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Bradley Morgan <brads@mainlining.org>
Subject: taskstats: use div_u64() for the elapsed time in tgid_stats_add_task()
Date: Sun, 01 Nov 2026 00:57:43 +0000

tgid_stats_add_task() converts utime and stime with div_u64() and the
elapsed time with do_div(), two ways of doing the same 64-bit divide four
lines apart.  do_div() clobbers its first argument, which is the only
reason delta needs a statement of its own.  Both end up at a native
divide on 64-bit and at __div64_32() on 32-bit, so this is only about
picking one.

Link: https://patch.msgid.link/20261101005743.3022780-4-brads@mainlining.org
Signed-off-by: Bradley Morgan <brads@mainlining.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Balbir Singh <balbirs@nvidia.com>

 kernel/taskstats.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/kernel/taskstats.c~taskstats-use-div_u64-for-the-elapsed-time-in-tgid_stats_add_task
+++ a/kernel/taskstats.c
@@ -226,8 +226,7 @@ static void tgid_stats_add_task(struct t
 	/* calculate task elapsed time in nsec */
 	delta = now_ns - tsk->start_time;
 	/* Convert to micro seconds */
-	do_div(delta, NSEC_PER_USEC);
-	stats->ac_etime += delta;
+	stats->ac_etime += div_u64(delta, NSEC_PER_USEC);
 
 	task_cputime(tsk, &utime, &stime);
 	stats->ac_utime += div_u64(utime, NSEC_PER_USEC);
_

Patches currently in -mm which might be from brads@mainlining.org are


