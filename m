Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421850;
	b=r+nZlaa6QrGSGELkvFdLG9FB91h/oCRlgorRuQ9WM+VDS1n41NN+Am0wHGbc7ciC70Tp
	 VVJU5qm/BXQVz3bUS71DH9G8nY0EyTae7dQw+3mDp8UX2tc5mKLJ6wzPqaM0UQ5gAsO5Q
	 115Xta+8pCvhRFEBBrvyosam5i3BCFeW/T2Wx+IvddIKH7HvRg7V8RXwqKCHsxC5IGGN5
	 Sy4VcHMEHdB3PqnaUhsqgS9P8uwoFVh5n5E3Wh/6JvBV332RIn7eGKz3bg1rM+68AbkR8
	 HywlCp0CVw8Qz4pnZsolPBhdrM2pRQ0NCdf4gVseNqpBqDGF1qahVMtxuGTKhJkBi3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421850;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=WeDVlsbyONaeyAvOk8AcOwGJ8d8wF/GujRa2R3wcdes=;
	b=EMvwA2mmpRa2sYKjgJ6UvFpryXj7qwrkNaOgiWA/yMbKC+usos3z2XTplI5LPaTIVMMF
	 xTGyJh+4XJ2ku/ukPqpG/HfPFezHzIpE1lwp70UslE44VkX7/bkgA2tIq+AFc/EL8oeBo
	 R9/0xsDJdUF7vUYVsnZTJOopsgUaKrh/+FZY2+OB8IazGKJfDEwt0NyamPuIowcv8V0Oa
	 H7eFvcwN2GcfKQFw9b8Lyy9byc/adeljgIYu4wKq/r+vR6KkrbqN7fi+wZwmDM3PN//gI
	 haIdDvoxchqj3nqBJkY+IvNf1/mAKY7ldzr+vYLiaWowc7mWGP1FTg1XZnwAJrPAqUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TzNLu7TP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49663606A31F
	for <mm-commits@vger.kernel.org>; Mon, 28 Dec 2026 01:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=TzNLu7TP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABDF11F000D9;
	Mon, 28 Dec 2026 01:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798421849;
	bh=WeDVlsbyONaeyAvOk8AcOwGJ8d8wF/GujRa2R3wcdes=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=TzNLu7TPvFqa7ToAK5ujHnn2VD+gafSUCsMAH7rxeCrie0gDDMvP0QxMj8gTEdgvA
	 fD7R2GU1n+DDSOzIjOSAw6uNm9RR/kPKT6NlQy8ujTuVdx+hataYf1DQO/Jo5Yaw72
	 xUsM6coIV+r2DmVklrDuGyqyxJJ0dIVaHu4dpB+4=
Date: Sun, 27 Dec 2026 17:37:29 -0800
To: mm-commits@vger.kernel.org,
	syzbot+018e6f695ad9bccb182a@syzkaller.appspotmail.com,
	hirofumi@mail.parknet.co.jp,brauner@kernel.org,matthias.goergens@gmail.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261223075203.1930310-1-matthias.goergens@gmail.com>
References: <20261223075203.1930310-1-matthias.goergens@gmail.com>
Subject: + fat-mark-the-race-when-copying-a-fat-block-to-its-mirror.patch added to mm-nonmm-unstable branch
Message-Id: <20261228013729.ABDF11F000D9@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The patch titled
     Subject: fat: mark the race when copying a FAT block to its mirror
has been added to the -mm mm-nonmm-unstable branch.  Its filename is
     fat-mark-the-race-when-copying-a-fat-block-to-its-mirror.patch

This patch will shortly appear at
     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tree/patches/fat-mark-the-race-when-copying-a-fat-block-to-its-mirror.patch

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
From: Matthias Goergens <matthias.goergens@gmail.com>
Subject: fat: mark the race when copying a FAT block to its mirror
Date: Wed, 23 Dec 2026 15:52:03 +0800

syzbot reports a data race between fat16_ent_put() and fat_mirror_bhs():
fat_mirror_bhs() copies a block of the primary FAT to the backup FAT while
another task updates an entry in that block.

This is only about the KCSAN report; I know of no effect on disk.  I/O
errors aside, every task mirrors the block after its own update, and the
backup buffer's lock orders the copies, so if a copy catches an entry in
the middle of an update, a later copy replaces it.

Mark the copy with data_race() and say in a comment why it is harmless.

Link: https://patch.msgid.link/20261223075203.1930310-1-matthias.goergens@gmail.com
Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: <syzbot+018e6f695ad9bccb182a@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=018e6f695ad9bccb182a
Acked-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
Cc: Christian Brauner <brauner@kernel.org>

 fs/fat/fatent.c |    8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

--- a/fs/fat/fatent.c~fat-mark-the-race-when-copying-a-fat-block-to-its-mirror
+++ a/fs/fat/fatent.c
@@ -396,7 +396,13 @@ static int fat_mirror_bhs(struct super_b
 			}
 			/* Avoid race with userspace read via bdev */
 			lock_buffer(c_bh);
-			memcpy(c_bh->b_data, bhs[n]->b_data, sb->s_blocksize);
+			/*
+			 * This can race with ->ent_put() on the primary block.
+			 * That is harmless: whoever changes an entry mirrors
+			 * the block again afterwards, replacing this copy.
+			 */
+			data_race(memcpy(c_bh->b_data, bhs[n]->b_data,
+					 sb->s_blocksize));
 			set_buffer_uptodate(c_bh);
 			unlock_buffer(c_bh);
 			mmb_mark_buffer_dirty(c_bh,
_

Patches currently in -mm which might be from matthias.goergens@gmail.com are

fat-mark-the-race-when-copying-a-fat-block-to-its-mirror.patch

