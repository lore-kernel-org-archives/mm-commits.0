Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381672;
	b=r5XYsklNSnKMZHCmR6CEWyMp//+8lUqZaRkvWx28jAKN52ykj5SAU3u56XErGJyMII1H
	 ztnxsaAP/SLXzSmSjVC0t+1Qx1PiJm8w3Og+z0Bd7nfIushd+mEAs4kTCJOrbQ2Xnu2UQ
	 7W2EDIQM1SumTnOdj41ybV6LyM6HB0TrpbmCUgVQUjLgUkeL2sosiphuYLTimfKCPPTf4
	 lXKyyGh0VUJVTOf107jUEny2KS48ZqBBPUedrnpL9KAQ0HV2wDdiQt6CE+BhTfISfaRCQ
	 /uvjm2Qppq5ege8YPWutyOEcByvyzgecS2LESH27KS6eyXoAV1ULTzVUrDflGmrlDiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381672;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=FhWlGOSbWPQYV0KQQ7dnLOKaz2t3l+kbUtjNQoBpt0s=;
	b=Q12veqAkKDFTq3rGMWRluclwtYWKbsmNs1b0ScVRI/TlxZ6RaacxynHZuwb7nsD6wk1P
	 lC26GjHRU/urSNLtkuSjzI0Di0Igm/gW8IuEgVzfnNSGT9oAVhp65BTTLatdA2kq639pX
	 3YZMnTa2iTiFzQr32ctGLshbDze/Yo7nmXsLY9Ao1ZZPy1F0HgfXCSTNRajyaj03P/OgV
	 gHUY0987DXweXhK4d8Lg+c5HresYfqTnBq8K7htEYBbv1c9el6Vpaz9ERr27w7SIZJiG+
	 tkJtzxeRVnIppk4ok+uYg3iGuR85NyNHGr+NB9nXqe77tM5spJkW9gYdN1LbktGZv7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=U0a4A9CT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F35606A31F;
	Wed, 16 Dec 2026 00:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=U0a4A9CT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8E961F00936;
	Wed, 16 Dec 2026 00:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381672;
	bh=FhWlGOSbWPQYV0KQQ7dnLOKaz2t3l+kbUtjNQoBpt0s=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=U0a4A9CTMqPjgJU+oqa/RowY9Y8VDO5BRkO5Ew6JBB7apR+7D7jghxeyUTFGcl4T5
	 N5/ArxeskyL0JD1mIwNKR3X0NggGsw2aws1VVHYt2E7h+cTbaN7xJd2fbZVO3u+x3e
	 /64OmrfYM2cav35Elehu1jBDmcqJocfgp9hBYvkA=
Date: Tue, 15 Dec 2026 16:41:11 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,stable@vger.kernel.org,
	shuah@kernel.org,shakeel.butt@linux.dev,rppt@kernel.org,
	roman.gushchin@linux.dev,muchun.song@linux.dev,mkoutny@suse.com,
	mhocko@kernel.org,hannes@cmpxchg.org,studyjinhuang@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261210010125.723547-1-studyjinhuang@gmail.com>
References: <20261210010125.723547-1-studyjinhuang@gmail.com>
Subject: [merged mm-stable] selftests-cgroup-fix-pipe-fd-leak-in-test_memcg_sock.patch removed from -mm tree
Message-Id: <20261216004111.D8E961F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests: cgroup: fix pipe fd leak in test_memcg_sock()
has been removed from the -mm tree.  Its filename was
     selftests-cgroup-fix-pipe-fd-leak-in-test_memcg_sock.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Jin Huang <studyjinhuang@gmail.com>
Subject: selftests: cgroup: fix pipe fd leak in test_memcg_sock()
Date: Wed,  9 Dec 2026 18:01:25 -0700

test_memcg_sock() creates a pipe for each tcp_server child it starts,
through which the child reports whether it could set up its listening
socket.  Two error paths jump to cleanup without closing that pipe:

- if cg_run_nowait() fails, both ends of the pipe are leaked;
- if the report cannot be read, e.g. because the child exited or was
  killed before writing it, the read end is leaked.

The leaked fds stay open until test_memcontrol exits.

Close the remaining pipe ends on both error paths.

Link: https://patch.msgid.link/20261210010125.723547-1-studyjinhuang@gmail.com
Fixes: 5f8f019380b8 ("selftests: cgroup/memcontrol: add basic test for socket accounting")
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-fe34da2e-65ed-4efa-8c39-30afefad3e4b
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Acked-by: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Michal Koutný <mkoutny@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: <stable@vger.kernel.org>

 tools/testing/selftests/cgroup/test_memcontrol.c |    9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

--- a/tools/testing/selftests/cgroup/test_memcontrol.c~selftests-cgroup-fix-pipe-fd-leak-in-test_memcg_sock
+++ a/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1449,12 +1449,17 @@ static int test_memcg_sock(const char *r
 		port = args.port = 1000 + rand() % 60000;
 
 		pid = cg_run_nowait(memcg, tcp_server, &args);
-		if (pid < 0)
+		if (pid < 0) {
+			close(args.ctl[0]);
+			close(args.ctl[1]);
 			goto cleanup;
+		}
 
 		close(args.ctl[1]);
-		if (read(args.ctl[0], &err, sizeof(err)) != sizeof(err))
+		if (read(args.ctl[0], &err, sizeof(err)) != sizeof(err)) {
+			close(args.ctl[0]);
 			goto cleanup;
+		}
 		close(args.ctl[0]);
 
 		/* Skip if address family not supported by protocol */
_

Patches currently in -mm which might be from studyjinhuang@gmail.com are


