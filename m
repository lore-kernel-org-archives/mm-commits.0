Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065509;
	b=pule1CgSjOAQ0rGys1B+aHrsfXKoJH636W2lxJ6VEAdq1mVFBIzuYKzzrF4ibZkFfuC3
	 A9qtvOE9VIyp9TYv100OHw1L7+un185fCURW7523XjL2ujgOK9u0FvxyD8YA3GW+23bkg
	 dUJJGW7Sq2dnPiO3MQvo+fDOw/yGM+NSkSTxLF+/SHgai1u5Gli3N4PLkLa5ymf/utVk1
	 UrWOKHjwAuI8uJsHGD8u5NSdVzmUa3vSxrr11xSYUCe+Fb76LnevbD4cSFB3MTRUs4Vn+
	 OM12yyCYmdKaboAmTNRsMiQSXdlqntKB3RbGErP1sey+YcGj15hHzYPEYJGL9sKoOhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065509;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=dV2ErmxOgYXoR5HcoQllO2FdOYFRaLNObLwap9hNPFs=;
	b=YQspVFhn0+ZmqI3B+j8qtu/pbPpTsxVZzoCjEUHo+X679yQZWFaD5fFMK3XTNH45q9NE
	 mQ7IU/mULlUy0HT7OwN27+fYzD6UetM/byr7GiApOsMrTd8MLiz6q5fouRmjq15Cic95k
	 CMbrVpAKiGfHVTi9BJQELROXl6qNG5srcEzndYZzF7T3PaJVbUc2HitEYiaRrMGMAOi1g
	 kZbqfNbtTHNaDU4Asi5nMZGzUKyPzqi0jD3dfNx3bcaBAfKuabErfq20TH/Hk5ixaCgwk
	 pUWVYW305lsEl5xf5fzmgJUWf0V5wu9RWGi942iM89HwhtxSsruQb06TZ1j0Y7Cochw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FJ4qbWeJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545F4606A338
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=FJ4qbWeJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E4A41F01565;
	Sat, 12 Dec 2026 08:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065509;
	bh=dV2ErmxOgYXoR5HcoQllO2FdOYFRaLNObLwap9hNPFs=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=FJ4qbWeJDUeP0b5hBS2KQw6RTAaiMHYMo4q0EFQowJOgclQXKvYqVsANscsX9BAwR
	 NZM4Ma0pcMK4t1C5lvQDXkJnjNf9C0Q4sw5UdawEM4Um9LQwCTypcAWeMnav/6D3wP
	 BF6pyH+Zjtd6idaLinCKonU0ADHzcgkHu2JShD9M=
Date: Sat, 12 Dec 2026 00:51:48 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,jm5905938@gmail.com,
	enze.li@linux.dev,david@davidgow.net,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129190821.91390-2-sj@kernel.org>
References: <20261129190821.91390-2-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-kconfig-update-for-features-other-than-access-monitoring.patch removed from -mm tree
Message-Id: <20261212085149.1E4A41F01565@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/Kconfig: update for features other than access monitoring
has been removed from the -mm tree.  Its filename was
     mm-damon-kconfig-update-for-features-other-than-access-monitoring.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/Kconfig: update for features other than access monitoring
Date: Sun, 29 Nov 2026 11:08:15 -0800

Patch series "mm/damon/Kconfig: update documentation for features and kunit
scopes".

At the beginning, DAMON was doing only data access monitoring.  DAMON
evolved a lot to do many more works in addition to the access
monitoring.  Kconfig documentation is not updated for the fact.  It also
does not clearly explain the kunit test scopes.

Update the documentation for all features via patch 1.  Clarify the
kunit test scope via patch 2.


This patch (of 2):

DAMON was initially introduced as a data access monitoring tool.  It has
been extended for access-aware system operations with DAMOS.  Recently
it has further extended for general data attributes monitoring and
attributes aware operations.  The Kconfig documentation is still
introducing DAMON as a data access monitoring framework.  Update the
documentation.

Link: https://lore.kernel.org/20261129190821.91390-1-sj@kernel.org
Link: https://patch.msgid.link/20261129190821.91390-2-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Cc: David Gow <david@davidgow.net>
Cc: Enze Li <enze.li@linux.dev>

 mm/damon/Kconfig |   23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

--- a/mm/damon/Kconfig~mm-damon-kconfig-update-for-features-other-than-access-monitoring
+++ a/mm/damon/Kconfig
@@ -1,13 +1,12 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
-menu "Data Access Monitoring"
+menu "Data access/attribute monitoring and operation"
 
 config DAMON
-	bool "DAMON: Data Access Monitoring Framework"
+	bool "Build DAMON core"
 	help
-	  This builds a framework that allows kernel subsystems to monitor
-	  access frequency of each memory region. The information can be useful
-	  for performance-centric DRAM level memory management.
+	  This builds the core of DAMON, which allows efficient data
+	  access/attribute monitoring and operations.
 
 	  See https://www.kernel.org/doc/html/latest/mm/damon/index.html for
 	  more information.
@@ -36,22 +35,22 @@ config DAMON_KUNIT_TEST
 	  If unsure, say N.
 
 config DAMON_VADDR
-	bool "Data access monitoring operations for virtual address spaces"
+	bool "DAMON operation set for virtual address spaces"
 	depends on DAMON && MMU
 	select PAGE_IDLE_FLAG
 	default DAMON
 	help
-	  This builds the default data access monitoring operations for DAMON
-	  that work for virtual address spaces.
+	  This builds the default DAMON operation set that works for virtual
+	  address spaces.
 
 config DAMON_PADDR
-	bool "Data access monitoring operations for the physical address space"
+	bool "DAMON operation set for the physical address space"
 	depends on DAMON && MMU
 	select PAGE_IDLE_FLAG
 	default DAMON
 	help
-	  This builds the default data access monitoring operations for DAMON
-	  that works for the physical address space.
+	  This builds the default DAMON operation set that works for the
+	  physical address space.
 
 config DAMON_VADDR_KUNIT_TEST
 	bool "Test for DAMON operations" if !KUNIT_ALL_TESTS
@@ -83,7 +82,7 @@ config DAMON_SYSFS
 	default DAMON
 	help
 	  This builds the sysfs interface for DAMON.  The user space can use
-	  the interface for arbitrary data access monitoring.
+	  the interface for data access/attribute monitoring and operations.
 
 config DAMON_SYSFS_KUNIT_TEST
 	bool "Test for damon sysfs interface" if !KUNIT_ALL_TESTS
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

