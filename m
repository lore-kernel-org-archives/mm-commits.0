Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946262;
	b=LpbeITX62kAYygLtMYDiHjMvPJHvyYWuh4SMx9uXA0WsGQeFs+obUsxwCRKHB//BLAG/
	 140xOxmUqRqhIGgWUpR3ymKxQsRGO7Qn3Tqpg9Gj5e9g1MyBtkpOQc+jIcMBA3iHcPLG9
	 CIIk4XuWdOLa7wH1F6IMIuFQnL/tma+TNV6Uw//64rqlsUttQGg5d0RclJ0ghBxOxKQpP
	 aIRfcptzk3Ny4ve+TlOOSaEzgCvtYS8sCTJpnOQvwPSbKkTaihPxHh2sUNkxOIgOQLfHh
	 3/Ois4KFR/VOgyXAExcdFlJC+UdjHaoEG0eOhQg37i+zp8jQ9E32/ullP6q9yQ7rprg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946262;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=u/LO9PN0UGakBL1KBFhRawx4TAyWdxK/56J8b/GqUQM=;
	b=2ZJuL9+5NITmz+Mfzzx5KoEFX0cl7tUBByFG4Yf++obzQ2GO5/kf3TxH9Juy2qDmUVIi
	 4NuIQq74C+PSfhLIQloHyxKo0OPU2E6z/IZZHPLBTejf/NaW1jdbZ1xFIdY8TvkCRAnxn
	 jktCUwsnGqqlJj519wM0SIln7E0z73pE4w5sTpwWHc1DTfUx3PnZ71A09PS+o5zOJ+DNI
	 m0za9msixAU4iCSTWuQC8uJnhooh+K9I5KcuA2iKPBUmnIG7kEGnw0NAD5FBeUilMUt3G
	 Q/b1CVvUMJdTcT6t6dFvVbmkmt4ypn01RSjx1ugx6ne6R6ir3XSByeuMZJxwiFDVTgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iKObifUM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6096E606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 23:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iKObifUM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28A101F0092B;
	Thu, 10 Dec 2026 23:44:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796946262;
	bh=u/LO9PN0UGakBL1KBFhRawx4TAyWdxK/56J8b/GqUQM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=iKObifUMrpbWzDOwX6eC/y1VzSaY6DjmUDDUC3TFe02OwpaCu6aKcBM7srwyVxkFE
	 mTRAoObSmTOCayYwuXon/FtlSzuZECoIpAjhiyz1CtON5HNLu1lUDMnmMD4KrxW69i
	 xU2Gd2xJ5yLOKRBm+zyD/HM7So9pA/qgwwyurJYA=
Date: Thu, 10 Dec 2026 15:44:21 -0800
To: mm-commits@vger.kernel.org,simona.vetter@ffwll.ch,paulmck@kernel.org,
	nilay@linux.ibm.com,elver@google.com,ecree@solarflare.com,
	dhowells@redhat.com,david@davidgow.net,corbet@lwn.net,
	andriy.shevchenko@linux.intel.com,ajordanr@google.com,zhangcoder@yeah.net,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261130032224.15372-3-zhangcoder@yeah.net>
References: <20261130032224.15372-3-zhangcoder@yeah.net>
Subject: [merged mm-nonmm-stable] list-add-kunit-test-for-list_cut_before-empty-list-case.patch removed from -mm tree
Message-Id: <20261210234422.28A101F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: list: add KUnit test for list_cut_before() empty list case
has been removed from the -mm tree.  Its filename was
     list-add-kunit-test-for-list_cut_before-empty-list-case.patch

This patch was dropped because it was merged into the mm-nonmm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Ziran Zhang <zhangcoder@yeah.net>
Subject: list: add KUnit test for list_cut_before() empty list case
Date: Mon, 30 Nov 2026 11:22:24 +0800

Add a test case covering list_cut_before() with an empty head
and an entry not on the list.  Without the empty list guard,
the call would corrupt the head list.

Link: https://patch.msgid.link/20261130032224.15372-3-zhangcoder@yeah.net
Signed-off-by: Ziran Zhang <zhangcoder@yeah.net>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Acked-by: David Gow <david@davidgow.net>
Cc: Paul E. McKenney <paulmck@kernel.org>
Cc: David Howells <dhowells@redhat.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Jordan R Abrahams-Whitehead <ajordanr@google.com>
Cc: Marco Elver <elver@google.com>
Cc: Nilay Shroff <nilay@linux.ibm.com>
Cc: Edward Cree <ecree@solarflare.com>
Cc: Simona Vetter <simona.vetter@ffwll.ch>

 lib/tests/list-test.c |   18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

--- a/lib/tests/list-test.c~list-add-kunit-test-for-list_cut_before-empty-list-case
+++ a/lib/tests/list-test.c
@@ -446,6 +446,23 @@ static void list_test_list_cut_before(st
 	KUNIT_EXPECT_EQ(test, i, 3);
 }
 
+static void list_test_list_cut_before_empty(struct kunit *test)
+{
+	LIST_HEAD(entry);
+	LIST_HEAD(head);
+	LIST_HEAD(list);
+
+	/*
+	 * entry is initialized but not on head.  With an empty head
+	 * this used to corrupt the list.
+	 */
+	list_cut_before(&list, &head, &entry);
+
+	KUNIT_EXPECT_TRUE(test, list_empty(&head));
+	KUNIT_EXPECT_TRUE(test, list_empty(&list));
+	KUNIT_EXPECT_TRUE(test, list_empty(&entry));
+}
+
 static void list_test_list_splice(struct kunit *test)
 {
 	struct list_head entries[5], *cur;
@@ -788,6 +805,7 @@ static struct kunit_case list_test_cases
 	KUNIT_CASE(list_test_list_is_singular),
 	KUNIT_CASE(list_test_list_cut_position),
 	KUNIT_CASE(list_test_list_cut_before),
+	KUNIT_CASE(list_test_list_cut_before_empty),
 	KUNIT_CASE(list_test_list_splice),
 	KUNIT_CASE(list_test_list_splice_tail),
 	KUNIT_CASE(list_test_list_splice_init),
_

Patches currently in -mm which might be from zhangcoder@yeah.net are


