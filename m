Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837004;
	b=ZUKufEyUkRd/v258k/acXyujr6f/ALf17msbqfo5G4UVbiTnkIkHtPY+13Y1MXcNrD0+
	 UsX4VPcwnW0XlMZB5Fz+yNT/0UeiNeJKduNsOE4ttshY2x/o6hcOm7iA3yKwKeQaIyQQ5
	 hlBoFvpe8NbAPatUkqaQhkE0/TNOVgsRNrZPsyVOn/gYsofnJMavcqxqIdkCf3dIKy1xF
	 IFrjyc5GICdpPvX/RkAAIAA/FqhkqjUlCzNOQplAQyasV4F1ko9VJF6DJS7wDSAduLBDZ
	 fDEqhpsh+yaScK2NmQ2tIazPObW1FshEf0mNYF94XVD2UkxIUOShlW03NKtA3WbAMGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837004;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=FRSMc2oFExjJmF/ZJL6oE9yiTxfZZALX//TuU/Wt/M4=;
	b=ZJyVmyOB5gUbeRiDaxUof3EQD6TILU1Zmoo0BTIZL6B6QesWmMjemq3LYCSCSSCiN3NU
	 6E/9zTkEnA5+otLeHzE0muZHDpz1gOd5TEhtkdBCFeg5ipfUqTD8RkfCtmpkBYwDtyTT0
	 lcZ+qfoGLB49gI6QKZ+wVNRWkFYw+JBwODxwYCeeY/OUct00lOsJ55VgiwEGM50EDfaG8
	 7M9Zu0MPhz8TsWx1UNYkxx7KpQ5il/jm2qlJnZJa11OR4IhZ5bUbBZHYqeJ/8yT9UcQnh
	 LSepWi6ifNXRdD8/fmJbgsEYcSiqFIScenY9EhnloRgYUkT0CqiiaHTWsj3ku2xeP/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mEUjBurP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6EE2606A338
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 17:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mEUjBurP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F6CF1F00936;
	Wed,  9 Dec 2026 17:23:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796837004;
	bh=FRSMc2oFExjJmF/ZJL6oE9yiTxfZZALX//TuU/Wt/M4=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=mEUjBurPBgSGnGyiK3mrYqwk3MTrja+Af6NMKDTAl2/3tMrg4LHeasp7G7AfYNGLv
	 /zfg0ddAth/Om4gPtUFZGW9j0R/bezQlfPLU0eKsVaBu7Mn/amN10Wi1JsfVpLs+Di
	 ZdE7BNl3xndeXevPzUXPy4NRcw7Gl+pWalTWGKQ8=
Date: Wed, 09 Dec 2026 09:23:24 -0800
To: mm-commits@vger.kernel.org,joe@perches.com,apw@canonical.com,
	ptosi@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261107-checkpatch-file_path_changes-v1-1-8b11814560d8@google.com>
References: <20261107-checkpatch-file_path_changes-v1-1-8b11814560d8@google.com>
Subject: [merged mm-nonmm-stable] checkpatch-fix-bad-file_path_changes-on-headers.patch removed from -mm tree
Message-Id: <20261209172324.6F6CF1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: checkpatch: fix bad FILE_PATH_CHANGES on headers
has been removed from the -mm tree.  Its filename was
     checkpatch-fix-bad-file_path_changes-on-headers.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Pierre-Clément Tosi <ptosi@google.com>
Subject: checkpatch: fix bad FILE_PATH_CHANGES on headers
Date: Sat, 07 Nov 2026 16:02:36 +0100

The FILE_PATH_CHANGES warning ("added, moved or deleted file(s), does
MAINTAINERS need updating?") added by commit 13f1937ef339 ("checkpatch:
emit a warning on file add/move/delete") was guarded by !$in_commit_log so
that commit message lines would not be mistaken for diffstat or diff
header lines.

However, it was still evaluated on the initial email header lines
($in_header_lines == 1) such that a title using the rename notation e.g.

    Subject: [PATCH] foo: rework bar_{get=>set}_baz()

triggers a false-positive warning. Furthermore, that same (wrong) code
path sets $is_patch prematurely.

Instead, only test for FILE_PATH_CHANGES when !$in_header_lines.

Link: https://patch.msgid.link/20261107-checkpatch-file_path_changes-v1-1-8b11814560d8@google.com
Fixes: 13f1937ef339 ("checkpatch: emit a warning on file add/move/delete")
Signed-off-by: Pierre-Clément Tosi <ptosi@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Joe Perches <joe@perches.com>
Cc: Andy Whitcroft <apw@canonical.com>

 scripts/checkpatch.pl |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/scripts/checkpatch.pl~checkpatch-fix-bad-file_path_changes-on-headers
+++ a/scripts/checkpatch.pl
@@ -3486,7 +3486,7 @@ sub process {
 		}
 
 # Check for added, moved or deleted files
-		if (!$reported_maintainer_file && !$in_commit_log &&
+		if (!$reported_maintainer_file && !$in_commit_log && !$in_header_lines &&
 		    ($line =~ /^(?:new|deleted) file mode\s*\d+\s*$/ ||
 		     $line =~ /^rename (?:from|to) [\w\/\.\-]+\s*$/ ||
 		     ($line =~ /\{\s*([\w\/\.\-]*)\s*\=\>\s*([\w\/\.\-]*)\s*\}/ &&
_

Patches currently in -mm which might be from ptosi@google.com are


