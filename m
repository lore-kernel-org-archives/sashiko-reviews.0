Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030219;
	b=OJEWic33PBqwySmhMGISbDZA1IxcwWDmzz2Hmnb6DOasETs2TFOoc6YpN4Z4aGdc938m
	 9aIB0UDauDnuCAY716SL0hvjt/w8J8txdjcNsT/FGv0Kr7c8JkdZXG1hHW2lTHMXZtIP/
	 8N0OCqeuW5L4H6CfB3u44V3MNmle19RN7oei8A60Bnn5m/FoUnKhEKWD229pWjgsryf26
	 JkTC9qK7pPtChkZoy5qeOn8IWSR6sKPsp5TC/mNFyDXGco2k/VDmLw9SLT11vOf3Q1vR1
	 4fBHe9OyTXIZDB2dfDNvjBArZTGAS4n1sEm3UR1nZOQeQU16Q+jArQ52YhaiZUAov8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
	b=I0IS694vfuZO5/RINoKi11zSdLqYeMlNSOd3hSW+GKPKhDRm1c10R8WgLO3qgXREC0pc
	 UbnMGIynBu3wlGIFa7arE3oXrPd4IX0rBe7NhxkCONQrNyaVf7aPqBYI8oLlEmBTbiGww
	 3aahJrrQTqacyuGlMHJeQAHx+dgqMTFuHVacUWIW6pK0P0PZPTYUkg1Teg1Z0oQ/EMMEa
	 9YdYtLHdw+fFn3a2u+u6G64e4MEl+qoVLa3wvj3YRGpdEDpNqqGLsj4ko2L5yl3AVbVKh
	 /SiurfASwZAdJyneInKEtljo8GNHM3Mu892jloHlVPg20ki86g1HwBzsjjkaixgmvEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+wStTpE;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACCB606A329
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 23:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ACCB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+wStTpE
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55995a9ca3so170077366b.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 15:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030217; x=1797635017; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
        b=C+wStTpEvGVS57iEAmuwi8m6xAmhy+Q1d58urdTxqjd5/2NiIFExTf4ECgP4liQKPp
         O/VEzAr65Dt7vixJ12D9Z6paKR/DoPAYFKuBdqGVFNAo7II+C3g3LFze/DbppVhTnvzl
         1LQRA5XshRm2GhIcySa24m545wzHkMjzb7ifJc3BXnujsfxxKVTlzwRMxvbiSkIvzS0c
         uYx64U7stNAdJfa3LlLEFOo/O/LH0/Xnjl+6Dte4XiUMy81GijkJiKUxv2ycPivYE+wp
         NblyzSgTWyruI2OkP2IItsvNJtuUOKKgVvxIHztKNsQ9ZlxtZJYRkPrA3vr24IdTLXeH
         sbeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030217; x=1797635017;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxndEqSNSlOkixTmarP2MQEciSrfD11EHCTV+SoBOgk=;
        b=mQJxSZnTQFf0x6dLsufZ1nRMyM2hElTCjR3uYQdkNE9XYcw6Xvdujm7v8OFZqGcEZV
         djHhVsESgKhc0PYrweLMYHInEk/3qYWA8/saE10UmQaMXqmudg7ppO0Ute8HoNwonNvK
         QYSPZnGsmFldQIsYg63EUqd5+B+2R2Nn3dSy4LnfzsQL9wKyhfmN5ViBegjOf4IhMVo2
         J/PQz30stHszv3zqOFdwp89/SqTl1WFTCXBbfrWGz27yQnq0qwrg5LmwdD9RffVpw0Qn
         WrpLfixXNseWa2voYeGpfCoJlqvh9DCdB5nTDLU4Ls0FPFjmngyIWCRNNqIcAh/8w7/U
         xWCA==
X-Forwarded-Encrypted: i=1; AL+hErEQV/e0SOgJk8mX5vlhPEht/f/t3LZnHzHC4RhLUN0Fbj7+M3ANJxzKdinDcODxwqV7NhrqZksR0b9LruFtvz8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHBvZQUaBqfqHhYrDweCmeD/Y7aq8ygrIhG2563EpGQYYaifojn
	SfwiMeXhC4mJDQmvjIH1NWlt19BHZ9OLVvG+RkiJXm569lvQqW14ZGIV
X-Gm-Gg: AZFdTZekY+BUcyG04E0eJ5H8Om9YfxcTGKYfM2C3xZ+fS0kEdceKgZuh1OmTRGfU4QK
	vFcIPYd3yHa58Z7dwCu2x+u/klayIQ+LfOVtyLuHLR43MkSAFBzIAo/zNBGfuDSG//eozPEiMJZ
	JRJfom2axe3upQh4HvOwDf6fmLArFx8jhDBb9jxUFE2xoTZdWNku6geqiDOcTlWM8BQv9CtjGX8
	3dshSaVtcBIsm0RJ6crap3JDAjCNXvfbcyhSFb64VGeo0bglVbqw6CPAR9zeAPooGv8hH4vT8T1
	iPRHY4STBz0xJOzPBRax5hFhCkmGh1DAbnLXrDZ33xyUe/ecBIL19o23hHYAV99EixMlvpUjeaf
	jgnHUIl4cmPdu+rY6YkZeqi9gb7ns1jrBnTZ4bPu2uwhBl+6XXx8p9vCwMhKKM44XR/z7bQWn0k
	+Ns3fywdUT7aPhXfxpbswNiexYGbLE3/vBVpTf4aEvRJygTYpC5can/NC011r2mtskQi/ecUQmT
	mmUEINwKaf1neKi3MpDrUsRXD4H1brZut7ndnAnvBVmfw6U6w3IEJX5lLAarn1Fd4xUMNobIkjz
	MR7zum0fKywv9b48DxZTG6Yrlm/cvgQ9d5OYWT3Y31ySzPyza8kyUKk+uUl/LroXRWUaOoFzB5M
	=
X-Received: by 2002:a17:907:3f1c:b0:c55:c418:4c30 with SMTP id a640c23a62f3a-c55d1155e7amr295155466b.32.1797030217287;
        Fri, 11 Dec 2026 15:03:37 -0800 (PST)
Received: from lfs508-Zenbook (83-238-211-118.static.ip.netia.com.pl. [83.238.211.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae8b0sm130200966b.55.2026.12.11.15.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 15:03:35 -0800 (PST)
From: =?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
To: Tobias Laas <tobias.laas@posteo.de>
Cc: Laurence Oberman <loberman@redhat.com>,
	linux-block@vger.kernel.org,
	linux-ide@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	Johnathan Chan <johnathanc@novasilicon.dev>,
	=?UTF-8?q?=C5=A0imon=20Posp=C3=ADchal?= <70sp@protonmail.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Baolu Lu <baolu.lu@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	David Woodhouse <dwmw2@infradead.org>,
	Will Deacon <will@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Aigeus <info@aigeus.net>,
	regressions@lists.linux.dev,
	=?UTF-8?q?=C5=81ukasz=20Sobala?= <lsobala1@gmail.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when integrated graphics is enabled
Date: Sat, 12 Dec 2026 00:03:17 +0100
Message-ID: <20261211230317.809355-1-lsobala1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> Since booting with intel_iommu=on,sp_off avoids the problem, disable
> superpages early during boot with a PCI class fixup when a Haswell
> integrated graphics device is present

Tested on a Lenovo G50-80 (Core i3-4030U, Haswell-ULT GT2 8086:0a16,
Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) with v7.4-rc6 plus
this patch, booted without sp_off. This is the AHCI case I reported in
https://lore.kernel.org/all/CAMmVqTEg=iT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbuFLbxAJBQ@mail.gmail.com/

The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
superpages"). There were no DMAR faults or ATA errors using the fio
reproducer (30 s, 12 GiB read at 411 MiB/s, err=0) or with a 4 GB
write in 4 MiB blocks (dd bs=4M conv=fsync). Before, large writes on
this machine caused fault reason 0x0c on 00:1f.2, ATA link resets and
ext4 corruption.

Tested-by: Łukasz Sobala <lsobala1@gmail.com>

Best,
Łukasz
