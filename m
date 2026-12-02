Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244563;
	b=Ys4AhsRtY6+RFGeN5s5Y8YxMXZgRYeicGN2zLvh7ENKxqN62jhtaq6nRhUpgN+SUgzfp
	 TYK4CDfNzgL8hXou9uNXfZXcyTGAEAsoTKHY06F4Fsze0XXqdjnYhrnITlHW4O1fpnxkW
	 2/eqZ8VMtoW/6wGrBkqqE5YykndyYR7b2GZzxZrGdd9s37uc0ZQtxiBpvBgCN7sLkv37V
	 1eCX1GWGAKGT5nc8DgIgskuT8sUxTcifGfVyG0FJGqra95fpZgGyx520rD10iZ4itMC7z
	 pJWk+fjnB1LGAmTl7n0EFkx42yb1LPll7nmcyXpo8TeGXNmtiRe4naUmS2oV1HQJw2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244563;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=45SAD5JzZ6fOFLRcmJ7aLXhg193Ix5y4YcmiAWHw1jk=;
	b=Zt8hLU/ph8c2kjkVR3Fb9kJ/L1oai2IbfkwELBF7S2MKQlevQnF7yfbXpNFcwc7gqkmi
	 KuBDSAfGk3wucFwC2ZohWYvh/EQgeVdScs3JyLD7U7GgB7CuYAuzxKLiuGzkblH9byZnr
	 R9VOtwJYRKX/xjn41nUWOx6IxC+zdl/UEhRZSfolNf7+czrrGRjsev9r6TMHbqyBCgmlf
	 pT9bTsQ7vpFy10TvJqUi34dU+utMtcn8S55ErEcFWGTuxmXOjpzJrfJCkL/WTBnkHPn+w
	 HdEJZXmUZC+OHT1tZ8DJFj9nnamp482Jj8kZXh0xl8sjQdo0dGDBmXopsHnLh7jPwbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zagsm9Ft;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA2A606A322
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 20:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zagsm9Ft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDF131F00893;
	Wed,  2 Dec 2026 20:49:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796244563;
	bh=45SAD5JzZ6fOFLRcmJ7aLXhg193Ix5y4YcmiAWHw1jk=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=zagsm9FtdplzLfazucEN8LqmchpYuvTyVnAKZjtXEn6RtAviKlniONwybjcRtOxQH
	 V28GwxrhwlDyn5poaR+aX+tcMYTEvvJ4r5SwVYFMVKxrfA6D5+Kv1RAnbds5UUWy1h
	 YQ49DetRmtsUvCukSb12FJu/2VObMrMJeShfpEV0=
Date: Wed, 02 Dec 2026 12:49:22 -0800
To: mm-commits@vger.kernel.org,mporter@kernel.crashing.org,error27@gmail.com,
	alex.bou9@gmail.com,haoxiang_li2024@163.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261202132857.158019-1-haoxiang_li2024@163.com>
References: <20261202132857.158019-1-haoxiang_li2024@163.com>
Subject: + rapidio-tsi721-disable-msi-msi-x-on-master-port-setup-failure.patch added to mm-nonmm-unstable branch
Message-Id: <20261202204922.EDF131F00893@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: rapidio: tsi721: disable MSI/MSI-X on master port setup failure
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     rapidio-tsi721-disable-msi-msi-x-on-master-port-setup-failure.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/rapidio-tsi721-disable-msi-msi-x-on-master-port-setup-failure.patch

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
From: Haoxiang Li <haoxiang_li2024@163.com>
Subject: rapidio: tsi721: disable MSI/MSI-X on master port setup failure
Date: Wed,  2 Dec 2026 21:28:57 +0800

tsi721_setup_mport() enables MSI-X or MSI before tsi721_request_irq().  If
any subsequent operation fails, the allocated interrupt vectors are not
released.  This leaks interrupt resources and leaves MSI-X or MSI enabled,
which can prevent subsequent probe attempts from enabling either interrupt
mode.  Disable MSI-X or MSI on error path.

Link: https://patch.msgid.link/20261202132857.158019-1-haoxiang_li2024@163.com
Fixes: 9eaa3d9bb2c4 ("rapidio/tsi721: add DMA engine support")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matt Porter <mporter@kernel.crashing.org>
Cc: Alexandre Bounine <alex.bou9@gmail.com>
Cc: Dan Carpenter <error27@gmail.com>

 drivers/rapidio/devices/tsi721.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/drivers/rapidio/devices/tsi721.c~rapidio-tsi721-disable-msi-msi-x-on-master-port-setup-failure
+++ a/drivers/rapidio/devices/tsi721.c
@@ -2737,7 +2737,7 @@ static int tsi721_setup_mport(struct tsi
 	if (err) {
 		tsi_err(&pdev->dev, "Unable to get PCI IRQ %02X (err=0x%x)",
 			pdev->irq, err);
-		return err;
+		goto err_disable_msi;
 	}
 
 #ifdef CONFIG_RAPIDIO_DMA_ENGINE
@@ -2767,6 +2767,11 @@ static int tsi721_setup_mport(struct tsi
 
 err_exit:
 	tsi721_free_irq(priv);
+err_disable_msi:
+	if (priv->flags & TSI721_USING_MSIX)
+		pci_disable_msix(pdev);
+	else if (priv->flags & TSI721_USING_MSI)
+		pci_disable_msi(pdev);
 	return err;
 }
 
_

Patches currently in -mm which might be from haoxiang_li2024@163.com are

rapidio-tsi721-disable-msi-msi-x-on-master-port-setup-failure.patch

