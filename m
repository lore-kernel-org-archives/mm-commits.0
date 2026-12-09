Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794942;
	b=qTlkJgEDQgwYatCaRqZZ4dk5R62YiBfoFa//aztn0Tyk3xpNO7bNgYZ7EbtySC5SFeMm
	 FILibi99k065QLaW+2ppUIm9UrGQjKyNnRwvtbz7fLlcH+NbttB76rbf4truhSnkTlIsp
	 YRHhdmZ/t7wAoibTeqCFeqlalp14d4y+05FR+YlH8xts0+amVEyFoqSRhAAc3FMugCiL0
	 9ER8+bCJs2H9i2QyU2g2hLCeaspHivPZTAlzegjoo5RZP45z7D5lCzPvVSQcK/VT6VLdk
	 9R0zn+OhbqcKQNw6x4KROK3U6akL5mxsHpWvqwFQO7FiTWbyzTbXzLbzNqisxnz0cuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794942;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=hPnKnCe9ANo3K08+NVmaHvx5qYqzxauqhjKbIkFj78g=;
	b=ng+TToq1pg9IjxyOWo3OAcEZNpLm2oXu0HSRj2bP/U5UqCSHFMYSCpn76ZghZS9LoVn8
	 mAEwiKTiOT2SOThjjJlPhjEcLygmjNKgpGXpVrQqGziQdaAI4lIwFfUcnDhcxy0z7ibfM
	 K6nLhKrJNd77J8+s9nZeDD1BcslNP9tN09j/0Hn2atbf4N81wpqDKqD7MGCY6DprDzfFa
	 9H85XKPto8gVT0zQfCnBtPchSEVekeziYXGaphw9C80sGiku0Jp7cHVgBB9/J+NAmM+Kc
	 axgBcnH1JMZADpprDSJcsMF+HqR3aRYgymzOfEMZGevx5GNnhie9dULRiMyTFCO7UYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=g47bywJl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D490606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=g47bywJl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27A941F00936;
	Wed,  9 Dec 2026 05:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794942;
	bh=hPnKnCe9ANo3K08+NVmaHvx5qYqzxauqhjKbIkFj78g=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=g47bywJlMtFAL3kbflTKeREB57cG41heFqf9JCbLt/8mGAnVLGQxfJZf5YB+2h3Fe
	 9noK2KoVMzansyqQrjpj3sjAHxtXmb3BqVoRQ5/CVEQnhD2FK4dTWHOzIWJQMIPrsO
	 wzY3I9w9iCs5LpT4n4eXRHCvZQuRCQ3wk+/Rr8NA=
Date: Tue, 08 Dec 2026 21:42:21 -0800
To: mm-commits@vger.kernel.org,shuah@kernel.org,osalvador@suse.de,
	david@kernel.org,chihsheng@google.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261022052245.1138709-1-chihsheng@google.com>
References: <20261022052245.1138709-1-chihsheng@google.com>
Subject: [merged mm-stable] selftests-cpu-hotplug-use-id-u-instead-of-uid-for-root-check.patch removed from -mm tree
Message-Id: <20261209054222.27A941F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: selftests/cpu-hotplug: use $(id -u) instead of $UID for root check
has been removed from the -mm tree.  Its filename was
     selftests-cpu-hotplug-use-id-u-instead-of-uid-for-root-check.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Darren Chang <chihsheng@google.com>
Subject: selftests/cpu-hotplug: use $(id -u) instead of $UID for root check
Date: Thu, 22 Oct 2026 05:22:44 +0000

$UID is a bash-specific variable and is not defined in other shells such
as Android's /system/bin/sh (mksh) or POSIX sh. When running this test
on environments without bash (e.g. Android), $UID is unset and
'[ $UID != 0 ]' expands to '[ != 0 ]', causing a syntax error.

Replace $UID with "$(id -u)" so the root privilege check works across
different shells.

Link: https://patch.msgid.link/20261022052245.1138709-1-chihsheng@google.com
Signed-off-by: Darren Chang <chihsheng@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>

 tools/testing/selftests/cpu-hotplug/cpu-on-off-test.sh |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/tools/testing/selftests/cpu-hotplug/cpu-on-off-test.sh~selftests-cpu-hotplug-use-id-u-instead-of-uid-for-root-check
+++ a/tools/testing/selftests/cpu-hotplug/cpu-on-off-test.sh
@@ -10,7 +10,7 @@ prerequisite()
 {
 	msg="skip all tests:"
 
-	if [ $UID != 0 ]; then
+	if [ "$(id -u)" -ne 0 ]; then
 		echo $msg must be run as root >&2
 		exit $ksft_skip
 	fi
_

Patches currently in -mm which might be from chihsheng@google.com are


