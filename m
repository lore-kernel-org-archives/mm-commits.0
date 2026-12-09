Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795006;
	b=w0iX4IZbAZuM60AvvTa+QaawIFf6A5vLUhJm1Pj8aoyMkH0rdsGESCmK1MRHeZuskP2D
	 DWPek3AhbXd1vdGJqXT2TJ9OfYsyScUq3+JRD4vXjmqEF8ETRYIa1+vgsIeNRTD8LMJHj
	 QWrWrohvvj1S2WcpjNuA/dz4Ncvm4E0QciU+6M/ZOR+aE6j6bdMIABEbZyMq8aYXmg0cH
	 PYPGEWFIbeQ3nTF3IfRKh4P117Yiru8fXfP7AADqb3H75dJkZDOJF9/NvNEACssTTyalR
	 hDOH6zKmnsuS+9jE4POqJuQ2CjfrrGo152bywdjlsuoWjXcMC9tIah4ID1dKrsB4OPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795006;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mgsms890GJv+8KF+tQ7QD/Sk4P+OAJuKDN+lTfHZCOI=;
	b=hshL3WrhnvPpbqeQzvLNd3f/eIcdirCOU/SGHcQhit8/BSDXraYuQSAQAdSIie5LxEU/
	 BOGmjrh3sa/naZIE1IusODPPdXdSjHYjIU9LdQkieTJSIj7rtRSClcWSBc+dXIYmE6ey4
	 7pMwUw/EfBstvofN3G30dhNVFq0C2aCirE6CezV4+zgt48DYV26a5IFs1jkq5GLGPZmd+
	 EjyZzDQE5uWu9wpklvcZjvxcuK6GigOj1mlaC7j9GgHyPQRhaB/gW4tnz4wduaHEnTsVt
	 5CN3ZZqHWr1wZehJBZfnlzZR6I6cHJDC790zaJNVF/+kz/inpJ8R7aCBB+o8RSdt8Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UCSYCE1U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D1C606A333
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UCSYCE1U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FF501F0092B;
	Wed,  9 Dec 2026 05:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795006;
	bh=mgsms890GJv+8KF+tQ7QD/Sk4P+OAJuKDN+lTfHZCOI=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=UCSYCE1UXlrX8Re6H+hqyK9xDknjoUtcUivFZH2aACtlh+qJNh11NYeY5smFPvKQ9
	 CQQAL3XTFLIrzJVbvLpz3d77vLRdFQZbTHtD/h7CZ0pjhH/xlIhALJ/7/kI1e9um6N
	 WZ1XYPwhZIG2blTjyUi5i07tLLEof//xZtyTsKaM=
Date: Tue, 08 Dec 2026 21:43:25 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,sj@kernel.org,
	sh@gentwo.org,rdunlap@infradead.org,manuelebnerli@mailbox.org,
	lienze@kylinos.cn,jm5905938@gmail.com,jaeyeon.lee.dev@gmail.com,
	corbet@lwn.net,adrianhuang0701@gmail.com,ruanjinjie@huawei.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261102150757.93058-10-sj@kernel.org>
References: <20261102150757.93058-10-sj@kernel.org>
Subject: [merged mm-stable] docs-admin-guide-mm-damon-reclaim-document-how-to-disable-watermarks.patch removed from -mm tree
Message-Id: <20261209054326.1FF501F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/admin-guide/mm/damon/reclaim: document how to disable watermarks
has been removed from the -mm tree.  Its filename was
     docs-admin-guide-mm-damon-reclaim-document-how-to-disable-watermarks.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Jinjie Ruan <ruanjinjie@huawei.com>
Subject: Docs/admin-guide/mm/damon/reclaim: document how to disable watermarks
Date: Mon, 02 Nov 2026 07:07:56 -0800

DAMON_RECLAIM runs its scheme only while the free memory rate is
between `wmarks_low` and `wmarks_mid`.

But some users want to reclaim cold pages even while the system has
plenty of free memory, and it is not obvious that the existing
watermarks parameters can already do that. So Document the setup.

Link: https://patch.msgid.link/20261102150757.93058-10-sj@kernel.org
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>
Cc: Enze Li <lienze@kylinos.cn>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: Jaeyeon Lee <jaeyeon.lee.dev@gmail.com>
Cc: "Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>
Cc: "Shubhang Kaushik (Ampere)" <sh@gentwo.org>

 Documentation/admin-guide/mm/damon/reclaim.rst |    4 ++++
 1 file changed, 4 insertions(+)

--- a/Documentation/admin-guide/mm/damon/reclaim.rst~docs-admin-guide-mm-damon-reclaim-document-how-to-disable-watermarks
+++ a/Documentation/admin-guide/mm/damon/reclaim.rst
@@ -193,6 +193,10 @@ DAMON_RECLAIM becomes inactive, so it do
 watermarks.  In the case, the system falls back to the LRU-list based page
 granularity reclamation logic.
 
+To keep DAMON_RECLAIM always active regardless of the free memory rate, set
+``wmarks_high``, ``wmarks_mid`` and ``wmarks_low`` to ``1000``, ``1000`` and
+``0``, respectively.
+
 sample_interval
 ---------------
 
_

Patches currently in -mm which might be from ruanjinjie@huawei.com are


