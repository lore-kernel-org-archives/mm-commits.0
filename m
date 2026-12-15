Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313639;
	b=vD+Y7+CXD4KcNiDvr9GL1WVIF7I4w6fYF+pVU5iKmSON/ecYCuJIPS558NyqPpgWNIdN
	 YFDr01lnBcp09npCHD7mXp45QOm6J8MkPzermAjecDgtoyYAhsr2n7UOmypKAPkHJnC6A
	 OrlWLsRRkpLMrWrGJbpjxnieb/ztDd3D2z+6R6nf0blZEU1aLE/sGnseq6lLTqiauwi2+
	 l/EE/bNUH4ToXELgx77bT/LRyMz3C5N+7UahPGw+GStegyKsiETmAxTNPmfHDP281MAe2
	 +VvzrUtCGIyz6nEhh1a5YzKvL3t2ls1AMg8fvf5rCxF4GLmDs2rmbbRCFFmbzp6uMEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313639;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=7oEx7LDSWF++ZReC1BWeihsMT6OvZqkmv2TEoG04ZTo=;
	b=eaIO8zZPL54fUpH3gZrKS6SrR3dN7MttbRgsoxNBtQ354z805B5h51pLBPNA4trXzQxr
	 +/A0QDa6075yAsYb1Ns4GZaJ5BJCtqO1vGu19Le3RchE1M/6/PPFWwC1eA8OhvvGdZxoR
	 s6ybwuhmzqhrh69nsNlDtaD2N+2B6bC4Ugt4xSDCw2gAa5b66B/oQ7nA1gDSFaQjthScI
	 CMyVz9sYXzKwVJLzhEqD1TewsTa26mT4eRzqtFmsEzYQoKshHDikyNbV91gxc6H9/MIDd
	 DnbQy4qr8dUc91o0JwKDSgJsxx10tRFcud4Vz2j6O3yUmuapJgEbbpApn0805y5CVkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=eglTXqIw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8625D606A31D
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 05:47:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=eglTXqIw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E5351F00936;
	Tue, 15 Dec 2026 05:47:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797313639;
	bh=7oEx7LDSWF++ZReC1BWeihsMT6OvZqkmv2TEoG04ZTo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=eglTXqIw8fP7MrblxwX1MwKQtOn3ttwUFQKuxPD97+k+5z6VlT1x6cinifAy+QHUU
	 p1kBWhap4Vd5HRC7RBPGp92Ks/0Uq6C/b/OhiUTBUpuhiY5y3GUUkl91ciRMPFr+YK
	 gb32RaXanSJJQeaQdt4FhBarrAPF8Qw0zIFE/pCg=
Date: Mon, 14 Dec 2026 21:47:18 -0800
To: mm-commits@vger.kernel.org,javier.carrasco.cruz@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261213-mailmap_entry-v1-1-96703f197c63@gmail.com>
References: <20261213-mailmap_entry-v1-1-96703f197c63@gmail.com>
Subject: [merged mm-nonmm-stable] mailmap-add-entry-for-javier-carrasco.patch removed from -mm tree
Message-Id: <20261215054719.4E5351F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mailmap: add entry for Javier Carrasco
has been removed from the -mm tree.  Its filename was
     mailmap-add-entry-for-javier-carrasco.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Javier Carrasco <javier.carrasco.cruz@gmail.com>
Subject: mailmap: add entry for Javier Carrasco
Date: Sun, 13 Dec 2026 21:24:33 +0100

The email address javier.carrasco@wolfvision.net no longer exists.  Map it
to my current address.

Link: https://patch.msgid.link/20261213-mailmap_entry-v1-1-96703f197c63@gmail.com
Signed-off-by: Javier Carrasco <javier.carrasco.cruz@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

 .mailmap |    1 +
 1 file changed, 1 insertion(+)

--- a/.mailmap~mailmap-add-entry-for-javier-carrasco
+++ a/.mailmap
@@ -434,6 +434,7 @@ Jason Wang <jasowangio@gmail.com> <jasow
 Jason Xing <kerneljasonxing@gmail.com>  <kernelxing@tencent.com>
 <javier@osg.samsung.com> <javier.martinez@collabora.co.uk>
 Javi Merino <javi.merino@kernel.org> <javi.merino@arm.com>
+Javier Carrasco <javier.carrasco.cruz@gmail.com> <javier.carrasco@wolfvision.net>
 Jayachandran C <c.jayachandran@gmail.com> <jayachandranc@netlogicmicro.com>
 Jayachandran C <c.jayachandran@gmail.com> <jchandra@broadcom.com>
 Jayachandran C <c.jayachandran@gmail.com> <jchandra@digeo.com>
_

Patches currently in -mm which might be from javier.carrasco.cruz@gmail.com are


