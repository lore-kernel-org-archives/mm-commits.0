Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364342;
	b=ZPho/MZoGC2VE0MHw9xZKQAdg2iy8YNSuQa/W+Fj3YJRFMvPbE99/nL0Y2zhre7ZB4YR
	 fHfb2WSYvCP8xjB3XIvW+IAUu2RTcRgwl3gLllDi3tnoMIjJLdmbEVpKl5LiUlGPnu/WJ
	 8NWxHuuWm619cSLD+OzIKbe6G5eLdeB2E6gjlJ6TUty1WJ5W8nIYiRYSSxW7S2/45RL/J
	 Gc/gc91ozyOUSzUrH8H6iFIitOA94oCyiPbwksnrkAtazrSVEtqRhoiJvQXPbeSk5TWRk
	 aLN0lTZ9++sNfZay+kzSQ5kRxPdz5LdyfXwFAnXYL/0rsm02XOu3Mug2xKoYjMj2pzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364342;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=rGVlvpT9UuaSjHPVXwHb/L9Vwtqbrc0c+Jzw6dmxvB4=;
	b=EuBJvZRASCNGlkjrio60yxckNEU76qkdc4/g7il4/xeO/mo3Iv/0SPdHDPsH7Xna6Wf5
	 6DK8e8T8nqO1ycrgALrWQX58yvgMkDyZuK79X9AItb5LG+LcimMHEBAqVZ4046fjfndnj
	 v+i6BYf/RV/9NidMwO45NMkouX7PH28OJZqrrEomAAe9+QEKMiMLKduN8H/9Cf7mZ+Dm4
	 Iy/ynHxrQxAc7eZaI6g8lZXZCLLGp3I6WyrtKF+FAcaTS6zT1G/44ZTAxccjoG4YmUr6v
	 RDop8qLzoE/CrSEON5FmVUyC6ceuPY+8PucBFrPc7MsP7JaGId93QrrIkDJtMvbESCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hqwwvnhS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED86606A31D;
	Tue, 15 Dec 2026 19:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hqwwvnhS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E58E1F00936;
	Tue, 15 Dec 2026 19:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797364342;
	bh=rGVlvpT9UuaSjHPVXwHb/L9Vwtqbrc0c+Jzw6dmxvB4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=hqwwvnhSWsi1d3P+RvBqR5TsrZcoKWLza4keIVc8Am5LeOU3NvLStu7vnU2gz+IPd
	 y1uN/DTnlzfShd2thyEQYE0c8dWpo3AqNvpN5nRRGEEWFZq5m0vp52nGDLFIM4+5Xu
	 icsK6RviDIbFE+2IvH4v2DY+zoB80x5J38mU8s6g=
Date: Tue, 15 Dec 2026 11:52:21 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,stable@vger.kernel.org,
	shuah@kernel.org,shakeel.butt@linux.dev,rppt@kernel.org,
	roman.gushchin@linux.dev,muchun.song@linux.dev,mkoutny@suse.com,
	mhocko@kernel.org,hannes@cmpxchg.org,studyjinhuang@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261210010125.723547-1-studyjinhuang@gmail.com>
References: <20261210010125.723547-1-studyjinhuang@gmail.com>
Subject: + selftests-cgroup-fix-pipe-fd-leak-in-test_memcg_sock.patch added to mm-unstable branch
Message-Id: <20261215195222.2E58E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: selftests: cgroup: fix pipe fd leak in test_memcg_sock()
has been added to the -mm mm-unstable branch.  Its filename is
     selftests-cgroup-fix-pipe-fd-leak-in-test_memcg_sock.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/selftests-cgroup-fix-pipe-fd-leak-in-test_memcg_sock.patch

This patch will later appear in the mm-unstable branch at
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

selftests-cgroup-fix-pipe-fd-leak-in-test_memcg_sock.patch

