Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798464626;
	b=EZsxWyVSbM5cGdARsrynyW2WUHDuo1I7kcHERtIeaIpi3C/r8uBZ3nUYtIqfECoG1gWu
	 V3H+RECHJV7ME0foe8aQG9XJf4q5hE3Ok0vRCT0d4LtBSyw9gcxDzNGMsneJTFPcxVT3n
	 23g3N5So8wrV+taVPexWj12kRPn/FNR2q/XWEVrmUNOG6Qn+TEQKCZPavhZyd4/FnOfd4
	 y9xaagJda7MRUqpnbPPaM1lkGZ46WqQr4EFgDvmXx5YNYVTJo+YmA0SLdXDDf98o4WePQ
	 5uWWm7Llaq4IYuaVOdpOmM3fMpySMuFE/hZu1jm/Tz/WDwl7bfyZb2YlHbx0bYYG73A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Smq+qbnTdxw0AwZiFgmwye+MVxLWac5g2SY/NHG3x18=;
	b=w8GjyaxqZmJqnvcDs21nU3gK+Dos/9HdDP2oJjgGa2K1E+OMdOHa23NJjg1G7iRyIF9O
	 Wd7xhG/gfofNKHXzQJsmeEyq+yv4J6lwTQUHtTHLBfoifR2ZQ5pFSIMBWaEyVYgfHT2uV
	 gyaAJc1tEecw/dNPRpcEryjHO+4+95X/BhVBTEjejQH0MVGp5uxer9cKZ4TfU9gmjKtPs
	 W0c6pHmDKETa2wT80LGGpYBr41MktYqX5dS+IJ+hrnpHWPgTr4FViGNR32pqbFf5oIZCM
	 7II51B+gsbb4b4TSxD2r02HrFm98vx5NsdkoZskVlRNkcSRQDWH1/jhNpdK2FDllWFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJ+JDDd4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5376606A682
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 13:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5376606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJ+JDDd4
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f154008758so2185310f8f.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 05:30:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798464624; cv=none;
        d=google.com; s=arc-20260327;
        b=UZrPjoGfj3kG4K5CK8M6YDUjZrgdwVahFteJgRiAKvzt4T4ZYLz6PUBePVCOSPYVnr
         a/8GXGa/josyGJhkw+6m9kSvcQVANVuLZJQaRlR1gL+zqHgQdS3TahfiwUwwcAAV5HFb
         dUZDvhG9iIArFUxk2N/zZnnuBj9vSFyuAyJFZskTXrCMfgpzsr+Wojb6wBO113x3mAnC
         77TEf8VXvSZrlkwwHV2y2HH/g9nII9dEluTr2V5Bgahn5TLNEMCN20e1TokiHm0h8EC7
         /G9qyy3fmPdOmiZSqwR8e1KRQr331XXZsRUPe+Ugp5nLsyVvYRyd9Iefkv1XBRUwiwpt
         f3Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Smq+qbnTdxw0AwZiFgmwye+MVxLWac5g2SY/NHG3x18=;
        fh=1Tlef5t/LE2POetHr/bdIfo1/E4Wc41DD59+jFF0sVU=;
        b=UKQfScVtFeHkhxvx0NqAq1F5gMqhx2YZHRG72bZV3panssQoRZg46q3csN3FWkcCIv
         0NqQS5uMN3rKBovAc0ImS3cZ4nCFSSHGbzHXEimDfdKZBoNISUcqKdDVd+ii1ksQyu9g
         AfIGb3e3vJqyHU4sgtk4MSEJWyLBnhqNcrHltKvdqri5EnxT7R0dPzzk9gGDnBJbIADa
         0DtrY4y6Jr2CY9Ou4Qs3CWglFFpRvYeSn9bSCjOdJoK9zb8bds+WzkEZGu0xKWoetHCr
         XhhvYStlNkT+vefiF5M1ipHqA5S76k39EfT+F3CjTewH/tqVet6TDLOhrRw1I5ddGv4B
         ZC9g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798464624; x=1799069424; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Smq+qbnTdxw0AwZiFgmwye+MVxLWac5g2SY/NHG3x18=;
        b=MJ+JDDd4lbrQrz6aPoUwtdy3cqEpFEimmFZuER3Dn0bQfuz/Af4hn805+XSlWYZK7M
         9wSOXHoGbTgBc5SZoodj/Fljkb4J73FvrCvy7yVUWplYYhoqeI9+eh6zCeg+vPprntJ6
         9FPR/GMd3CScjw3fmQX5h1nrvA0noOa3hbA3fZoSzqDRzViv63MRgV6wXNO1K1pRx8jK
         hxqlKjg5buxu3mUS44vLkHiA0hebOL5JUjkfps+qG/nXGqROu1MKNBTlRE4FYbjtnGEY
         S2/9nvRznUXt9YqsWq6NETQmSjG6fSPrAu5Y9kfBWeOIuxf5b8pCQ953fAmjxupU3Llt
         srFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798464624; x=1799069424;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Smq+qbnTdxw0AwZiFgmwye+MVxLWac5g2SY/NHG3x18=;
        b=hPbhWazEvFui1UxaV/KowS5neQIUJGiO+DlR4gTYaTUM5rj3wAk5MkbYGDsGk7DA5l
         f/tbFafmSyw2r3qmp6cNs4wGVAjeTfmzdZ9Xu0Aav3QRXrdsBpzDC+SqqjTJrWJSVxT+
         lihz/1godLRX3Upv/sauECA3B653CeA2RWR+Nl+816sI8Sk2nYphnRzP4mL1Ubi01e9F
         43w9k0OObgBjwT12phuaMouf9c8xLVW+XIbP0ildjpmcZ7G331JNDtvcttNSYCcEq6xs
         Na6RFxstFZbQKuYHDtuRWLOiTDpKSrm/8Fs4g8HR/UYLLwL+gAgGQHD3v3vKbWVaVZ/V
         4yJQ==
X-Gm-Message-State: AB4q+uGmG+q5S0LiwSjLDX3M2weg5PgA6jlJ2D9pRhbXsR4A0TbRjklr
	2dWOmXX56q4P/8BVzw4U+QbWhsJs8YA3tX8s0wVeHmHNcjflRm5KyFd795iB+aocICPoph07ryY
	4lutkg0kvhrBPQEkricJPztyBcCdstpes9gtsUSg=
X-Gm-Gg: AZFdTZfjPCVYjvYrEMJfGsVD+LJ0o4MZippTWCU29oUrLmvliu6pdo3tiJyTbaHZkVZ
	LFU6Q8DhTBdytvCCdWfmiOO1uuAzCCrL/NWJnZphSX47gaQskLdXRkwEBBvpMZAOgFY8fHNnxQl
	nyTo9EsWDy5fHIILD4p8aLDMETIKIO4FuttHYzHMovYZ+6fXmGVCiQZ/caQlbweYZ6Ps0zk4zow
	omg3zAxYaCC8lI3Dg1WvmSkWGt7ntCjdVem3EcOPv9xDwrJtWP6S1teyWe0/rdUKoxp7faYvNkZ
	oEw7+fUZxsc+JREhZlTq+iFj1J9DmnvfyHWoX3gl4s9kxdeJJgPkO+ixGzfXq3KSUcB6rddXnaq
	4laOsXDrdCrFbhjjKfAEi4z04ic+We+m3fnjUEFMjRvRDnDeXLNMBjfPAVeH2KiaVasEjiqkr94
	PKRNewaK4YTyC6qPksWCJYDWqgrhwCdk5qo2R1h7ifYNIoKg4rEF1ueroAkT/T1gC3bArsolEqb
	HgdCHPEeTzGmpxb6NJwxlYKznbho6E/mfeIZWHE4A==
X-Received: by 2002:a05:6000:2c11:b0:4f1:4b35:5406 with SMTP id
 ffacd0b85a97d-4f14b355502mr25011799f8f.32.1798464624123; Mon, 28 Dec 2026
 05:30:24 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227224658.152862-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261227224658.152862-5-prabhakar.mahadev-lad.rj@bp.renesas.com> <sashiko-outbox-289843@kernel.org>
In-Reply-To: <sashiko-outbox-289843@kernel.org>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 28 Dec 2026 13:29:58 +0000
X-Gm-Features: Aa3M54ojffOj4QeHlYvY5rVtI3I-oyuyh_Ylvs8NeAfAdiLkTUJiKgzruYVNpjk
Message-ID: <CA+V-a8vehD8d1PE23ozUA13-r48eVfR_35txEUXV9edHZ9yX9w@mail.gmail.com>
Subject: Re: [PATCH 4/7] PCI: rzg3s-host: Configure RZ/G3E XCFGD10 register
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, wsa+renesas@sang-engineering.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 10:57=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] PCI: rzg3s-host: rzg3e_soc_pcie_init_phy() omits PHYREG_SEL
>   write
> --
>
> commit 7cd8a8e76c884084e265cc65d5b053eafde387f7
> Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> PCI: rzg3s-host: Configure RZ/G3E XCFGD10 register
>
> This commit adds an RZ/G3E init_phy callback that programs the XCFGD10 PH=
Y
> register during PHY initialization.
>
> > diff --git a/drivers/pci/controller/pcie-rzg3s-host.c b/drivers/pci/con=
troller/pcie-rzg3s-host.c
> > index 1edffe0b90fd9..551206bbb1531 100644
> > --- a/drivers/pci/controller/pcie-rzg3s-host.c
> > +++ b/drivers/pci/controller/pcie-rzg3s-host.c
> > @@ -1392,6 +1392,26 @@ static int rzg3s_pcie_resets_prepare_and_get(str=
uct rzg3s_pcie_host *host)
> >                                                             host->cfg_r=
esets);
> >  }
> >
> > +static int rzg3e_soc_pcie_init_phy(struct rzg3s_pcie_host *host)
> > +{
> > +     /*
> > +      * Enable access permission for physical layer control and status
> > +      * registers.
> > +      */
> > +     writel_relaxed(RZG3S_PCI_PERM_PIPE_PHY_REG_EN, host->axi + RZG3S_=
PCI_PERM);
> > +
> > +     /* Apply XCFGD10 configuration */
> > +     writel_relaxed(0x05dbb800, host->axi + RZG3S_PCI_PHY_XCFGD(10));
> > +
> > +     /*
> > +      * Disable access permission for physical layer control and statu=
s
> > +      * registers.
> > +      */
> > +     writel_relaxed(0, host->axi + RZG3S_PCI_PERM);
> > +
> > +     return 0;
> > +}
>
> [Severity: Medium]
> Does RZ/G3E need RZG3S_PCI_PHY_XCFG_CTRL_PHYREG_SEL written to
> RZG3S_PCI_PHY_XCFG_CTRL before clearing RZG3S_PCI_PERM?
>
> In rzg3s_soc_pcie_init_phy(), setting RZG3S_PCI_PHY_XCFG_CTRL_PHYREG_SEL
> selects the programmed RZG3S_PCI_PHY_XCFGD() settings before disabling
> register access.  If RZ/G3E gates XCFGD overrides behind the same bit,
> omitting that write leaves the XCFGD10 value unselected on probe and resu=
me.
>
RZ/G3E doesn't have the XCFG_CTRL register. Its PHY register map ends
with PCI_PHY_MISC at 0x2A00, and 0x2A04-0x2DFF is reserved, so 0x2A20
isn't implemented there. On RZ/G3E the PCI_PHY_XCFGD registers drive
the PHY's XCFGD setting pins directly; the manual only requires
PHY_REG_CLK_EN (PERM bit 1) to be set for the write, which this patch
does.

Cheers,
Prabhakar

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227224658.15=
2862-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D4
