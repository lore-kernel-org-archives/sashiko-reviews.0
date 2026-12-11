Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963634;
	b=wgZSlGR/F2ir3NQMlAvB8anrDWj3i2Ffm3tAmJwoCNGq+zsH78rmLzKcIpSTMD2FHoGZ
	 cAIDv+kKlIQ+llwpiSXc545evJJx0f7rLFD8vhOMO1rpw8MvSN27pv6lfYbkNSQDykbsT
	 gyHy9y2lrCwBSmqqeX2W70VbG3NK8fx0/uVrS6D2P9YGlMc1/KmZEpWRoinZqjkZg8y3k
	 KgClsdhIRfPmEPpdRcaswORpjQwV/SmuqalqgDR4vJubMhs3fJFZ/upCbh9D/N6f03+tN
	 KkDD4G7Pv0tIq+q69/gBiCuGci70pMimq0Pwje32aOzaPt1tUmjA86gmeLlJ7VNhK0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963634;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:X-Lms-Return-Path:
	 In-Reply-To:Content-Transfer-Encoding:Message-Id:Subject:References:
	 From:Mime-Version:Content-Type:Date:To:Cc;
	bh=IENb+S67zFkZqk/L0Y1anPdYg9pZwvy+uxWKtkIDkg0=;
	b=scqeoVRcbeax9s/LSH+rN//asGjY1o+xSQVYXNNRiDl9pjra/4iRYkqrbvtfRhgXOFhh
	 +NYc7zXfNOcuvBgqjdkjY3RMIweS4H+DGr4LpIs25xdmpyNj+XAp1LAT9ghFVvWAd+EGc
	 BMUcnC6E6ymVVxLwkWDE5D7RUqc3PctGswVhXTCR9rPuK8Y/H5H526vG0fOX+06Bo4TpN
	 JDMj5qFA/bJ0+aADpIiJ9SWQjJhn31v4RSFIzVR5ujQ6ufPjJpfAB4keyQo1cbZjLwhx9
	 /jin9og+8Ln9lv/qClRNdwr+1SlKZNn8G+nRuItj+xXDLdmtV3IpOPp9s7Y8ScYIKBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.220
Received: from out28-220.mail.aliyun.com (out28-220.mail.aliyun.com [115.124.28.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F9A6606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 04:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F9A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08805442|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.00562844-0.000858275-0.993513;FP=17293783804716393843|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kLLFLMt_1796963622;
Received: from localhost(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kLLFLMt_1796963622 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 12:33:43 +0800
X-Lms-Return-Path: <lba+16b1b7d24+3c9366+dragonzap.com+wangxiaolei01@kaihong.com>
In-Reply-To: <CAD++jLkBw8QCzi1e8HHRxxsbdgMV_zC1Dc7x2=ONfmXSENAqkg@mail.gmail.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <e457d7c64cc913174affb10b272225cc3cbe88a3.8b667295.0d65.46a0.a268.f3f759593c02@feishu.cn>
Subject: Re: [PATCH v3 1/2] pinctrl: rp1: use raw spinlocks for the GPIO and RIO regmaps
References: <20261210085905.3478639-1-wangxiaolei01@kaihong.com> <20261210085905.3478639-2-wangxiaolei01@kaihong.com> <sashiko-outbox-260622@kernel.org>
	<CAD++jLkBw8QCzi1e8HHRxxsbdgMV_zC1Dc7x2=ONfmXSENAqkg@mail.gmail.com>
From: "Xiaolei Wang" <wangxiaolei01@kaihong.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 12:33:40 +0800
To: "linusw" <linusw@kernel.org>, 
	"florian.fainelli" <florian.fainelli@broadcom.com>, 
	"daniel" <daniel@dragonzap.com>, "andrea.porta" <andrea.porta@suse.com>, 
	"iivanov" <iivanov@suse.de>, "phil" <phil@raspberrypi.com>
Cc: "sashiko-reviews" <sashiko-reviews@lists.linux.dev>, 
	"linux-gpio" <linux-gpio@vger.kernel.org>, 
	"linux-arm-kernel" <linux-arm-kernel@lists.infradead.org>, 
	"linux-kernel" <linux-kernel@vger.kernel.org>

Hi Linus,
Thank you for reminding me.

> From: "Linus Walleij"<linusw@kernel.org>
> Date:=C2=A0 Thu, Dec 10, 2026, 20:59
> Subject:=C2=A0 Re: [PATCH v3 1/2] pinctrl: rp1: use raw spinlocks for the=
 GPIO and RIO regmaps
> To: <sashiko-reviews@lists.linux.dev>
> Cc: "Xiaolei Wang"<wangxiaolei01@kaihong.com>, <linux-gpio@vger.kernel.or=
g>
> On Thu, Dec 10, 2026 at 10:09=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>=C2=A0
> > - [High] pinctrl: rp1: pads regmap omits use_raw_spinlock on atomic GPI=
O
> > =C2=A0 paths
>=C2=A0
> Address this comment in a reply or send a new version fixing it
> so I know what to do with the patches.

https://lore.kernel.org/all/sashiko-outbox-260622@kernel.org/

Sashiko is right. Such a theoretical path does indeed exist, and since
rp1_gpio_chip declares .can_sleep =3D false, I'll add it in the next versio=
n
unless anyone objects.=F0=9F=98=8A

Thanks
Xiaolei
>=C2=A0
> Yours,
> Linus Walleij
>=C2=A0
