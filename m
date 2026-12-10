Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942353;
	b=d8Z54qO5qujvnJvcp2Wp0qEuffbjqIrsgVhRD1Ibs124WUEZeaLA0txWLFX0928TAdja
	 RrEAuMirtoahZM7wuDQeHp+es2FZQiTKIyTsl/AUIcEuAZmNc2554IZ1KNR8HmmjCtK/W
	 0d6Y8ISLFVYU0HQvn+muZReAGptx/4EmVpkO+K5l/9Z/oNvznO2nJ+Rz8l0LxqLVubLM3
	 KrprIlgcagxor6Al7jzLb3qMTibV6rG1x5Xmav68dIa3lMSAY03LMSgS0A4t9LDhojab4
	 vIFz2W7ONeG5aej5nP0NBqL5YxSac7eLh2oQOzf6R3aSjQvgB45YrrtFjp9K+aec66w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942353;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=4YJRV71pytMCv6vxLVkLh8o9LY13j8W6ue5XoC9zIWY=;
	b=VWbERrTuGzM8gdRY4BqiemfpOZmc2TKkPKbe4bFHeDTZs5ArMu4CL+0cD3fQJ8YW9S3C
	 ITZvTpV0LmFSAe4WCFdpcOKVyfRBWDtyaBGz9eEp4A3OP/Fs8dVlcxLOGYr6ba8i0kkk+
	 Dk2m/P2UkMHYuZrKYRrxc/2FiRhe2dxkB8GtykN+6moOPjhvj/nR5VN2JT5T1Mlh5PRo+
	 bFGYYGOKEk99XurAd1+KkRrtAquAuA74MuB7U59wlQbQMotmiK+YDIMRzVGsz0RyC5thQ
	 4GDmjMhnJO1sW86cBvKjcqsW7TQ5k83tAMe80zs8ndr5MLXLRiOLD5hTpYs+C3bChRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=thoILiRk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13600606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=thoILiRk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D244A1F00936;
	Thu, 10 Dec 2026 22:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942352;
	bh=4YJRV71pytMCv6vxLVkLh8o9LY13j8W6ue5XoC9zIWY=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=thoILiRkoOhnypq8ZA6q/YQJ0/GrUMI5eSTYjZZmpLFLzHG/drC1ncT6A1P8TWz3v
	 1HJdzDryDEhfZac0id1ayTh7uYRGdyOCHP3fkFah5DwrKPve61MDOaR1vyPnjQJwAF
	 aHICQxeR8fl3GsHUYcurtm85raM24DRBMXZFKZIo=
Date: Thu, 10 Dec 2026 14:39:12 -0800
To: mm-commits@vger.kernel.org,skhan@linuxfoundation.org,sj@kernel.org,
	rdunlap@infradead.org,jm5905938@gmail.com,corbet@lwn.net,lienze@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261116151057.81692-3-sj@kernel.org>
References: <20261116151057.81692-3-sj@kernel.org>
Subject: [merged mm-stable] docs-mm-damon-design-replace-same-to-with-same-as.patch removed from -mm tree
Message-Id: <20261210223912.D244A1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: Docs/mm/damon/design: replace "same to" with "same as"
has been removed from the -mm tree.  Its filename was
     docs-mm-damon-design-replace-same-to-with-same-as.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Enze Li <lienze@kylinos.cn>
Subject: Docs/mm/damon/design: replace "same to" with "same as"
Date: Mon, 16 Nov 2026 07:10:52 -0800

"same to" is not idiomatic; it should be "the same as" or "same as".
This doc has six such usages.  Fix all of them at once for consistency.

Link: https://patch.msgid.link/20261116151057.81692-3-sj@kernel.org
Signed-off-by: Enze Li <lienze@kylinos.cn>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Aveline Noir <jm5905938@gmail.com>

 Documentation/mm/damon/design.rst |   14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

--- a/Documentation/mm/damon/design.rst~docs-mm-damon-design-replace-same-to-with-same-as
+++ a/Documentation/mm/damon/design.rst
@@ -292,17 +292,17 @@ DAMON :ref:`context <damon_design_execut
 registration is made by specifying a probe per attribute.  Each of the probes
 specifies a rule to determine if a given memory region has the related
 attribute.  The rule is constructed with multiple filters.  The filters work
-same to :ref:`DAMOS filters <damon_design_damos_filters>` except the supported
-filter types.  Currently below filter types are supported.
+the same as :ref:`DAMOS filters <damon_design_damos_filters>` except the
+supported filter types.  Currently below filter types are supported.
 
-- ``anon``: Same to that for DAMOS filters.
-- ``memcg``: Same to that for DAMOS filters.
+- ``anon``: Same as that for DAMOS filters.
+- ``memcg``: Same as that for DAMOS filters.
 - ``pgidle_unset``: Matches if the page for the memory is marked as not
   access-idle.
 - ``pgidle_set``: Matches if the page for the memory is marked as access-idle.
 - ``hugepage_size``: Matches if the page for the memory is a part of a hugepage
   of a given size range.
-- ``active``: Same to that for DAMOS filters.
+- ``active``: Same as that for DAMOS filters.
 
 If such probes are registered, DAMON executes the probes for each region's
 sampling memory when it does the access :ref:`sampling
@@ -706,7 +706,7 @@ There are two such tuning algorithms tha
 The goal can be specified with six parameters, namely ``target_metric``,
 ``complement``, ``target_value``, ``current_value``, ``nid`` and ``path``.  The
 auto-tuning mechanism tries to make ``current_value`` of ``complement``-ed
-``target_metric`` be same to ``target_value``.
+``target_metric`` be the same as ``target_value``.
 
 - ``user_input``: User-provided value.  Users could use any metric that they
   have interest in for the value.  User space main workload's latency or
@@ -736,7 +736,7 @@ auto-tuning mechanism tries to make ``cu
 
 ``complement`` is a boolean parameter that determines whether to use
 complemented value of the target metric.  For example, if ``complement`` is set
-and target metric is ``active_mem_bp``, it is effectively same to
+and target metric is ``active_mem_bp``, it is effectively the same as
 ``inactive_mem_bp``.  ``complement`` is no-op when the target metric type is
 ``user_input``.  For the metric type, the user should be able to emit
 complemented metric values on their own.
_

Patches currently in -mm which might be from lienze@kylinos.cn are

selftests-damon-sysfs_memcg_path_leak-use-common-check_dependencies.patch
mm-hugetlb-use-account_new_hugetlb_folio-in-add_hugetlb_folio.patch

