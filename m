Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313618;
	b=EpxQ/JSjlpqdBsXpQ/gua92hWSGbAV18V2A9Hn1kMHaLP19q+RND1lHwGovUmd2pnD4R
	 b8zXvsGwq4RY8L/eHMfYz6bMxQJMCxgV7PFF9hMVM2DkM2gd2AMvK0hYXpXeZst0wbrgt
	 PMS8gFfQ+7LXortk12MS086E9uWSAQUFKtYaE0V6eD81KzZnYQhtmU25kgYtbtTULNKL5
	 V3No6a9hVhmyjCxUS7Vo7X5X7ohXWMEyibRl0/Kr4LZ6jzdGUlxE9Y+3Lxh4lEYwk5lXw
	 lrYi+3wsnYaIQAIKaROvEz4M3mKJ4Kiht1XALATScRrXZ/3eMvGMrLJyj/erBUfPaMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313618;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=xk8Glk0YcMuspaIDT6r8uPh+gKI0yiY0z43WDdLg3II=;
	b=PNkxx8dBePd/spv7eteCFrvYeMlTcfWFcj2pf05Ho0YXqSzvGh8P9D88dJXhtT3rhQ9e
	 WORfyxoHJuz6sZy06UQaPJoHlqJgsIpaATYHEVy8WPnVP+JQo6ZOBg4HJpYkBZuc7p14r
	 hay8p58Gt2f1ojC0pH+olqwxRuCe7X279kZ4DN5tRnLynqkeLnqa0S5fmJ2vKnLML0plx
	 wvxrrTtTdfFqGsRsg9fgF0mXiPh+mpSt6pVtW83jpDb/ysEpHU/bMt8VTy3wAEvUifRJo
	 DyQLB/KeKIuvijJIb4OaVXlp3pyFkiR/uttu7j9vqaJTQ6jHgXIYYAcIpOr9TUcURcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=N8gZXkAT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5FB606A31D
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 05:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=N8gZXkAT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 084AD1F00936;
	Tue, 15 Dec 2026 05:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313618;
	bh=xk8Glk0YcMuspaIDT6r8uPh+gKI0yiY0z43WDdLg3II=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=N8gZXkATkRBpA+JFa5NxDMZZcCq13i/chSWV97Ta3QzWs2Fbb4cDT6e8gFXfcstHi
	 bn1lv0Bzr3YBD48EkJPj5snGhwV1v+1sHbuyr5lamo7k6uum6lBQjbRWejYjDIVHv3
	 mIn4cOJmRZnNMV37kzVZogRav5sHepefEa/tDmp8=
Date: Mon, 14 Dec 2026 21:46:57 -0800
To: mm-commits@vger.kernel.org,kuba@kernel.org,hawk@kernel.org,
	tianyi.gao@linux.dev,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261209144620.23733-1-tianyi.gao@linux.dev>
References: <20261209144620.23733-1-tianyi.gao@linux.dev>
Subject: [merged mm-nonmm-stable] mailmap-add-entry-for-tianyi-gao.patch removed from -mm tree
Message-Id: <20261215054658.084AD1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mailmap: add entry for Tianyi Gao
has been removed from the -mm tree.  Its filename was
     mailmap-add-entry-for-tianyi-gao.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Tianyi Gao <tianyi.gao@linux.dev>
Subject: mailmap: add entry for Tianyi Gao
Date: Wed,  9 Dec 2026 14:46:17 +0000

Map my employer address to my linux.dev address.  I am leaving my current
employer and will use the linux.dev address for kernel work from 18
December 2026, so get_maintainer.pl should pick it instead of the employer
one.

Link: https://patch.msgid.link/20261209144620.23733-1-tianyi.gao@linux.dev
Signed-off-by: Tianyi Gao <tianyi.gao@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Jesper Dangaard Brouer <hawk@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>

 .mailmap |    1 +
 1 file changed, 1 insertion(+)

--- a/.mailmap~mailmap-add-entry-for-tianyi-gao
+++ a/.mailmap
@@ -969,6 +969,7 @@ Thomas Körper <socketcan@esd.eu> <thoma
 Thomas Pedersen <twp@codeaurora.org>
 Thorsten Blum <blum@kernel.org> <thorsten.blum@toblux.com>
 Thorsten Blum <blum@kernel.org> <thorsten.blum@linux.dev>
+Tianyi Gao <tianyi.gao@linux.dev> <tianyi@cloudflare.com>
 Tiezhu Yang <yangtiezhu@loongson.cn> <kernelpatch@126.com>
 Tingwei Zhang <quic_tingwei@quicinc.com> <tingwei@codeaurora.org>
 Tirupathi Reddy <quic_tirupath@quicinc.com> <tirupath@codeaurora.org>
_

Patches currently in -mm which might be from tianyi.gao@linux.dev are


