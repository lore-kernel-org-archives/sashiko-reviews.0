Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713590;
	b=yIjcOeBiRYyivTLN9cKI9TJVp6uHm5q+hQEVhptHw90IbPHC2YfaRnGf+JmnpkEwjGoL
	 X94TcJBJJzz2OQ8rZndY3dLmQGhkXVbtq0Iw2WXOCBXrLHl1w/iiafRZNySrhLlMinOu5
	 /1TeHMv0SdPQWBuvhoR58s/OVjSB7Om6s94peiUaTjgEssiRfHaHFuDcsL+cgM+/+4yT+
	 CnDhvqtzRULgPDGVToDCocgaGAKvcKIP78kZs7Tn+fTqz3tIRHDms64b/cCffavNPsyXi
	 PL6QKtEAfBPpkesiO32gUYcEPsPyxe250nTf6mnUNExtmtXm2fCRYkLUKyyn76JkvtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=iv8/0gr309IZDS4/PaPx7mOXzOQ0AVJvOLVjowhJj7Q=;
	b=Pj6dBegDh2MHBezq9EtOIh1hBYZICPXf8b1BKz6jlNH2OnwB3X/3d9HuqPJMan+CE8DT
	 2Dzi+rI3tLmGbiX1Fa0dTtlK3bFoThNM9hwYPC7Undj0GFmaqxDGhw1zSjD1Be05BzywN
	 02GCf+xGA7+2WAHIRc3Xteosxd1+Jl5Q6Pmvydyg9aWyfOegge8Z9MU17c2g5RozZo8yM
	 v2MdgF7N+HbX+vEvlkdGkwKMaHkzYjyT8e/jpifyqurbtJfqR4aBS9Hj6wo1dyKUK0f94
	 uEh6bmkNPN+e9bBeRSckt1HmbRhHiUGs79FCorXLHBH5W22kgG+Shg+0Muo4OS88nHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GizYqq3y;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F2B4606A32F
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 20:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F2B4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GizYqq3y
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so250198f8f.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 12:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797713588; x=1798318388; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iv8/0gr309IZDS4/PaPx7mOXzOQ0AVJvOLVjowhJj7Q=;
        b=GizYqq3y0PmrQF44Jwbp0FgaZozGokJ+aO8UwkYgmxoMq6Yjwov13aOgeBlVdBrLSA
         A19S71Tev8L6dSjbMg+t/OMvdQRoN9ynIgwbl+1IiHSMCxRxJXXZ6dB9ht/4bWpxCBC7
         AvquScd3o4bMin+sJTl/f2XJve3bhy4RzA6nEBc/QWx/thIFUAqVzpz8mf/wSg/HcEK7
         que6frV5dBt8RFRpaTWeBoOPrPMPE/7ayVey1WT/GVGE776qN9SLQ6/Vgy1JQiLzi/B+
         p3Q5+30nkNfHSUH1QLbNw9nD+0BH640JfPOkrnNpSOSo7JJSo61PdHnXSpT0kOfMNVjg
         m57g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713588; x=1798318388;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iv8/0gr309IZDS4/PaPx7mOXzOQ0AVJvOLVjowhJj7Q=;
        b=SuP48/ZZA99MWkMN5jYNxG3/Re6hYVrtjrYFmbTR2XdSBYv8kIAOiS3KE5qZ4/smO1
         cEjmwGRq5lu9fpEmlaMNysxc0g1Rk/Wxz47QJ3pB/eKe0AuZroZCMBubuOh23rpaEMA4
         Kzt9S7jsL0iTfMgqVWx1BHckvxH9SDY77XH3bkaE0125eT5BHVVYPpydlFfM4qc4pbqI
         dh+WHDGC9BwuEQtMfQPMQ5NrcLqcgyigbDf9h3AV96eHZkDDEjmn5gcPDmFOzTEw36qU
         C3yjMkv3cTG+d1WFjQuu1b2ebfa3Q9s7xOZvAEhDNr4vjzlFzMqTCuJurJQYLx2dTHua
         Rv2Q==
X-Gm-Message-State: AB4q+uELv17ri6hM5cAGUmq/hMb4A3paJtcX6RWvkT+3g+nE9H95GkhH
	HlMp2mf9WKGuJCXG3qJomqjhjtKyWwgAZnwdh/r9VytxEs4AFZ7symOkGPhBcQ==
X-Gm-Gg: AZFdTZdJeK4ubCRzqx653XC2aNnBIsYOYOJ0GIlwLvmgjb44CyoBprHIXIg2o+MOSQs
	Nzqodi+NmFGE/IjfO931QzEQHL8TdRga6g5LSVZzx5CBPa9V3hVTpVkv+FC0WGN0QwMwAGRca/q
	9x5JTaGXXDAKx2p+Z+kp2ltCY8Eh8RzfleHZI+6SrFOWzYVq5zuBS0ukEv1U6FIXoF/QcUSFA2H
	5h5K8cBU7GmT5Ruwlv6N8j21UG3jRtf+zOE4nNuN4eYCmzSueH0tEy9sgbbzhPG56mIcMVdPxCF
	FNQ6ZvavXB6mY6JAmKp0CghGNwrvpivHJoazIRZSMRRXnXZXin75zbxVD+GyS6QK3qMXTzzgdLo
	5e4QK2v+nGyEH09f0hQVHDMCPD9DKgl4VCh4yNxcFKpip3ypjZBejfe1LQHWEBquDDf9loucM3Y
	3aHM688ayGfu52DPd8qojmpObQO8XuXpGLgvnIJGetOabTmSE7DQ0opT6Yw4CDH3bIOKHQsFEsf
	M/zHZJYv0kH0bnNEu/JLIr+YrQu8aWNHoMYDDNfv/TtcJomD7ti7OdtxkSmOiFHMKYuTj6BXqtG
	O3jWqX6kidKsANiecrYnPDr+79W78dLQFcJn/aAR8ZZUgNnZQEvLM/2Bh2qOuzqPoJ2oE6HYYBG
	pywV1zqmSoE6cJz2v0+TZfzGGTR9ZUw==
X-Received: by 2002:a05:6000:40ce:b0:4a7:5873:c65b with SMTP id ffacd0b85a97d-4eee257b1b5mr4699746f8f.47.1797713588014;
        Sat, 19 Dec 2026 12:53:08 -0800 (PST)
Received: from giga-mm.lan (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeeeffdd1dsm5429169f8f.54.2026.12.19.12.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:53:06 -0800 (PST)
Message-ID: <6a3c122cfa7402bd468678cce678718693b77cd0.camel@gmail.com>
Subject: Re: [PATCH 4/6] arm64: dts: allwinner: a100: Add audio codec node
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev,
 robh@kernel.org, 	conor+dt@kernel.org
Date: Sat, 19 Dec 2026 21:53:06 +0100
In-Reply-To: <sashiko-outbox-279822@kernel.org>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
	 <20261219203215.343285-5-alexander.sverdlin@gmail.com>
	 <sashiko-outbox-279822@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi!

On Sat, 2026-12-19 at 20:40 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: allwinner: use generic audio-codec node name on
> =C2=A0 sun50i-a100
> --
>=20
> commit 619e620de220371cc9c06c7055021b0d0e10499a
> Author: Alexander Sverdlin <alex@sverdlin.org>
>=20
> arm64: dts: allwinner: a100: Add audio codec node
>=20
> This commit adds the audio codec node and a disabled simple-audio-card
> node linking its FIFO and analog DAIs to the sun50i-a100 devicetree.
>=20
> > diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi b/arch/arm6=
4/boot/dts/allwinner/sun50i-a100.dtsi
> > index ba6020989ce97..6e62f2e8981cf 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
> > +++ b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
>=20
> [ ... ]
>=20
> > @@ -476,6 +490,21 @@ lradc: lradc@5070800 {
> > =C2=A0=C2=A0=09=09=09status =3D "disabled";
> > =C2=A0=C2=A0=09=09};
> > =C2=A0=20
> > +=09=09codec: codec@5096000 {
> > +=09=09=09compatible =3D "allwinner,sun50i-a100-codec";
>=20
> [Severity: Low]
> Should this node use the generic audio-codec@5096000 name instead of
> codec@5096000?=C2=A0 The Devicetree specification and DTS guidelines expe=
ct
> generic node names such as audio-codec, and keeping the codec label
> preserves all &codec phandle references.

will fix in v2

--=20
Alexander Sverdlin.
