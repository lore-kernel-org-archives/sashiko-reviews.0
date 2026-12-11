Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.86.107.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992610;
	b=JjjUkYqtDF+WmzuWtgf6+iScek8MY4/MHxXm/bFD4fbM8Pv9dI9IemK8ZABnz1SpjUy3
	 T5FLh+yj1AnRY35Ei5k9fcbcDtWJwbISDjpKUqvvxk8grHEHyTiT8icaslhmYqgcDV+O0
	 kr5WYE5ZUmm20wJ7cPnd/TO1f3gDd77Crt5pLYk+rCx2HSyYvEvr1iqb2+F+OCQxZchCJ
	 M6+tEBDdWyyWzFNFq6S/Ay60fv06AmZP/Vs8+wnLDK5zhRM1GV9bLIUVAe2hIa2RLyfMd
	 o15rPAG0odUpQGPCegJ02K1n1cjLHD64PV6swxxY2E0hJ06InRNZkNbjfL9tRP3HmVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992610;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=uYW0tF+WkCN7sFPC8TOV1o8aisREaiPwslL/KHmq1Hc=;
	b=Lilks6lBc+j73CuMFGkNHrtJ7aKSUh/oltTnbijYJ41Dfd6FVDwd3TXhNqKjTXG8L7Ff
	 vbv3NbHAloACESLKh1jFAHvycVuOaLG9P67RIg1/L6SfFfmlBCvpPEHswc0dwubwI82yl
	 FF7g58fz8VWOXaqReMIFiOnQWXaCbfuEVwAGb5zn5nUYmb+Cl5hfQpYpt7zg9aDW42peT
	 Pn8i+XdnzUkhyZnBozpJMPrh/Hev+mkCP7/A730FoOLe0gDvTsSA7GQVZ7MwJdUy6ZLO7
	 2DgPxiBNtLcyosfWchNjwCjkxEXtk0HRYgp/r4mVFm4Sy9Iix+2LaPyPw6e7FldTzXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rendec.net;
	spf=pass smtp.mailfrom=rendec.net;
	dkim=pass header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=jXPknPxA;
	arc=none smtp.remote-ip=80.86.107.70
Received: from mail.mindbit.ro (xs1.mindbit.ro [80.86.107.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DE660A3803
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 12:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11DE660A3803
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rendec.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rendec.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=jXPknPxA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796992606;
	bh=uYW0tF+WkCN7sFPC8TOV1o8aisREaiPwslL/KHmq1Hc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=jXPknPxAElxkiUSydk+jYa4bvSGu+elMEERLsxuuyGjofcJ86Vcx1Kn3DqO+xWWjt
	 +Fn3I2M02VmwBgqq9mlXlC9Ij62yilZXroQkYY36RP44FnlXXLvRRoa8SjnFVtGNIb
	 kbfcZD8AsqiOizuf4VbEsElvGvh6g6ij7NFmVboWSj/1hwNnh7baBdUO8pei4b/bWH
	 iP780eN5RxYlx2+aAEqjG5fiTv2bSMqi6EY9RZhI5DNm4zUhKMK6UGL89IsmE5qftj
	 xryzqxWd3YIdHXsgHS+SumKxldV9STWoa7f5CTgx7q4GFWfGMKUtvlpHZDPzekHf2+
	 LFi1vOiIrD7Og==
Received: from [172.16.1.1] (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 39E711C01E4;
	Fri, 11 Dec 2026 14:36:45 +0200 (EET)
Message-ID: <34fdb63a31da639cdd60c4d8e1507637f3f8784c.camel@rendec.net>
Subject: Re: [PATCH] PCI: dwc: Fix extraneous '\n' in dev_info() message
From: Radu Rendec <radu@rendec.net>
To: Jingoo Han <jingoohan1@gmail.com>, Manivannan Sadhasivam
 <mani@kernel.org>,  Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof
 =?UTF-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Rob Herring
 <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org, sashiko-reviews@lists.linux.dev
Date: Fri, 11 Dec 2026 07:36:43 -0500
In-Reply-To: <sashiko-outbox-262476@kernel.org>
References: <20261210-dw_pcie-msg-v1-1-7022489631ad@rendec.net>
	 <sashiko-outbox-262476@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-11 at 03:22 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] PCI: dwc: missing Fixes trailer for dev_info() newline fix

I was on the fence about adding a Fixes tag because this is just a
cosmetic fix, and the driver works just as well without it.

Please let me know if you want me to send a v2 with the tag, or just
add the tag when you pick up the patch. There's already too much noise
for a '\n' :)

Thanks!

> --
>=20
> commit ed11935bb4af5537243f9a203a881364af2e5ab0
> Author: Radu Rendec <radu@rendec.net>
>=20
> > PCI: dwc: Fix extraneous '\n' in dev_info() message
> >=20
> > One of the dev_info() messages related to fixups has an extraneous '\n'
> > in the middle, which makes it look ugly/confusing in the kernel log. It
> > is also inconsistent with the other messages in the same code area.
> > Remove the extraneous '\n'.
> >=20
> > Signed-off-by: Radu Rendec <radu@rendec.net>
>=20
> [Severity: Low]
> This fixes the extraneous newline in dw_pcie_parent_bus_offset().=C2=A0 S=
hould
> this include:
>=20
> =C2=A0 Fixes: 3b69e1d3815f ("PCI: dwc: Add dw_pcie_parent_bus_offset() ch=
ecking and debug")
