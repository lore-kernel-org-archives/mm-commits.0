Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065530;
	b=t1oG9hSEsCYTc7Cp9z6xZ4xoFwKq+88Mrkl7psilTV1RJiX38FmZTCQf/UFq9uQVjDEE
	 cD10TurLIrbfamDm2MmNKE+NG3OWCm0IKMQyeg/rFOUfrAi9UZDGdODgUkIiU6CTBtjPl
	 xu6HaHGiPP2Rp7wy60y+MwkH2g5MNRiCIj3kStEEdt+o0KQKzG3y3FuT41YzBtWeVzaen
	 CQ3bM2fJoNWsjW/C9ObqxpK41QHjzimqkG8npCl2o3VYrQ00hmWQ/oNpbiwHjMQZ0FcQx
	 iQor2ghai91WFFIEoVVaX5y20CXFucjxmpFPDWmHU1mTQNpxSjx6/G4/tCHGnlwCGTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065530;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=08LcN1Dq22pwYa/S+loK7iL1K+oCJ077dH/4FjbUqwQ=;
	b=pmTMALHey6G4S4U0ApJN9SA5a1FFe3pAeKgg4QaxPJCTlqNAG/f9zSpH20GTT46bjV7h
	 lR+LDICmKyo6Yz1yba+442vMT+LSLYGmM88jWJvZ1TIdJhnsv0tn/ME4xsYoCt1rzZZow
	 F+0Vt+BXrMQWfFPjYnOfL1IO5cClHeWCnb6XsMHMXXYnXA+88JpCjgJI5h3r++oHpx6vd
	 9ml1bCLbcDtLhu9vf/5Fs2e0XhnuFLaRCwPK/QGKJ8ED4kOFudrSNPkmrt9l+HV83FRM0
	 b2lBYCm9r8aQ9Im6WXES5YoLU+n/RKu85+B9b/MIEmRnlP1AjEwZIt6RH445f3qujcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hzIy+z04;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D99C606A329
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hzIy+z04
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C30941F00936;
	Sat, 12 Dec 2026 08:52:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065529;
	bh=08LcN1Dq22pwYa/S+loK7iL1K+oCJ077dH/4FjbUqwQ=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=hzIy+z04JCAvz4T7QyfQmmvNFZ0JhtLodSMVt1pvXiYdz6NOu8W8KRBiNHk+ragIf
	 8d7WMdwvrryEaXJcMuEILhLjeTlI7dFpHFcxCWwP1VIvOJxqjUZrJiZBpgodcvjewE
	 GQmsjUQGD7/QoA3xm8lXE7lPUpge3q/riYNav6c0=
Date: Sat, 12 Dec 2026 00:52:09 -0800
To: mm-commits@vger.kernel.org,zhen.ni@easystack.cn,vbabka@kernel.org,
	skhan@linuxfoundation.org,rppt@kernel.org,rdunlap@infradead.org,
	mhocko@suse.com,liam@infradead.org,kernel-dev@igalia.com,david@kernel.org,
	corbet@lwn.net,mfo@igalia.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261126-page_owner_filter_shell-v1-1-cbbcff2fcb08@igalia.com>
References: <20261126-page_owner_filter_shell-v1-1-cbbcff2fcb08@igalia.com>
Subject: [merged mm-stable] mm-page_owner-document-shell-usage-of-page_owner-filters.patch removed from -mm tree
Message-Id: <20261212085209.C30941F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/page_owner: document shell usage of page_owner filters
has been removed from the -mm tree.  Its filename was
     mm-page_owner-document-shell-usage-of-page_owner-filters.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Mauricio Faria de Oliveira <mfo@igalia.com>
Subject: mm/page_owner: document shell usage of page_owner filters
Date: Thu, 26 Nov 2026 13:40:02 -0300

Document how to use page_owner filters directly from the shell, without
relying on the page_owner_filter tool, with an example.

Link: https://patch.msgid.link/20261126-page_owner_filter_shell-v1-1-cbbcff2fcb08@igalia.com
Signed-off-by: Mauricio Faria de Oliveira <mfo@igalia.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Zhen Ni <zhen.ni@easystack.cn>
Cc: <kernel-dev@igalia.com>

 Documentation/mm/page_owner.rst |   18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

--- a/Documentation/mm/page_owner.rst~mm-page_owner-document-shell-usage-of-page_owner-filters
+++ a/Documentation/mm/page_owner.rst
@@ -343,3 +343,21 @@ terminals you can run different filters
 
 	# Terminal 2: Filter node 1 (runs concurrently)
 	./page_owner_filter -n 1 > node1_output.txt
+
+The shell can also be used instead of the page_owner_filter tool, as long as the
+same file descriptor is used to write filter commands then read filtered output.
+For example, using file descriptor 3::
+
+	# Open file in read-write mode
+	exec 3<>/sys/kernel/debug/page_owner
+
+	# Write filter command(s)
+	echo 'mode=handle' >&3
+	# (and/or)
+	echo 'nid=0' >&3
+
+	# Read filtered output
+	cat <&3 >output.txt
+
+	# Close file
+	exec 3>&-
_

Patches currently in -mm which might be from mfo@igalia.com are


