Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946183;
	b=U23ubb9KXZ2jmVM4u7qlgQE9lZJMzsAHVWS8Ga/kmTHGeACpPkNfwHhoqsw+3xvGacyT
	 7SOQiS0T4Auy3aA/UnSIxcy9seLF5xhK2P48RE4gFAfIqheM2Z53pWCgNhZfdLL4m6fiz
	 39tV1SA5ZXivXJdTHRP8AHo0245jVE4ZdW0mJo+nko0XIK4F4gV8eHoFiWqdYN6MHIk85
	 azasulFgiCjIeH/zgH568P47XjNLgtmDTQ78x6kazgshFZpWE7s9iAqYdfgrSp3DqHJXp
	 NkIS47YfyOSzdfsEeADb7iT6+ISfjo1R+JSZP/N8AEq3ZcxEBorzCwtcRes8PmlGo/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946183;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=aXFswDtLu503GzYB8rRmC9k1v+iBDxmUH+36hOB3h4g=;
	b=MaPGpdZpMxK3qeJqPTaqox5xcgZqPGxvDAdQUDKDCrTWVcGiHtDYglPLw3Tb65yehdO8
	 LfeZ2+J/cVPw8hWy/6/cy92XD/sxCiM/4qj8DOh+gFGY1LAdoDHbI+bjEEORf8zPADBdv
	 Pn9RjQ7lnoKNm5HXCnpXw3jlTQkwcTJ33ZpGgqF3hqwJKsnz0a2rbj0EtBGPNXntHIiPi
	 81m39GImDL+Q5x2iUMaoAefpMV30P8fzP5LacpRyjTQ+ytL61ulqVMyEc2BWCxnFKJK9H
	 9qCtwtsXsNQRYhYvAeoTKM8AQcANjw77JchD08zBsSItVmTMarm8vT97VD3KgXjVM+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fWx6vpGR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1469C606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fWx6vpGR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90E2E1F00936;
	Thu, 10 Dec 2026 23:43:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946182;
	bh=aXFswDtLu503GzYB8rRmC9k1v+iBDxmUH+36hOB3h4g=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=fWx6vpGRnz/R9KhqGXF3JTy77PFCzz50pHmoVwIVmAsnIOyFDAth8lytTgeGJdYsw
	 aoCQiyuCu2HtZtO5Rg/S1ghUHNCGm25YVNchZIBedvQ4m52YE/rBMZsGEuC1xp3EFI
	 H+wm0USAYYFRhFhjS9N4djKNDHmGVl3RAFkChOVI=
Date: Thu, 10 Dec 2026 15:43:02 -0800
To: mm-commits@vger.kernel.org,wfelipe@google.com,ryan.roberts@arm.com,
	rppt@kernel.org,mhiramat@kernel.org,leitao@debian.org,ekffu200098@gmail.com,
	brauner@kernel.org,blum@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261113202321.91770-2-blum@kernel.org>
References: <20261113202321.91770-2-blum@kernel.org>
Subject: [merged mm-nonmm-stable] init-reject-bare-rodata-parameter-before-architecture-parsing.patch removed from -mm tree
Message-Id: <20261210234302.90E2E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: init: reject bare rodata parameter before architecture parsing
has been removed from the -mm tree.  Its filename was
     init-reject-bare-rodata-parameter-before-architecture-parsing.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Thorsten Blum <blum@kernel.org>
Subject: init: reject bare rodata parameter before architecture parsing
Date: Fri, 13 Nov 2026 21:23:19 +0100

When a bare rodata parameter is specified on the kernel command line
without the '=' separator, early parameter parsing passes NULL to
set_debug_rodata().

Current hooks already handle NULL safely.  Reject NULL before calling
arch_parse_debug_rodata() so architecture hooks always receive a non-NULL
string.

Return -EINVAL to report the malformed option instead of falling through
to the existing warning.  Also remove the now-redundant NULL checks from
the "on" and "off" comparisons.

Link: https://patch.msgid.link/20261113202321.91770-2-blum@kernel.org
Signed-off-by: Thorsten Blum <blum@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Breno Leitao <leitao@debian.org>
Cc: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Wilson Felipe Pereira <wfelipe@google.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>

 init/main.c |    7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

--- a/init/main.c~init-reject-bare-rodata-parameter-before-architecture-parsing
+++ a/init/main.c
@@ -1579,12 +1579,15 @@ static inline bool arch_parse_debug_roda
 
 static int __init set_debug_rodata(char *str)
 {
+	if (!str)
+		return -EINVAL;
+
 	if (arch_parse_debug_rodata(str))
 		return 0;
 
-	if (str && !strcmp(str, "on"))
+	if (!strcmp(str, "on"))
 		rodata_enabled = true;
-	else if (str && !strcmp(str, "off"))
+	else if (!strcmp(str, "off"))
 		rodata_enabled = false;
 	else
 		pr_warn("Invalid option string for rodata: '%s'\n", str);
_

Patches currently in -mm which might be from blum@kernel.org are


