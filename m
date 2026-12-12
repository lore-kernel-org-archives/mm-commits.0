Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065531;
	b=vOUX/h0FKgo6JhplZiObqTMFoe2JIsO1EPbmL7Pbb2vggkdlAfndTbiZGDuwz90nVTsa
	 ZA35cBgJdtv6bUvtDsZMxHgS+PbURHD2HKDV9zGJVcRDJz8qi3iCZJaS70v62tmyy5m0f
	 x06Wux60cpmLyG4hq/R0MhvGNvUqGALjHy462Hxoi29INvpdYapp7fv8ZkqUIFyGQ0/VG
	 JLS+ehaRTB2CgH9nnDsa286RSkQs+q1/a5jn650fCzXoVRx9TyKjJJ2zzd7HMAbwNFy31
	 3T/01Wf6/+qlZucPjLaPCIJz5hvlRpGz6cHhK4IGr2sGXNKdmH4SYZ/rYqmHXoZNjvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065531;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=8lcnq5KgcjFgEGhSe1zI6khHq6twlrctWfOcf1lNcVA=;
	b=qyyw+jAEjgYnLA0wUzRDb1WXwIxHEeCvcTznVuVy3Nhc3fbBMs4BkL/Kk9frQJNWISHb
	 NlYWYgYL5sLSxlVekKZH5ml3E06CgSbOG1SvMv19ZDm325zZdG6J83vOLWxbNy53/4yv5
	 lYBtNeAFaM2Zlm+1TSNCBnxAoPAubh5s+n4kUAUeHaU9D+bk4uka+f5I6OIkps1YxMg5P
	 +21diweeM+0hxhuy3qDAco0QpaJn/QLh1S3dp5iSPjqClOH97m6NzSe5i/CdblzBIkkD9
	 JvOUeAgB7in8BGA0sGscqLPnsD/GyplcQF6ZU0rOvB3dqy5np6QhpBVz6QGZtPE4TIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=rkb6t3bk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 516AE606A329
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=rkb6t3bk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 175031F00936;
	Sat, 12 Dec 2026 08:52:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065531;
	bh=8lcnq5KgcjFgEGhSe1zI6khHq6twlrctWfOcf1lNcVA=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=rkb6t3bkOVLXmWS+r8ObbR/v6bDkHtbPCnDkFNOfPF4SomKNBKkG3G8fwEbedixOS
	 gKoFxsj2uvIH/t1LI3FED/8UwfSO7Z9H8I04uafvXufg0QC7nz8IWEaWJQH13/8nwX
	 UFREstN0MIPT11MJLsJQiDeRl9kFHNZ9DLZbMTE4=
Date: Sat, 12 Dec 2026 00:52:10 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,skhan@linuxfoundation.org,
	shakeel.butt@linux.dev,roman.gushchin@linux.dev,rdunlap@infradead.org,
	muchun.song@linux.dev,mkoutny@suse.com,mhocko@suse.com,mhocko@kernel.org,
	hannes@cmpxchg.org,corbet@lwn.net,xueyuan.chen21@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261124-memcg-reclain-stat-v1-1-c6cb14b0d917@gmail.com>
References: <20261124-memcg-reclain-stat-v1-1-c6cb14b0d917@gmail.com>
Subject: [merged mm-stable] mm-memcontrol-expose-anon-and-file-reclaim-statistics-in-memorystat.patch removed from -mm tree
Message-Id: <20261212085211.175031F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/memcontrol: expose anon and file reclaim statistics in memory.stat
has been removed from the -mm tree.  Its filename was
     mm-memcontrol-expose-anon-and-file-reclaim-statistics-in-memorystat.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Xueyuan Chen <xueyuan.chen21@gmail.com>
Subject: mm/memcontrol: expose anon and file reclaim statistics in memory.stat
Date: Tue, 24 Nov 2026 15:51:27 +0800

The aggregate reclaim counters in memory.stat do not show how reclaim is
split between the anonymous and file LRUs of a cgroup.

Expose the existing per-memcg scan and steal counters by LRU type so
userspace can measure reclaim balance and efficiency when evaluating
reclaim policy.  Report the same counters per node in memory.numa_stat. 
Both files report the counters in base pages.

Link: https://patch.msgid.link/20261124-memcg-reclain-stat-v1-1-c6cb14b0d917@gmail.com
Signed-off-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Acked-by: Michal Hocko <mhocko@suse.com>
Cc: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Koutný <mkoutny@suse.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>

 Documentation/admin-guide/cgroup-v2.rst |   20 ++++++++++++++++++--
 mm/memcontrol.c                         |    8 ++++++++
 2 files changed, 26 insertions(+), 2 deletions(-)

--- a/Documentation/admin-guide/cgroup-v2.rst~mm-memcontrol-expose-anon-and-file-reclaim-statistics-in-memorystat
+++ a/Documentation/admin-guide/cgroup-v2.rst
@@ -1726,6 +1726,22 @@ The following nested keys are defined.
 	  pgsteal_proactive (npn)
 		Amount of reclaimed pages proactively
 
+	  pgscan_anon
+		Number of base pages scanned for reclaim from the anonymous
+		LRU. With the multi-gen LRU, counts pages isolated for reclaim.
+
+	  pgscan_file
+		Number of base pages scanned for reclaim from the file LRU.
+		With the multi-gen LRU, counts pages isolated for reclaim.
+
+	  pgsteal_anon
+		Number of base pages reclaimed from the anonymous LRU,
+		including pages demoted to another node.
+
+	  pgsteal_file
+		Number of base pages reclaimed from the file LRU,
+		including pages demoted to another node.
+
 	  pgfault (npn)
 		Total number of page faults incurred
 
@@ -1829,11 +1845,11 @@ The following nested keys are defined.
 	application performance by combining this information with the
 	application's CPU allocation.
 
-	All memory amounts are in bytes.
+	All memory amounts are in bytes. Reclaim counters are in base pages.
 
 	The output format of memory.numa_stat is::
 
-	  type N0=<bytes in node 0> N1=<bytes in node 1> ...
+	  type N0=<value for node 0> N1=<value for node 1> ...
 
 	The entries are ordered to be human readable, and new entries
 	can show up in the middle. Don't rely on items remaining in a
--- a/mm/memcontrol.c~mm-memcontrol-expose-anon-and-file-reclaim-statistics-in-memorystat
+++ a/mm/memcontrol.c
@@ -1655,10 +1655,14 @@ static const struct memory_stat memory_s
 	{ "pgsteal_direct",		PGSTEAL_DIRECT		},
 	{ "pgsteal_khugepaged",		PGSTEAL_KHUGEPAGED	},
 	{ "pgsteal_proactive",		PGSTEAL_PROACTIVE	},
+	{ "pgsteal_anon",		PGSTEAL_ANON		},
+	{ "pgsteal_file",		PGSTEAL_FILE		},
 	{ "pgscan_kswapd",		PGSCAN_KSWAPD		},
 	{ "pgscan_direct",		PGSCAN_DIRECT		},
 	{ "pgscan_khugepaged",		PGSCAN_KHUGEPAGED	},
 	{ "pgscan_proactive",		PGSCAN_PROACTIVE	},
+	{ "pgscan_anon",		PGSCAN_ANON		},
+	{ "pgscan_file",		PGSCAN_FILE		},
 	{ "pgrefill",			PGREFILL		},
 #ifdef CONFIG_NUMA_BALANCING
 	{ "pgpromote_success",		PGPROMOTE_SUCCESS	},
@@ -1707,10 +1711,14 @@ static int memcg_page_state_output_unit(
 	case PGSTEAL_DIRECT:
 	case PGSTEAL_KHUGEPAGED:
 	case PGSTEAL_PROACTIVE:
+	case PGSTEAL_ANON:
+	case PGSTEAL_FILE:
 	case PGSCAN_KSWAPD:
 	case PGSCAN_DIRECT:
 	case PGSCAN_KHUGEPAGED:
 	case PGSCAN_PROACTIVE:
+	case PGSCAN_ANON:
+	case PGSCAN_FILE:
 	case PGREFILL:
 #ifdef CONFIG_NUMA_BALANCING
 	case PGPROMOTE_SUCCESS:
_

Patches currently in -mm which might be from xueyuan.chen21@gmail.com are


