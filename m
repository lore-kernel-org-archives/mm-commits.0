Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794939;
	b=0IF6pkaFsB0T9UgzH4BT3s0uu+9TGzKSlUFGwLLSIOYa0wB+WDl7W+IgzwNPAgJMk8c+
	 waYzpMoGiNI2L8u0jKoUiAH6Oojvkd/2RB/9AtumMEzhvSmZx5njA0Sb+fgKaAwK7Wl0A
	 35tEmt8W/fTHgpukkHo74o5EqKHJcvfuIGOrP6TnFIwsuEn+xzeBy8o9i9gx2Cs9dq7qt
	 QtntRLQBu2ehEwk5KGApp58/Rad10BfKltCkSNZ2izkmgv0xOXvZuuVzdHhu1j+HZVWEo
	 SDfAARpEJjpl8eYyjn2wferG2scNK2hrE0bkUcp/TAxGMHofHoD6t4H+g5pd/59FsFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794939;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=FJ6Ap6ZHdN8ujJ5JaEKpMFDd5EmJ5mTxhSIbfLxiXnU=;
	b=I09AYChxMPhh8CksdJ2Jv590ZQGAiovS/QLOXxgKV4XWgy1QIo7T2O0aVzztJVuq22Vc
	 youzx8tAD+m5+WUfoyhOsbQO0xs8iPvPniLV+3qJBPZor5A0wahOuJev8hVInXH1dsPAO
	 k6C3okdIn8GIqr7uV2ZOE0BrgXDEBSOb0yk49phzwPkGJYbocZLZ1vpzmOHs+CHEwERDS
	 rOIWF7bgwD02rDW9god6ZKk2XWMc5unw/Rs9amBzZZJdh3Uo0EoDcu0RgXvM+E/FJ+QU9
	 ZTk8/gzS5CnqBcZ8lQko8Xs8nwkT1+lDbd4jmdm0AZ5FxezmC0qRDgicDd/tFFJS7LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="hA+/6UBw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FA8606A320
	for <mm-commits@vger.kernel.org>; Wed,  9 Dec 2026 05:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=hA+/6UBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D3A51F0092B;
	Wed,  9 Dec 2026 05:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796794939;
	bh=FJ6Ap6ZHdN8ujJ5JaEKpMFDd5EmJ5mTxhSIbfLxiXnU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=hA+/6UBw9Ia+DYkooNwQcEy1EAaUVDVQTkZJqwHICjSf+GYZeyHB+hDa3ifmXIa7u
	 TNwKZCHTCg3kfgabJzJDgm//rteET8EjsPJGuYNqzbCyqG68VVYYk1unkZ2a2HC7vb
	 3d3U7ouJuyv9gDD1B4CnnQCyzS7DqyZuR+xo/fv8=
Date: Tue, 08 Dec 2026 21:42:19 -0800
To: mm-commits@vger.kernel.org,will@kernel.org,vincenzo.frascino@arm.com,
	tglx@kernel.org,svens@linux.ibm.com,sshegde@linux.ibm.com,shuah@kernel.org,
	ryabinin.a.a@gmail.com,ritesh.list@gmail.com,pjw@kernel.org,peter@pcc.me.uk,
	palmer@dabbelt.com,npiggin@gmail.com,mpe@ellerman.id.au,mingo@redhat.com,
	mark.rutland@arm.com,maddy@linux.ibm.com,linux@armlinux.org.uk,
	kees@kernel.org,hpa@zytor.com,hca@linux.ibm.com,gor@linux.ibm.com,
	glider@google.com,elver@google.com,dvyukov@google.com,
	dave.hansen@linux.intel.com,chleroy@kernel.org,catalin.marinas@arm.com,
	bp@alien8.de,borntraeger@linux.ibm.com,aou@eecs.berkeley.edu,
	andreyknvl@gmail.com,alex@ghiti.fr,agordeev@linux.ibm.com,
	odys.yuan@gmail.com,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261023-bug-word-at-a-time-zeropad-kasan-v2-2-be0ecfbae847@gmail.com>
References: <20261023-bug-word-at-a-time-zeropad-kasan-v2-2-be0ecfbae847@gmail.com>
Subject: [merged mm-stable] kasan-test-cover-load_unaligned_zeropad.patch removed from -mm tree
Message-Id: <20261209054219.8D3A51F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: kasan/test: cover load_unaligned_zeropad()
has been removed from the -mm tree.  Its filename was
     kasan-test-cover-load_unaligned_zeropad.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Qiliang Yuan <odys.yuan@gmail.com>
Subject: kasan/test: cover load_unaligned_zeropad()
Date: Fri, 23 Oct 2026 09:49:49 +0800

On architectures with CONFIG_DCACHE_WORD_ACCESS, load_unaligned_zeropad()
does the word loads of the dcache name compare and of path name hashing.

None of the KASAN test cases reads memory through it, so nothing noticed
that KASAN did not check these loads at all.

Add a case that reads a freed object through load_unaligned_zeropad() and
expects a report.  Skip it with hardware tag-based KASAN, since arm64
turns tag checking off for this load:

  kasan_load_unaligned_zeropad, x86_64, generic KASAN
  without "word-at-a-time: check the first byte in
  load_unaligned_zeropad()"                                 FAILED
  with it                                                   PASSED

Link: https://patch.msgid.link/20261023-bug-word-at-a-time-zeropad-kasan-v2-2-be0ecfbae847@gmail.com
Signed-off-by: Qiliang Yuan <odys.yuan@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>
Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Paul Walmsley <pjw@kernel.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>
Cc: Albert Ou <aou@eecs.berkeley.edu>
Cc: AlexandreGhiti <alex@ghiti.fr>
Cc: Heiko Carstens <hca@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Sven Schnelle <svens@linux.ibm.com>
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: H. Peter Anvin <hpa@zytor.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>
Cc: Andrey Konovalov <andreyknvl@gmail.com>
Cc: Dmitry Vyukov <dvyukov@google.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: Kees Cook <kees@kernel.org>
Cc: Peter Collingbourne <peter@pcc.me.uk>

 mm/kasan/kasan_test_c.c |   24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

--- a/mm/kasan/kasan_test_c.c~kasan-test-cover-load_unaligned_zeropad
+++ a/mm/kasan/kasan_test_c.c
@@ -28,6 +28,9 @@
 #include <trace/events/printk.h>
 
 #include <asm/page.h>
+#ifdef CONFIG_DCACHE_WORD_ACCESS
+#include <asm/word-at-a-time.h>
+#endif
 
 #include "kasan.h"
 #include "../slab.h"
@@ -1807,6 +1810,26 @@ static void kasan_memcmp(struct kunit *t
 	kfree(ptr);
 }
 
+static void kasan_load_unaligned_zeropad(struct kunit *test)
+{
+#ifdef CONFIG_DCACHE_WORD_ACCESS
+	char *ptr;
+
+	/* The tag check is turned off for this load on arm64 with MTE. */
+	KASAN_TEST_NEEDS_CONFIG_OFF(test, CONFIG_KASAN_HW_TAGS);
+
+	ptr = kmalloc(64, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ptr);
+	kfree(ptr);
+
+	OPTIMIZER_HIDE_VAR(ptr);
+	KUNIT_EXPECT_KASAN_FAIL_READ(test,
+		kasan_int_result = load_unaligned_zeropad(ptr));
+#else
+	kunit_skip(test, "Test requires CONFIG_DCACHE_WORD_ACCESS=y");
+#endif
+}
+
 static void kasan_strings(struct kunit *test)
 {
 	char *ptr;
@@ -2403,6 +2426,7 @@ static struct kunit_case kasan_kunit_tes
 	KUNIT_CASE(kasan_alloca_oob_right),
 	KUNIT_CASE(kasan_memchr),
 	KUNIT_CASE(kasan_memcmp),
+	KUNIT_CASE(kasan_load_unaligned_zeropad),
 	KUNIT_CASE(kasan_strings),
 	KUNIT_CASE(kasan_bitops_generic),
 	KUNIT_CASE(kasan_bitops_tags),
_

Patches currently in -mm which might be from odys.yuan@gmail.com are


