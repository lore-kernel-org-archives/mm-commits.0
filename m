Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442863;
	b=bC1DBaBK0ghfl8S50YE20HtPahYE3YIAFty7NBcgnCXeYxXjUbfS/kWwFj6lJjcOkzxW
	 O5ACdMgRYyg1iT+sCe4QIL2F7i0cvVhhaXniL0eXhc8X7HNuAAdqZom9i+07xGhI2+DSf
	 fJVE2/+NtqMdxhK0nShUI/5agA/x82l250XySxyYn6WUGAkEQxQnb6KLxZc37jrgc1V7J
	 HYFCjZIF9DtqM7gi9EwwhUGTMk4HZ9ty8OhmveyjrOBZXUJlP6qG80OEJ6kcXq3X6yLFg
	 qHcJuPoWa2vGkEFWrV6Z5YXMYddG1mLTfPmX7m6fyZxMJ7acG/RPTwP0pvgcexkXolQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442863;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=IuOCWuajwDFAhUxNl6KWFVXCFkaEwGdM1g3MouDNffo=;
	b=Q2gXHwFyXOc7M0nTS27QRTPed8u8q5w59dAo0EkVNfiaZsGM71d2Pk2L9p7JrOuEcsAd
	 LjQpXzR1CnsxNpZWORgrvqg9CG8KAG9krRzSlfUSxb+DYZ7mFVXaqxmUaBXSNYfvy7JXh
	 tb40tuoPCqFeHbzj6ebVhtj4VxslE0f6zcTaRNiu2IK8B1Nacnq0JeOXv2QR7LWib7CvC
	 MXVsRjLsNqO/Dld0Iex+WWbWXp4m3POrK0kIHqbDXNPpIKCkt9C0I8Kty7zt024hXfUG1
	 USyJlx9qPZfseYDc9Z5SVkTFCHQuX9nPRTP93/kxT0ZlGfE4ZwCXQmBIEyWHPd7y7yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="oN3ueJH/";
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62641606A684;
	Mon, 28 Dec 2026 07:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62641606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oN3ueJH/
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798442852; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=IuOCWuajwDFAhUxNl6KWFVXCFkaEwGdM1g3MouDNffo=;
	b=oN3ueJH/vWzh4XbhulZoxxRSLFwz7kTshNRnG2xw2pd5ReZrPC/h06F9K0CkMbVeVosX+8odBzfCTckrt2fNnJq4/tdYblu9EgehC6Yxf3bNQRF2ZlBtkHxSASz82c+BubFnJPqcBG2Ff3meFPUbpnEy0X2t/8GK4Zhaz6zrgTc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XIrgoAD_1798442851;
Received: from 30.221.145.232(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XIrgoAD_1798442851 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 15:27:31 +0800
Message-ID: <79c38486-0412-4916-8145-58af13c85d32@linux.alibaba.com>
Date: Mon, 28 Dec 2026 15:27:30 +0800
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
Subject: Re: + jbd2-guard-j_sb_buffer-in-jbd2_journal_update_sb_errno.patch
 added to mm-nonmm-hotfixes-unstable branch
To: Andrew Morton <akpm@linux-foundation.org>
Cc: mm-commits@vger.kernel.org, tytso@mit.edu, stable@vger.kernel.org,
 mark@fasheh.com, jlbec@evilplan.org, jack@suse.cz, huk23@m.fudan.edu.cn,
 heming.zhao@suse.com
References: <20261219024256.504843-1-joseph.qi@linux.alibaba.com>
 <20261228025539.259371F000DA@smtp.kernel.org>
 <40994dc2-a774-4818-a390-c4ce62ab160d@linux.alibaba.com>
 <20261227221240.785ba960e344c1f02b19cf80@linux-foundation.org>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261227221240.785ba960e344c1f02b19cf80@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/28/26 2:12 PM, Andrew Morton wrote:
> On Mon, 28 Dec 2026 11:05:25 +0800 Joseph Qi <joseph.qi@linux.alibaba.com> wrote:
> 
>> Hi,
>>
>> This is updated with v2:
>> https://lore.kernel.org/linux-ext4/20261219072958.1277992-1-joseph.qi@linux.alibaba.com/
>>
>> And I see you've already picked into -mm tree. So we can drop this version.
> 
> I'm all confused.  What I merged is the same as v2, except it has Jan's
> r-b and Kun's tested-by?
> 
> So what did v2 actually alter?
> 

v2 changed the Fixes tag pinted out by Sashiko.
And also fixed the return value once the crash is gone.

Thanks,
Joseph
