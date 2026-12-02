Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183462;
	b=QTMn+Gadc3Yyzj94FzsUCObvTcagI+1jsQZdHFvSOM40hxDOHF12J7iTOz8lhbLiTWJs
	 C0faRrZCYjXszyarZUhSCU7VCL5Hq4icPTKo257ZoM2hrGZuEJXG2GCZ9G7Raz76N5LS+
	 4FX6KD96/yN6DQ2r5SrF+zKinhLnbqN/6eb1XsG3ab1OTmprGKLD61iD4yv1hYV9E5Syv
	 KyUWF8wYs25TndFVi9OwKJj1k/VMWtKmHpVP7v/kYBD/xPvaj0pXoAwMONcQo0k8yHmwl
	 xKWWr/gpqRc1hY7r/H58wgTpZUvYQeznHiLPhfk1T+Y7c7LCgXTR24ZAerpOrng9xOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183462;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=5q+dsTtQkOB0G3jF6jOtNcZVpjknt1MBDvnP/lAbtww=;
	b=LrAealA7/t6UVpWscdqz1hQU7IpibX6gvvUA3dClmiQXZusTuNtSGe2qFioD04Qo5q+O
	 37kX9nFcBjj/plriGRTa59IEwiY4bGQAqvKXZxKpuDoXWpR2spmOWnbhXj6M2nRiCO0Pj
	 N261K96GXHAqxrFGnt6r1Ed2J+2Y6nX8To5BVLLmscOndyGBMM8IhFbJtIqe3Z2jhQPTt
	 Imc3wkTMgw8TAFzle5cMRqgUIPo4nVQADAMZPvQ2HlsuKGEBurlVgYCgj8CyqSt8CU7Ye
	 IHbqpk1N0p9HuLVmJr5yjE0SKcfAz7+GASJeIuD54joyP/UV/19jGIowuCgAesHVL9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qcTykJ62;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5F3606A323
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 03:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=qcTykJ62
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4606F1F00896;
	Wed,  2 Dec 2026 03:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796183462;
	bh=5q+dsTtQkOB0G3jF6jOtNcZVpjknt1MBDvnP/lAbtww=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=qcTykJ62z4lFYYdOkr3k2N6+irUk5+cQxFq4uCaaNiXu63XxLV/1NcIpJFYBgOeFl
	 C7bn12a4ArJLgoXqsfrU647Z8EbaAX+Zzgwn4dHfVYgI80UanJxxN/Q5jfPykYJhoo
	 XMy5RFt/jt6hajrLy4qY14lSCT+H8EjCqWOb9R3s=
Date: Tue, 01 Dec 2026 19:51:01 -0800
To: mm-commits@vger.kernel.org,quic_afilipov@quicinc.com,afilipov@mm-sol.com,
	afilipov@codeaurora.org,atanas.filipov@oss.qualcomm.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201114340.1709916-1-atanas.filipov@oss.qualcomm.com>
References: <20261201114340.1709916-1-atanas.filipov@oss.qualcomm.com>
Subject: [merged mm-nonmm-hotfixes-stable] mailmap-add-entries-for-atanas-filipov.patch removed from -mm tree
Message-Id: <20261202035102.4606F1F00896@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mailmap: add entries for Atanas Filipov
has been removed from the -mm tree.  Its filename was
     mailmap-add-entries-for-atanas-filipov.patch

This patch was dropped because it was merged into the mm-nonmm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: mailmap: add entries for Atanas Filipov
Date: Tue,  1 Dec 2026 13:43:40 +0200

Map the old afilipov@codeaurora.org, afilipov@mm-sol.com and
quic_afilipov@quicinc.com addresses to the current
atanas.filipov@oss.qualcomm.com address, so that tools like
get_maintainer.pl use the current address.

Link: https://patch.msgid.link/20261201114340.1709916-1-atanas.filipov@oss.qualcomm.com
Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: <afilipov@codeaurora.org>
Cc: <afilipov@mm-sol.com>
Cc: Atanas Filipov <quic_afilipov@quicinc.com>

 .mailmap |    3 +++
 1 file changed, 3 insertions(+)

--- a/.mailmap~mailmap-add-entries-for-atanas-filipov
+++ a/.mailmap
@@ -132,6 +132,9 @@ Asahi Lina <lina+kernel@asahilina.net> <
 Ashok Raj Nagarajan <quic_arnagara@quicinc.com> <arnagara@codeaurora.org>
 Ashwin Chaugule <quic_ashwinc@quicinc.com> <ashwinc@codeaurora.org>
 Asutosh Das <quic_asutoshd@quicinc.com> <asutoshd@codeaurora.org>
+Atanas Filipov <atanas.filipov@oss.qualcomm.com> <afilipov@codeaurora.org>
+Atanas Filipov <atanas.filipov@oss.qualcomm.com> <afilipov@mm-sol.com>
+Atanas Filipov <atanas.filipov@oss.qualcomm.com> <quic_afilipov@quicinc.com>
 Atish Patra <atish.patra@linux.dev> <atishp@atishpatra.org>
 Atish Patra <atish.patra@linux.dev> <atish.patra@wdc.com>
 Avaneesh Kumar Dwivedi <quic_akdwived@quicinc.com> <akdwived@codeaurora.org>
_

Patches currently in -mm which might be from atanas.filipov@oss.qualcomm.com are


