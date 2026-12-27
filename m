Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798394057;
	b=p5FY7XNZt6Hr63y3oCpfcV99YqbYpcmT3ubPNlxLtZt+D2ORMHonHzkvsf+377FCEzOw
	 LhiCrNtSrcAG0PD9kN1q9QhZZuhogxEN031JcMRQqkiTNTfIfp/Jobl87aXCaedePADfv
	 NHAq4f83srip45jVm6Ut6Eki4Kwi6266DgHsPq0ygfZSd4sKVQzyqXqxQb/wse10f7itC
	 VQHEP7kx1BbxKGRykjWpfAiRYFmptck6TJSkmvtIi25nW4mdFkQ20N2RiBdUOcwUXGMpt
	 H/RtT3DU/cBq/CVqGDXOco39Q6Km+R+OKYxegm9pPPWVrJot4JuzxTAfSwS1ql4xB0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=dRp38V/rWCuDNRTNp0RUPkEBlNyntN5myDypIn0JED8=;
	b=Qu2iCMynP6VsgrLetUJNAS5d1ChO8qCdmvAbqdI+nLSfrEFZhdmBPaU6QLPKy1KaOtJl
	 tUnX6G8gE8kahmNnZL6TG0T0kYNDG4wJ0UQAmiR4Pl6qOQMTHwNeDVLNwzvT2FitxCBnq
	 KkiReKul5bNbDGqF0abBxtlaosN1e5NyoXRTDg6zAYGzXMEmMQ6KTQNEKpqOwuZBWs2/Z
	 cOrA8hJtzpCK9huy8yAX9J6xhnFjFfCDuU7e4QjCXcf0aDa0xnTAXlJj3b34vgmcAVekf
	 WoIur7r22wEfsnCyRR3Z9gw/8oHLkwVRE+Z8XxTDJQgJX/25kaXRdpVDVj3uYYXblMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHVJcjbR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16D8606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 17:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E16D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHVJcjbR
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-924848e9a9dso54436626d6.0
        for <sashiko-reviews@lists.linux.dev>; Sun, 27 Dec 2026 09:54:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798394056; cv=none;
        d=google.com; s=arc-20260327;
        b=LIfA4oE10h34e4KR/U5kFr4r2rDK9gj5iESVYgSOxN6QseezHjjBX86kZaxH+aznux
         1t/dN/YumRxV6qRAJRpTHetnKvK68hz+on/5z5eGJ0VcGa7MVIbeoT5fzwK8+4kyNjLF
         4pG4RG2twsstJEEssvKlrAR9rDFAQYhcjVw204umvBJvFFld9m8rGZ2N1W+gRytKz3ON
         7d+I+eFpbRJ9JjIAmCnS2pJFWdCkWPQh+k4ye2ktJWLRWWvfV+6l+wMw6AQV3WDRxrBi
         pwpFJZyPYPJPExEdXSDiZV3yINSo27bPMyup/RLqfstVEJoOxUTsk/uagCjMzpWtb3YI
         JRIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=dRp38V/rWCuDNRTNp0RUPkEBlNyntN5myDypIn0JED8=;
        fh=MoEyDYoSm6Soq++dNN4LaKrgLkAwUzn3HaEzx+Myfc4=;
        b=K4BJHEE+vKtztjdWWvderS4uvbHxnhi76n3pUtdGU+TnnJzY4ChdQW3A2aDP9hn2Hs
         SfzDXCRcGKv4C0ytgj2BI1eiO9am3cZXNR8K4B8oLyq7F72kFeSgeqc0d8rJyNhfGAXP
         8rDFg/iiqmWVcXz7g/vHEg0u6R7b3T8B+kf/Od4qOeIOhaT+JUMXl3lNOyGK934QfGna
         /IDIbWfJlRYgU8eKi+0S3k9FB9Q2dFt/+qOeLYDZmSqEpfkXVCPE7MQE2MRoExBvvoqi
         WO0OrnTxaucFnjqAO1DxQMW49g/P/SgpdGUWYG9zq6Y2d1NDv9wO0K2kXOr6pI9IKXRY
         eTiA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394056; x=1798998856; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dRp38V/rWCuDNRTNp0RUPkEBlNyntN5myDypIn0JED8=;
        b=HHVJcjbRzOsTyM2knxmUwdiFjZlbbeelvOiESAakKnFbZkMaoOo6NYCwlEFhacz1j8
         s2JkbxLEWCQFGzr7oilNWXWvohntCIKRPQXMbbUtQTy/EASQiV8fo2+H1hw+qN1ZHaS7
         L8diQpeHSF7+rVUCZ8vpnIlr1jaMPcy7aOgiqt3/U4D0GD6Si+1bu2IZZ6SU0VYFCSxb
         TeXrfwgH9OOFuOdTxc+QotrP2CX47kstXr5i1bXwrPY2O3us6KM+KoCSZXkOPyxQ7dHd
         DJiE78eVqOILOkJTSTTi5WmSQib/2+zhGfJxMewMt3eVfAVeB47COHVA3Mc9VKSHmYM1
         4aDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394056; x=1798998856;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dRp38V/rWCuDNRTNp0RUPkEBlNyntN5myDypIn0JED8=;
        b=oTfIO+aQy2fxGvR37//LOjfBFWlDVaPhYPIvkQaojLwmUiXy1lhWImIT7SJ5gjK1R3
         T7qxQGT6A/l7Seh2dCfUPFKSbtsnbJImelvJM9Sddv2MOmKGzNzHPcuQn/2AhiYFdWgi
         mKhlYfJ5bmv89dEwDIL6WAVwswZ57hi0PoTLnXKZHwk/Cs5PhU5oW2IPycWT7QfTWTJC
         8XMgFW/Z1maJXIR5WKoERKYcBvqGQjLPd6PhRc9ce+Yd6rq9zzpWLnrurFKmyUVgoKSF
         BwV2KJX2VR1bpaLOh9f5yOKKpqBOwSYGs6z8QEccL9c3FM3pU/2r4y4CPOoBYJuom2dD
         ca6w==
X-Gm-Message-State: AB4q+uELqP38rphanSnwMe+Dlqy1Y3ZnhFFttHiWbCpmjilkGMtkbGhO
	EO//DPKd6LBttTF0J3tK0sglgySPkKU47sQSXjiofpE/UzNljhoxDIGFTO5qdU9/YfagCEsxa28
	+c3xcUmbgDlqqIIU/EDbhu98QrDuVkeno9N1Q
X-Gm-Gg: AZFdTZfWhqSs3P+Lsz5YGis1D9LDelbWQBScEihDHvNp7JCDH+92uKgYA6b1GJ7PZEv
	Bx47OcLP/vLDZoB3m9pBG2Io8crkmnocqT0Uyl9YCyy59y0JXTPnXy6FHqBh+bXb/RwxNDd1DU+
	Q4+7qcWdk8JL4z8AZC44GH68+EXVwU1U8uckyGYaaR4376azAmGq6I5djA8THdlaV4sX3uWIn+C
	DysxJ7SOpopUk17VXIkGFBbjapQ4k0BIIHPJA6UG0RnnW+1rNELArgfZN8ldfQrczdDY3yttQzO
	i97sfd8yS2RGKZJDtzCHfl9e5WNpZvRfkXV1WE1qoVBxX+1UUKTvNhXqibq7vXgIcqEKAmBb9qQ
	N/gqz7KJmbF7jmjtun84o8MD4cRn7cbiOs4CYN2XtDKqR9CnotEgcp7sZj/M=
X-Received: by 2002:ad4:5d48:0:b0:921:d99b:d94a with SMTP id
 6a1803df08f44-9249fe5dc59mr311801016d6.44.1798394055896; Sun, 27 Dec 2026
 09:54:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 27 Dec 2026 09:54:12 -0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-289684@kernel.org>
References: <20261227165941.197050-1-raunak1234singh827@gmail.com> <sashiko-outbox-289684@kernel.org>
From: Raunak Singh <raunak1234singh827@gmail.com>
Date: Sun, 27 Dec 2026 09:54:12 -0800
X-Gm-Features: Aa3M54ozVL6anzRpGHcRRGYcSSE1jNCSCCbxBxDja0SzshJhKrbgjdpbBUHsYMA
Message-ID: <CAM7m0msmQogR8A45QVPQSiYOW8xsbx5nkMrXDtaYoB5inCfDGg@mail.gmail.com>
Subject: Re: [PATCH v2] ASoC: amd: yc: Add DMI quirk for HP Laptop 15-fc1xxx
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, broonie@kernel.org, lgirdwood@gmail.com, 
	Vijendar.Mukunda@amd.com, venkataprasad.potturu@amd.com, perex@perex.cz, 
	tiwai@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Thanks for the review. I checked my system and its DMI board name is
indeed 8CFA, which is already covered by commit c3b376ca7fea
("ASoC: amd: yc: Add DMI quirk for HP Laptop 15-fc1xxx") in the newer
tree (my local shallow clone didn't have it yet).

Please disregard both v1 and v2 of my patch.

Thanks,
Raunak

On Sun, 27 Dec 2026 17:04:24 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ASoC: amd: yc: redundant HP 15-fc1xxx DMI quirk shadows existing
>   8CFA entry
> --
>
> commit fa490d137b69e58468db319f0b31f4bfbab6491e
> Author: Raunak Singh <raunak1234singh827@gmail.com>
>
> ASoC: amd: yc: Add DMI quirk for HP Laptop 15-fc1xxx
>
> This commit adds a DMI quirk entry to yc_acp_quirk_table matching HP
> Laptop 15-fc1xxx by product name to enable the internal microphone.
>
> > diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mac=
h.c
> > index 26a1e481121f7..2c9cbba185d65 100644
> > --- a/sound/soc/amd/yc/acp6x-mach.c
> > +++ b/sound/soc/amd/yc/acp6x-mach.c
> > @@ -80,6 +80,13 @@ static const struct dmi_system_id yc_acp_quirk_table=
[] =3D {
> >  			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 15-fc0xxx"),
> >  		}
> >  	},
> > +	{
> > +		.driver_data =3D &acp6x_card,
> > +		.matches =3D {
> > +			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> > +			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 15-fc1xxx"),
> > +		}
> > +	},
> >  	{
> >  		.driver_data =3D &acp6x_card,
> >  		.matches =3D {
>
> [Severity: Low]
> Does this entry shadow the existing HP Laptop 15-fc1xxx quirk in
> yc_acp_quirk_table?
>
> Commit c3b376ca7fea ("ASoC: amd: yc: Add DMI quirk for HP Laptop
> 15-fc1xxx") already added a board-specific entry for DMI_BOARD_NAME "8CFA=
"
> later in yc_acp_quirk_table.  Because acp6x_probe() uses
> dmi_first_match(), this entry matches first and shadows the 8CFA entry.
>
> Matching DMI_PRODUCT_NAME also forces ACP6x DMIC registration across all
> 15-fc1xxx board variants regardless of ACPI _WOV and AcpDmicConnected.  I=
f
> this is for a different board than 8CFA, matching its DMI_BOARD_NAME
> avoids shadowing; otherwise the shadowed 8CFA entry should be removed.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227165941.19=
7050-1-raunak1234singh827@gmail.com?part=3D1
