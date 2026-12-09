Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837000;
	b=5Kc72Yq6xWZMARN0Z2fRZ6JOusVJs0qOyL27v/YyALZuJKGird4QwTjg7Cvr6V+SaTzQ
	 Ky5YMnp5qpq6z8THvXhEbx6UosKiiWcPeC9AInNNdePnZPlvHype4KxtfJMCKo1HMObWl
	 5BuuBTTrcpJYutStHrr09RcL6re1tULl4lUmAt6RBXnHR+8FaozGmp82dOAz3F41tISwP
	 giH8uujHDYjyyCy570GZvsZJW6BNnY8AN9wU84fdwD/fZOmAGsA7RjGtcvMi1ea0OglKP
	 8JytnpLowt+Qs6Oe1u6Uw63pIoBuBFtKADJI+kXH78A31DIHuiJFE6Jtr5JMaDO1ICA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837000;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=zamQJ8ylhvNw2K8NOOV6+wv1WPSpQ1itiP2oaW3uwVg=;
	b=F6HaCKXZy4uEBjmYI6rH9FUtBdK4lN0DssgvitkbspgC67kkgCI+edhO3i77g5JLgubu
	 /csrW0OsaHzvIL+PBOFvznL/hNndBH1ty7YApnXpeKJqbAFI4rZ6SmSbwxMDOwproTUVb
	 phKroy7ZpcgLhXhHAzVT5rQwTBUV2yTDkDZVw+0/P4Awkei099FbIiZL9zng53LphElC2
	 DXczX95kCo2xhc30LmPsFJ58fn0RXLdoofrBqgRck9eoCAMP6R9+LaA6NPtOHQCEFl2gT
	 9d+Pg9DiL08okrgj1tu8cEv6s4eUXgXWT+/K8yci6xwWbcj6z0HskKs7TXsGs+y5zWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MzGCq+16;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74DE606A330
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=MzGCq+16
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 824971F00936;
	Wed,  9 Dec 2026 17:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837000;
	bh=zamQJ8ylhvNw2K8NOOV6+wv1WPSpQ1itiP2oaW3uwVg=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=MzGCq+16f1kAdA7P4w1wEZRGhjBQ9OJRD4OjMQH6DZ/RVYYDKTiQFVPtETGglS9Dy
	 dKXV6lJbGUmLYfjUM6Wal8tU9fyNKXLab25NZ4CljkWiZZQl2FbugXNuLLEn6iEYFc
	 yb95GRmlXDfVG/DFXlbtrtqf7g7YHUXucWqG1AiE=
Date: Wed, 09 Dec 2026 09:23:20 -0800
To: mm-commits@vger.kernel.org,vkoul@kernel.org,mporter@kernel.crashing.org,
	error27@gmail.com,alex.bou9@gmail.com,Frank.Li@nxp.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261105170511.1262005-1-Frank.Li@oss.nxp.com>
References: <20261105170511.1262005-1-Frank.Li@oss.nxp.com>
Subject: [merged mm-nonmm-stable] rapidio-tsi721-include-dmaengine-private-header.patch removed from -mm tree
Message-Id: <20261209172320.824971F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: rapidio/tsi721: include dmaengine private header
has been removed from the -mm tree.  Its filename was
     rapidio-tsi721-include-dmaengine-private-header.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Frank Li <Frank.Li@nxp.com>
Subject: rapidio/tsi721: include dmaengine private header
Date: Thu,  5 Nov 2026 12:05:08 -0500

tsi721 is a DMA engine provider and already includes the provider API
header through tsi721_dma.c.  However, it also accesses internal DMA
engine data structures that are declared in dmaengine.h.

Include the DMA engine private header directly, matching the existing
usage in tsi721_dma.c.

No functional change intended.  Prepare to make struct dma_device private
to the DMA engine provider.

Link: https://patch.msgid.link/20261105170511.1262005-1-Frank.Li@oss.nxp.com
Signed-off-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matt Porter <mporter@kernel.crashing.org>
Cc: Alexandre Bounine <alex.bou9@gmail.com>
Cc: Dan Carpenter <error27@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>

 drivers/rapidio/devices/tsi721.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/rapidio/devices/tsi721.c~rapidio-tsi721-include-dmaengine-private-header
+++ a/drivers/rapidio/devices/tsi721.c
@@ -21,6 +21,7 @@
 #include <linux/kfifo.h>
 #include <linux/delay.h>
 
+#include "../../dma/dmaengine.h"
 #include "tsi721.h"
 
 #ifdef DEBUG
_

Patches currently in -mm which might be from Frank.Li@nxp.com are


