Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885857;
	b=eQf5wde6vHRTEHlpDQ0g3qs0w7cVoZs7X2y0HczBrk8eUQHg2c9PrQynY3ipPcJhKT5i
	 wJAF5oS1kY5BXsWV20rqObw4DWkR6tl6iaxPJFSBzFQuyo6soCQXpvRXIXGiMe3hWVD8g
	 OLe8Xr5/8L6OsqEdtdQQuTVDe3nSC0+UrkJKLNpqP3ipl7PjMUydsy1BSQN03BLgjJNgD
	 2/ogZnNVT67s/TrCsTlC0MYqHXtCwK77hkQ6sMAh5R0aamwB6s3aLyymyMetN5w3sOvbu
	 N0O51Ipvk9G20nB1483RGRLVVTittoApPAkE9MURGbFcbQ/+ouxhuBtH/sg5BLR5S4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885857;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 CC:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=4hXMfcMN9/tsOjcTyK9iXYITfZW5G/u30HhLGcbMI/c=;
	b=Hx1K5qpQGho1xCIR+KFpaI4w+88N1ojfqgsZQBaOv1iRbQXjXFcW+tvpRg6CURJxQkFQ
	 FQkn2M4FLl/QqDAqa9LZIdq8Ddj6i0hrNoPKy3ILAORed7Xj/2PELJrzyLCutfoHzZQdy
	 jSU3itvwOXDXGF8LQfLPawt6Lr9v2pqoDOl5OvbrHG2rI7NuynhGUwQ0wN0434PnJmO6I
	 vA7mRMrxxXTqINCdpuxaSwzTZQy4/UdP0uNLVoBvylqIp9j01dOOYCwsvSlaYDrwpbeGr
	 E28/yOoBX3e+/+HohGx0sp+wTB1LcAOrXHhegNNk5cpWQ1nAj3ZuGLeALPaHcvupVGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=b4Wx8pjR;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDB9606A329
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 06:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDB9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=b4Wx8pjR
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=4hXMfcMN9/tsOjcTyK9iXYITfZW5G/u30HhLGcbMI/c=;
	b=b4Wx8pjRPHDTwxGpknBIQZIjSVGwT7bFq9esuzM+0szybeoSLpbtP+uC89rNNcepgzSDGupEv
	aVfBcQAN5NrK8KyQTqx7dKav2szXAi9lcyNr/EK1k6kTFgILo49+MX7Xi6dMm+Y+x/Q8SFoxAo2
	E2q59BODHiK2BNiV+caFNeQ=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jlNlK3vCZzRhWC;
	Thu, 10 Dec 2026 14:55:57 +0800 (CST)
Received: from whupemk100004.china.huawei.com (unknown [7.152.185.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 0537840572;
	Thu, 10 Dec 2026 14:57:27 +0800 (CST)
Received: from [10.173.98.82] (10.173.98.82) by whupemk100004.china.huawei.com
 (7.152.185.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 14:57:24 +0800
Message-ID: <eb76138b-1ae8-442a-918a-05c724baaa3a@huawei.com>
Date: Thu, 10 Dec 2026 14:57:24 +0800
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [folded-merged]
 selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup-fix.pat
 ch removed from -mm tree
To: Andrew Morton <akpm@linux-foundation.org>
References: <20261208002340.D932E1F00A12@smtp.kernel.org>
Content-Language: en-US
CC: <mm-commits@vger.kernel.org>, <vgoyal@redhat.com>, <vbabka@kernel.org>,
	<usama.anjum@arm.com>, <stefanha@redhat.com>, <shuah@kernel.org>,
	<rppt@kernel.org>, <nao.horiguchi@gmail.com>, <miklos@szeredi.hu>,
	<mhocko@suse.com>, <lylin1023@gmail.com>, <liam@infradead.org>,
	<konishi.ryusuke@gmail.com>, <gmaglione@redhat.com>, <eperezma@redhat.com>,
	<david@kernel.org>, <amir73il@gmail.com>
From: Miaohe Lin <linmiaohe@huawei.com>
In-Reply-To: <20261208002340.D932E1F00A12@smtp.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk100004.china.huawei.com (7.152.185.74)

On 12/8/2026 8:23 AM, Andrew Morton wrote:
> 
> The quilt patch titled
>      Subject: selftests/mm/memory-failure: clean up page-cache files after failed assertions
> has been removed from the -mm tree.  Its filename was
>      selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup-fix.patch
> 
> This patch was dropped because it was folded into selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup.patch
> 
> ------------------------------------------------------
> From: Andrew Morton <akpm@linux-foundation.org>
> Subject: selftests/mm/memory-failure: clean up page-cache files after failed assertions
> Date: Sun, 29 Nov 2026 00:06:39 -0800
> 
> An assertion failure in either page-cache test skips its normal unlink.
> The dirty test can also leave a poisoned folio in the file, so teardown's
> unpoison_memory() fails and the next test reuses that file.
> 
> Truncate the dirty file while it is still linked, then remove both test
> files in fixture teardown.  After a successful test these calls have no
> effect because the files have already been removed.
> 
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/patchset/1c93b263b19d4465899bb81efd62bcb3.1@linux-foundation.org?part=4
> Cc: Kurt Lin <lylin1023@gmail.com>
> Cc: Shuah Khan <shuah@kernel.org>
> Cc: Muhammad Usama Anjum <usama.anjum@arm.com>
> 
>  tools/testing/selftests/mm/memory-failure.c |    3 +++
>  1 file changed, 3 insertions(+)
> 
> --- a/tools/testing/selftests/mm/memory-failure.c~selftest-mm-memory-failure-keep-page-cache-files-linked-until-cleanup-fix
> +++ a/tools/testing/selftests/mm/memory-failure.c
> @@ -221,6 +221,9 @@ static void cleanup(struct __test_metada
>  
>  FIXTURE_TEARDOWN(memory_failure)
>  {
> +	truncate("./dirty-page-cache-test-file", 0);
> +	unlink("./clean-page-cache-test-file");
> +	unlink("./dirty-page-cache-test-file");

Would it be better to check if the file exists before unlinking it? Anyway, this patch looks good to me.

Thanks Andrew.
.

