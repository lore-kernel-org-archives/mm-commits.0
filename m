Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183453;
	b=VR3w10f3I4w4w+tNbQU9Rq8B3S3fQaGGMOzkMDE0pz6wC2vdbd2PZB7bdGdpDdjePyJ6
	 JtdjcnkOzgt3PrzAi8cvTR6EEvt5fNcO+2EpIi2RAaRBAfp8/g6ujgXT5RjcORKycFga8
	 DwBLrD/pps2HDNGgdYqJYMCo99mwd7gC5jny01hGFyH6/yDoAMJ/rf51B1h/naVlLToD9
	 wC2s5jDNbWjwdo4X8Vuz4I9J+E9dB/I3UuVW/U32e5gZI5Zrk6MOmVYKzFTzuMcc9rbi1
	 NJ0DiGEd7nRazqLDLVEPDt63hegNB2VGO97OILRbB7rx8S8LfLmTok6mz6JEn0mneNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183453;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=BkbNB4l+vGhbHubS81FOinZDYRhl5/Eb2LESSPpNEZ0=;
	b=kc8ECDJI7PNVvBQX7jofAC+ubhTGQWA1r74kxEiyDNxh1UEaGRxkPGTOIiCNdMa7u3T4
	 zPw6HKufMEJPpkRTQ4eM2yvCGsFKjx52100hT+IWUwsE/Ni8OC9P152nux0SplpMGSg+5
	 FgTMHxBHir4+07Im6wq1LC2cL/n0SSgwW005dTX27ysHvHRqoxuFXQbJdkpVEZbb2JcyE
	 SQcqO5a+VYO8sXVaTerOFpUi3s+Odd5djCAEtAcDCehQoAbI/3iMx0STpXy78C7zk1RPy
	 HFsv91khQ+T65jBUSNTc4WxxpxtmdcY0zNNxclmtqyDhg4AaMIqdY5q2KYEhRXKlvTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=QFWmZB0g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95506606A31A
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 03:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=QFWmZB0g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C9141F000C1;
	Wed,  2 Dec 2026 03:50:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796183453;
	bh=BkbNB4l+vGhbHubS81FOinZDYRhl5/Eb2LESSPpNEZ0=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=QFWmZB0gu4YI4xKcPXR4AZfd92R9lI4U/XkdXRI6CM4RhY+nhv2QXvonCsusmH/18
	 Dsz1ri16Wsu/XSg/UyFoDutNwR0FHzKpMVoVVxE0lO+3eIFdJhSl3dcMQ25Q/EZePZ
	 3lYC871WqaO1KGoJHcseoE6LW9pAPpEWi7ZvKv0M=
Date: Tue, 01 Dec 2026 19:50:52 -0800
To: mm-commits@vger.kernel.org,kuba@kernel.org,jeff.johnson@oss.qualcomm.com,
	cel@kernel.org,alex@sverdlin.org,mukesh.savaliya@oss.qualcomm.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261118130150.2877850-1-mukesh.savaliya@oss.qualcomm.com>
References: <20261118130150.2877850-1-mukesh.savaliya@oss.qualcomm.com>
Subject: [merged mm-nonmm-hotfixes-stable] mailmap-update-email-address-for-mukesh-savaliya.patch removed from -mm tree
Message-Id: <20261202035053.0C9141F000C1@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: .mailmap: update email address for Mukesh Savaliya
has been removed from the -mm tree.  Its filename was
     mailmap-update-email-address-for-mukesh-savaliya.patch

This patch was dropped because it was merged into the mm-nonmm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Subject: .mailmap: update email address for Mukesh Savaliya
Date: Wed, 18 Nov 2026 18:31:50 +0530

Map my old Qualcomm email addresses to my current oss.qualcomm.com address.

Link: https://patch.msgid.link/20261118130150.2877850-1-mukesh.savaliya@oss.qualcomm.com
Signed-off-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: Alexander Sverdlin <alex@sverdlin.org>
Cc: Chuck Lever <cel@kernel.org>

 .mailmap |    2 ++
 1 file changed, 2 insertions(+)

--- a/.mailmap~mailmap-update-email-address-for-mukesh-savaliya
+++ a/.mailmap
@@ -697,6 +697,8 @@ Morten Welinder <welinder@darter.rentec.
 Morten Welinder <welinder@troll.com>
 Muhammad Usama Anjum <usama.anjum@arm.com> <usama.anjum@collabora.com>
 Mukesh Ojha <quic_mojha@quicinc.com> <mojha@codeaurora.org>
+Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com> <msavaliy@codeaurora.org>
+Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com> <quic_msavaliy@quicinc.com>
 Muna Sinada <quic_msinada@quicinc.com> <msinada@codeaurora.org>
 Murali Nalajala <quic_mnalajal@quicinc.com> <mnalajal@codeaurora.org>
 Mythri P K <mythripk@ti.com>
_

Patches currently in -mm which might be from mukesh.savaliya@oss.qualcomm.com are


