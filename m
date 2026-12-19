Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660009;
	b=LjjvpxFLxDMgSmSlknEspegOnY4BOR7W/iFY8ejZgx7IlS7IMK0yXpyzsMVLLjYSvPV2
	 lmsCyipqVh4A41+DfMUnuXHAFG6mLKZf37SACXn658opL9lnWrWidVS4ccFc99PRlZQcO
	 6Bg4lMexNd5eVn05EDywPJMHLv4da+R2o4/c6FdOX1Gew2cml0fpMswAyszURO/jX1jXV
	 2ez5juhNvvRuTSOCnKp8EURcOCnKE0ZtNnUX9lTvQrcF2aWV6BXn1HhSuSZ/D9EQFZcFp
	 Nf0Zr5Y2MGiIpAP0Groum+JJxFUjZlc1WX0EZ71hKNvenSteSx+4SOUcm9OPv5tF2yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660009;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=RqFQAkrcryHIec7Cvb/PuRkb91zmPchtupqYYzMFrQA=;
	b=uDv1dOJH4TjoIMpGiWjDWPNbLpdVms6AxHmbuam3anMI4u6w73+kHbBSH2yEszjMkJJA
	 SJ6mr/EvaCSoa8mmZ2/iRstS8+cqAUWfmRH/m4bncUieCGytKgSLNIwR/HIEBeKiXyMW/
	 hFsWoBnv7Lh9E5nH6Jt8E9KZt+BBMx3EF8AMr6XxTDv1VmlXJ2no/Nh/mNknef25wF1rD
	 SVza0E2OqTuP6LW12PMrrEm5wU7yhYgr8jskYB47WvuLNsxNNCpWSIfsBveZwr+UPsdgS
	 afKJGmalJBxKTaMsJHcFyGcY1ulcNNtsO+M49QI7DU1U7IZj4Kn5Ue8GPt92H+TM1AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UFR6aLA1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A02606A680
	for <mm-commits@vger.kernel.org>; Sat, 19 Dec 2026 06:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=UFR6aLA1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A94C01F000D9;
	Sat, 19 Dec 2026 06:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797660008;
	bh=RqFQAkrcryHIec7Cvb/PuRkb91zmPchtupqYYzMFrQA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=UFR6aLA1n3fG/QykBmPYpK+thh4ASBT8LQT+QlgKmV0q0p0Syyw7oiMphObhw3sP/
	 H49yc2a3F77flkcI5WoKj/kvghn2ysVk6OfewQUsFKFI7yAuijHmU46INYHDcF3vGx
	 x62TaipY6PAbT6S9FeKnsYnML2umee8h0lkkvkkA=
Date: Fri, 18 Dec 2026 22:00:08 -0800
To: mm-commits@vger.kernel.org,mporter@kernel.crashing.org,
	gregkh@linuxfoundation.org,alex.bou9@gmail.com,sashal@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261218164803.3544305-2-sashal@kernel.org>
References: <20261218164803.3544305-2-sashal@kernel.org>
Subject: + rapidio-tsi721_dma-reject-oversized-sg-entries-in-prep.patch added to mm-nonmm-unstable branch
Message-Id: <20261219060008.A94C01F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: rapidio/tsi721_dma: reject oversized SG entries in prep
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     rapidio-tsi721_dma-reject-oversized-sg-entries-in-prep.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/rapidio-tsi721_dma-reject-oversized-sg-entries-in-prep.patch

This patch will later appear in the mm-nonmm-unstable branch at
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
From: Sasha Levin <sashal@kernel.org>
Subject: rapidio/tsi721_dma: reject oversized SG entries in prep
Date: Fri, 18 Dec 2026 11:48:03 -0500

tsi721_submit_sg() fails a descriptor with an SG entry larger than
TSI721_BDMA_MAX_BCOUNT, and tsi721_advance_work() then calls
tsi721_dma_tx_err() with bdma_chan->lock held.  That runs the client
callback, and rio_mport_cdev's dma_xfer_callback() takes the same lock
again in tsi721_tx_status().  A RIO_TRANSFER on a buffer that maps to a
single entry over 64 MiB, such as one in a 1 GiB huge page, deadlocks this
way in tsi721_tx_submit().

Check the entry sizes in tsi721_prep_rio_sg() too, so such a transfer
fails with -EINVAL before it is submitted.

Found with slockdep.

Link: https://patch.msgid.link/20261218164803.3544305-2-sashal@kernel.org
Fixes: e680b672a2b4 ("rapidio/tsi721_dma: fix synchronization issues")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matt Porter <mporter@kernel.crashing.org>
Cc: Alexandre Bounine <alex.bou9@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 drivers/rapidio/devices/tsi721_dma.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

--- a/drivers/rapidio/devices/tsi721_dma.c~rapidio-tsi721_dma-reject-oversized-sg-entries-in-prep
+++ a/drivers/rapidio/devices/tsi721_dma.c
@@ -832,6 +832,8 @@ struct dma_async_tx_descriptor *tsi721_p
 	struct rio_dma_ext *rext = tinfo;
 	enum dma_rtype rtype;
 	struct dma_async_tx_descriptor *txd = NULL;
+	struct scatterlist *sg;
+	unsigned int i;
 
 	if (!sgl || !sg_len) {
 		tsi_err(&dchan->dev->device, "DMAC%d No SG list",
@@ -839,6 +841,15 @@ struct dma_async_tx_descriptor *tsi721_p
 		return ERR_PTR(-EINVAL);
 	}
 
+	for_each_sg(sgl, sg, sg_len, i) {
+		if (sg_dma_len(sg) > TSI721_BDMA_MAX_BCOUNT) {
+			tsi_err(&dchan->dev->device,
+				"DMAC%d SG entry %d is too large",
+				bdma_chan->id, i);
+			return ERR_PTR(-EINVAL);
+		}
+	}
+
 	tsi_debug(DMA, &dchan->dev->device, "DMAC%d %s", bdma_chan->id,
 		  (dir == DMA_DEV_TO_MEM)?"READ":"WRITE");
 
_

Patches currently in -mm which might be from sashal@kernel.org are

rapidio-tsi721_dma-call-terminate_all-callbacks-without-the-channel-lock.patch
rapidio-tsi721_dma-reject-oversized-sg-entries-in-prep.patch

