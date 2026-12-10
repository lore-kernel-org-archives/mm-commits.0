Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946213;
	b=r9iN4J50U+AAUc6asW0XHHs8uI56k1effGDTO3xf6+gzY1ClMB3YY0PuUO+N3EK82SoQ
	 E+9fwS3Y1d1kZSwjSDFZ9bxf/Fy/A5beZbmgQoGAOIZhGt5148JrDaF8pf3zKIJ3xHwzC
	 5hazSGpIhEAQNSBdbnjIBriFxPd4SIkcZb+n7GJ4nKar4A9ktgqE9wnP6WD8M8uayxov8
	 3No97q2P+nyExEg99gwHQuWs9n9QWd4k59gy1ActsiGWMsX6we67YcbFCq6s1Jq35p8HJ
	 DVNZROiObQHL63fAK36VJ5UIe0JNdeL0FUwQOwKhEgPmTE2TXmj/hkQSuP3+HbGVfFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946213;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=rTRYzOKAof7vVD1+CoaTZozdR1MXQ6S4ZNNCz1IjLKM=;
	b=ufMsGCamfL5Qa71996JpvzBvs3jp0ZVLJ1Xj6iBmOLFUTc8dTIs06rhaZPP7Cn7drOXR
	 wulwmEu3dypCpLJIq0S0UrW/47yi6+1+szV7xm2viIVvD2uTtrJ+KWjxpvuCLC2CBm4E4
	 qu6EHFI4V+mFO/JdNKLtYdnLBVBTAqas6iCIdhXhU8cZd0qnQbsgIkfBn/p3LpA/nzS1P
	 jY6KJeXL6lcJSe8yzSCn2ZuuDFvwHryUjmdI6OxVmsxpZVCwMHecDPg3ah5iQ+qQ/4afi
	 ZnooPE2ziZziZxOs4M/ByJF1MLr2cZXn3Drvc1i58nGFiOnV6Bu1mNnKPVOvxpdF7aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=h7GBFZH4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDF4606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=h7GBFZH4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68B591F00936;
	Thu, 10 Dec 2026 23:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946213;
	bh=rTRYzOKAof7vVD1+CoaTZozdR1MXQ6S4ZNNCz1IjLKM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=h7GBFZH4T8IDb2cSCubDskc7KTvOdS+fBFMOiqWkkrUh9yOcK5HvEY21+rwACd4zZ
	 nQnRTsWUvG7fFiJu7S7/ml9ncYfpmm23lkDH6OSuK9L2w86KK8zm7jK3CdibL4LtYl
	 pqaXNPMpcPhLyY0pefLjJuOldujatXzLhKLtKXoM=
Date: Thu, 10 Dec 2026 15:43:33 -0800
To: mm-commits@vger.kernel.org,sudipm.mukherjee@gmail.com,blum@kernel.org,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261118181033.666623-3-blum@kernel.org>
References: <20261118181033.666623-3-blum@kernel.org>
Subject: [merged mm-nonmm-stable] parport-use-kstrdup-in-parse_data.patch removed from -mm tree
Message-Id: <20261210234333.68B591F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: parport: use kstrdup() in parse_data()
has been removed from the -mm tree.  Its filename was
     parport-use-kstrdup-in-parse_data.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Thorsten Blum <blum@kernel.org>
Subject: parport: use kstrdup() in parse_data()
Date: Wed, 18 Nov 2026 19:10:34 +0100

strcpy() has been deprecated [1] because it performs no bounds checking on
the destination buffer, which can lead to buffer overflows.

While the current code works correctly, replace kmalloc() and strcpy()
with a single kstrdup() call to simplify the code.

Link: https://patch.msgid.link/20261118181033.666623-3-blum@kernel.org
Link: https://www.kernel.org/doc/html/latest/process/deprecated.html#strcpy [1]
Signed-off-by: Thorsten Blum <blum@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Sudip Mukherjee <sudipm.mukherjee@gmail.com>

 drivers/parport/probe.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/drivers/parport/probe.c~parport-use-kstrdup-in-parse_data
+++ a/drivers/parport/probe.c
@@ -52,7 +52,7 @@ static void pretty_print(struct parport
 
 static void parse_data(struct parport *port, int device, char *str)
 {
-	char *txt = kmalloc(strlen(str)+1, GFP_KERNEL);
+	char *txt = kstrdup(str, GFP_KERNEL);
 	char *p = txt, *q;
 	int guessed_class = PARPORT_CLASS_UNSPEC;
 	struct parport_device_info *info = &port->probe_info[device + 1];
@@ -61,7 +61,6 @@ static void parse_data(struct parport *p
 		pr_warn("%s probe: memory squeeze\n", port->name);
 		return;
 	}
-	strcpy(txt, str);
 	while (p) {
 		char *sep;
 		q = strchr(p, ';');
_

Patches currently in -mm which might be from blum@kernel.org are


