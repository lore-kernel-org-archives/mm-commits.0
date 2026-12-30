Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661872;
	b=ISoWxcmhmqXFvAhda8+NI/Ntxtg3OmhJGEkPpLphOktHIYesvAEc1SrRj39a9P0pXo7k
	 FqaSlDHwUUS2hY4hFdtkG+g1lakP/juOCTLasNOrzRlldXjkhPNjs02Lf8g/jB3tTJhA2
	 SQ0oc8iwiUaqyrDyqs0cTjPOTjoCWoOwZRk0en6ePjOBu2NoSR0Pp49TD+ipdEMzrVyur
	 es2bnKnzh2JDYt/Qp8NDDMxYCTj2f5fCUBat+jAlNi41uUqkvSIE6CRbJmaHe9mi/QzFE
	 B1gcoAAMciCbS9iHsSH5Gs1678PBIcxBeNmfThjPdfmOmdHt3NNDxXEt9IJ3yZksf+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661872;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=F/a1upVfl5Yvxn0/A0kygxgBq49+OX/E+H1uwWGKVZE=;
	b=QZx355MdPIqeSJF86ViYVCd8YihZhnIDZ+cnVqUngMccY8R/EjVNt3IAwRlm+TkWgOL6
	 fiPE2uCi4U8CrdbcSZc92YIqSB53I2FDvAhPz+vY9NVh8excKrHXMwqJmfcuHIUfGfy/N
	 GInjpYijUve72rpgdesWJAuRx+Zg2wsstMdIemhtXT/PxL6DFo3aT9oGQDa30dwqDE0c1
	 AeBJFSHJ37WDqLyuzFF8kGYP25LYHEEXiTKeF0z5unpIW2V5ZcTerJRiexb2s449gire9
	 hZy9d4BfVY0bxb/HxItm8naBTXkiq4lE2KVvDJwSh+HGGikPpMJ4aJRopg4yki9UPPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zi5Rcx3i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2229E606A31F
	for <mm-commits@vger.kernel.org>; Wed, 30 Dec 2026 20:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zi5Rcx3i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACDBB1F000DA;
	Wed, 30 Dec 2026 20:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798661871;
	bh=F/a1upVfl5Yvxn0/A0kygxgBq49+OX/E+H1uwWGKVZE=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=zi5Rcx3i2aS2GwYgDUWRWB8A0Zeup+LaNTOU0PPdgsYn45IXAciyP6qrdLr/CF4SH
	 J393x/QNi3zEonFwzJ6JZTmhNCbWiqJVictPiixRlLWMTv7eobqUTJG/RbOK0CFyqp
	 eOq4qgB3De6aYXHFHbTZKNSz/l/Rb/ah9l0bUUSw=
Date: Wed, 30 Dec 2026 12:17:51 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,shuah@kernel.org,
	saileshnandanavanam@gmail.com,lienze@kylinos.cn,jm5905938@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124153021.90142-4-sj@kernel.org>
References: <20261124153021.90142-4-sj@kernel.org>
Subject: [merged damon.git] selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds.patch removed from -mm tree
Message-Id: <20261230201751.ACDBB1F000DA@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/damon/damos_quota: skip the last sample when counting exceeds
has been removed from the -mm tree.  Its filename was
     selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds.patch

This patch was dropped because it was merged into damon.git

------------------------------------------------------
From: Aveline Noir <jm5905938@gmail.com>
Subject: selftests/damon/damos_quota: skip the last sample when counting exceeds
Date: Tue, 24 Nov 2026 07:30:19 -0800

damos_quota.py expects qt_exceeds to be increased for every sample whose
tried_bytes equals the quota.  The kernel increases it only when the next
quota window starts, so the last full window may still be pending when
the workload exits.  The test then fails with an expected count one
higher than the actual one, e.g., 15 < 16.

Do not count the last sample.  Also drop the sorting of the samples, so
that the last one is the latest.

Link: https://patch.msgid.link/20261124153021.90142-4-sj@kernel.org
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Sailesh Nandanavanam <saileshnandanavanam@gmail.com>
Cc: Enze Li <lienze@kylinos.cn>

 tools/testing/selftests/damon/damos_quota.py |    7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

--- a/tools/testing/selftests/damon/damos_quota.py~selftests-damon-damos_quota-skip-the-last-sample-when-counting-exceeds
+++ a/tools/testing/selftests/damon/damos_quota.py
@@ -53,15 +53,16 @@ def main():
         wss_collected.append(scheme.tried_bytes)
         nr_quota_exceeds = scheme.stats.qt_exceeds
 
-    wss_collected.sort()
     nr_expected_quota_exceeds = 0
-    for wss in wss_collected:
+    for idx, wss in enumerate(wss_collected):
         if wss > sz_quota:
             print('quota is not kept: %s > %s' % (wss, sz_quota))
             print('collected samples are as below')
             print('\n'.join(['%d' % wss for wss in wss_collected]))
             exit(1)
-        if wss == sz_quota:
+        # qt_exceeds is updated when the next quota window starts, so skip
+        # the last sample, whose window may still be pending.
+        if wss == sz_quota and idx < len(wss_collected) - 1:
             nr_expected_quota_exceeds += 1
 
     if nr_quota_exceeds < nr_expected_quota_exceeds:
_

Patches currently in -mm which might be from jm5905938@gmail.com are


