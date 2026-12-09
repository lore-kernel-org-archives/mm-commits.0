Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836970;
	b=ddMcwePyPwbyDLmHh4Cz/5oBuzxwt56JhLxjreDjZYhygJbV6aCSp+fEINcKN2CdsOFJ
	 9s5TA0/YqYZobtS1qmB07uURKPbQTnNZC6X1BV9KP9hQ+hSJsrE1/xG5jGwwfX1+QuS3n
	 VI2INP2ixMvWxA2AOGE7QSpRGtbNnAXJdMY+Wzfsh71qWghgjAxRtV3ZEvlriew+a6PiM
	 BHKADDo2tb3eTeuyppgRYAtatHlIkvEBUFSTHAT8NbVYbVSXA62kPW9BibDbfEJ48hY40
	 oEm8lAfm58nQhOLNBAr7gvXGvP4uDZeMmkbU5BEdDH3dcPA1MPm+iPIx0mj8wfKuVog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836970;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=0q2mf4cbzAtq64WQzaNoUq86NHx9ckVYnozjYulM1FE=;
	b=fiBdhUVXxuRwLQprpq9Eyj/0lBgHFnupUerX6+kYrj9kBQfyuC74aLhNJA3+laJ97FbU
	 yzMVdgtPO7H78K0+PkAwr7PeW1wpC6lL0ZOROy7wJmZCveKn6CFUA+TzY4h9qVVak426D
	 U5HIjAkLw9VUs39c5xyHL86f7FYDLSjR6eilCMumT1eDzwQuAUVo1kID5SPwWRGKini/4
	 4yvvWWOVQITkFguy98B7tXLjExI2gTrVSJGldqZq1y2VtyJny7S0f0XyKeDnESgj2Zs00
	 qLHoSh/lcY06c41wQInfaxrl0fltk91WqUz/Hb7XKZlOjUh23595pXnIszX58xr8ANA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=soQCFz9I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B801606A335;
	Wed,  9 Dec 2026 17:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=soQCFz9I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 695631F0092B;
	Wed,  9 Dec 2026 17:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796836969;
	bh=0q2mf4cbzAtq64WQzaNoUq86NHx9ckVYnozjYulM1FE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=soQCFz9Ihqcz1YU1x68odM+cbD68I20JKUsuVw50IFAkqYNp/DqExBg2oyAogmvTS
	 4iHIh7kKOxP/5pl7k/d5JLcnaYWjLMBZ+ZW/xZgkmgim+cAV29mbuAQ/Qt+6d0Xb22
	 L1okTdhLaBAL36jDatCwGdhJ064iv6F6wAfE4Yfk=
Date: Wed, 09 Dec 2026 09:22:48 -0800
To: mm-commits@vger.kernel.org,stable@vger.kernel.org,
	manfred@colorfullife.com,dave@stgolabs.net,1075151112@qq.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <tencent_0D48FFD2E604EA5FED532748CCAAD5139905@qq.com>
References: <tencent_0D48FFD2E604EA5FED532748CCAAD5139905@qq.com>
Subject: [merged mm-nonmm-stable] ipc-mqueue-reject-negative-queues_max-values.patch removed from -mm tree
Message-Id: <20261209172249.695631F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: ipc: mqueue: reject negative queues_max values
has been removed from the -mm tree.  Its filename was
     ipc-mqueue-reject-negative-queues_max-values.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Yingjie Wang <1075151112@qq.com>
Subject: ipc: mqueue: reject negative queues_max values
Date: Wed, 26 Aug 2026 14:10:40 +0800

fs.mqueue.queues_max is documented as the maximum number of POSIX message
queues.  Its sysctl entry uses proc_dointvec, but its backing field,
ipc_namespace::mq_queues_max, is unsigned int.

Consequently, writing -1 is accepted and reads back as -1, while the
stored bit pattern is UINT_MAX.  The admission check in do_mq_open() then
permits an effectively unbounded number of queues for callers without
CAP_SYS_RESOURCE, rather than enforcing the configured maximum.

Use proc_dointvec_minmax with a zero lower bound.  This rejects negative
input while retaining the previously accepted nonnegative signed-int
range, including zero.

The issue was reproduced on 6.12.80 and 6.12.105.  With queues_max=1, an
unprivileged workload could create one of three requested queues and the
rest failed with ENOSPC.  With queues_max=-1, all three creations
succeeded.  After this change, writing -1 fails with EINVAL, and the
finite and zero-value controls retain their prior behavior.

Link: https://patch.msgid.link/tencent_0D48FFD2E604EA5FED532748CCAAD5139905@qq.com
Fixes: bdc8e5f85f9a ("namespaces: mqueue namespace: adapt sysctl")
Signed-off-by: Yingjie Wang <1075151112@qq.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Manfred Spraul <manfred@colorfullife.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>
Cc: <stable@vger.kernel.org>

 ipc/mq_sysctl.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/ipc/mq_sysctl.c~ipc-mqueue-reject-negative-queues_max-values
+++ a/ipc/mq_sysctl.c
@@ -26,7 +26,8 @@ static const struct ctl_table mq_sysctls
 		.data		= &init_ipc_ns.mq_queues_max,
 		.maxlen		= sizeof(int),
 		.mode		= 0644,
-		.proc_handler	= proc_dointvec,
+		.proc_handler	= proc_dointvec_minmax,
+		.extra1		= SYSCTL_ZERO,
 	},
 	{
 		.procname	= "msg_max",
_

Patches currently in -mm which might be from 1075151112@qq.com are


