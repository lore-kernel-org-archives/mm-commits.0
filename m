Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091288;
	b=i4k0y3weMhpngN5IG+N3SgHb1JcAMGmhSkBUENaGbkX9KaDP4tTZFDSiot2l9CGjNV09
	 c3K/lHEfTsB2Wi931GNHYc06JZImhOk2WY4/MDWZPp8IlboLP4ktRyA/nU+YUa+CjV7/b
	 Wx/NXp1yKV14Y8fbpDkS1/jQ/m2mYKAeSEP8pHSjBpeHlvQFaeV/i8VKj3GkEjTQkTRrA
	 62Q+MiC+LwGwQPmgY0gwVWavBR7xQiHB1Q1JIWJH3d6+RgU8YN0HtYa+hVO4nizpCT2H+
	 5BY5NMZ1W95PxsbwE2oz9ijiR3KWBaocGZtUec5yoN/BCCGnpiinFg8qd8PZ8gdWFAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=ynnELAAzkDCTfvfcC9K8I2Pp46JMtaAO5AZkMdvmP6Q=;
	b=0bWNc5yWfV6uO8U/TD9rIB5sDiErs+BAu5FjVNG6tZHarNXLFfh8WIb3inzHB7mtwCv+
	 QUJZ4dk1pierd/+QiMdD4qlz6HVokV3mGetBCdl5mRSGbrVny+tAf2fWhcedOPE+JRNWw
	 kFBeeBoVlmahc1nn98XB+Q9M7TzGZvqCTYc3NlL9jpZKxWn39JkkQedpD3XSgUrr5Gx+v
	 asNbX1NQyeIBOlvaqtjUT4Co6twwznIermEnkHdnV+rx6h4tTOWNDLigK4q8oMLAjJA0X
	 M01fH5OI4B6jpHfiBVl6bSLIoUrT0rcoyieBQ4KOrZkmRRZ4ArxfEW7PICimdbuo+cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rwyvhyzm;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA162606A32E
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 16:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA162606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rwyvhyzm
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f08b80a840so11785695ad.1
        for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091287; x=1797696087; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ynnELAAzkDCTfvfcC9K8I2Pp46JMtaAO5AZkMdvmP6Q=;
        b=RwyvhyzmXi6/d+urKCWhsTPg4ao06CIySbwAMCYNE8viiz4/4DYhoSMYAEnpCz6wrs
         sWw3Drp46IyllZiTk24EJ0yHrmAPDuJZDxIFdeugoHNRcrJOn/ll3cNrNx3ZMqpN2VCk
         gZ0ds2MQj5yJFOsUvx24Lb5NtztTe49cbPvhEDK7BpwD0WBsnWKMRop4VBijgsDLIgC1
         g1CYst2UyJD2SUfsO3pVftgV6uvwml/T8Fm6Zebc2NaXdRK1o50swliu4raVen6gZZmX
         TCzStRgNQU7gf8xZwyfGLgsIy8BVbYwCE2tt1NTf3L+TZDkbwPjFEta2reFolB0Jt0eL
         82lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091287; x=1797696087;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ynnELAAzkDCTfvfcC9K8I2Pp46JMtaAO5AZkMdvmP6Q=;
        b=ZY1GPiCrrCPvZ7fd3bO7R8IXKoe2HbtbPk8C9PUNdmYfpsn6H5u1Dn8qtjF32dG4xO
         ChbBpOQtOONUuJghV/Mn9Ng/batv73+etvDGz+lo2IuSaa5GjrvvCINRj6rim4Rr/xVa
         0vqfch+kjslbCL1/yQuYK9PIKrdoI4W/Ou1mKoj7KFuddxDAvQm6k80SvEOYarVLaXrH
         HuYLUpIUZKv8Jee3MOasE7qOQMm+vD5nqm3wgGOgzMyC56y3Rn4vyjS+qxAILNDI56+g
         0EGUQ/4G+d4AWHZm0AbjEY5VqG7mdyTEWuQ56kaRWZrxEteDeZn90GSs0VSRk0Hw0N36
         +4bA==
X-Forwarded-Encrypted: i=1; AL+hErGkRhb4I/AkptY3wp9R12acY0SBeszypyd2vPkioHRgnHAH/RYBEf5uFzJ8lrfL6JGOUrcZaL+ifavy@vger.kernel.org
X-Gm-Message-State: APuU4Z/S/upOIZHcCE1rQtypeabubDmWFuffjnPgEnV9PcV7kwLm2Qtv
	xQpLsSoKO9R8lfgejwWHMacyCpfRe2J//p0R3Er2azizw69UtaEqT/Gc
X-Gm-Gg: AZFdTZeRAvzQgETNYaqKwpiU/d1NbT5gEQ+z094fhK313MfztCeCvHXhuw3odXzOHx5
	+56i5bDpgZxMznymDPGiM9EIegAKLaWMtHGmhjHQ63yvpndh8j9A2dtZyxESN7xwEirSdxcciHT
	FFA4dQ2+TtsyC1yqmqddkK5H8epR/uYfURyZFsHeOhp99NgzTpiV7MAfCmYC0xIHnO4YmpQPMuA
	C+UJRR/EkDrnngrKDJjZMYwe8r2JrDhrcRS1WuyaCECd/ldtLWQvtxb+nNfeQACfMlIII7yzBsy
	UOEyFL1cG3xtB+D3i9LAdEx9ViwMQoSMgHhhG2598d3E70BYjaWqn7cXVN943KF/c4sdwB3yMUL
	OsNPZrfqYHhX0kaV20KPwwiw6LJSVt1FuUmQCWdmSrXwv1Ayl/t0Vtq6+z0VCr30132KLuVU9EN
	oANat2/FdCXF3woHajlDirSU1GXd3Kyig5VDWYYK7/Q/xE4jfmEk9jV0lo2akGpo619299CI8d2
	iQfaWKakotF/msVfPVfIkta4yfHQLP2dryH4p5/dutOsm7xHGzQKKzRN88eTFGf24UGZYRxt8bm
	aT5CZirjWbIM82dK0vPuWTIuwhszaNc0RmLAxFRQNbhXCfZn9VoGABJtlrrrotcXYSWmrmWllcd
	zp1X4Q8lBm2SLraXH8yOkc16Sff7uqXxQimIV4o6ShFJnXImLGjwZAmLYEzuuJw==
X-Received: by 2002:a17:902:d50b:b0:2e9:3dd0:c8d with SMTP id d9443c01a7336-2f4a93e8745mr11312985ad.14.1797091286949;
        Sat, 12 Dec 2026 08:01:26 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f6esm5119075ad.24.2026.12.12.08.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:01:26 -0800 (PST)
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH mm-hotfixes-unstable 2/2] mm/damon/paddr: return pfns
 covered address from damon_pa_phys_addr()
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 13 Dec 2026 02:59:08 +1100
Message-Id: <179709114890.5.10327300832805629412.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, 
 Ravi Jonnalagadda <ravis.opensrc@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261209142639.87202-3-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
 <20261209142639.87202-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Wed, 09 Dec 2026 06:26:38 -0800 SJ Park wrote:

> Fix the issue by setting an upper limit of the physical addresses.  The
> limit is set to the highest address that pfn-based conversion can be
> done without the information loss.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
