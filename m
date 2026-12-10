Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946266;
	b=JWgIdNG0ohllYMvlpQpoScM525t4u3W04f6yDf64aFpmP31XIDvFbaDyeD7/gvj/qzf6
	 6qpfASSV8mKOx3Bsw8wcZ09nEOgIORkGTm/nMlfWFPcE7D1L9T3fm974oH3IkypEY+4OU
	 PcuA9cq9tJOmbXicQIhqK5eC9KCQpb1tau/aKCDl6kbV0OxqYkbFnn61CmG3drZNMhwJP
	 gk0Dd3RuF4XwyDfrZGjY++oD4TlXvPAC96YRFFHK218AQIdhuvggTwTGE/QuHPP3OcDtP
	 nlTgFJNrDtcHIBRbJO9y3EG1lTezrl3GLNP45zFaShYc1E702iN7/HakkPRVjcxWE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946266;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=SHp4R8fqNOkvTSdq5PFAF/s7JoxPI63Cg06nFaGndOE=;
	b=ekkZihJVZVGoS7yvv8uazRQOjkqcED5XbEHmWW3HQ37cIYSBTRojHBrY+iiip3yrgmU1
	 Mi7KrJY2UdP9BEdHASSKCgjgfAotDDwRPDBalJ0Bb5jEhOJaAuYFQHZvcRrhtYjd05kpJ
	 tp8FGLBY235unZJV6H1U6TqmEhvIL5jX63IgcUvu1098Hxux1D//vCXb4bpCf23nuI9ZL
	 f2V7PPJi6FGHwdeyHjcamhnSypJlseWj8d6D7HSQ6dXjqqxLHCVuCnRKZNi0cyOa0eMXq
	 S3nXYCTdXLog75R6V4fwemorJgim2hyV3w+OuxKp7aRLCB0rlfgA2HY32L4QCjZW97w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=x95fzSl4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6EF606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=x95fzSl4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76891F00936;
	Thu, 10 Dec 2026 23:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946265;
	bh=SHp4R8fqNOkvTSdq5PFAF/s7JoxPI63Cg06nFaGndOE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=x95fzSl4WOaPsROI9Pu8oSImTX1Kph00R4VqPBd6r6Hg3Gf62wDbkBEaXvQTLDvte
	 BheQPF3w6E2uUghTIzkdFQ9G4TGlvOWSk25iXZ+sQ7kHH0jX4r1hDt0laqfUBCE4u+
	 ASYRqyhRwktz1fMH6X2u/p3ndsjwfG6ZpySpWR8w=
Date: Thu, 10 Dec 2026 15:44:25 -0800
To: mm-commits@vger.kernel.org,mporter@kernel.crashing.org,error27@gmail.com,
	alex.bou9@gmail.com,haoxiang_li2024@163.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261202132857.158019-1-haoxiang_li2024@163.com>
References: <20261202132857.158019-1-haoxiang_li2024@163.com>
Subject: [merged mm-nonmm-stable] rapidio-tsi721-disable-msi-msi-x-on-master-port-setup-failure.patch removed from -mm tree
Message-Id: <20261210234425.B76891F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: rapidio: tsi721: disable MSI/MSI-X on master port setup failure
has been removed from the -mm tree.  Its filename was
     rapidio-tsi721-disable-msi-msi-x-on-master-port-setup-failure.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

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


