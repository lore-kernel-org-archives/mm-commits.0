Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942437;
	b=yyGf7QKxD+0QlpUzBrLljCwPxY4wDD/8hE3lpwqhvhl7YEZwn5T4yin7aR9xV2G0mjpS
	 VUj28uNDrBsxN37xcwwaZh1NlDDGnv1mFTWeo3yD6FNBq/PbjVQ6LpApL0ges5q8RsDJM
	 gNCcVUEFzL4RX+FJfLw5fcjNLgjZW5npuFWr4EehjoftEYQ0Pgr5BAl1YpvErPkSKFXCm
	 zxch/3Mm2gJJxINpewv0Qx9uqCBTBVv4ecMPcaQbIH6adRc1lWmCBBNoXVjGhX8ICBb+d
	 HV8mJo8TGRh/+pWBfe77kYgysYi+TlfHwsuqD17Njh0l8Kd5vdnQPh0DoBRrl1wVdIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942437;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=dALS8JTkYTg57gXJgKA/bvzSPnHQBR4AZFwXPOPoS2Q=;
	b=mxvitpkEdUSWbaOSNv5nsAP0inZPG+Ayvp+UT97KYsiVQTJkm1zJ/EyBUrEqr54F0+tu
	 yDt6lLyHMexZ/hktxwCdx08OsoqjiYoxWZPBx9FFUd2eSHRwaGgDqC8aJQK0ByEm4m38U
	 Q6VWmvRENz0u/MuhhZrgyJRFjemma4xShd5b+cml/Ji74Yd+A0AZtSdu115CDYJOYiowo
	 li2BhKk1pm2RR2X+APtHi1VhQvMDHvwEIiE28ulJiNTPFKh8qfdq/cQGCYTwOrwA1teEJ
	 n3DyXh39O9AEeV7L5ac9dDmvaUaK+/7ZqsJR2NyMtXj8xGgJMBi9u0UFCIn18pOCUZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cawdNMLE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250BE606A33A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=cawdNMLE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2DC91F0092B;
	Thu, 10 Dec 2026 22:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942437;
	bh=dALS8JTkYTg57gXJgKA/bvzSPnHQBR4AZFwXPOPoS2Q=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=cawdNMLEn8pCAXRLn3Q3HK4f7W4kt0KhkStCKbXZ+XcmTQcPnW0ULm8iEZrQ3dgdm
	 YEMeMCwKkI7jOVTu6Q36RVsJsoHSqN+op8bRITCuiapvk4pqrymZysvoMdiT2JZ2IZ
	 iC5g8CUNgJH79GO9vt74IdBJxLr9sgxximAfmbvI=
Date: Thu, 10 Dec 2026 14:40:36 -0800
To: mm-commits@vger.kernel.org,sj@kernel.org,mattathias.pinchover@uber.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123151309.82675-3-sj@kernel.org>
References: <20261123151309.82675-3-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-sysfs-schemes-add-sz_ops_filter_passed_last-file.patch removed from -mm tree
Message-Id: <20261210224036.E2DC91F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/sysfs-schemes: add sz_ops_filter_passed_last file
has been removed from the -mm tree.  Its filename was
     mm-damon-sysfs-schemes-add-sz_ops_filter_passed_last-file.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Mattathias Pinchover <mattathias.pinchover@uber.com>
Subject: mm/damon/sysfs-schemes: add sz_ops_filter_passed_last file
Date: Mon, 23 Nov 2026 07:13:03 -0800

Introduce a new DAMON sysfs interface file for exposing the newly added
DAMOS stat, sz_ops_filter_passed_last.  The file has the same
name as the stat and is placed under the DAMOS stats directory.  Like
other stats files, it is updated when the stats are refreshed via
refresh_ms or the update_schemes_stats command.

Link: https://patch.msgid.link/20261123151309.82675-3-sj@kernel.org
Signed-off-by: Mattathias Pinchover <mattathias.pinchover@uber.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>

 mm/damon/sysfs-schemes.c |   16 ++++++++++++++++
 1 file changed, 16 insertions(+)

--- a/mm/damon/sysfs-schemes.c~mm-damon-sysfs-schemes-add-sz_ops_filter_passed_last-file
+++ a/mm/damon/sysfs-schemes.c
@@ -370,6 +370,7 @@ struct damon_sysfs_stats {
 	unsigned long nr_applied;
 	unsigned long sz_applied;
 	unsigned long sz_ops_filter_passed;
+	unsigned long sz_ops_filter_passed_last;
 	unsigned long qt_exceeds;
 	unsigned long nr_snapshots;
 	unsigned long max_nr_snapshots;
@@ -425,6 +426,15 @@ static ssize_t sz_ops_filter_passed_show
 	return sysfs_emit(buf, "%lu\n", stats->sz_ops_filter_passed);
 }
 
+static ssize_t sz_ops_filter_passed_last_show(struct kobject *kobj,
+		struct kobj_attribute *attr, char *buf)
+{
+	struct damon_sysfs_stats *stats = container_of(kobj,
+			struct damon_sysfs_stats, kobj);
+
+	return sysfs_emit(buf, "%lu\n", stats->sz_ops_filter_passed_last);
+}
+
 static ssize_t qt_exceeds_show(struct kobject *kobj,
 		struct kobj_attribute *attr, char *buf)
 {
@@ -485,6 +495,9 @@ static struct kobj_attribute damon_sysfs
 static struct kobj_attribute damon_sysfs_stats_sz_ops_filter_passed_attr =
 		__ATTR_RO_MODE(sz_ops_filter_passed, 0400);
 
+static struct kobj_attribute damon_sysfs_stats_sz_ops_filter_passed_last_attr =
+		__ATTR_RO_MODE(sz_ops_filter_passed_last, 0400);
+
 static struct kobj_attribute damon_sysfs_stats_qt_exceeds_attr =
 		__ATTR_RO_MODE(qt_exceeds, 0400);
 
@@ -500,6 +513,7 @@ static struct attribute *damon_sysfs_sta
 	&damon_sysfs_stats_nr_applied_attr.attr,
 	&damon_sysfs_stats_sz_applied_attr.attr,
 	&damon_sysfs_stats_sz_ops_filter_passed_attr.attr,
+	&damon_sysfs_stats_sz_ops_filter_passed_last_attr.attr,
 	&damon_sysfs_stats_qt_exceeds_attr.attr,
 	&damon_sysfs_stats_nr_snapshots_attr.attr,
 	&damon_sysfs_stats_max_nr_snapshots_attr.attr,
@@ -3130,6 +3144,8 @@ void damon_sysfs_schemes_update_stats(
 		sysfs_stats->sz_applied = scheme->stat.sz_applied;
 		sysfs_stats->sz_ops_filter_passed =
 			scheme->stat.sz_ops_filter_passed;
+		sysfs_stats->sz_ops_filter_passed_last =
+			scheme->stat.sz_ops_filter_passed_last;
 		sysfs_stats->qt_exceeds = scheme->stat.qt_exceeds;
 		sysfs_stats->nr_snapshots = scheme->stat.nr_snapshots;
 	}
_

Patches currently in -mm which might be from mattathias.pinchover@uber.com are


