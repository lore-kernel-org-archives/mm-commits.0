Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660007;
	b=JI4B/L6bG+S/meepWNLst4u5yNcB3zPHxgSO2Jkt3o8SgiizH2hAnhh3OipMQCWJWi4E
	 wTs2/Rdt+a0QxR27zLhZ4W96B++I0UCGwul1KX7Cr52CriLhtYgK2x/zakd+zVgoZUk/d
	 57bBfxQLGPRxVMkPTtosAV7lzT1OHN9FmkwnsvkWvcAoAJy7sdWv87UaNU3OL8gxMjxNX
	 YZMaztRgICHz/RLdht6Xgg3yZ6oRrTD+XI/AruypFpR2e3Ggo7ttb9nV63ghxxIquwL1b
	 MD0H7QSQVWR+WhouqeppG0HJxZNVXG5MIgf3hRiZSMFZuXvJaJ4nxXfmBdWFpR27ZrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660007;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=s713LIYquDTH+w6LKglusvtXfvcNf+Db/aGBto0wQ9U=;
	b=s5FcftN8lxl+aPvopRO9040MflDzi3MdLAXM9AfZW2l4AZMvaEpm69JN3HI9xyXbahgD
	 sN1sQbhtdVARhWov5knguOUdtUYlu5tEC7CxXoAggHbhleGiYRqL1Ux0dT05SbD7klnpY
	 NqAv/SvWax1YAZx9gWVQzroLX18bB6O0NcJi84A18om6sTmQ3r/9YosWK5V3orZKAJLBp
	 qTy0u2t849fZg/wRELEwumDCy/E7dg/ovDB+46L4S9mi/7n+DCjhYxqKfWLiHHyb6ynEU
	 FSAZoIBNcqnXMSQc6MlEs4Qh8pXU2SpFmgDd6+Vup3GKIeWRAN2vX/0nFwFizHyt++g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KCFnEXOD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED59C606A68E
	for <mm-commits@vger.kernel.org>; Sat, 19 Dec 2026 06:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KCFnEXOD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AA801F000DB;
	Sat, 19 Dec 2026 06:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797660006;
	bh=s713LIYquDTH+w6LKglusvtXfvcNf+Db/aGBto0wQ9U=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=KCFnEXODodMqcFN2yfmBGFxx3XPKWw6j5kO3JB0IXXwK7VQOx7ciHpCCs0BQEf/9M
	 s7Pgd26IU7zsCR3bzR7zmO3lWsMKBlJCRnW9bONzdeovNOFxrtdTw8keNOl4+fpf39
	 8AgLpJK0MMCbG2RQuamwzR41nLSDEsFfw0CZ3L9w=
Date: Fri, 18 Dec 2026 22:00:05 -0800
To: mm-commits@vger.kernel.org,mporter@kernel.crashing.org,
	gregkh@linuxfoundation.org,alex.bou9@gmail.com,sashal@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261218164803.3544305-1-sashal@kernel.org>
References: <20261218164803.3544305-1-sashal@kernel.org>
Subject: + rapidio-tsi721_dma-call-terminate_all-callbacks-without-the-channel-lock.patch added to mm-nonmm-unstable branch
Message-Id: <20261219060006.6AA801F000DB@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: rapidio/tsi721_dma: call terminate_all callbacks without the channel lock
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     rapidio-tsi721_dma-call-terminate_all-callbacks-without-the-channel-lock.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/rapidio-tsi721_dma-call-terminate_all-callbacks-without-the-channel-lock.patch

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
Subject: rapidio/tsi721_dma: call terminate_all callbacks without the channel lock
Date: Fri, 18 Dec 2026 11:48:02 -0500

tsi721_terminate_all() calls the callback of each aborted descriptor with
bdma_chan->lock held.  The rio_mport_cdev callback, dma_xfer_callback(),
calls dma_async_is_tx_complete(), which ends up in tsi721_tx_status() and
takes the same lock again, so unbinding the device while a transfer is
outstanding deadlocks.

Collect the descriptors under the lock, run their callbacks after
dropping it, then put them back on the free list. Also clear active_tx
so a later call doesn't pick up the same descriptor again.

Found with slockdep.

Link: https://patch.msgid.link/20261218164803.3544305-1-sashal@kernel.org
Fixes: e680b672a2b4 ("rapidio/tsi721_dma: fix synchronization issues")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matt Porter <mporter@kernel.crashing.org>
Cc: Alexandre Bounine <alex.bou9@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 drivers/rapidio/devices/tsi721_dma.c |   13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

--- a/drivers/rapidio/devices/tsi721_dma.c~rapidio-tsi721_dma-call-terminate_all-callbacks-without-the-channel-lock
+++ a/drivers/rapidio/devices/tsi721_dma.c
@@ -894,7 +894,7 @@ struct dma_async_tx_descriptor *tsi721_p
 static int tsi721_terminate_all(struct dma_chan *dchan)
 {
 	struct tsi721_bdma_chan *bdma_chan = to_tsi721_chan(dchan);
-	struct tsi721_tx_desc *desc, *_d;
+	struct tsi721_tx_desc *desc;
 	LIST_HEAD(list);
 
 	tsi_debug(DMA, &dchan->dev->device, "DMAC%d", bdma_chan->id);
@@ -921,10 +921,17 @@ static int tsi721_terminate_all(struct d
 	if (bdma_chan->active_tx)
 		list_add(&bdma_chan->active_tx->desc_node, &list);
 	list_splice_init(&bdma_chan->queue, &list);
+	bdma_chan->active_tx = NULL;
 
-	list_for_each_entry_safe(desc, _d, &list, desc_node)
-		tsi721_dma_tx_err(bdma_chan, desc);
+	spin_unlock_bh(&bdma_chan->lock);
+
+	list_for_each_entry(desc, &list, desc_node) {
+		if (desc->txd.callback)
+			desc->txd.callback(desc->txd.callback_param);
+	}
 
+	spin_lock_bh(&bdma_chan->lock);
+	list_splice(&list, &bdma_chan->free_list);
 	spin_unlock_bh(&bdma_chan->lock);
 
 	return 0;
_

Patches currently in -mm which might be from sashal@kernel.org are

rapidio-tsi721_dma-call-terminate_all-callbacks-without-the-channel-lock.patch
rapidio-tsi721_dma-reject-oversized-sg-entries-in-prep.patch

