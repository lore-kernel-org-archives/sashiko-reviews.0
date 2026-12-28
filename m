Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500448;
	b=5IxeTotfYF6F9of8WYBTmIBnwKVSrnJHBmp3ZmN2eyntbdrO4HUB3YwzrLrBzoWU33b1
	 f1kdLgbsY6jnQmR+Ueq0CyF/bXSvtgvPIoExuP4h5pc2SjendfTLlSr6lznRtHXAyrLCd
	 TXIGZBzYQxwz4U32mD9OaRpv1+zDfTCnvHfDBEOewQUp7btEmDOOZd5nq4dNGbdnWyQs9
	 tfAtQ2tM+dQT0MFynVGu2heqCkTGzqf3z1ciKTYo43IFLUlsSh/H/Kklct5CoaA2usfyG
	 Cb26Y+SKSHdAjMwn1M0WNbZodpSb5E6R/AqJLvX1eIOpisvzwtc0ohg1Gibf2TJtKig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=nQqDbtqDYX7yEZNkH2/P/6y5Mf2JZF4Qg+3Sr+irhHk=;
	b=HWS9n4ByDGjV0H5SrigYd/hJT2toleg/MlJL8S0P+/ceqn6lo7fZ4ElP6GP7Mq7kRkDi
	 MygK3N6PBYxreRs3vf8P8XAfb3iHt4ErGgBV0zutenR5SUJpfoFFCEHuYjBQt3x4TL7yp
	 9rw448/xbdxDX0PypNytZF0U2xUc7O0TgdNfxs1BdRPR2tZDKFgniDhzrv8Mox6VhCwdt
	 uVIwUh2dKAs6LmESNkEpRbhlPjOVs7Ny6yWJNTmkSj7mhP0aUARNRKCdVWVI8vhyszO8x
	 UGFJdw9qI5w2TBzk0X86VCBhMVpP5xeh7heyBS376ve/4zkVfKAXn8vNhoufhEBMDVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rew2rjz3;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFC3606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 23:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CFC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rew2rjz3
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff4679153so4856976f8f.2
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 15:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798500446; x=1799105246; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nQqDbtqDYX7yEZNkH2/P/6y5Mf2JZF4Qg+3Sr+irhHk=;
        b=Rew2rjz3CSfn/N9SjnzGhGW2AG2XorOGmDRQe73mGXgyRR8ws3XJz1gnVncAkxnPDX
         iFhg7d8ARkzmM/cToPGbw4lqKO0hyIMBc7EiDsMAx8D+WUncBkadyb3l5/iLljsV2aMX
         +ULVAKTix3+oULkXY0lu2DkP+fJaZblZkJh2HZFpB/8WsMjb1djzTPtgwDBCqPRvAN3x
         u1Rmw22idgoOOyYuXvHpuDojxr+TDJguogrZxyJL8c4bMev1JDDdypcU1nkTrI9MYir3
         Rgsa1fYG+jiZ29VR95cNEEgeUyg/1uWXWtQmlInumHilPL+KiG5eZK9/TYXolbnx1u8f
         Yn9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798500446; x=1799105246;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nQqDbtqDYX7yEZNkH2/P/6y5Mf2JZF4Qg+3Sr+irhHk=;
        b=p3iTJqXPCJlHEoYS1aAq9onqyVnFegEiZdRYO0yOxJ87acHAOe7w1HLcmepOYBA77/
         57cdAxSW9ntsQFsLjkS6mpREtyPhDFJXJpOfB/t5bZDn/HM12T0DOroBK6w7+n87tW7v
         +o937g1deHvfPzl7pde8IQ/tCIabAw4DQuXr8QnTyiBXuMs4RhTnEF9I/a/i6/67RRne
         AQTbS9WpOewK17iYUe49UuDce/LpEGzLx7iG/vbzo+46RL/H1Jcz9Weo5k0WP1yRVOgO
         TDGYIOrk0CSX+X8HCqnxuPTc+wp4z3bVQi/XGEt+CfbwsrUfGhjyipQKzbofisvoFVBg
         65mg==
X-Forwarded-Encrypted: i=1; AL+hErGeLuddIn2+3FIeI1myKt/eZ96A+WMAuAwb4QF6yovhPdmP1lMbPNqWb1SSvNATQnv46K6wFpqU8fT28WEJ5EU=@lists.linux.dev
X-Gm-Message-State: AB4q+uH7f5Le0kNy/pXTK2C9hs0T2lcn2AK8ALBXZ6i0ViTNpoYzuDG3
	SovkV/0iVVex0k+cgIjEBnJ6IAPJZwA7PrDIxVnTSr/yaGmdgh8Fb3XS
X-Gm-Gg: AZFdTZeKdh73bl2rluTu5Xrp6nsTpNJDiNfUgqpK1SmhoeXFQI+21BsCuOCm+kdXXcD
	6eL8j/4Za6VvZ8w/JNg1gjjGIZeaye7paa1YRul6YXD3Hhwbex1+4uTcfBoaBtX437V5c3g0ujN
	3Fum6OgnXJzZ+QGUzc2gTF4wMg2jtEJdDevM/77bb4ZYQxKmhffw9HeGSuqtLfxXRKafvexfYf5
	Fiiu3TLG+0L1d1dutxXvppLoD0KssWFonHASpqG/tUYRL2iYOupePHGvPQPs7vZD1VTrtlje76z
	Ppn87nhKFqImSaHKEQmTgJsHC0lXvCAcUzDGPKZklhON+q8acpIdutm6iP+1cu1nHK26QRpkQzW
	DITm+OrXugHsIKGMupjW37bBMkCVxPHi35Tr61C0N0iSN16+Pd/IUbg/BV4JXCwat8nm2CDwPAw
	bsTH4wOiPzpKLFXA6MW3myoppoM9szQxlWSiNWLO1hZk0LImZsghBYktQucsvSC+6CJzC71ZbFA
	obUbnk7JrXgFU8gxMoUoRa8JcRH5K7DhmZsWFcBUAVs1KFIAHV1pWO+bw76bRpg9GxRiqgyWYsw
	AVvqdMgtpRScaV2Qnzhja3zVgjl2sVz0Ynswkuloh5GA6Tj6tSKhvd+nDEjxDA==
X-Received: by 2002:a05:6000:144f:b0:4f1:4fab:1c62 with SMTP id ffacd0b85a97d-4f14fab1eedmr19394451f8f.21.1798500446205;
        Mon, 28 Dec 2026 15:27:26 -0800 (PST)
Received: from [192.168.1.131] ([79.117.174.140])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm45625154f8f.48.2026.12.28.15.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:27:24 -0800 (PST)
Message-ID: <a6315c6f3d306731f64393526805851cb92be0f1.camel@gmail.com>
Subject: Re: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell
 PTEs
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Gyula =?UTF-8?Q?Seb=C5=91k?= <gyula.sbk@gmail.com>, 
	sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, Alex
 Deucher <alexander.deucher@amd.com>, Christian =?ISO-8859-1?Q?K=F6nig?=
 <christian.koenig@amd.com>
Date: Tue, 29 Dec 2026 00:27:22 +0100
In-Reply-To: <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
References: <20261227190710.877490-1-gyula.sbk@gmail.com>
	 <20261227190710.877490-3-gyula.sbk@gmail.com>
	 <sashiko-outbox-289771@kernel.org>
	 <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-12-27 at 21:52 +0100, Gyula Seb=C5=91k wrote:
> > Should AMDGPU_PL_DOORBELL also be removed from the
> > AMDGPU_PTE_SYSTEM check
> > immediately below?
> >=20
> > With AMDGPU_PTE_VALID cleared and AMDGPU_PTE_SYSTEM still set, a 2
> > MiB
> > doorbell mapping passes AMDGPU_PTE_SYSTEM into
> > amdgpu_gmc_get_vm_pde().
> > gmc_v12_1_get_vm_pde() expects invalid PDEs to leave
> > AMDGPU_PTE_SYSTEM
> > clear and adds AMDGPU_PTE_SNOOPED, producing
> > AMDGPU_VM_NORETRY_FLAGS_GFX12.
>=20
> The system bit does stay set, but without the valid bit an access
> through the entry still faults. On GFX12.1 the PDE then matches the
> no-retry encoding, which only picks the kind of fault, and GFX12.1
> always runs with noretry=3D1 anyway.

Can you give more details why? As far as I remember, retry faults used
to be enabled by default on GFX12.1 a while ago. They seem to be
working fine on GFX12.0 at least, so I'm very surprised to hear they
are broken on 12.1.

>=20
> > On pre-Vega10 GPUs, clearing AMDGPU_PTE_VALID also skips the huge-
> > page
> > descent in amdgpu_vm_ptes_update(), writing AMDGPU_PTE_SYSTEM into
> > a PDE
> > bit that must remain 0.
>=20
> With the default module parameters those chips use a 10-bit block
> size
> and a 9-bit fragment size, so the doorbell PTE is still written at
> the
> PTB level and never into a PDE.
>=20
> If you'd rather have the entry look like a cleared one, I can drop
> AMDGPU_PL_DOORBELL from the system check as well in a v2.

Unfortunately the bot can't reply to your response.

