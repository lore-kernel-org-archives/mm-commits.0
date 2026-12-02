Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183457;
	b=dsz7/MNII0Siyn0lavBHbk/E5DfDo59I3iFiwTVJwCUn2AG4yVImJJmWoHrKUZbxBJtu
	 Ubi3QZoW4YThTPOirMuO1rOghAw2bol8yaQ2KFMsY3+w5pySzREisapYBd1SvaAHBXf16
	 5vqbEwXq/J0/YWZ05Kg1WQYiUafHKNhHbfa4ReXHJWAkIQFB4Nf7iwUQE6bc5AIg2KG40
	 xbRzcuDNLBONoajeFPBW0zOQuMUiPEZKQ6scCsDHi/KmJ/OdUkOektTc8JEG1P+oON+0S
	 FDhjqm7L0ud+ov2F4gQX7n1vZ4jcnOSK2LMEDuZjZ3du9dbr5Lke0RB+T0F1JYwWIug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183457;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=mZXGfkvioehiYxtyAvfufjhiKXqvDsZtU7YRT4LLZMU=;
	b=G0rgH9Mf5+N7JZxFwOoW6MFYQsLU1wN/NHsr8lFaq8C0l4PMtwRvP8Cgugf/I9bhkBXI
	 S77LMGtBCqNV3qo5qOetDpt2fk+dHPHoCcjBnL7m4H9VpQpM1WedUpe0/SLSTZbN0X3s3
	 NRpQ4MCa9IWDPmtVkDdKXRRB22piJx9yyNLCjRsUeWjl+FPmACCqfq6wlQVJETV8E7q3h
	 fIF+nqk9c506lEyMFX9/0Ysm7ug1vDN2qX51T7mRHJbVBuPRx0JtMl+SWvoLfzlX6ZQPb
	 RNW1A1FW4vDHcQDr+cqYtDkN+SHoLZsfSibezFlOo6iGESXFe6toB8ZW95DlCaVGTPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VM4plowm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6714B606A31A
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 03:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VM4plowm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 161231F00893;
	Wed,  2 Dec 2026 03:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796183457;
	bh=mZXGfkvioehiYxtyAvfufjhiKXqvDsZtU7YRT4LLZMU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=VM4plowmUQOcXhS2B/FdGByyuluP8BVd7prsRtugcXgQy9vEoHEU4ajkwPrUfnJvJ
	 LOodsN4EOcgvxVb9IzA7Av7eNu9E4EgDUWgCJ4VKApPI48995F/jckHJQ8Z5bUth0j
	 8CSsSklGga3xtEjd3FxwKrMcDlLPF8nrffWUxfr4=
Date: Tue, 01 Dec 2026 19:50:56 -0800
To: mm-commits@vger.kernel.org,dram+linux@dram.page,wangruikang@iscas.ac.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261120-update-email-v1-1-b7e080827c7c@iscas.ac.cn>
References: <20261120-update-email-v1-1-b7e080827c7c@iscas.ac.cn>
Subject: [merged mm-nonmm-hotfixes-stable] mailmap-update-vivian-wangs-email-address.patch removed from -mm tree
Message-Id: <20261202035057.161231F00893@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mailmap: update Vivian Wang's email address
has been removed from the -mm tree.  Its filename was
     mailmap-update-vivian-wangs-email-address.patch

This patch was dropped because it was merged into the mm-nonmm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Vivian Wang <wangruikang@iscas.ac.cn>
Subject: mailmap: update Vivian Wang's email address
Date: Fri, 20 Nov 2026 16:47:44 +0800

I am leaving ISCAS in December of 2026.  Redirect future mail to my
personal address.

Link: https://patch.msgid.link/20261120-update-email-v1-1-b7e080827c7c@iscas.ac.cn
Signed-off-by: Vivian Wang <wangruikang@iscas.ac.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Vivian Wang <dram+linux@dram.page>

 .mailmap |    1 +
 1 file changed, 1 insertion(+)

--- a/.mailmap~mailmap-update-vivian-wangs-email-address
+++ a/.mailmap
@@ -1021,6 +1021,7 @@ Viresh Kumar <vireshk@kernel.org> <vires
 Viresh Kumar <viresh.kumar@linaro.org> <viresh.kumar@linaro.com>
 Vishnu Dasa <vishnu.dasa@broadcom.com> <vdasa@vmware.com>
 Vivek Aknurwar <quic_viveka@quicinc.com> <viveka@codeaurora.org>
+Vivian Wang <dram+linux@dram.page> <wangruikang@iscas.ac.cn>
 Vivien Didelot <vivien.didelot@gmail.com> <vivien.didelot@savoirfairelinux.com>
 Vlad Dogaru <ddvlad@gmail.com> <vlad.dogaru@intel.com>
 Vladimir Davydov <vdavydov.dev@gmail.com> <vdavydov@parallels.com>
_

Patches currently in -mm which might be from wangruikang@iscas.ac.cn are


