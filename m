Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618412;
	b=sbG7njostXqopn5MVLkrJKBQ8DeAkLkRoyg5J8ReGTfgmvWAzkfGuIEwyH6CYuqTGrgP
	 mUYWQ6VlGYrboLG+wpogQM7aGD5oRu1kx5y8Fk28BiqEOjwYTvSsuMQCyvoK3nKzuQILj
	 8RxjqQpdODPb0NvQFVDFdl6ulGhGpEXotJ6yCVSMquLs1tSKEZitZzDMla0o1Sj8gd0ZG
	 Dbpqej9xA6usbcwiHQ+FOPqAcHw3blRNPjc5/WOXmoc+UeuD/1tF1EFX6Kd6a+zHrdBqN
	 3VQq3RiRy3UuTyGVgDzvMv2Hp0S29QYS45XR8gW1m06cFBBf6x/3TBvBlTSGOzbawYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618412;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=jI8EFIjSHpnmYoLYn5RzW693WMhaB/4R94h1rgKFQ/4=;
	b=r/Td2TUoZRWO5ddPUBeEmx/+k5bLe4omMIdx0Sa22wQ/F9rFIvSdZ2W+JK9tBJ7I6NED
	 l6hG0voIMqU8dIX9wYDN3wpqIZD3q5cKFvSQwkLWx44aAX71TtWdNHVDvRXyZSoHg21ca
	 uJo8U63G4fVmcdZKBJnufQnk9dYnjgl7bw9TdQo2esU047rUREepJ6/MLAcUYzut3poeP
	 BtHMrulyD9GrPOJTfCbecWaYQ+1SfkZ02X5I1/7Ctmb+HxCQJk3uJTx1oxtK8+ibZm0Z/
	 pPWU/B89ZlYMSSUIqRWP3qYtHbe2fNFi+3LEefBHBuQfwOY6ZwFDoDiO/E3njQoVXWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B41B606A6A4
	for <mm-commits@vger.kernel.org>; Wed, 30 Dec 2026 08:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B41B606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.10.130.252])
	by gateway (Coremail) with SMTP id _____8CxfdIovTRrE34tAA--.15938S3;
	Wed, 30 Dec 2026 16:13:28 +0800 (CST)
Received: from slurm-master.loongson.cn (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCx4OAmvTRrTbkAAA--.1677S2;
	Wed, 30 Dec 2026 16:13:26 +0800 (CST)
From: zhaozhou <zhaozhou@loongson.cn>
To: akpm@linux-foundation.org
Cc: binutils@sourceware.org,
	xuchenghua@loongson.cn,
	liuzhensong@loongson.cn,
	lkp@intel.com,
	hca@linux.ibm.com,
	oe-kbuild-all@lists.linux.dev,
	david@kernel.org,
	linux-mm@kvack.org,
	mm-commits@vger.kernel.org,
	rppt@kernel.org,
	mengqinggang@loongson.cn,
	xry111@aosc.io,
	zhaozhou@loongson.cn
Subject: Re: [akpm-mm:mm-unstable 174/211] WARNING: modpost: vmlinux: section mismatch in reference: tc_cls_act_func_proto+0x3c (section: .text) -> hung_task_init (section: .init.text)
Date: Wed, 30 Dec 2026 16:13:18 +0800
Message-Id: <20261230081318.33173-1-zhaozhou@loongson.cn>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261215175413.ae14a4603e9e36f62eae2265@linux-foundation.org>
References: <20261215194853.JJ9WajCp-lkp@intel.com> <20261215175413.ae14a4603e9e36f62eae2265@linux-foundation.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJCx4OAmvTRrTbkAAA--.1677S2
X-CM-SenderInfo: p2kd06hkrxqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29K
	BjDU0xBIdaVrnRJUUUP0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26c
	xKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vE
	j48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxV
	AFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x02
	67AKxVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6x
	ACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMcIj6I8E
	87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82
	IYc2Ij64vIr41l4c8EcI0En4kS14v26r126r1DMxAqzxv26xkF7I0En4kS14v26r126r1D
	MxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r126r1DMI8I3I0E5I8CrVAFwI
	0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y
	0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxV
	WUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1l
	IxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8P5r7UUUU
	U==

On Tue, 15 Dec 2026 17:54:13 -0800, Andrew Morton wrote:
> LoongArch GAS keeps a local symbol for each referenced DWARF string.

Hi Andrew,

Thanks for the report. I posted a patch to the binutils list to reduce
the number of local symbols that LoongArch GAS retains:

  https://sourceware.org/pipermail/binutils/2026-December/153622.html

I reworked your original patch and extended it to cover eligible
relocations against local symbols in other non-code sections in
addition to .debug_str.

Do you have any feedback or suggestions on this? I look forward to
your reply.

Thanks,
zhaozhou

