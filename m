Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572979;
	b=unPuFrgqUnPpVwtFC+EWFaeNz/I8Iw+bsOqKjgMoRFMlvVqmtHNm6vHECe6mbICcPPZC
	 eeb3vwPqAbvvau3LiTdpdpSdbcNsSSmMFkTd4eNy+T7w6caeihqkbi+bQiU/3z9jUMYGS
	 X071qTAIBT8keL+skJ3VuYHUmfA4lgDzBxLd074wIrE00MOJxejFpAqTWiSSsRskjNzsx
	 wm97sinU7iyddRTZ6mLvq74NXuDkM2ZdXMTozGylRfcne8e/6fQ58J5QQDNWdWiWPgMGA
	 fN1SlIaPOpxt3Evhx8P16i2O/9ylaVJafUsKcYHY4VmYdJSXYhBEF/14yE59wi/jgoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572979;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=HFd16lzahl7e/y1P4ZAYxu1GXqEdKhpsO9cHXBjB2js=;
	b=o9i8nCpt5uHjKxHE8PjKZDz6rk/TEvEzrJBtUjv7wo+vzJrCpDYWzZbTB0mRIoNgegGx
	 szOsBNqb+f7/OE3QQq23dwWys02x/6K8EqcUjEI1zli59C7vW3rHwl3U51cBX0wCASGuL
	 lTf2nQ8noEV03mrzvPT8KHnW8I0E3U+elvogGjGP6O4rw/X0TXA9vZEIPH4Fjv1EhQ5Xj
	 Q4ErWiOE7l0ojnT6jKeJJDk/0+mlvyoBWU56iXORgBfU+w/MgWiEU4mYuKepXf8nl9TVz
	 qFdbE4ovQTphrbGWjuy3JXZju6HaEwALJ5csB8NiAujJCAHmA68L2XZtWgOSU6dSZ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uG6+f3lm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDACF606A31D
	for <mm-commits@vger.kernel.org>; Fri, 18 Dec 2026 05:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=uG6+f3lm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 673711F000D9;
	Fri, 18 Dec 2026 05:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797572979;
	bh=HFd16lzahl7e/y1P4ZAYxu1GXqEdKhpsO9cHXBjB2js=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=uG6+f3lm5im5J9q1y7MsAr0NlhhT+w/S3i2zom4L2IWAjZOEjP9Gl/t2dVFbbkcqY
	 6DmnVJe+mI31hQORku7LocM5FYQQBXP4XQ/ZBz+RBxq4+HDtx/tL9g0dt08I4mUCOZ
	 5HnnhJlRySC1GMitIC0QMI12XZ+OqMWMuqPtdk0w=
Date: Thu, 17 Dec 2026 21:49:38 -0800
To: mm-commits@vger.kernel.org,mark@fasheh.com,joseph.qi@linux.alibaba.com,
	jlbec@evilplan.org,heming.zhao@suse.com,alex@amutable.com,josef@bacik.io,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261215-b4-ocfs2-acl-size-v1-1-e80723f82779@bacik.io>
References: <20261215-b4-ocfs2-acl-size-v1-1-e80723f82779@bacik.io>
Subject: + ocfs2-use-the-on-disk-size-of-an-acl-entry.patch added to mm-nonmm-unstable branch
Message-Id: <20261218054939.673711F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: ocfs2: use the on-disk size of an ACL entry
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     ocfs2-use-the-on-disk-size-of-an-acl-entry.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/ocfs2-use-the-on-disk-size-of-an-acl-entry.patch

This patch will later appear in the mm-nonmm-unstable branch at
    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

Before you just go and hit "reply", please:
   a) Consider who else should be cc'ed
   b) Prefer to cc a suitable mailing list as well
   c) Ideally: find the original patch on the mailing list and do a
      reply-to-all to that, adding suitable additional cc's

*** Remember to use Documentation/process/submit-checklist.rst when testing your code ***

The -mm tree is included into linux-next via various
branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
and is updated there most days

------------------------------------------------------
From: "Josef Bacik" <josef@bacik.io>
Subject: ocfs2: use the on-disk size of an ACL entry
Date: Wed, 16 Dec 2026 15:17:46 -0500

ocfs2_acl_from_xattr() and ocfs2_acl_to_xattr() use sizeof(struct
posix_acl_entry) for the entries in the xattr, but that's the in-memory
struct.  It only works because both are 8 bytes, and breaks if somebody
makes kuid_t bigger.

Use struct ocfs2_acl_entry instead.  No functional change.

Link: https://patch.msgid.link/20261215-b4-ocfs2-acl-size-v1-1-e80723f82779@bacik.io
Signed-off-by: Josef Bacik <josef@bacik.io>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Heming Zhao <heming.zhao@suse.com>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Alexander Mikhalitsyn <alex@amutable.com>

 fs/ocfs2/acl.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/fs/ocfs2/acl.c~ocfs2-use-the-on-disk-size-of-an-acl-entry
+++ a/fs/ocfs2/acl.c
@@ -38,10 +38,10 @@ static struct posix_acl *ocfs2_acl_from_
 
 	if (!value)
 		return NULL;
-	if (size < sizeof(struct posix_acl_entry))
+	if (size < sizeof(struct ocfs2_acl_entry))
 		return ERR_PTR(-EINVAL);
 
-	count = size / sizeof(struct posix_acl_entry);
+	count = size / sizeof(struct ocfs2_acl_entry);
 
 	acl = posix_acl_alloc(count, GFP_NOFS);
 	if (!acl)
@@ -66,7 +66,7 @@ static struct posix_acl *ocfs2_acl_from_
 		default:
 			break;
 		}
-		value += sizeof(struct posix_acl_entry);
+		value += sizeof(struct ocfs2_acl_entry);
 
 	}
 	return acl;
@@ -81,7 +81,7 @@ static void *ocfs2_acl_to_xattr(const st
 	char *ocfs2_acl;
 	size_t n;
 
-	*size = acl->a_count * sizeof(struct posix_acl_entry);
+	*size = acl->a_count * sizeof(struct ocfs2_acl_entry);
 
 	ocfs2_acl = kmalloc(*size, GFP_NOFS);
 	if (!ocfs2_acl)
_

Patches currently in -mm which might be from josef@bacik.io are

ocfs2-use-the-on-disk-size-of-an-acl-entry.patch

