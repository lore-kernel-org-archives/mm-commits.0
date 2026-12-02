Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183455;
	b=b3EcT/ta7LvItqh5AVPCgakNVGJQkzTKO16ej5ZUcDhEwSP70pXMLTJhIlteRQGx7Cw1
	 GZwdECTWAtmuq4PW358WHhaAr3Vz3HGhx63DU3Q4W2Qioiq/BRt5HnPhxJMn65mZqNHe4
	 oui5XhFoaEKM9nmvJE5eIUzyd7zVZIinqZ1arsDZs724QHmU+aiRvIwsaIcorN/S6r+Xp
	 +P+O4WuuDw9M1nl9yx2wiKuwkSF9S6VczfbB6iSzYJMcQYwxFvn7gg5b/hE7Bas8ZhOO0
	 8xlMqQNQud473eG8nEkxL8tG0HuI58VFrohwXCzZc4dgd3I46er53WEm9eIbHWBxgVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183455;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=SNyW8gyErhXiv0RRuZQN9GEbBkJeW18ngDEpKYunVF4=;
	b=fENWI5uFPMkH/ybkO+XQK02+S4EEX4xSMCDmUzy3j6/be/WLaON4yTtDiu8TlYNpxumZ
	 soTou2Jko7If/0QFOZUCA4xmzOtUk5xwRDr48YlxzKpC6NeqolIkv5XuND6i23pYqfSro
	 C4b1UBVZQ7XrUTutwboaXL5nngZypBQ6j45BhB0t0Xgy6RAAWvRyIham/sS+vV4f6Oyd+
	 KaltIEF988GC8iIeNI9P8ymu71BHE6WhjWmWkFol04JaQeym1FyM3PSqCOngN6bnArby+
	 tYuWbdnguzOo1dOMpOW/b73x+3EXXcFLVyxSUakFjdEDflVmXUmisNMm4rKIDqAezJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bLmWWxgi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1446F606A31A
	for <mm-commits@vger.kernel.org>; Wed,  2 Dec 2026 03:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=bLmWWxgi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A9AC1F00896;
	Wed,  2 Dec 2026 03:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796183454;
	bh=SNyW8gyErhXiv0RRuZQN9GEbBkJeW18ngDEpKYunVF4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=bLmWWxgi7b3ahOij5281tW1SoKCyNhPX2B+d6Ybsm/fyWQjWz3EO24igTs5GoPz22
	 hMNP/PtcQx+TcN09xn9TDzG0qHI1DPx7+P1RrIBj3WahK6vIdtbikZi2GpvnqLPHC3
	 h+lJCWZ4Vo/50fIxKACnN+9fRs+KUYjpp7Dqxx0I=
Date: Tue, 01 Dec 2026 19:50:54 -0800
To: mm-commits@vger.kernel.org,radhey.shyam.pandey@amd.com,
	michal.simek@amd.com,jeff.johnson@oss.qualcomm.com,tushar.nimkar@amd.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261118-mailmap-update-v1-1-b7197cd9d19e@amd.com>
References: <20261118-mailmap-update-v1-1-b7197cd9d19e@amd.com>
Subject: [merged mm-nonmm-hotfixes-stable] mailmap-update-email-address-for-tushar-nimkar.patch removed from -mm tree
Message-Id: <20261202035054.8A9AC1F00896@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: .mailmap: update email address for Tushar Nimkar
has been removed from the -mm tree.  Its filename was
     mailmap-update-email-address-for-tushar-nimkar.patch

This patch was dropped because it was merged into the mm-nonmm-hotfixes-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Tushar Nimkar <tushar.nimkar@amd.com>
Subject: .mailmap: update email address for Tushar Nimkar
Date: Wed, 18 Nov 2026 15:43:40 +0530

Map my old Qualcomm email address to my current AMD email address.

Link: https://patch.msgid.link/20261118-mailmap-update-v1-1-b7197cd9d19e@amd.com
Signed-off-by: Tushar Nimkar <tushar.nimkar@amd.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>

 .mailmap |    1 +
 1 file changed, 1 insertion(+)

--- a/.mailmap~mailmap-update-email-address-for-tushar-nimkar
+++ a/.mailmap
@@ -975,6 +975,7 @@ TripleX Chung <xxx.phy@gmail.com> <tripl
 TripleX Chung <xxx.phy@gmail.com> <zhongyu@18mail.cn>
 Tsuneo Yoshioka <Tsuneo.Yoshioka@f-secure.com>
 Tudor Ambarus <tudor.ambarus@linaro.org> <tudor.ambarus@microchip.com>
+Tushar Nimkar <tushar.nimkar@amd.com> <quic_tnimkar@quicinc.com>
 Tvrtko Ursulin <tursulin@ursulin.net> <tvrtko.ursulin@intel.com>
 Tvrtko Ursulin <tursulin@ursulin.net> <tvrtko.ursulin@linux.intel.com>
 Tvrtko Ursulin <tursulin@ursulin.net> <tvrtko.ursulin@sophos.com>
_

Patches currently in -mm which might be from tushar.nimkar@amd.com are


