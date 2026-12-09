Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836965;
	b=XKvRH48EkB4dEFbe8eEMXhjUkAPPlkHP672rpmS7vc6cJsvjD5UilOyGnhj/9T+YU18c
	 9M4kpZp8uH7TVkpyAHnFPbaWpRhw43ZR1+pVKUnZ1t2eDE7qAgO09AwB2kX9jOq9SY1/t
	 B37HrBD46GFzW/BA9CMwpQJnnmmKHCqMaD6MIJlt/TCbEEOhHeRT39B+bPHEnI1/SKiF+
	 XCGvlO2bQ11rPwvi8Lucx2IMmQEkdFZhTTVvQgJU00Mds9P9mg3QBCg4wxF5aJw2zGtry
	 /wg2Wp4+EsgMHauPIROdzfXTPOM/B511TdHQ4965cVthP7bCf9Ei2h8bJDUR2X/VVhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836965;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=Vlh/v1a7+iFmamUEM/T65tMKG6iG6cPgCSF+dMUoMJw=;
	b=Dimak/eqqYn21hg6Bm7uXkSOIxQ74vW6mOIB8dEcvOVKNJuckO2CarEpg32WSCJ9QEa2
	 ndqztMm/THEkxLeEL/iOkk2DDc4NOibUx1KvTyHHj1d7DVFu/8mYP9nzYmvXVID2IIBKG
	 cpc8lgEK+Ls8p5fZDPPb2w702vpi0qEUjK6ALW7w7tle7IbArbcXaVpIqPbhsyLAON8SF
	 gk1g8X/8mWmxHQBaB3nmLqw6BDgOqInWpSyVutM+vVaAM3uSnpin5d1yo27lC2Jfvz6IG
	 2lsssHdW11+jcpTuTw0PwN9I9iqRcZnZGwEy7/zyoV0KHbfAS19Kw5hXo3mr12EdIAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=A9LDOgtf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9417606A32D
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=A9LDOgtf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85FFD1F00A04;
	Wed,  9 Dec 2026 17:22:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836965;
	bh=Vlh/v1a7+iFmamUEM/T65tMKG6iG6cPgCSF+dMUoMJw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=A9LDOgtfhXLApdh+aVS5GnoDeDnIjeuwu1VY/Rd3J/MvvLrm2SBxGnFlZqP/pmAGM
	 xsGWXaEbdqzg6tCsEGVaDF6NjsQJyLriuo8z4/0r8GftcsAVDORJiciY0xWV6/ZFVc
	 Xi6ZImTJlfw8QC9pL8lSTYMQUscLC6HB0iGPcJKw=
Date: Wed, 09 Dec 2026 09:22:45 -0800
To: mm-commits@vger.kernel.org,yonghong.song@linux.dev,song@kernel.org,
	rostedt@goodmis.org,mhiramat@kernel.org,memxor@gmail.com,matt@bobrowski.net,
	mathieu.desnoyers@efficios.com,martin.lau@linux.dev,marscheng@google.com,
	kpsingh@kernel.org,jserv@ccns.ncku.edu.tw,jolsa@kernel.org,
	ihor.solodrai@linux.dev,hch@infradead.org,emil@etsalapatis.com,
	eleanor.lin@realtek.com,eddyz87@gmail.com,daniel@iogearbox.net,
	ast@kernel.org,andrii@kernel.org,visitorckw@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20260910165222.1186628-2-visitorckw@gmail.com>
References: <20260910165222.1186628-2-visitorckw@gmail.com>
Subject: [merged mm-nonmm-stable] bpf-replace-sort_r_nonatomic-with-sort_r-in-check_dup_ids.patch removed from -mm tree
Message-Id: <20261209172245.85FFD1F00A04@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: bpf: replace sort_r_nonatomic() with sort_r() in check_dup_ids()
has been removed from the -mm tree.  Its filename was
     bpf-replace-sort_r_nonatomic-with-sort_r-in-check_dup_ids.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Kuan-Wei Chiu <visitorckw@gmail.com>
Subject: bpf: replace sort_r_nonatomic() with sort_r() in check_dup_ids()
Date: Thu, 10 Sep 2026 16:52:20 +0000

Patch series "lib/sort: Clean up sort_nonatomic() and sort_r_nonatomic()",
v2.

kernel/trace/bpf_trace.c is the sole remaining user of sort_r_nonatomic().
Switch check_dup_ids() to sort_r() to match
bpf_kprobe_multi_link_attach() in the same file, which has safely used
sort_r() under the same limit (1U << 20) for 4 years.

With no users left in the tree, remove the unused sort_nonatomic() and
sort_r_nonatomic() APIs.  This drops the __sort_r() wrapper and eliminates
the may_schedule branch and cond_resched() from the inner sorting loop.


This patch (of 2):

bpf_kprobe_multi_link_attach() in the same file has been using sort_r()
under the exact same limit (1U << 20) for 4 years without issues.  Switch
check_dup_ids() from sort_r_nonatomic() to sort_r() to match it.

This removes the last in-tree user of sort_r_nonatomic(), allowing the
unused _nonatomic() sort variants to be dropped from the core library.

Link: https://lore.kernel.org/20260910165222.1186628-1-visitorckw@gmail.com
Link: https://lore.kernel.org/20260910165222.1186628-2-visitorckw@gmail.com
Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Jiri Olsa <jolsa@kernel.org>
Cc: Song Liu <song@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>
Cc: Daniel Borkmann <daniel@iogearbox.net>
Cc: Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>
Cc: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: KP Singh <kpsingh@kernel.org>
Cc: <matt@bobrowski.net>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Ihor Solodrai <ihor.solodrai@linux.dev>
Cc: <martin.lau@linux.dev>
Cc: Yonghong Song <yonghong.song@linux.dev>
Cc: Emil Tsalapatis <emil@etsalapatis.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: <hch@infradead.org>
Cc: Ching-Chun (Jim) Huang <jserv@ccns.ncku.edu.tw>
Cc: Yu-Chun Lin <eleanor.lin@realtek.com>
Cc: <marscheng@google.com>

 kernel/trace/bpf_trace.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/kernel/trace/bpf_trace.c~bpf-replace-sort_r_nonatomic-with-sort_r-in-check_dup_ids
+++ a/kernel/trace/bpf_trace.c
@@ -3869,7 +3869,7 @@ static int check_dup_ids(u32 *ids, u64 *
 	 * and check it for duplicates. The ids and cookies arrays
 	 * are left sorted.
 	 */
-	sort_r_nonatomic(ids, cnt, sizeof(ids[0]), ids_cmp_r, ids_swap_r, data);
+	sort_r(ids, cnt, sizeof(ids[0]), ids_cmp_r, ids_swap_r, data);
 
 	for (int i = 1; i < cnt; i++) {
 		if (ids[i] == ids[i - 1]) {
_

Patches currently in -mm which might be from visitorckw@gmail.com are


