Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065637;
	b=t6tRwX539EtAvgRrjTRKjlTCMAwdhYPMjgm6GDgI8qPKk1zncgfU6jwpvewpPjQ4Agyh
	 M3LgpEflNO78e7P0owZ3o4T0y5UMVd/YLyJlk8h/eRhxVGyY4E9eg2aCqqUK5zHhWsI3R
	 eIZsCwTjvCZfd7F7DOOtwjyxH7a7aBdBdzQuVZRGico3q+Kc/ry4MzieK2gWVsGvUJcmD
	 Hj/WNsIJ3NCqZ+G8Xu0Uf/+Yu1/9glxvnqOigGPnwipUH/vgUgPFRoL1L+DUtBXsuLNol
	 ESndwHlG8NLyTH8BekWwg71SUxhFNbMAHtEpHzkuFOObYsqxGws5LsRAZtE90XEBYfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065637;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Wjb3gBEUtSmf88rgDA81U5+3mSG4wWOB8fsyqj8h5rw=;
	b=RYm90BdnXHGz9ZeCihEWx288ATlbgTmWN9kY534NBOuUgU3vKO/g8Bbnh5BGOnq+Bkuc
	 jcMaq/1Y95N6qbEgbcz7zq+6KkLN42PD+3ZZHIXraRUuq2CV1CA8/PGTqSsxKOsTNfgNN
	 gJnrz7YCSCFB8rnB2303OQWvDj0FCG9vzq3+9J8fpGN5qUJLzyeasCJdMH6Z8fk36+wlo
	 n1hV6k9wOXa2I1BdsymGSb+TPGT/V+W8sA8Ma7ZAuaE3H0ySh+dZWbx6BN/igzH84z85W
	 vMNlRVY6ttHpbR0N2qgCpPPYsctQIW77NeG5B83FVal7DKCQmqfYdJwBybZR3+4mNDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dvArFb+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8350606A32D
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dvArFb+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9951C1F00936;
	Sat, 12 Dec 2026 08:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065637;
	bh=Wjb3gBEUtSmf88rgDA81U5+3mSG4wWOB8fsyqj8h5rw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=dvArFb+KDCdCSw77biWL9lyhASGIi+sHbAJTLHngyu6HLvNyO9pfgXgstYl2yNGFv
	 enAdQ77j03PrQK/trRT+A6sON40+/yOZHJs8eSkv+0Y7FP41c8evID/m09CDAlGqkH
	 6fvjdj3TYB7HIHjjS0/h6fl1eyvWXtj1KQ95ZDPk=
Date: Sat, 12 Dec 2026 00:53:57 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,shuah@kernel.org,
	shakeel.butt@linux.dev,rppt@linux.vnet.ibm.com,roman.gushchin@linux.dev,
	muchun.song@linux.dev,mkoutny@suse.com,mhocko@kernel.org,hannes@cmpxchg.org,
	haifeng.xu@shopee.com,lihongfu@kylinos.cn,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261211-for-selftests-cgroup-v2-3-2b322c75c4d8@kylinos.cn>
References: <20261211-for-selftests-cgroup-v2-3-2b322c75c4d8@kylinos.cn>
Subject: [merged mm-stable] selftests-cgroup-check-the-initial-memorycurrent-read-in-tcp_client.patch removed from -mm tree
Message-Id: <20261212085357.9951C1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests: cgroup: check the initial memory.current read in tcp_client()
has been removed from the -mm tree.  Its filename was
     selftests-cgroup-check-the-initial-memorycurrent-read-in-tcp_client.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Hongfu Li <lihongfu@kylinos.cn>
Subject: selftests: cgroup: check the initial memory.current read in tcp_client()
Date: Fri, 11 Dec 2026 09:24:01 +0800

tcp_client() stores the result of cg_read_long(cgroup,
"memory.current") in the local variable allocated without checking
it. cg_read_long() returns -1 on a failed read, and that value is
then used as the baseline in "current - allocated", which becomes
current + 1 and shifts the socket accounting comparison by one byte.

Bail out with KSFT_FAIL if the baseline could not be read.

Link: https://patch.msgid.link/20261211-for-selftests-cgroup-v2-3-2b322c75c4d8@kylinos.cn
Fixes: 3360cd30a4c5 ("selftests: cgroup: fix unexpected failure on test_memcg_sock")
Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Tejun Heo <tj@kernel.org>
Cc: Michal Koutný <mkoutny@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Mike Rapoport <rppt@linux.vnet.ibm.com>
Cc: Haifeng Xu <haifeng.xu@shopee.com>

 tools/testing/selftests/cgroup/test_memcontrol.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/tools/testing/selftests/cgroup/test_memcontrol.c~selftests-cgroup-check-the-initial-memorycurrent-read-in-tcp_client
+++ a/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1342,6 +1342,9 @@ static int tcp_client(const char *cgroup
 	long allocated;
 
 	allocated = cg_read_long(cgroup, "memory.current");
+	if (allocated < 0)
+		return KSFT_FAIL;
+
 	snprintf(servport, sizeof(servport), "%hd", port);
 	ret = getaddrinfo(server, servport, NULL, &ai);
 	if (ret)
_

Patches currently in -mm which might be from lihongfu@kylinos.cn are

mm-hugetlb-always-wait-for-free_hpage_work-in-test_pages_isolated.patch

