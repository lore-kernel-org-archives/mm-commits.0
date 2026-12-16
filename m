Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381613;
	b=kgA4gcI935ntb7zCxNowLBzPSZBPgyDiucmoVe0YDRByp3RzjffxxRUqYWC8Jgpn/9At
	 AGbstCi2W9l6jvPFX3ffaujEewilbvuRizfYlWwRjI386Q0ZCz+lhQnpFLdAI3mkPgXn+
	 OzF5gt7R1DM/a3fjzmrzgQ3Z03lcXxaiLPWbr4T969M9SwjqYvRa7wdfb3sghjY1IyIwY
	 Q7UOhAbc48BSIvJwK2P751MGRrC7e8oLgxK4eJnW6KwfgYJF3ALvS+klR69XpahxWUeh0
	 cdVyqRSnFsF8upnDkKuocx+IMO2LfgaZZAbqvxK7/A3hnHToQAEcfOG+kUBe1Gw1eEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381613;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=cpgT3srrUIOscDLE8iccUTFrknAZYjNqcXYLmDawyUo=;
	b=0fRRqw5xBysGuMaxyyDoaBA5h6fGCMKD0WU7BujBJzJ9VJW9nAOKMJrqZ8eTA7jlft50
	 ywkf3TVqnX6YGh+Ar3UXqRLs0SlCh4veZSINd2ZlPksdwTfC3uDB/RH3fOT6ZqW0ikUzH
	 MDO3Vq/Car3gAriJ2cS0MjJUHP0YrlmEVxjq+BQsRteWV8NPWfPPA1AkOetF/vmgAp/jk
	 o0ppMTmWolmcTQWDR5VGLr3MDKe7QlcPAQ2mA/Y4gWD+fuGMn65f5qRAncTobnQqZT2lv
	 R4ywFNKcItDhCjZFACGf5dbeRPLf9RJ6B1UlnofLIsOmlBgHDn12N6NOGR+2kxEcuww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iXvrpCIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D75A606A31D
	for <mm-commits@vger.kernel.org>; Wed, 16 Dec 2026 00:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iXvrpCIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 388741F00936;
	Wed, 16 Dec 2026 00:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797381613;
	bh=cpgT3srrUIOscDLE8iccUTFrknAZYjNqcXYLmDawyUo=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=iXvrpCItUVsY7BbLfTJcwAUczOlC4hVI8az2sY3bzJfwc/UO5OLaoBlSMjCv3JIJV
	 yHd1gVEypWZnb2HbcJcihRpWSjvAFCN376oMzTAyfolWOyjJkTaonjX1D/O/drxyGv
	 v8SLhp2m292CuJJ7bYd442HqzrjxvNOdPInHIGms=
Date: Tue, 15 Dec 2026 16:40:12 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,rppt@kernel.org,
	mhocko@suse.com,liam@infradead.org,david@kernel.org,ahuang12@lenovo.com,
	adrianhuang0701@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261214021320.315-1-adrianhuang0701@gmail.com>
References: <20261214021320.315-1-adrianhuang0701@gmail.com>
Subject: [merged mm-stable] mm-early_ioremap-remove-unnecessary-kern_warning.patch removed from -mm tree
Message-Id: <20261216004013.388741F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/early_ioremap: remove unnecessary KERN_WARNING
has been removed from the -mm tree.  Its filename was
     mm-early_ioremap-remove-unnecessary-kern_warning.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: "Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>
Subject: mm/early_ioremap: remove unnecessary KERN_WARNING
Date: Mon, 14 Dec 2026 10:13:20 +0800

WARN() already handles the warning log level, so explicitly specifying
KERN_WARNING is unnecessary.

Remove the redundant KERN_WARNING argument.

Link: https://patch.msgid.link/20261214021320.315-1-adrianhuang0701@gmail.com
Signed-off-by: Adrian Huang (Lenovo) <adrianhuang0701@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Adrian Huang <ahuang12@lenovo.com>

 mm/early_ioremap.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/early_ioremap.c~mm-early_ioremap-remove-unnecessary-kern_warning
+++ a/mm/early_ioremap.c
@@ -99,7 +99,7 @@ static int __init check_early_ioremap_le
 		if (prev_map[i])
 			count++;
 
-	if (WARN(count, KERN_WARNING
+	if (WARN(count,
 		 "Debug warning: early ioremap leak of %d areas detected.\n"
 		 "please boot with early_ioremap_debug and report the dmesg.\n",
 		 count))
_

Patches currently in -mm which might be from adrianhuang0701@gmail.com are


